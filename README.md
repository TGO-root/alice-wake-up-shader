# ALICE, WAKE UP.

### *you were never supposed to wake up.*

---

## ─ A dream with no ending ─

You were never supposed to wake up.

You stepped into a world made of blocks, where the ground is cut from cubes and the sky is a wide frame of colours that do not have names yet. You thought it would be a short look. A small trip, one hour, one night. But every time you blink, the image stretches a little more. The corners of your sight pull inward like an old lens. Stars drift off the sky and settle on your shoulders like gold dust. The water is blue, but it is the blue you saw once in a dream you could not describe.

Stand still for long enough and the world starts to breathe. The clouds grow softer, the galaxy above you turns slowly, and the aurora pushes up from the horizon as if something under the skin of the sky were alive.

And then someone whispers:

> *"Don't wake up."*

This shader is a dream world. Not an escape from Minecraft, but a way to see it from an angle you have never seen before. Every block, every torch, every drop of water can belong to a dream you may never want to leave.

---

## ALICE, WAKE UP.

**A hallucinatory shader pack for Minecraft Java Edition**, created by **TGO.gfx**.

ALICE, WAKE UP. turns the blocky world of Minecraft into a dreamlike, surreal space without breaking gameplay. Breaking, building, fighting and moving work exactly as they always did. Every effect is purely visual. Where does the line between reality and imagination sit? This shader pushes it as far as it can, but never erases it completely.

**Key features**
- Day and night sky with soft clouds, a horizon glow, a night aurora and a colourful galaxy
- A lens-like tunnel effect at the corners of the screen
- Random light particles that appear and fade, plus particles that drift away from the screen edges
- Soft bloom, horizontal light streaks and a surface gloss on blocks
- Water with waves, reflections and a blue that stays blue
- Snow-aware glow reduction, so white snow does not hurt your eyes
- An idle effect: keep the camera still for a while and the image slowly sinks into a dream
- Adjustable wide-angle view with side stretching
- An experimental glowing grass option
- Two built-in presets and a full manual mode

---

## Gallery


### Day
![Day](docs/screenshots/day.png)

### Night with galaxy and aurora
![Night](docs/screenshots/night.png)

### Tunnel corners
![Tunnel](docs/screenshots/tunnel.png)

### Snow and glow reduction
![Snow](docs/screenshots/snow.png)

### Water and surface shine
![Water](docs/screenshots/water.png)

### Light particles
![Particles](docs/gifs/particles.gif)

### Idle effect
![Idle](docs/gifs/idle.gif)

### Sky rotation
![Sky](docs/gifs/sky.gif)

---

## Preset comparison

ALICE, WAKE UP. ships with two looks. **Preset 1** is the default 1.0 experience. **Preset 2** recreates the 0.5.1 look. Only three values differ between them. Everything else is identical.

| Setting | Preset 1 (1.0) | Preset 2 (0.5.1) |
|---|---|---|
| Particle style (`M_PARTICLE_STYLE`) | 1: random, fading particles | 0: classic static layers |
| Snow glow reduction (`M_SNOW_DAMP`) | 0.7 | 0.0 (off) |
| Idle effect start (`M_IDLE_START`) | 300 seconds | 40 seconds |

### Particles: random (1.0) vs layered (0.5.1)
| Preset 1 (1.0) | Preset 2 (0.5.1) |
|---|---|
| ![Particles, Preset 1](docs/screenshots/preset1-particles.png) | ![Particles, Preset 2](docs/screenshots/preset2-particles.png) |

### Snow: reduced glow (1.0) vs full glow (0.5.1)
| Preset 1 (1.0) | Preset 2 (0.5.1) |
|---|---|
| ![Snow, Preset 1](docs/screenshots/preset1-snow.png) | ![Snow, Preset 2](docs/screenshots/preset2-snow.png) |

> Use the same location, time of day and camera angle for each pair so the difference is easy to see.

---

## Requirements

| Software | Version | Notes |
|---|---|---|
| Minecraft Java Edition | 26.4 (tested) | Bedrock is not supported |
| Fabric Loader | Matching your Minecraft version | from fabricmc.net |
| Iris Shaders | 1.12.5 (tested) | from Modrinth |
| Sodium | 0.9.3 or newer | optional, improves FPS |

