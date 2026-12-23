/*
        ========================================================================
        Copyright (c) Afzaal. All rights reserved.

    	THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND
    	EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
    	MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
    	IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY
    	CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,
    	TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
    	SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

        ========================================================================

        GitHub     : https://github.com/umar-afzaal/LumeniteFX
        Discord    : https://discord.gg/deXJrW2dx6


        Filename   : lumenite_AnamorphicBloom.fx
        Version    : 2026.12.20
        Author     : Afzaal (Kaidō)
        Description: Artistic bloom approximating the Anamorphic lens aesthetic.
        License    : AGNYA License (https://github.com/nvb-uy/AGNYA-License)

        ========================================================================
*/

/*------------------.
| :: DEFINITIONS :: |
'------------------*/
#ifndef ANAMORPHIC_BLOOM
    #define ANAMORPHIC_BLOOM 1
#endif

#ifndef ANAMORPHIC_STREAKS
    #define ANAMORPHIC_STREAKS 0
#endif

#ifndef COLOR_FRINGING
    #define COLOR_FRINGING 0
#endif

#define BLOOM_THRESHOLD_SCALER 10.0

/*--------------.
| :: HEADERS :: |
'--------------*/
#include "ReShade.fxh"
#include "./include/lumenite_ColorManagement.fxh"
#include "./include/lumenite_Helpers.fxh"

/*---------------.
| :: UNIFORMS :: |
'---------------*/
#if ANAMORPHIC_BLOOM
    uniform bool BLOOM_SKIP_SKYBOX <
        ui_type = "radio";
        ui_label = "Exclude Skybox (Bloom)";
        ui_tooltip = "Prevents sky pixels from contributing to bloom.";
        ui_category = "Anamorphic Bloom";
    > = false;

    uniform bool BLOOM_SHARP <
        ui_type = "radio";
        ui_label = "Add More Definition to Bloom Shape (Experimental)";
        ui_tooltip = "Enables a sharper 1D horizontal kernel. May flicker with camera movement.";
        ui_category = "Anamorphic Bloom";
    > = false;

    uniform float BLOOM_INTENSITY <
        ui_type = "drag";
        ui_min = 0.0; ui_max = 1.0; ui_step = 0.01;
        ui_label = "Bloom Intensity";
        ui_tooltip = "Scales the intensity of the Bloom effect.";
        ui_category = "Anamorphic Bloom";
    > = 1.0;

    uniform float BLOOM_THRESHOLD <
        ui_type = "drag";
        ui_min = 0.0; ui_max = 1.0; ui_step = 0.01;
        ui_label = "Bloom Threshold";
        ui_tooltip = "Higher values bloom more of the scene.";
        ui_category = "Anamorphic Bloom";
    > = 0.7;

    uniform float BLOOM_STRETCH <
        ui_type = "drag";
        ui_min = 0.0; ui_max = 7.5; ui_step = 0.01;
        ui_label = "Bloom Stretch";
        ui_tooltip = "Adjusts the horizontal elongation of the Bloom effect.";
        ui_category = "Anamorphic Bloom";
    > = 7.5;

    uniform float BLOOM_SATURATION <
        ui_type = "drag";
        ui_min = 1.0; ui_max = 1.5; ui_step = 0.01;
        ui_label = "Bloom Saturation";
        ui_tooltip = "Saturates the flare more the farther it spreads; the bright core keeps its color. 1 = off.";
        ui_category = "Anamorphic Bloom";
    > = 1.2;

    uniform int LENS_SHAPE <
        ui_type = "combo";
        ui_items = "Round\0Hexagonal\0";
        ui_label = "Lens Shape";
        ui_tooltip = "Shape of the lens' opening, applies to both dust and lens ghosts.";
        ui_category = "Anamorphic Bloom";
    > = 1;

    uniform float DUST_INTENSITY <
        ui_type = "drag";
        ui_min = 0.0; ui_max = 2.0; ui_step = 0.01;
        ui_label = "Lens Dust";
        ui_tooltip = "Dust on the lens, lit up by the bloom around it. 0 = off.";
        ui_category = "Anamorphic Bloom";
    > = 2.0;

    uniform float DIRT_FRINGE <
        ui_type = "drag";
        ui_min = 0.0; ui_max = 1.0; ui_step = 0.01;
        ui_label = "Lens Color Fringing";
        ui_tooltip = "Splits the edges of the lens dirt and the ghosts into red and blue, more toward the screen's edges. 0 = off.";
        ui_category = "Anamorphic Bloom";
    > = 0.5;

    uniform float GHOST_INTENSITY <
        ui_type = "drag";
        ui_min = 0.0; ui_max = 2.0; ui_step = 0.01;
        ui_label = "Lens Ghosts";
        ui_tooltip = "Reflections of bright lights inside the lens that move with the light. 0 = off.";
        ui_category = "Anamorphic Bloom";
    > = 1.0;

    #if COLOR_FRINGING
        uniform float BLOOM_CA <
            ui_type = "drag";
            ui_min = 0.0; ui_max = 10.0; ui_step = 0.01;
            ui_label = "Bloom Chromatic Shift";
            ui_tooltip = "Shifts R/B channels within the bloom passes.";
            ui_category = "Anamorphic Bloom";
        > = 10.0;
    #endif
