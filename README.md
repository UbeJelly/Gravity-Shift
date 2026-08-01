<h1 align="center">Gravity Shift</h1>
<p align="center">
    <img src=".github/Exosaur_walks.gif"><br>
    Gravity-tight platform puzzler in space!
</p>

This is a short 2D puzzle-platformer game with 1-button gravity-tight game mechanic.

You play as **Cosmo** the cosmonaut and navigate through levels by solving puzzles with the use of gravity shifting.

!["Level_preview_0.png](.github/screenshots/Level_preview_0.png)

This is a short game as it is made for a jam: https://itch.io/jam/didzis-game-jam-1

## Controls
- spacebar key - to shift gravity upwards or downwards
- left mouse button - to click the only button in the title screen

## Features
- button-door system - I made my own button-door partner system for handling triggers conveniently
    - the button and door shares the same parent Node2D, then you can setup them easily by just moving the individual components, i.e. button and door, throughout the map
        - you can either keep the parent's global position remain to Vector2.ZERO for consistency and simply move the components around;
        - or move them altogether with the parent node's position nearby, so when editing countless doors/portals you can immediately distinguish which is which as its parent's pivot is highlighted when selected for editing
- 1-button mechanic - the player control is limited to spacebar key only
- transitions - with the use of shaders and tweens we got seamless level changing

!["Level_preview_0.png](.github/screenshots/Level_preview_1.png)
!["Level_preview_0.png](.github/screenshots/Level_preview_2.png)

## Credits
Here are the credits to the third-party assets I've used, the authors who created and shared them, and the licenses/rights they're under.

- [UbeJelly](https://ubejelly.itch.io/) - 2D level and character designs/assets (All rights reserved), programming (MIT license)
    - Mainly used Aseprite and Godot Engine
- [Kenney](https://kenney.nl/) - cursors and sound effects (CC0)
- [OpenGameArt.org](https://opengameart.org/)
    - [Space Fleet Rejects](https://opengameart.org/content/space-fleet-rejects) BGM by [Eric Matyas](https://opengameart.org/users/eric-matyas) (CC-BY 4.0)
- [Godot Shaders](https://godotshaders.com/)
    - [2D Nebula Shader](https://godotshaders.com/shader/2d-nebula-shader/) by [flytrap](https://godotshaders.com/author/flytrap/) (CC0)
- [400 Sounds Pack](https://ci.itch.io/400-sounds-pack) by [Chequered Ink](https://ci.itch.io/)
- [BoldPixels](https://yukipixels.itch.io/boldpixels) font by [@YukiPixels](https://yukipixels.itch.io/) (CC BY-SA 4.0)
- [ChipTone](https://sfbgames.itch.io/chiptone) SFX tool by [SFBgames](https://sfbgames.itch.io/)

## License
The project is under the [MIT license](LICENSE.md). The assets I made are all rights reserved. The third-party assets are under their own license terms.