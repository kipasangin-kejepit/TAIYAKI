# Taiyaki Stall

A cozy-chaotic taiyaki stall game. Cook by day, fight your burnt fish by night.
Made in Godot 4.8 for Hack Club's Taiyaki jam.

Controls: WASD or arrow keys to move. E is set up as "interact" but does nothing yet.

## AI use

The starter base (project setup, placeholder scenes and `scripts/player.gd`) was
written by Claude. Update this section if AI writes anything else.

## First task: cook one fish

Right-click the Grill node in `scenes/grill.tscn`, attach a new script and save
it as `scripts/grill.gd`. Get each step working before the next one, and commit
after each.

1. Print "hello grill" when the game starts. Look up: `_ready`.
2. Print a message when the player walks up to the grill, and another when they
   leave. Look up: signals, and `body_entered` / `body_exited` on ReachArea.
   The grill itself can trigger these too, so check `body.name == "Player"`.
3. Keep a true/false variable for "is the player close?". If it's true and they
   press E, print "cooking!". Look up: `Input.is_action_just_pressed`.
4. Count how long the fish has been cooking. Look up: `_process` and `delta`.
5. Change the Taiyaki node's `color` as it goes from raw to cooked to burnt.
   You pick the times and the colors.
6. Press E again to take the fish off, and print whether it was raw, cooked or burnt.