#endif

#if ANAMORPHIC_STREAKS
    uniform bool STREAK_SKIP_SKYBOX <
        ui_type = "radio";
        ui_label = "Exclude Skybox (Streaks)";
        ui_tooltip = "Prevents sky pixels from contributing to light streaks.";
        ui_category = "Anamorphic Streaks";
    > = false;

    uniform float STREAK_INTENSITY <
        ui_type = "drag";
        ui_min = 0.0; ui_max = 1.0; ui_step = 0.01;
        ui_label = "Streak Intensity";
        ui_tooltip = "Scales the intensity of the light streaks.";
        ui_category = "Anamorphic Streaks";
    > = 1.0;

    uniform float STREAK_THRESHOLD <
        ui_type = "drag";
        ui_min = 0.0; ui_max = 1.0; ui_step = 0.01;
        ui_label = "Streak Threshold";
        ui_tooltip = "Higher values considers more of the scene.";
        ui_category = "Anamorphic Streaks";
    > = 0.5;

    uniform float STREAK_STRETCH <
        ui_type = "drag";
        ui_min = 0.0; ui_max = 10.0; ui_step = 0.01;
        ui_label = "Streak Stretch";
        ui_tooltip = "Adjusts the horizontal elongation of the light streaks.";
        ui_category = "Anamorphic Streaks";
    > = 10.0;

    uniform float STREAK_SATURATION <
        ui_type = "drag";
        ui_min = 1.0; ui_max = 1.5; ui_step = 0.01;
        ui_label = "Streak Saturation";
        ui_tooltip = "Saturates the streaks more the farther they spread; the bright core keeps its color. 1 = off.";
        ui_category = "Anamorphic Streaks";
    > = 1.2;

    uniform float3 STREAK_TINT <
        ui_type = "color";
        ui_label = "Tint";
        ui_tooltip = "Tints the light streaks with chosen color. Set to white (1, 1, 1) for pass-through.";
        ui_category = "Anamorphic Streaks";
    > = float3(0.55, 0.55, 1.0);

    #if COLOR_FRINGING
        uniform float STREAK_CA <
            ui_type = "drag";
            ui_min = 0.0; ui_max = 10.0; ui_step = 0.01;
            ui_label = "Streak Chromatic Shift";
            ui_tooltip = "Shifts R/B channels of the light streaks.";
            ui_category = "Anamorphic Streaks";
        > = 10.0;
    #endif
#endif

uniform int USER_GUIDE <
ui_type = "radio";
    ui_category = "";
    ui_label = " ";
    ui_text =  "Exclude Skybox: Requires access to properly configured depth buffer.";
>;

namespace LumeniteAnamorphicBloom {

/*-------------.
| :: MACROS :: |
'-------------*/
#if ANAMORPHIC_BLOOM
    #define BLOOM_SHIFT (float2(BLOOM_CA * BUFFER_PIXEL_SIZE.x, 0.0)) //once per pass

    #if COLOR_FRINGING
        #define SAMPLE_BLOOM_TEX(s, uv) float3( \
            tex2D(s, (uv) - BLOOM_SHIFT).r,     \
            tex2D(s, (uv)).g,                   \
            tex2D(s, (uv) + BLOOM_SHIFT).b      \
        )
    #else
        #define SAMPLE_BLOOM_TEX(s, uv) tex2D(s, uv).rgb
    #endif
#endif

#if ANAMORPHIC_STREAKS
    #define STREAK_SHIFT (STREAK_CA * BUFFER_PIXEL_SIZE.x)

    #if COLOR_FRINGING
        #define SAMPLE_STREAK_TEX(s, uv, o) float3(            \
            tex2D(s, uv + float2(o - STREAK_SHIFT, 0.0)).r, \
            tex2D(s, uv + float2(o, 0.0)).g,                \
            tex2D(s, uv + float2(o + STREAK_SHIFT, 0.0)).b  \
        )
    #else
        #define SAMPLE_STREAK_TEX(s, uv, o) tex2D(s, uv + float2(o, 0.0)).rgb
    #endif
#endif

/*---------------------.
| :: RENDER TARGETS :: |
'---------------------*/
texture2D tUnpackedColor { Width = BUFFER_WIDTH; Height = BUFFER_HEIGHT; Format = RGBA16F; };
sampler2D sUnpackedColor { Texture = tUnpackedColor; };

