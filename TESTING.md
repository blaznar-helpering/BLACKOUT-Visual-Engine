# Testing checklist
Run in a Roblox Studio test place that you own.
- [ ] Rojo sync creates the expected folders and ModuleScripts.
- [ ] Output has no missing-module or syntax errors.
- [ ] Pressing B creates only local visuals at the configured underground stage.
- [ ] Player character position and Humanoid state are unchanged.
- [ ] Camera restores its previous type, subject, CFrame, and FOV.
- [ ] Escape removes generated visuals and restores the camera.
- [ ] Character respawn during a scene triggers cleanup.
- [ ] Permitted music, ambience, effects, and voice recordings play with valid IDs.
- [ ] Blank or invalid audio IDs fail gracefully.
- [ ] Each map preset works and performance is checked on a lower-end device.
- [ ] A second test client cannot see the local generated scene.

No Studio execution, audio moderation, or device performance tests have been performed by this repository authoring step.