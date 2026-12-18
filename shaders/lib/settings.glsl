// ===== ALICE, WAKE UP. - settings =====
// PRESET 0 = Manual (use the M_ sliders)
// PRESET 1 = ALICE, WAKE UP. 1.0 (default)
// PRESET 2 = Classic 0.5.1 values
#define PRESET 1 //[0 1 2]

// ---- Manual values ----
#define M_DREAM_INTENSITY 1.0 //[0.0 0.25 0.5 0.75 1.0 1.25 1.5]
#define M_PALETTE_STRENGTH 0.85 //[0.0 0.25 0.5 0.75 0.85 1.0]
#define M_PALETTE_SATURATION 1.25 //[0.8 1.0 1.1 1.25 1.4 1.6]
#define M_DREAM_FOG 0.35 //[0.0 0.15 0.25 0.35 0.5 0.7]
#define M_CLARITY 0.3 //[0.0 0.15 0.3 0.45 0.6]
#define M_SKY_TINT 0.5 //[0.0 0.25 0.5 0.75 1.0]
#define M_SKY_SPEED 0.05 //[0.0 0.02 0.05 0.1 0.2]
#define M_SKY_CLOUDS 0.6 //[0.0 0.3 0.6 0.9]
#define M_SKY_AURORA 0.8 //[0.0 0.4 0.8 1.2 1.6]
#define M_HORIZON_GLOW 0.6 //[0.0 0.3 0.6 1.0]
#define M_GALAXY_AMOUNT 1.0 //[0.0 0.5 1.0 1.5]
#define M_STAR_DENSITY 0.996 //[0.99 0.993 0.996 0.998]
#define M_TUNNEL_STRENGTH 0.25 //[0.0 0.1 0.2 0.25 0.35 0.5]
#define M_TUNNEL_DARKEN 0.25 //[0.0 0.15 0.25 0.4 0.6]
#define M_VIGNETTE_STRENGTH 0.25 //[0.0 0.15 0.25 0.4]
#define M_PARTICLE_STYLE 1 //[0 1]
#define M_PARTICLE_AMOUNT 0.8 //[0.0 0.4 0.8 1.2 1.6]
#define M_PARTICLE_SIZE 0.04 //[0.02 0.03 0.04 0.06]
#define M_PARTICLE_RATE 0.4 //[0.2 0.4 0.8 1.2]
#define M_PARTICLE_DENSITY 0.35 //[0.1 0.2 0.35 0.5 0.7]
#define M_PARTICLE_SPEED 1.0 //[0.0 0.5 1.0 2.0]
#define M_EDGE_PARTICLE_AMOUNT 0.8 //[0.0 0.4 0.8 1.2 1.6]
#define M_BLOOM_STRENGTH 0.45 //[0.0 0.25 0.45 0.7 1.0]
#define M_BLOOM_THRESHOLD 0.7 //[0.5 0.6 0.7 0.8 0.9]
#define M_BLOOM_MAX 0.35 //[0.1 0.2 0.35 0.5]
#define M_STREAK_AMOUNT 0.4 //[0.0 0.2 0.4 0.7 1.0]
#define M_STREAK_THRESHOLD 0.75 //[0.5 0.6 0.75 0.9]
#define M_GLOSS_AMOUNT 0.6 //[0.0 0.3 0.6 1.0]
#define M_SNOW_DAMP 0.7 //[0.0 0.3 0.5 0.7 0.9]
#define M_WATER_SHINE 0.8 //[0.0 0.4 0.8 1.2 1.6]
#define M_WATER_WAVE 0.6 //[0.0 0.3 0.6 1.0]
#define M_WATER_REFLECT 0.5 //[0.0 0.25 0.5 0.75 1.0]
#define M_IDLE_START 300.0 //[40.0 60.0 120.0 300.0]