#if ANAMORPHIC_BLOOM
    texture2D tBloomDown0 { Width = BUFFER_WIDTH/2;  Height = BUFFER_HEIGHT/2;  Format = RGBA16F; };
    sampler2D sBloomDown0 { Texture = tBloomDown0; };

    texture2D tBloomDown1 { Width = BUFFER_WIDTH/4;  Height = BUFFER_HEIGHT/4;  Format = RGBA16F; };
    sampler2D sBloomDown1 { Texture = tBloomDown1; };

    texture2D tBloomDown2 { Width = BUFFER_WIDTH/8;  Height = BUFFER_HEIGHT/8;  Format = RGBA16F; };
    sampler2D sBloomDown2 { Texture = tBloomDown2; };

    texture2D tBloomDown3 { Width = BUFFER_WIDTH/16; Height = BUFFER_HEIGHT/16; Format = RGBA16F; };
    sampler2D sBloomDown3 { Texture = tBloomDown3; };

    texture2D tBloomDown4 { Width = BUFFER_WIDTH/32; Height = BUFFER_HEIGHT/32; Format = RGBA16F; };
    sampler2D sBloomDown4 { Texture = tBloomDown4; };

    texture2D tBloomUp3 { Width = BUFFER_WIDTH/16; Height = BUFFER_HEIGHT/16; Format = RGBA16F; };
    sampler2D sBloomUp3 { Texture = tBloomUp3; };

    texture2D tBloomUp2 { Width = BUFFER_WIDTH/8;  Height = BUFFER_HEIGHT/8;  Format = RGBA16F; };
    sampler2D sBloomUp2 { Texture = tBloomUp2; };

    texture2D tBloomUp1 { Width = BUFFER_WIDTH/4;  Height = BUFFER_HEIGHT/4;  Format = RGBA16F; };
    sampler2D sBloomUp1 { Texture = tBloomUp1; };

    texture2D tBloomUp0 { Width = BUFFER_WIDTH/2;  Height = BUFFER_HEIGHT/2;  Format = RGBA16F; };
    sampler2D sBloomUp0 { Texture = tBloomUp0; };

    texture2D tBloomUp4 { Width = BUFFER_WIDTH; Height = BUFFER_HEIGHT; Format = RGBA16F; };
    sampler2D sBloomUp4 { Texture = tBloomUp4; };

    texture2D tGhostSource { Width = 480; Height = 270; Format = RGBA16F; MipLevels = 6; };
    sampler2D sGhostSource { Texture = tGhostSource; AddressU = BORDER; AddressV = BORDER; };
    texture2D tGhosts { Width = 480; Height = 270; Format = RGBA16F; };
    sampler2D sGhosts { Texture = tGhosts; AddressU = CLAMP; AddressV = CLAMP; };

    texture2D tGhostTiles { Width = 60; Height = 34; Format = R8; };
    sampler2D sGhostTiles { Texture = tGhostTiles; MagFilter = POINT; MinFilter = POINT; MipFilter = POINT; };
    texture2D tGhostCols { Width = 60; Height = 34; Format = R8; };
    sampler2D sGhostCols { Texture = tGhostCols; MagFilter = POINT; MinFilter = POINT; MipFilter = POINT; };
    texture2D tGhostMask { Width = 60; Height = 34; Format = R8; };
    sampler2D sGhostMask { Texture = tGhostMask; MagFilter = POINT; MinFilter = POINT; MipFilter = POINT; };

    //lens shapes atlas: r round, g hexagonal
    texture2D tLensDirt < source = "lumenite_lensdust.png"; > { Width = 1920; Height = 1080; Format = RG8; };
    sampler2D sLensDirt { Texture = tLensDirt; AddressU = MIRROR; AddressV = MIRROR; };
#endif

#if ANAMORPHIC_STREAKS
    texture2D tStreakDown0 { Width = BUFFER_WIDTH/2;  Height = BUFFER_HEIGHT/2; Format = RGBA16F; };
    sampler2D sStreakDown0 { Texture = tStreakDown0; };

    texture2D tStreakDown1 { Width = BUFFER_WIDTH/4;  Height = BUFFER_HEIGHT/2; Format = RGBA16F; };
    sampler2D sStreakDown1 { Texture = tStreakDown1; };

    texture2D tStreakDown2 { Width = BUFFER_WIDTH/8;  Height = BUFFER_HEIGHT/2; Format = RGBA16F; };
    sampler2D sStreakDown2 { Texture = tStreakDown2; };

    texture2D tStreakDown3 { Width = BUFFER_WIDTH/16; Height = BUFFER_HEIGHT/2; Format = RGBA16F; };
    sampler2D sStreakDown3 { Texture = tStreakDown3; };

    texture2D tStreakDown4 { Width = BUFFER_WIDTH/32; Height = BUFFER_HEIGHT/2; Format = RGBA16F; };
    sampler2D sStreakDown4 { Texture = tStreakDown4; };

    texture2D tStreakUp3 { Width = BUFFER_WIDTH/16; Height = BUFFER_HEIGHT/2; Format = RGBA16F; };
    sampler2D sStreakUp3 { Texture = tStreakUp3; };

    texture2D tStreakUp2 { Width = BUFFER_WIDTH/8;  Height = BUFFER_HEIGHT/2; Format = RGBA16F; };
    sampler2D sStreakUp2 { Texture = tStreakUp2; };

    texture2D tStreakUp1 { Width = BUFFER_WIDTH/4;  Height = BUFFER_HEIGHT/2; Format = RGBA16F; };
    sampler2D sStreakUp1 { Texture = tStreakUp1; };

    texture2D tStreakUp0 { Width = BUFFER_WIDTH/2;  Height = BUFFER_HEIGHT/2; Format = RGBA16F; };
    sampler2D sStreakUp0 { Texture = tStreakUp0; };
