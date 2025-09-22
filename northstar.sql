-- firearms & firearm accesories
CREATE TABLE Weapon IF NOT EXISTS (
    name  INTEGER  NOT NULL  -- from english localisation files
    -- in-game weapon name
);

CREATE TABLE Optic IF NOT EXISTS (
    name  INTEGER  NOT NULL  -- from english localisation files
    -- in-game weapon name
);

CREATE TABLE WeaponMod IF NOT EXISTS (
    name  INTEGER  NOT NULL  -- from english localisation files
    -- in-game weapon name
);

-- grenades
CREATE TABLE Ordinance IF NOT EXISTS (
    name  INTEGER  NOT NULL  -- from english localisation files
    -- in-game weapon name
);

-- customised guns
CREATE TABLE CustomWeapon IF NOT EXISTS (
    weapon  INTEGER  NOT NULL,
    optic   INTEGER  NOT NULL,
    mod1    INTEGER  NOT NULL,
    mod2    INTEGER  NOT NULL
);


-- NOTE: pilots can pick up multiple primaries
CREATE TABLE PilotLoadout IF NOT EXISTS (
    primary     INTEGER  NOT NULL,
    sidearm     INTEGER  NOT NULL,
    anti_titan  INTEGER  NOT NULL,
    ordinance   INTEGER  NOT NULL,
    -- also: execution, kit 1 & 2
    FOREIGN KEY (primary)    REFERENCES CustomWeapon(rowid),
    FOREIGN KEY (sidearm)    REFERENCES CustomWeapon(rowid),
    FOREIGN KEY (anti_titan) REFERENCES CustomWeapon(rowid),
    FOREIGN KEY (ordinance)  REFERENCES Ordinance(rowid)
);

-- PilotAbility(name)
-- PilotBoost(name)

-- TitanChassis(name, ...)
-- TitanClass(name, chassis, ...)
-- TitanLoadout(class, kits, monarch cores)

CREATE TABLE Loadout IF NOT EXISTS (
    pilot_ability  INTEGER  NOT NULL,
    pilot_boost    INTEGER  NOT NULL,
    pilot_loadout  INTEGER  NOT NULL,
    -- titan
    titan_loadout  INTEGER  NOT NULL,
    FOREIGN KEY (pilot_loadout) REFERENCES PilotLoadout(rowid)
);

CREATE TABLE Gamer IF NOT EXISTS (
    id    INTEGER  NOT NULL,  -- auth key
    name  VARCHAR  NOT NULL,  -- allow multiple?
);

-- GamerLoadout

CREATE TABLE Kill IF NOT EXISTS (
    attacker      INTEGER  NOT NULL,
    attacker_pos  VARCHAR  NOT NULL,
    victim        INTEGER  NOT NULL,
    victim_pos    VARCHAR  NOT NULL,
    -- if distance can be calculated, use it for a database view
    -- TODO: lethal damage source (weapon, melee, ordinance etc. enum)
    -- TODO: goose? (died after eject & before touching ground)
    -- TODO: attacker / victim was pilot / titan
    -- TODO: auto-titan kills? npc kills?
);

-- GameMode(name, titans: bool)
-- Map(filename, name)
-- Session(start_time, mode,)
-- SessionKill(session, kill, time)