**Recommended hardware:** a GPU with at least 4 GB of VRAM at 1080p. On a GTX 1650 with the default settings the shader runs smoothly.

---

## Installation

1. Install **Fabric Loader** and create a Fabric profile for your Minecraft version.
2. Download **Iris** and **Sodium** from Modrinth and place the `.jar` files in `.minecraft/mods`. Install any extra dependencies they ask for.
3. Place **`alice_wake_up_v1.0.2.zip`** in `.minecraft/shaderpacks` **without extracting it**.
4. Launch Minecraft with the Fabric profile.
5. Join a world, then go to **Options → Video Settings → Shader Packs** and select **ALICE, WAKE UP.**

**Finding your game folder:** in TLauncher and other launchers, use the "Open Game Folder" option to find `.minecraft`.

---

## Usage guide

### 1. Choosing a preset (PRESET)

The first option in **Shader Settings** is **PRESET**:

| Value | Name | Description |
|---|---|---|
| **0** | Manual | Every value is read from the `M_*` sliders. You control everything. |
| **1** | ALICE, WAKE UP. 1.0 | **Default.** The full 1.0 experience with random particles and snow glow reduction. |
| **2** | Classic 0.5.1 | The 0.5.1 look: layered static particles, no snow glow reduction, 40-second idle start. |

When PRESET is 1 or 2, the `M_*` sliders are ignored. Set PRESET to 0 to use them.

### 2. Manual settings (PRESET = 0)

#### COLOR group
| Option | Default | What it does |
|---|---|---|
| `M_DREAM_INTENSITY` | 1.0 | Overall strength of all effects. 0 turns them off. |
| `M_PALETTE_STRENGTH` | 0.85 | Strength of the Alice colour grade (violet shadows, golden highlights) |
| `M_PALETTE_SATURATION` | 1.25 | Colour saturation. Higher means bolder colours. |
| `M_DREAM_FOG` | 0.35 | Amount of soft pink haze on distant objects |
| `M_CLARITY` | 0.3 | Sharpness. 0 is soft and dreamy, higher is clearer. |
| `M_SKY_TINT` | 0.5 | How much the game's biome colours tint the sky and the haze |

#### SKY group
| Option | Default | What it does |
|---|---|---|
| `M_SKY_SPEED` | 0.05 | Sky rotation speed. 0 is still. |
| `M_SKY_CLOUDS` | 0.6 | Amount of soft clouds |
| `M_SKY_AURORA` | 0.8 | Strength of the night aurora |
| `M_HORIZON_GLOW` | 0.6 | Pink and turquoise glow at the horizon |
| `M_GALAXY_AMOUNT` | 1.0 | Galaxy strength |
| `M_STAR_DENSITY` | 0.996 | Star density. Lower values mean more stars. |

#### TUNNEL group
| Option | Default | What it does |
|---|---|---|
| `M_TUNNEL_STRENGTH` | 0.25 | How much the corners are pulled in. 0 means no lens distortion. |
| `M_TUNNEL_DARKEN` | 0.25 | How dark the corners get |
| `M_VIGNETTE_STRENGTH` | 0.25 | General edge darkening |

#### LIGHT group
| Option | Default | What it does |
|---|---|---|
| `M_PARTICLE_STYLE` | 1 | 0 = classic layered particles. 1 = new random particles that fade in and out. |
| `M_PARTICLE_AMOUNT` | 0.8 | Overall particle brightness |
| `M_PARTICLE_SIZE` | 0.04 | Particle size (new style only) |
| `M_PARTICLE_RATE` | 0.4 | How quickly particles appear and fade (new style only) |
| `M_PARTICLE_DENSITY` | 0.35 | How many particles there are |
| `M_PARTICLE_SPEED` | 1.0 | Particle movement speed. 0 is still. |
| `M_EDGE_PARTICLE_AMOUNT` | 0.8 | Strength of particles that drift off the screen edges |
| `M_BLOOM_STRENGTH` | 0.45 | Soft glow around bright lights |
| `M_BLOOM_THRESHOLD` | 0.7 | How bright something must be to glow. Higher means only very bright lights glow. |
| `M_BLOOM_MAX` | 0.35 | Glow ceiling, to prevent eye-blinding brightness |
| `M_STREAK_AMOUNT` | 0.4 | Strength of horizontal light streaks |
| `M_STREAK_THRESHOLD` | 0.75 | How bright something must be to form a streak |
| `M_GLOSS_AMOUNT` | 0.6 | Surface shine on blocks |