#endif

/*--------------.
| :: HELPERS :: |
'--------------*/
float3 SaturateFlare(float3 color, float amount)
{
    return max(lerp(GetLuminance(color).xxx, color, amount), 0.0);
}

#if ANAMORPHIC_BLOOM
    static const int GHOSTS = 7;
    //x: where it sits (1 = on the light, 0 = the center, below 0 = the opposite side), y: radius (screen heights), z: strength
    static const float3 SHAPE[7] = { float3(-0.45, 0.045, 2.0), float3(-0.62, 0.018, 0.5), float3(-0.80, 0.011, 0.4), float3(-1.10, 0.060, 0.9),
                                     float3( 0.45, 0.062, 3.0), float3( 0.60, 0.013, 0.4), float3( 1.15, 0.026, 0.5) };

    float3 TentFilter13Anisotropic(sampler2D src, float2 uv, float2 radius)
    {
        float dx = radius.x;
        float dy = radius.y;

        [branch] if (BLOOM_SHARP)
        {
            float3 center     = SAMPLE_BLOOM_TEX(src, uv);
            float3 innerLeft  = SAMPLE_BLOOM_TEX(src, uv + float2(-dx,   0));
            float3 innerRight = SAMPLE_BLOOM_TEX(src, uv + float2( dx,   0));
            float3 outerLeft  = SAMPLE_BLOOM_TEX(src, uv + float2(-2*dx, 0));
            float3 outerRight = SAMPLE_BLOOM_TEX(src, uv + float2( 2*dx, 0));
            return center * 0.25 + (innerLeft + innerRight) * 0.25 + (outerLeft + outerRight) * 0.125;
        }

        float3 a = SAMPLE_BLOOM_TEX(src, uv + float2(-2*dx,  2*dy)).rgb;
        float3 b = SAMPLE_BLOOM_TEX(src, uv + float2( 0,     2*dy)).rgb;
        float3 c = SAMPLE_BLOOM_TEX(src, uv + float2( 2*dx,  2*dy)).rgb;
        float3 d = SAMPLE_BLOOM_TEX(src, uv + float2(-2*dx,  0)).rgb;
        float3 e = SAMPLE_BLOOM_TEX(src, uv + float2( 0,     0)).rgb;
        float3 f = SAMPLE_BLOOM_TEX(src, uv + float2( 2*dx,  0)).rgb;
        float3 g = SAMPLE_BLOOM_TEX(src, uv + float2(-2*dx, -2*dy)).rgb;
        float3 h = SAMPLE_BLOOM_TEX(src, uv + float2( 0,    -2*dy)).rgb;
        float3 i = SAMPLE_BLOOM_TEX(src, uv + float2( 2*dx, -2*dy)).rgb;
        float3 j = SAMPLE_BLOOM_TEX(src, uv + float2(-dx,    dy)).rgb;
        float3 k = SAMPLE_BLOOM_TEX(src, uv + float2( dx,    dy)).rgb;
        float3 l = SAMPLE_BLOOM_TEX(src, uv + float2(-dx,   -dy)).rgb;
        float3 m = SAMPLE_BLOOM_TEX(src, uv + float2( dx,   -dy)).rgb;

        return e * 0.125 + (a + c + g + i) * 0.03125 + (b + d + f + h) * 0.0625 + (j + k + l + m) * 0.125;
    }

    //9-tap tent in 3 reads
    float3 TentFilter9Horizontal(sampler2D src, float2 uv, float dx)
    {
        float3 m = SAMPLE_BLOOM_TEX(src, uv);
        float3 l = SAMPLE_BLOOM_TEX(src, uv + float2(-dx, 0));
        float3 r = SAMPLE_BLOOM_TEX(src, uv + float2( dx, 0));
        if (BLOOM_SHARP) return m * 0.5 + (l + r) * 0.25;
        return (m * 4.0 + (m + l + r + m) * 2.0 + (l + r + l + r)) * 0.0625;
    }
#endif

#if ANAMORPHIC_STREAKS
    float3 StreakFilter(sampler2D src, float2 uv, float radius)
    {
        float dx = BUFFER_PIXEL_SIZE.x * radius;
        return SAMPLE_STREAK_TEX(src, uv, -dx * 2.0) * 0.1  +
               SAMPLE_STREAK_TEX(src, uv, -dx)       * 0.25 +
               SAMPLE_STREAK_TEX(src, uv, 0.0)       * 0.3  +
               SAMPLE_STREAK_TEX(src, uv, dx)        * 0.25 +
               SAMPLE_STREAK_TEX(src, uv, dx * 2.0)  * 0.1;
    }
