
> **NOTE: This is a work in progress and NOT the final version. Features, UI, and functionality are subject to change.**

# G-Limiter - Professional Mastering Limiter VST

A high-quality digital limiter plugin for mastering purposes, inspired by professional mastering limiters.

## Features

- **Peak Limiting**: Brick-wall limiting with adjustable threshold
- **Soft Knee**: Smooth transition into limiting for transparent sound
- **Look-Ahead**: Predictive limiting for catching transients (0-10ms)
- **Soft Clipping**: Additional safety stage with analog-style clipping
- **Ceiling Control**: Set maximum output level (-12dB to 0dB)
- **Release Control**: Adjustable release time (10-1000ms)
- **Stereo Linking**: Process channels together or independently
- **4x Oversampling**: Optional oversampling for higher quality
- **Real-time Metering**: Visual feedback for input, output, and gain reduction

## Parameters

### Threshold (-60dB to 0dB)
Sets the level at which limiting begins. Lower values result in more limiting.

### Release (10ms to 1000ms)
Controls how quickly the limiter recovers after gain reduction. Faster times are more aggressive, slower times sound more natural.

### Ceiling (-12dB to 0dB)
Sets the maximum output level. Recommended: -0.3dB for digital distribution to avoid inter-sample peaks.

### Knee (0dB to 12dB)
Controls the smoothness of the transition into limiting. Higher values create a softer, more transparent sound.

### Look-Ahead (0ms to 10ms)
Allows the limiter to "see" incoming peaks before they arrive, enabling better transient handling. Default: 3ms.

### Stereo Link
When enabled, both channels are processed together to maintain stereo imaging.

### 4x Oversample
Enables 4x oversampling for higher quality processing, especially useful for aggressive limiting.

## Building

### Requirements
- JUCE Framework (version 7.0+)
- Visual Studio 2022 (Windows) or Xcode (macOS)
- VST3 SDK (included with JUCE)

### Steps
1. Open `GLimiter.jucer` in Projucer
2. Generate IDE project (File → Save Project and Open in IDE)
3. Build in your IDE
4. Copy the compiled VST3 to your plugin folder:
   - Windows: `C:\Program Files\Common Files\VST3\`
   - macOS: `/Library/Audio/Plug-Ins/VST3/`

## Usage Tips

### For Mastering
- Start with Threshold at -10dB
- Set Ceiling to -0.3dB
- Use Knee around 3-6dB for transparent limiting
- Release time: 100-300ms for most material
- Enable Stereo Link for maintaining stereo image

### For Mixing
- Use less aggressive settings (higher threshold)
- Faster release times (50-100ms) for drums
- Slower release times (200-500ms) for full mixes

### For Loudness
- Lower threshold for more gain reduction
- Use Look-Ahead to catch transients
- Enable 4x Oversampling for cleanest results
- Monitor the GR (Gain Reduction) meter

## Technical Details

- **Processing**: 32-bit floating point
- **Latency**: Depends on Look-Ahead setting (0-10ms)
- **Algorithm**: Peak detection with envelope follower
- **Clipping**: Soft clipping using tanh function
- **Metering**: True peak metering with decay

## Credits

Inspired by professional mastering limiters, particularly Limiter №6 by Vladislav Goncharov.

## License

This is a demonstration project. Use at your own risk.

## Version

Version 1.0.0 - Initial Release