#### SNOW group
| Option | Default | What it does |
|---|---|---|
| `M_SNOW_DAMP` | 0.7 | How much glow is reduced on snow and other near-white surfaces. 0 means no reduction. |

#### WATER group
| Option | Default | What it does |
|---|---|---|
| `M_WATER_SHINE` | 0.8 | Surface glint on water |
| `M_WATER_WAVE` | 0.6 | Wave strength |
| `M_WATER_REFLECT` | 0.5 | How much the sky is reflected in the water |

### 3. Camera: FOCAL_LENGTH

This works like changing the lens on a camera. It is always active, regardless of the preset.

| Value | Mode | Description |
|---|---|---|
| **1** | Wide | A wider field of view, with horizontal stretching toward both sides of the image |
| **2** | Default | The standard view, with no stretching |

**What you see in wide mode:**
- A broader part of the world enters the frame and objects look smaller.
- The closer you get to the left and right edges, the more stretched things look. The stretch is almost zero in the centre and strongest at the sides.

**Note:** In wide mode, small parts of the world can appear a little later at the screen edges, because the game still hides chunks that are outside the original view.

**Your hand** does not change with the camera setting. It always stays in the same place.

### Camera comparison

The default view (2) is the main look of the shader. Wide view (1) is for a broader field of view.

| Default (2) | Wide (1) |
|---|---|
| ![Default view](docs/screenshots/camera_default.png) | ![Wide view](docs/screenshots/camera_wide.png) |

In wide mode, more of the world enters the frame and the sides of the image stretch outward, so objects near the edges look longer while the centre stays almost unchanged.

### 4. Experimental: glowing grass

This feature is experimental and can be turned on or off.

- **`EXPERIMENTAL_GRASS` = 1:** grass blocks, short grass, tall grass, fern and large fern get a soft green glow that pulses slowly.
- **`EXPERIMENTAL_GRASS` = 0:** grass is rendered as normal.
- **`GRASS_GLOW`:** controls the strength of the glow. 0 is no glow; higher values glow more.

**Note:** This feature depends on Iris block IDs. If your version of Iris reads the IDs differently, the glow may not appear on some plants. In that case, turn the option off and report the issue.

### 5. Idle effect

If the camera stays still for long enough, the image slowly distorts and its colours shift, as if you were drifting into a dream.

- `IDLE_START` (default 300 seconds) is how long you must stay still before the effect starts. The minimum choice is 40 seconds.
- `IDLE_STRENGTH` controls how strong the effect becomes.
- `IDLE_EFFECT` turns the whole effect on or off.
- Moving the camera fades the effect out within about half a second.

**Quick test:** set `IDLE_START` to 40 and stand still for 40 seconds.

**Note:** Only a change in camera **position** ends the effect. Turning your head does not, so the effect keeps going while you look around in place.

### 6. Mood recipes

These are starting points for manual mode (PRESET = 0):

- **Calm dream:** `M_DREAM_INTENSITY` 0.7, `M_PARTICLE_AMOUNT` 0.5, `M_GALAXY_AMOUNT` 0.6
- **Luminous delirium:** `M_BLOOM_STRENGTH` 0.9, `M_STREAK_AMOUNT` 0.9, `M_GLOSS_AMOUNT` 1.0
- **Rabbit hole:** `M_TUNNEL_STRENGTH` 0.5, `M_TUNNEL_DARKEN` 0.6, `M_PARTICLE_AMOUNT` 1.4
- **Endless night:** `M_GALAXY_AMOUNT` 1.5, `M_SKY_AURORA` 1.6, `M_STAR_DENSITY` 0.99
- **Blue mirror:** `M_WATER_SHINE` 1.6, `M_WATER_WAVE` 1.0, `M_WATER_REFLECT` 0.9