// ---- Effective values ----
#if PRESET == 1
#define DREAM_INTENSITY 1.0
#elif PRESET == 2
#define DREAM_INTENSITY 1.0
#else
#define DREAM_INTENSITY M_DREAM_INTENSITY
#endif
#if PRESET == 1
#define PALETTE_STRENGTH 0.85
#elif PRESET == 2
#define PALETTE_STRENGTH 0.85
#else
#define PALETTE_STRENGTH M_PALETTE_STRENGTH
#endif
#if PRESET == 1
#define PALETTE_SATURATION 1.25
#elif PRESET == 2
#define PALETTE_SATURATION 1.25
#else
#define PALETTE_SATURATION M_PALETTE_SATURATION
#endif
#if PRESET == 1
#define DREAM_FOG 0.35
#elif PRESET == 2
#define DREAM_FOG 0.35
#else
#define DREAM_FOG M_DREAM_FOG
#endif
#if PRESET == 1
#define CLARITY 0.3
#elif PRESET == 2
#define CLARITY 0.3
#else
#define CLARITY M_CLARITY
#endif
#if PRESET == 1
#define SKY_TINT 0.5
#elif PRESET == 2
#define SKY_TINT 0.5
#else
#define SKY_TINT M_SKY_TINT
#endif
#if PRESET == 1
#define SKY_SPEED 0.05
#elif PRESET == 2
#define SKY_SPEED 0.05
#else
#define SKY_SPEED M_SKY_SPEED
#endif
#if PRESET == 1
#define SKY_CLOUDS 0.6
#elif PRESET == 2
#define SKY_CLOUDS 0.6
#else
#define SKY_CLOUDS M_SKY_CLOUDS
#endif
#if PRESET == 1
#define SKY_AURORA 0.8
#elif PRESET == 2
#define SKY_AURORA 0.8
#else
#define SKY_AURORA M_SKY_AURORA
#endif
#if PRESET == 1
#define HORIZON_GLOW 0.6
#elif PRESET == 2
#define HORIZON_GLOW 0.6
#else
#define HORIZON_GLOW M_HORIZON_GLOW
#endif
#if PRESET == 1
#define GALAXY_AMOUNT 1.0
#elif PRESET == 2
#define GALAXY_AMOUNT 1.0
#else
#define GALAXY_AMOUNT M_GALAXY_AMOUNT
#endif
#if PRESET == 1
#define STAR_DENSITY 0.996
#elif PRESET == 2
#define STAR_DENSITY 0.996
#else
#define STAR_DENSITY M_STAR_DENSITY
#endif
#if PRESET == 1
#define TUNNEL_STRENGTH 0.25
#elif PRESET == 2
#define TUNNEL_STRENGTH 0.25
#else
#define TUNNEL_STRENGTH M_TUNNEL_STRENGTH
#endif
#if PRESET == 1
#define TUNNEL_DARKEN 0.25
#elif PRESET == 2
#define TUNNEL_DARKEN 0.25
#else
#define TUNNEL_DARKEN M_TUNNEL_DARKEN
#endif
#if PRESET == 1
#define VIGNETTE_STRENGTH 0.25
#elif PRESET == 2
#define VIGNETTE_STRENGTH 0.25
#else
#define VIGNETTE_STRENGTH M_VIGNETTE_STRENGTH
#endif
#if PRESET == 1
#define PARTICLE_STYLE 1
#elif PRESET == 2
#define PARTICLE_STYLE 0
#else
#define PARTICLE_STYLE M_PARTICLE_STYLE
#endif
#if PRESET == 1
#define PARTICLE_AMOUNT 0.8
#elif PRESET == 2
#define PARTICLE_AMOUNT 0.8
#else
#define PARTICLE_AMOUNT M_PARTICLE_AMOUNT
#endif
#if PRESET == 1
#define PARTICLE_SIZE 0.04
#elif PRESET == 2
#define PARTICLE_SIZE 0.04
#else
#define PARTICLE_SIZE M_PARTICLE_SIZE
#endif
#if PRESET == 1
#define PARTICLE_RATE 0.4
#elif PRESET == 2
#define PARTICLE_RATE 0.4
#else
#define PARTICLE_RATE M_PARTICLE_RATE
#endif
#if PRESET == 1
#define PARTICLE_DENSITY 0.35
#elif PRESET == 2
#define PARTICLE_DENSITY 0.35
#else
#define PARTICLE_DENSITY M_PARTICLE_DENSITY
#endif
#if PRESET == 1
#define PARTICLE_SPEED 1.0
#elif PRESET == 2
#define PARTICLE_SPEED 1.0
#else
#define PARTICLE_SPEED M_PARTICLE_SPEED
#endif
#if PRESET == 1
#define EDGE_PARTICLE_AMOUNT 0.8
#elif PRESET == 2
#define EDGE_PARTICLE_AMOUNT 0.8
#else
#define EDGE_PARTICLE_AMOUNT M_EDGE_PARTICLE_AMOUNT
#endif
#if PRESET == 1
#define BLOOM_STRENGTH 0.45
#elif PRESET == 2
#define BLOOM_STRENGTH 0.45
#else
#define BLOOM_STRENGTH M_BLOOM_STRENGTH
#endif
#if PRESET == 1
#define BLOOM_THRESHOLD 0.7
#elif PRESET == 2
#define BLOOM_THRESHOLD 0.7
#else
#define BLOOM_THRESHOLD M_BLOOM_THRESHOLD
#endif
#if PRESET == 1
#define BLOOM_MAX 0.35
#elif PRESET == 2
#define BLOOM_MAX 0.35
#else
#define BLOOM_MAX M_BLOOM_MAX
#endif
#if PRESET == 1
#define STREAK_AMOUNT 0.4
#elif PRESET == 2
#define STREAK_AMOUNT 0.4
#else
#define STREAK_AMOUNT M_STREAK_AMOUNT
#endif
#if PRESET == 1
#define STREAK_THRESHOLD 0.75
#elif PRESET == 2
#define STREAK_THRESHOLD 0.75
#else
#define STREAK_THRESHOLD M_STREAK_THRESHOLD
#endif
#if PRESET == 1
#define GLOSS_AMOUNT 0.6
#elif PRESET == 2
#define GLOSS_AMOUNT 0.6
#else
#define GLOSS_AMOUNT M_GLOSS_AMOUNT
#endif
#if PRESET == 1
#define SNOW_DAMP 0.7
#elif PRESET == 2
#define SNOW_DAMP 0.0
#else
#define SNOW_DAMP M_SNOW_DAMP
#endif
#if PRESET == 1
#define WATER_SHINE 0.8
#elif PRESET == 2
#define WATER_SHINE 0.8
#else
#define WATER_SHINE M_WATER_SHINE
#endif
#if PRESET == 1
#define WATER_WAVE 0.6
#elif PRESET == 2
#define WATER_WAVE 0.6
#else
#define WATER_WAVE M_WATER_WAVE
#endif
#if PRESET == 1
#define WATER_REFLECT 0.5
#elif PRESET == 2
#define WATER_REFLECT 0.5
#else
#define WATER_REFLECT M_WATER_REFLECT
#endif
#if PRESET == 1
#define IDLE_START 300.0
#elif PRESET == 2
#define IDLE_START 40.0
#else
#define IDLE_START M_IDLE_START
#endif

// ---- زاویه دید ----
// 1 = واید (با کشیدگی لبه‌ها)، 2 = پیش‌فرض
#define FOCAL_LENGTH 2 //[1 2]
#if FOCAL_LENGTH == 1
  #define FOCAL_SCALE 0.82
  #define FOCAL_STRETCH 0.1
#else
  #define FOCAL_SCALE 1.0
  #define FOCAL_STRETCH 0.0
#endif

// ---- ویژگی آزمایشی: چمن درخشان ----
#define EXPERIMENTAL_GRASS 1 //[0 1]
#define GRASS_GLOW 0.6 //[0.0 0.3 0.6 1.0 1.5]

// ---- Idle effect (always manual) ----
#define IDLE_EFFECT
#ifdef IDLE_EFFECT
  #define IDLE_ON 1.0
#else
  #define IDLE_ON 0.0
#endif
#define IDLE_STRENGTH 3.0 //[1.0 2.0 3.0 4.0]
#define IDLE_MOVE_EPS 0.0005

const vec3 SHADOW_TINT = vec3(0.55, 0.35, 0.95);
const vec3 HIGH_TINT   = vec3(1.0, 0.82, 0.5);
const vec3 FOG_COLOR   = vec3(0.85, 0.55, 0.9);
