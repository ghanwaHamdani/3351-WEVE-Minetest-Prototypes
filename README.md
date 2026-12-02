# WEVE Engineering Buildings Prototype (Luanti)

Walkable block models of three Western University engineering buildings, built in
[Luanti](https://www.luanti.org/) (formerly Minetest) for the SE 3351 WEVE project, Group 21.

| World | Building | What is modelled |
|---|---|---|
| `aceb_mod` | ACEB, Amit Chakma Engineering Building | First floor: entrance, corridor and study space, Rooms 1400, 1420, 1440, ramp and stairs, TA.144 atrium |
| `teb_mod` | TEB, Thompson Engineering Building | Main floor: entrance foyer, hallways TA.1 to TA.5, Rooms 14, 18, 28, 40, 50, 50A, 50B, 50D |
| `seb_mod` | SEB, Spencer Engineering Building | Route from EX.2 through TA.101, TA.103, TA.105 and TA.106 to Classroom 1059 and UES Study Area 1001, with restricted labs |

Each building has 5 points of interest (POIs). Each POI is a sign that tells you what the
space is for and what students do there.

---

## 1. Install

You need about 10 minutes and an internet connection. Works on macOS, Windows and Linux.

### 1.1 Install Luanti

Download and install Luanti from <https://www.luanti.org/downloads/>.
The worlds were tested with Luanti 5.18. Older 5.x versions may work but have not been tested.

- **macOS:** drag `luanti.app` into Applications. If macOS says the app "can't be opened",
  right-click it in Applications, choose **Open**, then **Open** again.
  With Homebrew you can instead run `brew install --cask luanti`.
- **Windows:** run the installer, or unzip the download and run `luanti.exe` from the `bin` folder.

### 1.2 Install Minetest Game

The worlds need the game **Minetest Game**, which Luanti does not include.

1. Open Luanti.
2. Go to the **Content** tab and click **Browse online content**.
3. Choose **Games**, find **Minetest Game**, and click **Install**.

### 1.3 Add the three worlds

1. Download this repository: on GitHub click **Code → Download ZIP** and unzip it,
   or run `git clone https://github.com/ghanwaHamdani/3351-WEVE-Minetest-Prototypes.git`.
2. In Luanti, go to the **About** tab and click **Open User Data Directory**.
3. Open the `worlds` folder inside it.
4. Copy the three folders `aceb_mod`, `seb_mod` and `teb_mod` from the repository into `worlds`.
   Copy the folders themselves, not the repository folder that contains them.
5. Restart Luanti.

### 1.4 Check it worked

Go to the **Start Game** tab. You should see:

- WEVE - ACEB Digital Twin
- WEVE - SEB Digital Twin
- WEVE - TEB Digital Twin

Select one, make sure **Minetest Game** is the selected game (bottom of the window), and click **Play Game**.

---

## 2. Use

### 2.1 Controls

| Action | Key |
|---|---|
| Move | W A S D |
| Look around | Mouse |
| Jump | Space |
| Read a sign / open or close a door | Right-click |
| Type a command | T, or / to start with a slash |
| Fly on/off (optional) | K, then Space / Shift to go up / down |
| Pause menu / exit | Esc |

### 2.2 Visit the POIs

The quickest tour is the `/poi` command. It takes you to a POI's sign, turns you to face
it, and opens its information.

1. Press **T**, type `/poi 1` and press Enter.
2. Read the information, then click **Close**.
3. Repeat with `/poi 2` up to `/poi 5`.

You can also just walk. Point at any sign to see its title, and right-click it for the full text.

**ACEB**

| Command | POI |
|---|---|
| `/poi 1` | Room 1400, Computer Lab |
| `/poi 2` | Room 1420, Classroom |
| `/poi 3` | Room 1440, Workshop |
| `/poi 4` | TA.141, Study Spaces |
| `/poi 5` | TA.144, Atrium |

**TEB**

| Command | POI |
|---|---|
| `/poi 1` | Room 28, Laboratory |
| `/poi 2` | Room 40, Classroom |
| `/poi 3` | Room 14, Design Studio |
| `/poi 4` | Room 50B, Study Room |
| `/poi 5` | Room 50, Common Area |

**SEB**

| Command | POI |
|---|---|
| `/poi 1` | Room 1059, Classroom |
| `/poi 2` | Room 1001, UES Study Area |
| `/poi 3` | Room 1077A, Research Lab (restricted) |
| `/poi 4` | TA.101, Hallway |
| `/poi 5` | TA.106, Foyer |

### 2.3 Get back to the entrance

| Building | Command |
|---|---|
| ACEB | `/aceb_go` |
| TEB | `/teb_go` |
| SEB | `/teleport 63,8,193` |

### 2.4 Things to try

- **ACEB:** walk up the sloped ramp from the corridor to the TA.144 atrium landing. It should
  not need any jumping.
- **SEB:** right-click a grey steel lab door. Restricted labs stay locked and show
  *"This laboratory is restricted. Door access is disabled."*
- **TEB:** Room 40 has two entrances, each with glass double doors and its own POI sign.

---

## 3. Known limitations

- **Simplified models.** These are block models of selected spaces on one floor of each
  building, not architectural replicas. Room sizes and positions are estimated from the floor
  plans. Stairs are marked, but upper floors are not modelled.
- **POI content is basic.** Each POI shows the space name, its purpose and student activities.
  It does not yet show academic programs, photos, videos or links to program pages. The text was
  written by the project team and has not been reviewed by the Faculty of Engineering.
- **Restricted labs are not explorable.** Their doors are locked on purpose.
- **Desktop only.** The prototype runs in the Luanti desktop app. There is no web or mobile version.
- **Your copy can be changed.** The worlds use creative mode, so blocks can be broken or placed,
  and Luanti saves those changes. To reset a world, delete its folder from `worlds` and copy it
  again from the repository.
- **ACEB ramp edge.** A one-block-wide strip of the old step blocks remains along one side of the
  ramp. The ramp itself is walkable.

---

## 4. Troubleshooting

| Problem | Fix |
|---|---|
| The worlds are not in the Start Game list | Check that `aceb_mod`, `seb_mod` and `teb_mod` are directly inside `worlds`, not inside another folder, then restart Luanti. |
| The world does not start, or asks for a game | Install Minetest Game (section 1.2) and select it at the bottom of the Start Game tab. |
| A command does nothing | Press T first, and include the slash, for example `/poi 1`. |
| "POI sign not found" | The world was changed or rebuilt. Reset it by copying the folder again (section 3). |
| You are stuck inside a wall or fell outside | Use the entrance command in section 2.3. |

---

## 5. For developers

```
aceb_mod/   ACEB world; mod in worldmods/aceb_final_fix
teb_mod/    TEB world;  mod in worldmods/teb_main_floor
seb_mod/    SEB world;  mods in worldmods/seb_digital_twin and worldmods/weve_door_lock
docs/       POI_STANDARD.md (sign and POI text format), sprint evidence
```

- All sign and POI text is in the `SIGN_TEXT` table near the top of each mod's `init.lua`.
  See [docs/POI_STANDARD.md](docs/POI_STANDARD.md) before changing it.
- When a world loads, its mod updates the signs to the standard text and makes them read-only.
  In ACEB it also applies the walkable-ramp fix once.
- `/aceb_build`, `/teb_build` and `/build_seb` generate a building from code in a **new, empty**
  world. They are not needed for the worlds in this repository.