### 7. Performance tuning

If your FPS is low:
1. Lower `M_BLOOM_STRENGTH` to 0.25.
2. Lower `M_STREAK_AMOUNT` to 0.2.
3. Lower `M_PARTICLE_DENSITY` to 0.2.
4. Lower `M_SKY_CLOUDS` to 0.3.
5. If it is still slow, set `M_DREAM_INTENSITY` to 0.5.

### 8. Sensitivity and photosensitivity

The shader changes light slowly and has no fast flashing. However, if you are sensitive to light:
- Turn off `IDLE_EFFECT`.
- Set `M_BLOOM_STRENGTH` and `M_STREAK_AMOUNT` to 0.
- Lower `M_GLOSS_AMOUNT`.
- Set `M_DREAM_INTENSITY` to 0.5.

---

## Troubleshooting

| Problem | Solution |
|---|---|
| The pack is not in the Shader Packs list | Make sure the zip is **not extracted** and sits inside `shaderpacks`. |
| "Iris encountered an issue trying to load the shader" | Check `.minecraft/logs/latest.log` and report the error with the log. |
| Black screen or crash | Check that your Iris, Fabric and Minecraft versions match. |
| Manual sliders have no effect | Set PRESET to **0**. |
| Low FPS | See Performance tuning. |
| Idle effect does not start | Lower `IDLE_START` and make sure `IDLE_EFFECT` is on. |
| Tunnel is too strong | Lower `M_TUNNEL_STRENGTH`. |
| Grass does not glow | Make sure `EXPERIMENTAL_GRASS` is on, or check the block IDs in your Iris version. |

---

## Technical notes

ALICE, WAKE UP. is an **Iris shader pack** written in **GLSL 330 Compatibility**. It uses no external textures or assets. Every effect is procedural.

### File structure

```
shaders/
├── shaders.properties        Iris settings, screen layout, buffers, block IDs
├── lib/
│   ├── settings.glsl         All parameters, PRESET selection, colour constants
│   └── snow.glsl             Snow and near-white glow weighting
├── gbuffers_skybasic.*       Sky: day/night, clouds, horizon, aurora, galaxy, stars
├── gbuffers_terrain.*        Blocks: surface gloss, experimental grass glow
├── gbuffers_textured.*       Textured entities and plants
├── gbuffers_basic.*          Untextured geometry
├── gbuffers_hand.*           First-person hand, not affected by FOCAL_LENGTH
├── gbuffers_water.*          Water: waves, reflection, shine
├── composite.*               Colour grade, haze, clarity, bloom, idle effect
└── final.*                   Tunnel, chromatic offset, streaks, particles, vignette
```

### Render pipeline

1. **gbuffers (geometry stage):** each kind of geometry has its own program. Sky, blocks, textured entities, untextured geometry, hand and water are handled separately. Surface gloss, water waves and normal approximations are calculated here.
2. **composite (first post-process):** receives the full frame and applies the colour grade, haze, clarity enhancement, bloom and the idle effect.
3. **final (last post-process):** applies the lens tunnel, chromatic offset, horizontal streaks, light particles and vignette, then outputs to the screen.

### Buffers

- **colortex0:** the main colour buffer passed between stages.
- **colortex4:** a state buffer (RGBA32F, not cleared between frames). The `r` channel holds the idle time in seconds and the `g` channel holds the smoothed idle strength. This is what lets the idle effect remember its state from frame to frame.

### Sky (gbuffers_skybasic)

- **Day/night cycle:** driven by `worldTime`. A `smoothstep` over `sin(angle)` blends day and night, so transitions are smooth.
- **Gradients:** separate day and night gradients are blended with `mix`.
- **Environment tint:** the game's sky colour (`skyColor`) multiplies the gradient, scaled by `SKY_TINT`, so the sky follows the biome.
- **Clouds:** 4-octave fractional Brownian motion (`fbm`) built on value noise. Clouds only appear above the horizon.
- **Aurora:** a sine wave warped by `fbm` and limited to a narrow band high in the sky, visible at night only.
- **Galaxy:** a band that bends slowly with sine waves. Its colour comes from a cosine palette:  
  `color = a + b * cos(2π(c·t + d))`