#endif

/*--------------.
| :: SHADERS :: |
'--------------*/
float4 PS_StoreUnpackedColor(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
{
    return float4(GetLinearColor(uv, false), 1);
}

#if ANAMORPHIC_BLOOM
    //downsample with anisotropic blur (13-tap)
    float4 PS_BloomDownsample0(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float2 radius = float2(BLOOM_STRETCH, 1.0) * BUFFER_PIXEL_SIZE;
        float3 downsample = TentFilter13Anisotropic(sUnpackedColor, uv, radius);
        if (BLOOM_SKIP_SKYBOX) downsample *= (GetDepth(uv) < 1.0);
        float brightness = max(downsample.r, max(downsample.g, downsample.b)); //before the threshold, for ghosts
        downsample = downsample * smoothstep(0.0, max(1.0 - BLOOM_THRESHOLD, 0.07)*BLOOM_THRESHOLD_SCALER, GetLuminance(downsample));
        return float4(downsample, brightness);
    }

    float4 PS_BloomDownsample1(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float2 radius = float2(BLOOM_STRETCH, 1.0) * BUFFER_PIXEL_SIZE * 2.0;
        return float4(TentFilter13Anisotropic(sBloomDown0, uv, radius), 1);
    }

    float4 PS_BloomDownsample2(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float2 radius = float2(BLOOM_STRETCH, 1.0) * BUFFER_PIXEL_SIZE * 4.0;
        return float4(TentFilter13Anisotropic(sBloomDown1, uv, radius), 1);
    }

    float4 PS_BloomDownsample3(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float2 radius = float2(BLOOM_STRETCH, 1.0) * BUFFER_PIXEL_SIZE * 8.0;
        return float4(TentFilter13Anisotropic(sBloomDown2, uv, radius), 1);
    }

    float4 PS_BloomDownsample4(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float2 radius = float2(BLOOM_STRETCH, 1.0) * BUFFER_PIXEL_SIZE * 16.0;
        return float4(TentFilter13Anisotropic(sBloomDown3, uv, radius), 1);
    }

    float4 PS_GhostSource(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        [branch] if (GHOST_INTENSITY <= 0.0) return 0.0;
        float  around = GetLuminance(tex2Dlod(sBloomDown4, float4(uv, 0, 0)).rgb) * 2.5;
        float3 sum = 0.0;
        [unroll] for (int y = 0; y < 4; y++)
            [unroll] for (int x = 0; x < 4; x++)
            {
                float4 c = tex2Dlod(sBloomDown0, float4(uv + (float2(x, y) - 1.5) * 0.25 / float2(480.0, 270.0), 0, 0));
                sum += c.rgb * (saturate(1.0 - around / max(GetLuminance(c.rgb), 1e-6)) * smoothstep(0.5, 0.8, c.a));
            }
        [branch] if (any(sum != 0.0))
        {
            float beside = 0.0;
            [unroll] for (int i = 0; i < 16; i++)
            {
                float s, c; sincos(float(i) * 0.39269908, s, c);
                beside = max(beside, GetLuminance(tex2Dlod(sBloomDown1, float4(uv + float2(c * rcp(BUFFER_ASPECT_RATIO), s) * 0.0324, 0, 0)).rgb));
            }
            sum *= 1.0 - smoothstep(0.3, 0.65, beside / max(GetLuminance(tex2Dlod(sBloomDown1, float4(uv, 0, 0)).rgb), 1e-6));
        }
        float2 edge = smoothstep(0.0, 0.08, 0.5 - abs(uv - 0.5));
        return float4(sum * (edge.x * edge.y / 16.0), 1);
    }

    float4 PS_GhostTiles(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        int2 first = int2(pos.xy) * 8;
        bool lit = false;
        [unroll] for (int y = 0; y < 8; y++)
            [unroll] for (int x = 0; x < 8; x++)
                lit = any(tex2Dfetch(sGhostSource, min(first + int2(x, y), int2(479, 269)), 0).rgb != 0.0) || lit;
        return lit ? 1.0 : 0.0;
    }

    int2 GhostReach(int g, float block, float size, float aspect)
    {
        float rcpScale = rcp(SHAPE[g].x);
        int   rings = (SHAPE[g].y < 0.03) ? 3 : 5;
        float lod   = max(log2(SHAPE[g].y * 270.0 * (1.1 / float(rings)) * abs(rcpScale)), 0.0); //as in PS_Ghosts
        float mid   = ((block * 8.0 + 4.0) / size - 0.5) * rcpScale + 0.5;
        float reach = (4.0 / size + SHAPE[g].y * aspect) * abs(rcpScale) + 2.65 * exp2(floor(lod) + 1.0) / size;
        float tiles = size / 8.0;
        return int2(max(int(floor((mid - reach) * tiles - 0.01)), 0), min(int(floor((mid + reach) * tiles + 0.01)), int(ceil(tiles)) - 1));
    }

    float4 PS_GhostCols(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float bits = 0.0;
        [branch] if (GHOST_INTENSITY > 0.0)
        {
            [unroll] for (int g = 0; g < GHOSTS; g++)
            {
                int2  span = GhostReach(g, floor(pos.x), 480.0, rcp(BUFFER_ASPECT_RATIO));
                float lit  = 0.0;
                [loop] for (int x = span.x; x <= span.y; x++) lit += tex2Dfetch(sGhostTiles, int2(x, int(pos.y)), 0).r;
                bits += (lit > 0.0) ? exp2(float(g)) : 0.0;
            }
        }
        return bits / 255.0;
    }

    float4 PS_GhostMask(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float bits = 0.0;
        [branch] if (GHOST_INTENSITY > 0.0)
        {
            [unroll] for (int g = 0; g < GHOSTS; g++)
            {
                int2  span = GhostReach(g, floor(pos.y), 270.0, 1.0);
                float lit  = 0.0;
                [loop] for (int y = span.x; y <= span.y; y++)
                {
                    float cols = floor(tex2Dfetch(sGhostCols, int2(int(pos.x), y), 0).r * 255.0 + 0.5);
                    lit += (frac(floor(cols * exp2(-float(g))) * 0.5) >= 0.5) ? 1.0 : 0.0;
                }
                bits += (lit > 0.0) ? exp2(float(g)) : 0.0;
            }
        }
        return bits / 255.0;
    }

    float4 PS_Ghosts(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        [branch] if (GHOST_INTENSITY <= 0.0) return 0.0;
        float mask = floor(tex2Dfetch(sGhostMask, int2(pos.xy * 0.125), 0).r * 255.0 + 0.5);
        static const float3 TINT[7]  = { float3(1.0, 0.45, 0.55), float3(0.9, 0.35, 0.9), float3(0.5, 0.5, 1.0), float3(0.35, 0.3, 1.0),
                                         float3(0.9, 0.3, 0.75), float3(1.0, 0.6, 0.45), float3(0.4, 0.75, 1.0) };
        float3 ghosts = 0.0;
        [unroll] for (int g = 0; g < GHOSTS; g++)
        {
            [branch] if (frac(floor(mask * exp2(-float(g))) * 0.5) >= 0.5)
            {
                float  rcpScale = rcp(SHAPE[g].x);
                int    rings = (SHAPE[g].y < 0.03) ? 3 : 5;
                float  lod = max(log2(SHAPE[g].y * 270.0 * (1.1 / float(rings)) * abs(rcpScale)), 0.0); //a bit over the gap b/w taps
                float3 disc = 0.0;
                float  taps = 0.0;
                [branch] if (LENS_SHAPE == 1)
                {
                    //taps on a triangular grid cut to a hexagon (91, or 37)
                    int   size = rings;
                    float gap  = SHAPE[g].y / (float(size) + 0.5);
                    lod = max(lod - 0.3, 0.0);
                    [loop] for (int q = -size; q <= size; q++)
                        [loop] for (int p = max(-size, -q - size); p <= min(size, size - q); p++)
                        {
                            float2 at     = (float(q) * float2(0.97803, -0.20846) + float(p) * float2(0.66955, 0.74277)) * gap;
                            float  radius = float(max(max(abs(p), abs(q)), abs(p + q))) / (float(size) + 0.5);
                            disc += tex2Dlod(sGhostSource, float4((uv - 0.5 + at * float2(rcp(BUFFER_ASPECT_RATIO), 1.0)) * rcpScale + 0.5, 0, lod)).rgb * (0.6 + 0.8 * radius * radius); //brighter rim
                            taps += 1.0;
                        }
                }
                else
                {
                    //taps on even rings, so the edge is round
                    [loop] for (int r = 0; r < rings; r++)
                    {
                        int    count  = int(6.2831853 * (float(r) + 0.5) + 0.5);
                        float  radius = (float(r) + 0.5) / float(rings);
                        float  turn   = 6.2831853 / float(count);
                        float  s, c; sincos(turn, s, c);
                        float2 dir; sincos(turn * 0.5 * float(r % 2), dir.y, dir.x);
                        [loop] for (int i = 0; i < count; i++)
                        {
                            float2 offset = float2(dir.x * rcp(BUFFER_ASPECT_RATIO), dir.y) * (radius * SHAPE[g].y);
                            disc += tex2Dlod(sGhostSource, float4((uv - 0.5 + offset) * rcpScale + 0.5, 0, lod)).rgb * (0.6 + 0.8 * radius * radius); //brighter rim
                            dir = float2(dir.x * c - dir.y * s, dir.x * s + dir.y * c);
                        }
                        taps += float(count);
                    }
                }
                disc *= SHAPE[g].z * 6.0 / taps; //6.0 = GHOST_SCALER
                disc /= 1.0 + max(disc.r, max(disc.g, disc.b)); //big lights don't blow out
                ghosts += disc * TINT[g];
            }
        }
        return float4(ghosts, 1);
    }

    //upsample with anisotropic blur (9-tap)
    float4 PS_BloomUpsample0(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float2 radius = float2(BLOOM_STRETCH, 0.0) * BUFFER_PIXEL_SIZE * 32.0 * float2(1.0, rcp(BUFFER_ASPECT_RATIO));
        float3 upsample = TentFilter9Horizontal(sBloomDown4, uv, radius.x);
        float3 previous = tex2D(sBloomDown3, uv).rgb;
        return float4(SaturateFlare(upsample, BLOOM_SATURATION) + previous, 1);
    }

    float4 PS_BloomUpsample1(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float2 radius = float2(BLOOM_STRETCH, 0.0) * BUFFER_PIXEL_SIZE * 16.0 * float2(1.0, rcp(BUFFER_ASPECT_RATIO));
        float3 upsample = TentFilter9Horizontal(sBloomUp3, uv, radius.x);
        float3 previous = tex2D(sBloomDown2, uv).rgb;
        return float4(SaturateFlare(upsample, BLOOM_SATURATION) + previous, 1);
    }

    float4 PS_BloomUpsample2(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float2 radius = float2(BLOOM_STRETCH, 0.0) * BUFFER_PIXEL_SIZE * 8.0 * float2(1.0, rcp(BUFFER_ASPECT_RATIO));
        float3 upsample = TentFilter9Horizontal(sBloomUp2, uv, radius.x);
        float3 previous = tex2D(sBloomDown1, uv).rgb;
        return float4(SaturateFlare(upsample, BLOOM_SATURATION) + previous, 1);
    }

    float4 PS_BloomUpsample3(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float2 radius = float2(BLOOM_STRETCH, 0.0) * BUFFER_PIXEL_SIZE * 4.0 * float2(1.0, rcp(BUFFER_ASPECT_RATIO));
        float3 upsample = TentFilter9Horizontal(sBloomUp1, uv, radius.x);
        float3 previous = tex2D(sBloomDown0, uv).rgb;
        return float4(upsample + previous, 1);
    }

    float4 PS_BloomUpsample4(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float2 radius = float2(BLOOM_STRETCH, 0.0) * BUFFER_PIXEL_SIZE * 2.0 * float2(1.0, rcp(BUFFER_ASPECT_RATIO));
        float3 upsample = TentFilter9Horizontal(sBloomUp0, uv, radius.x);
        float3 previous = tex2D(sBloomDown0, uv).rgb;
        return float4(upsample + previous, 1);
    }
#endif

#if ANAMORPHIC_STREAKS
    //thresholding pass
    float4 PS_Prefilter(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
    {
        float3 color = tex2D(sUnpackedColor, uv).rgb;
        if (STREAK_SKIP_SKYBOX) color *= (GetDepth(uv) < 1.0);
        float br = max(color.r, max(color.g, color.b));
        float nm = max(0.0, br - (1.0 - STREAK_THRESHOLD));
        return float4(color * (nm / max(br, 0.0001)), 1.0);
    }

    float4 PS_StreakDownsample0(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target { return float4(StreakFilter(sStreakDown0, uv, 1.0 * STREAK_STRETCH), 1); }
    float4 PS_StreakDownsample1(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target { return float4(StreakFilter(sStreakDown1, uv, 2.0 * STREAK_STRETCH), 1); }
    float4 PS_StreakDownsample2(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target { return float4(StreakFilter(sStreakDown2, uv, 4.0 * STREAK_STRETCH), 1); }
    float4 PS_StreakDownsample3(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target { return float4(StreakFilter(sStreakDown3, uv, 8.0 * STREAK_STRETCH), 1); }

    //3, 0 and 1 saturate light they carry up (long tails); 2 doesn't (core)
    float4 PS_StreakUpsample0(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target { return float4(SaturateFlare(StreakFilter(sStreakUp3,   uv, 8.0  * STREAK_STRETCH), STREAK_SATURATION) + tex2D(sStreakDown2, uv).rgb, 1); }
    float4 PS_StreakUpsample1(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target { return float4(SaturateFlare(StreakFilter(sStreakUp2,   uv, 4.0  * STREAK_STRETCH), STREAK_SATURATION) + tex2D(sStreakDown1, uv).rgb, 1); }
    float4 PS_StreakUpsample2(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target { return float4(StreakFilter(sStreakUp1,   uv, 2.0  * STREAK_STRETCH) + tex2D(sStreakDown0, uv).rgb, 1); }
    float4 PS_StreakUpsample3(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target { return float4(SaturateFlare(StreakFilter(sStreakDown4, uv, 16.0 * STREAK_STRETCH), STREAK_SATURATION) + tex2D(sStreakDown3, uv).rgb, 1); }
#endif

float4 PS_ToDisplay(float4 pos : SV_Position, float2 uv : TEXCOORD) : SV_Target
{
    float3 unpackedColor = tex2D(sUnpackedColor, uv).rgb;
    float3 light = 0;

    #if ANAMORPHIC_BLOOM
        light = tex2D(sBloomUp4, uv).rgb * BLOOM_INTENSITY;
    #endif

    #if ANAMORPHIC_STREAKS
        light = max(light, tex2D(sStreakUp0, uv).rgb * STREAK_TINT * STREAK_INTENSITY);
    #endif

    #if ANAMORPHIC_BLOOM
        //lit by a wide lvl, not the final bloom
        float  aspect = BUFFER_ASPECT_RATIO * (9.0 / 16.0);
        float2 dirtUV = (uv - 0.5) * min(float2(aspect, rcp(aspect)), 1.0) + 0.5; //crop, dont stretch
        float2 fringe = (dirtUV - 0.5) * (DIRT_FRINGE * 0.02); //red a little larger, blue smaller
        float2 shape  = (LENS_SHAPE == 1) ? float2(0.0, 1.0) : float2(1.0, 0.0);
        float3 dirt   = float3(dot(tex2D(sLensDirt, dirtUV - fringe).rg, shape), dot(tex2D(sLensDirt, dirtUV).rg, shape), dot(tex2D(sLensDirt, dirtUV + fringe).rg, shape));
        light += tex2D(sBloomUp2, uv).rgb * (dirt * DUST_INTENSITY * BLOOM_INTENSITY);
        fringe = (uv - 0.5) * (DIRT_FRINGE * 0.02);
        float3 ghosts = float3(tex2D(sGhosts, uv - fringe).r, tex2D(sGhosts, uv).g, tex2D(sGhosts, uv + fringe).b);
        light += ghosts * (GHOST_INTENSITY * BLOOM_INTENSITY);
    #endif

    float3 toDisplay;
    #if (BUFFER_COLOR_SPACE == 1)
        //sRGB colorspace
        toDisplay = 1.0 - (1.0 - unpackedColor) * (1.0 - light);
    #else
        toDisplay = unpackedColor + light;
    #endif

    toDisplay = ToOutputColorspace(toDisplay, false);
    return float4(toDisplay, 1);
}

/*----------------.
| :: TECHNIQUE :: |
'----------------*/
technique Lumenite_AnamorphicBloom <
    ui_label = "LUMENITE: AnamorphicBloom";
    ui_tooltip = "Artistic bloom & Lens Flare approximating the Anamorphic lens aesthetic.";
>
{
    pass { VertexShader = PostProcessVS; PixelShader = PS_StoreUnpackedColor; RenderTarget = tUnpackedColor; }

    //bloom pyramid
    #if ANAMORPHIC_BLOOM
        pass { VertexShader = PostProcessVS; PixelShader = PS_BloomDownsample0; RenderTarget = tBloomDown0; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_BloomDownsample1; RenderTarget = tBloomDown1; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_BloomDownsample2; RenderTarget = tBloomDown2; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_BloomDownsample3; RenderTarget = tBloomDown3; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_BloomDownsample4; RenderTarget = tBloomDown4; }

        pass { VertexShader = PostProcessVS; PixelShader = PS_BloomUpsample0; RenderTarget = tBloomUp3; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_BloomUpsample1; RenderTarget = tBloomUp2; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_BloomUpsample2; RenderTarget = tBloomUp1; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_BloomUpsample3; RenderTarget = tBloomUp0; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_BloomUpsample4; RenderTarget = tBloomUp4; }

        pass { VertexShader = PostProcessVS; PixelShader = PS_GhostSource; RenderTarget = tGhostSource; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_GhostTiles;  RenderTarget = tGhostTiles; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_GhostCols;   RenderTarget = tGhostCols; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_GhostMask;   RenderTarget = tGhostMask; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_Ghosts;      RenderTarget = tGhosts; }
    #endif

    //streak pyramid
    #if ANAMORPHIC_STREAKS
        pass { VertexShader = PostProcessVS; PixelShader = PS_Prefilter;         RenderTarget = tStreakDown0; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_StreakDownsample0; RenderTarget = tStreakDown1; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_StreakDownsample1; RenderTarget = tStreakDown2; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_StreakDownsample2; RenderTarget = tStreakDown3; }
        pass { VertexShader = PostProcessVS; PixelShader = PS_StreakDownsample3; RenderTarget = tStreakDown4; }

        pass { VertexShader = PostProcessVS; PixelShader = PS_StreakUpsample3;   RenderTarget = tStreakUp3;   }
        pass { VertexShader = PostProcessVS; PixelShader = PS_StreakUpsample0;   RenderTarget = tStreakUp2;   }
        pass { VertexShader = PostProcessVS; PixelShader = PS_StreakUpsample1;   RenderTarget = tStreakUp1;   }
        pass { VertexShader = PostProcessVS; PixelShader = PS_StreakUpsample2;   RenderTarget = tStreakUp0;   }
    #endif

    pass { VertexShader = PostProcessVS; PixelShader = PS_ToDisplay; }
}

}