- **Stars:** the screen is split into 2-pixel cells. A hash decides which cells hold a star, and a slow sine makes each one twinkle.
- **Dithering:** a tiny noise term is added to the output to remove colour banding in the gradients.

### Colour grade and haze (composite)

- Shadows are pushed toward violet and highlights toward gold, blended by luminance.
- Saturation is adjusted by mixing with a greyscale version of the image.
- Haze uses the depth buffer (`depthtex0`). It only affects geometry, not the sky. Its colour comes from the game's fog colour (`fogColor`) blended with the Alice haze colour by `SKY_TINT`.

### Clarity (composite)

Four neighbouring samples are averaged and the difference from the centre pixel is added back. The result is sharper without looking technical.

### Bloom (composite)

- 12 directions and 2 radii (7 and 14 pixels) are sampled.
- Only the part of each sample above `BLOOM_THRESHOLD` contributes.
- Each contribution is weighted by `snowWeight` so snow does not glow too much.
- The total is capped by `BLOOM_MAX` so the image never clips into white.

### Idle effect (composite)

- The camera position (`cameraPosition`) is compared with the previous frame's position (`previousCameraPosition`).
- If the distance is below `IDLE_MOVE_EPS`, idle time accumulates. Otherwise it resets to zero.
- Strength rises with a `smoothstep` between `IDLE_START` and `IDLE_START + 20`.
- Fade-in is slow (rate 0.5) and fade-out is fast (rate 4.0), so the effect feels like drifting into a dream rather than snapping on or off.
- The distortion is a sine offset of the sample position, plus a channel shift (`gbr`).

### Lens tunnel and wide-angle stretch (final)

- Coordinates are corrected for aspect ratio, then pulled inward by `cc *= (1 − k·r²)`, where `r` is the distance from the centre and `k` is `TUNNEL_STRENGTH`. The corners look pulled into a tunnel.
- `k` pulses slowly, so the tunnel seems to breathe.
- A chromatic offset is applied by shifting the red and blue channels by an amount proportional to `r²`.
- In wide mode (`FOCAL_LENGTH` = 1), a second stretch is applied horizontally: `x · (1 − 4S·x²)`, where `S = FOCAL_STRETCH`. The derivative stays positive across the screen, so the image never folds over.

### Wide-angle view (gbuffers vertex stages)

In wide mode, the clip-space `xy` of every vertex in the terrain, textured, basic, water and sky programs is multiplied by `FOCAL_SCALE` (0.82). This acts like a shorter focal length. The hand uses a separate program (`gbuffers_hand`) that skips this step.

### Light streaks (final)

Thirteen horizontal samples are taken with exponential weights. Only the part above `STREAK_THRESHOLD` is used, weighted by `snowWeight`. The streak colour is a cool blue-turquoise, so it contrasts with warm lights.

### Light particles (final)

There are two styles, chosen by `PARTICLE_STYLE`:

**Style 0 (classic):** three static layers at scales 6, 12 and 22. Each grid cell holds at most one particle. The layers drift upward over time, and each particle blinks with a sine.

**Style 1 (random):** each grid cell runs its own life cycle:
- The cycle length depends on `PARTICLE_RATE` and a per-cell random value.
- At the start of each cycle the particle moves to a new random position inside its cell.
- Brightness follows `sin²` across the cycle, so each particle fades in and out.
- `PARTICLE_DENSITY` decides which cells hold a particle in each cycle.
- `PARTICLE_SIZE` controls the size, and each particle has a soft halo.

**Edge particles:** coordinates move outward from the screen centre (`pu − dirp·t`). Particles therefore flow from the centre toward the edges, and `smoothstep` on the radius keeps them visible only near the edges.

### Snow weighting (snow.glsl)

Each pixel's saturation is computed as `sat = (max − min) / max`. Snow and near-white surfaces have low saturation, so they receive the reduced weight `1 − SNOW_DAMP`. Coloured surfaces keep their full weight. This weight is applied in bloom, streaks and surface gloss.

### Water (gbuffers_water)

- **Waves:** the wave slope comes from a sum of sine functions evaluated in **world space** (`vWorld`). World position is calculated using `gbufferModelViewInverse` and `cameraPosition`, so the waves stay in place when the camera moves.
- **Normals:** the surface normal is perturbed by the wave slope.
- **Reflection:** a Fresnel approximation, `(1 − N·V)³`, mixes in a reflection colour taken from the environment sky colour (`skyColor`).
- **Blue that stays blue:** the base colour is multiplied by `(0.55, 0.85, 1.25)`, which keeps the water blue regardless of the texture.
- **Glint:** a Blinn-Phong highlight with exponent 64.
- **Transparency:** alpha ranges from 0.75 to 0.95 based on Fresnel.

### Surface gloss (gbuffers_terrain and gbuffers_textured)

The normal is passed from the vertex stage. A Blinn-Phong highlight with exponent 24 is added, weighted by the light map and by `snowWeight`, so only lit, non-white surfaces shine.

### Experimental grass (gbuffers_terrain)

Iris passes each block's ID in `mc_Entity`. The block IDs listed under `block.10001` in `shaders.properties` are flagged as grass and passed to the fragment stage as `vGrass`. The base colour is multiplied by a green-turquoise tint and by a slow sine pulse, scaled by `GRASS_GLOW`. Bloom then spreads the glow naturally.

### PRESET system

Every parameter is defined in the same way:

```glsl
#define M_NAME value  //[options]          // manual value, shown in Iris
#if PRESET == 1
  #define NAME value_1_0
#elif PRESET == 2
  #define NAME value_0_5_1
#else
  #define NAME M_NAME
#endif
```

The shader code always uses the un-prefixed name (`NAME`). Changing PRESET therefore changes every value without touching the rest of the code.

### Shader settings screen (shaders.properties)

- The screen groups are PRESET, CAMERA, EXPERIMENTAL, COLOR, SKY, TUNNEL, LIGHT, SNOW, WATER and IDLE.
- Manual sliders use the `M_` prefix. The other options use plain names.
- The colour buffer `colortex4` is defined as `RGBA32F` with clearing disabled, which the idle effect depends on.

### Compatibility

- **Minecraft:** tested on 26.4 (Java Edition)
- **Iris:** tested on 1.12.5
- **Sodium:** compatible, but not required
- **OptiFine:** not supported (Iris is required)
- **Bedrock:** not supported

### Known limitations

- Clouds and the aurora do not follow the real position of the sun or moon.
- The water wave normal is an approximation and does not match the true block geometry.
- The highlight light comes from a fixed direction above and in front of the camera, not from the game's actual light.
- Particles live on the screen, not in 3D world space.
- In wide mode, chunks just outside the original view can appear slightly late at the screen edges.

---

## Credits

- **TGO.gfx**, creator of ALICE, WAKE UP.
- **Iris** and its developers
- **Sodium** and its developers
- **Fabric** and its community
- **Lewis Carroll**, for *Alice's Adventures in Wonderland* (public domain)
- **Mojang**, for Minecraft

---

## Changelog

### v1.0.2
- Removed the tight focal length; the options are now wide (1) and default (2)
- Horizontal stretching toward the sides in wide mode, so objects near the edges look longer while the centre stays almost unchanged
- Experimental glowing grass with an on/off switch (`EXPERIMENTAL_GRASS`) and a strength setting (`GRASS_GLOW`)
- New EXPERIMENTAL group in the settings screen
- Updated README

### v1.0.1
- Added `FOCAL_LENGTH` for adjustable field of view (wide and default)
- Hand is rendered separately and does not change with the field of view

### v1.0.0
- PRESET system with the 1.0 and 0.5.1 looks, plus manual mode
- Random light particles and edge particles
- Snow glow reduction
- Water with waves, reflection and shine
- Surface gloss on blocks
- Sky with day/night, clouds, aurora, galaxy and stars
- Lens tunnel, bloom, streaks, idle effect and haze

---

## Author

**TGO.gfx**

---

## License

Released under the **MIT License**. See `LICENSE` for details.

> *If you can, don't wake up.*
