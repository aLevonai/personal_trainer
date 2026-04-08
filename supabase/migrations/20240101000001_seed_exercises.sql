-- =============================================================================
-- FitAI — Exercise Library Seed Data (~200 exercises)
-- =============================================================================

INSERT INTO public.exercises (name, aliases, muscle_groups, secondary_muscles, equipment, movement_pattern, is_compound, instructions) VALUES

-- =============================================================================
-- SQUAT PATTERN
-- =============================================================================
('Barbell Back Squat', ARRAY['back squat', 'squat'], ARRAY['quadriceps', 'glutes'], ARRAY['hamstrings', 'core', 'erectors'], ARRAY['barbell', 'rack'], 'squat', true, 'Bar on upper traps, feet shoulder-width, descend until thighs parallel, drive through heels.'),
('Barbell Front Squat', ARRAY['front squat'], ARRAY['quadriceps', 'glutes'], ARRAY['core', 'upper back'], ARRAY['barbell', 'rack'], 'squat', true, 'Bar on front delts, elbows high, keep torso upright throughout.'),
('Goblet Squat', ARRAY['goblet'], ARRAY['quadriceps', 'glutes'], ARRAY['core', 'upper back'], ARRAY['dumbbell', 'kettlebell'], 'squat', true, 'Hold weight at chest, feet shoulder-width, squat deep keeping chest up.'),
('Bulgarian Split Squat', ARRAY['rear foot elevated split squat', 'RFESS'], ARRAY['quadriceps', 'glutes'], ARRAY['hamstrings', 'core'], ARRAY['dumbbell', 'barbell', 'bench'], 'squat', true, 'Rear foot on bench, front foot forward, lower rear knee toward floor.'),
('Hack Squat', ARRAY['hack squat machine'], ARRAY['quadriceps'], ARRAY['glutes', 'hamstrings'], ARRAY['hack squat machine'], 'squat', true, 'Feet forward on platform, lower until thighs parallel, drive through quads.'),
('Leg Press', ARRAY['45-degree leg press'], ARRAY['quadriceps', 'glutes'], ARRAY['hamstrings'], ARRAY['leg press machine'], 'squat', true, 'Feet hip-width on platform, lower until 90 degrees, press without locking knees.'),
('Pistol Squat', ARRAY['single leg squat'], ARRAY['quadriceps', 'glutes'], ARRAY['core', 'hamstrings'], ARRAY['bodyweight'], 'squat', true, 'Balance on one leg, extend other leg forward, squat to full depth.'),
('Box Squat', ARRAY['box squat'], ARRAY['quadriceps', 'glutes'], ARRAY['hamstrings', 'core'], ARRAY['barbell', 'rack', 'box'], 'squat', true, 'Squat back to box, pause, drive up without rocking forward.'),
('Zercher Squat', ARRAY['zercher'], ARRAY['quadriceps', 'glutes', 'core'], ARRAY['upper back', 'biceps'], ARRAY['barbell'], 'squat', true, 'Bar in the crook of elbows, squat deep keeping torso upright.'),
('Pause Squat', ARRAY['paused squat'], ARRAY['quadriceps', 'glutes'], ARRAY['hamstrings', 'core'], ARRAY['barbell', 'rack'], 'squat', true, 'Standard squat with 2-3 second pause at bottom before driving up.'),
('Air Squat', ARRAY['bodyweight squat'], ARRAY['quadriceps', 'glutes'], ARRAY['hamstrings', 'core'], ARRAY['bodyweight'], 'squat', false, 'Feet shoulder-width, arms forward for balance, squat to parallel or below.'),
('Jump Squat', ARRAY['squat jump'], ARRAY['quadriceps', 'glutes'], ARRAY['hamstrings', 'calves'], ARRAY['bodyweight'], 'squat', true, 'Squat to parallel then explode upward, land softly and repeat.'),
('Sumo Squat', ARRAY['sumo', 'wide squat'], ARRAY['glutes', 'inner thighs'], ARRAY['quadriceps', 'hamstrings'], ARRAY['barbell', 'dumbbell', 'kettlebell'], 'squat', true, 'Wide stance, toes out, keep chest up and knees tracking over toes.'),
('Wall Sit', ARRAY['wall squat'], ARRAY['quadriceps'], ARRAY['glutes', 'hamstrings'], ARRAY['bodyweight'], 'squat', false, 'Back flat against wall, thighs parallel to floor, hold position.'),
('Step Up', ARRAY['step-up', 'box step up'], ARRAY['quadriceps', 'glutes'], ARRAY['hamstrings', 'calves'], ARRAY['box', 'bench', 'dumbbell'], 'squat', true, 'Step onto box leading with one foot, drive hips forward at top.'),
('Leg Extension', ARRAY['quad extension'], ARRAY['quadriceps'], ARRAY[], ARRAY['leg extension machine'], 'squat', false, 'Seated, hook feet under pad, extend legs to lockout, lower with control.'),

-- =============================================================================
-- HINGE PATTERN
-- =============================================================================
('Conventional Deadlift', ARRAY['deadlift', 'DL'], ARRAY['hamstrings', 'glutes', 'erectors'], ARRAY['traps', 'lats', 'core', 'quadriceps'], ARRAY['barbell'], 'hinge', true, 'Feet hip-width, bar over mid-foot, hinge and grip, brace, drive floor away.'),
('Romanian Deadlift', ARRAY['RDL', 'stiff-leg deadlift'], ARRAY['hamstrings', 'glutes'], ARRAY['erectors', 'core'], ARRAY['barbell', 'dumbbell'], 'hinge', true, 'Hinge at hips, soft knee bend, lower bar along legs until hamstring stretch, squeeze glutes to stand.'),
('Sumo Deadlift', ARRAY['sumo DL'], ARRAY['glutes', 'inner thighs', 'hamstrings'], ARRAY['erectors', 'quadriceps'], ARRAY['barbell'], 'hinge', true, 'Wide stance, toes out, grip inside legs, keep chest up, drive hips through.'),
('Trap Bar Deadlift', ARRAY['hex bar deadlift'], ARRAY['quadriceps', 'glutes', 'hamstrings'], ARRAY['erectors', 'traps'], ARRAY['trap bar'], 'hinge', true, 'Stand inside trap bar, grip handles, maintain neutral spine, stand tall.'),
('Single Leg Romanian Deadlift', ARRAY['single leg RDL', 'SLRDL'], ARRAY['hamstrings', 'glutes'], ARRAY['core', 'erectors'], ARRAY['dumbbell', 'kettlebell', 'bodyweight'], 'hinge', true, 'Balance on one leg, hinge forward lowering weight, squeeze glute to return.'),
('Good Morning', ARRAY['good mornings'], ARRAY['hamstrings', 'erectors', 'glutes'], ARRAY['core'], ARRAY['barbell'], 'hinge', true, 'Bar on upper back, slight knee bend, hinge forward until torso near parallel, return.'),
('Kettlebell Swing', ARRAY['KB swing', 'swing'], ARRAY['glutes', 'hamstrings'], ARRAY['core', 'shoulders', 'erectors'], ARRAY['kettlebell'], 'hinge', true, 'Hike bell back, drive hips explosively, swing to chest height, let gravity bring it back.'),
('Hip Thrust', ARRAY['barbell hip thrust', 'glute bridge'], ARRAY['glutes'], ARRAY['hamstrings', 'core'], ARRAY['barbell', 'bench'], 'hinge', false, 'Upper back on bench, bar across hips, drive hips to ceiling, squeeze glutes at top.'),
('Glute Bridge', ARRAY['floor glute bridge'], ARRAY['glutes'], ARRAY['hamstrings', 'core'], ARRAY['bodyweight', 'barbell', 'dumbbell'], 'hinge', false, 'Lie on back, feet flat, drive hips up, squeeze glutes at top.'),
('Nordic Hamstring Curl', ARRAY['nordic curl', 'russian leg curl'], ARRAY['hamstrings'], ARRAY['glutes', 'core'], ARRAY['partner', 'nordic bench'], 'hinge', false, 'Kneel with feet anchored, lower body forward slowly, use arms to catch if needed.'),
('Leg Curl (Machine)', ARRAY['hamstring curl', 'lying leg curl'], ARRAY['hamstrings'], ARRAY['glutes', 'calves'], ARRAY['leg curl machine'], 'hinge', false, 'Lie prone, hook feet under pad, curl heels to glutes, lower with control.'),
('Seated Leg Curl', ARRAY['seated hamstring curl'], ARRAY['hamstrings'], ARRAY['glutes'], ARRAY['seated leg curl machine'], 'hinge', false, 'Seated, hook feet over pad, curl down, control the return.'),
('Hyperextension', ARRAY['back extension', '45-degree back extension'], ARRAY['erectors', 'glutes'], ARRAY['hamstrings'], ARRAY['hyperextension bench'], 'hinge', false, 'Hips on pad, lower torso toward floor, extend back to parallel.'),
('Cable Pull Through', ARRAY['pull through'], ARRAY['glutes', 'hamstrings'], ARRAY['erectors', 'core'], ARRAY['cable machine'], 'hinge', false, 'Face away from cable, rope between legs, hinge forward and drive hips to stand.'),

-- =============================================================================
-- PUSH PATTERN — HORIZONTAL
-- =============================================================================
('Barbell Bench Press', ARRAY['bench press', 'flat bench'], ARRAY['chest'], ARRAY['triceps', 'front deltoid'], ARRAY['barbell', 'bench'], 'push', true, 'Grip slightly wider than shoulder-width, lower to mid-chest, press to lockout.'),
('Incline Barbell Press', ARRAY['incline bench press'], ARRAY['upper chest'], ARRAY['triceps', 'front deltoid'], ARRAY['barbell', 'bench'], 'push', true, 'Bench at 30-45 degrees, lower bar to upper chest, press to lockout.'),
('Decline Barbell Press', ARRAY['decline bench press'], ARRAY['lower chest'], ARRAY['triceps', 'front deltoid'], ARRAY['barbell', 'bench'], 'push', true, 'Bench declined, lower bar to lower chest, press to lockout.'),
('Dumbbell Bench Press', ARRAY['DB bench press', 'flat DB press'], ARRAY['chest'], ARRAY['triceps', 'front deltoid'], ARRAY['dumbbell', 'bench'], 'push', true, 'Dumbbells at chest level, press up and slightly in, lower with full stretch.'),
('Incline Dumbbell Press', ARRAY['incline DB press'], ARRAY['upper chest'], ARRAY['triceps', 'front deltoid'], ARRAY['dumbbell', 'bench'], 'push', true, 'Bench at 30-45 degrees, press dumbbells up, full range of motion.'),
('Push-Up', ARRAY['press-up', 'pushup'], ARRAY['chest'], ARRAY['triceps', 'front deltoid', 'core'], ARRAY['bodyweight'], 'push', true, 'Hands slightly wider than shoulders, lower chest to floor, press up.'),
('Close Grip Bench Press', ARRAY['close grip bench', 'CGBP'], ARRAY['triceps'], ARRAY['chest', 'front deltoid'], ARRAY['barbell', 'bench'], 'push', true, 'Narrow grip, elbows tucked, lower to chest, press to lockout.'),
('Dumbbell Fly', ARRAY['chest fly', 'DB fly'], ARRAY['chest'], ARRAY['front deltoid'], ARRAY['dumbbell', 'bench'], 'push', false, 'Lie on bench, arms extended, lower dumbbells in arc, squeeze chest to return.'),
('Cable Fly', ARRAY['cable crossover', 'pec deck fly'], ARRAY['chest'], ARRAY['front deltoid'], ARRAY['cable machine'], 'push', false, 'Cables at chest height, bring hands together in arc, controlled return.'),
('Weighted Dips', ARRAY['chest dips', 'dips'], ARRAY['chest', 'triceps'], ARRAY['front deltoid'], ARRAY['dip bars', 'dip belt'], 'push', true, 'Lean forward for chest focus, lower until upper arms parallel, press up.'),

-- =============================================================================
-- PUSH PATTERN — VERTICAL
-- =============================================================================
('Overhead Press', ARRAY['OHP', 'military press', 'strict press'], ARRAY['front deltoid', 'lateral deltoid'], ARRAY['triceps', 'upper traps', 'core'], ARRAY['barbell'], 'push', true, 'Bar at collarbone, press overhead to lockout, bar travels in straight line.'),
('Dumbbell Shoulder Press', ARRAY['DB shoulder press', 'DB OHP'], ARRAY['front deltoid', 'lateral deltoid'], ARRAY['triceps'], ARRAY['dumbbell'], 'push', true, 'Dumbbells at shoulder height, press overhead, slight arc inward at top.'),
('Arnold Press', ARRAY['arnold'], ARRAY['front deltoid', 'lateral deltoid'], ARRAY['triceps'], ARRAY['dumbbell'], 'push', true, 'Start with palms facing you, rotate out as you press, reverse on way down.'),
('Push Press', ARRAY['push press'], ARRAY['front deltoid'], ARRAY['triceps', 'quadriceps', 'core'], ARRAY['barbell'], 'push', true, 'Slight knee dip, drive legs to initiate, press bar overhead.'),
('Lateral Raise', ARRAY['side raise', 'lateral delt raise'], ARRAY['lateral deltoid'], ARRAY[], ARRAY['dumbbell', 'cable machine'], 'push', false, 'Arms at sides, raise to shoulder height in slight arc, controlled lower.'),
('Front Raise', ARRAY['front delt raise'], ARRAY['front deltoid'], ARRAY[], ARRAY['dumbbell', 'barbell', 'cable machine'], 'push', false, 'Arms at sides, raise forward to shoulder height, lower with control.'),
('Handstand Push-Up', ARRAY['HSPU', 'handstand press'], ARRAY['front deltoid', 'triceps'], ARRAY['upper traps', 'core'], ARRAY['bodyweight', 'wall'], 'push', true, 'Kick into handstand against wall, lower head toward floor, press up.'),
('Landmine Press', ARRAY['landmine shoulder press'], ARRAY['front deltoid', 'upper chest'], ARRAY['triceps', 'core'], ARRAY['barbell', 'landmine'], 'push', true, 'One end of barbell anchored, press the other end at an angle from shoulder.'),
('Machine Chest Press', ARRAY['chest press machine'], ARRAY['chest'], ARRAY['triceps', 'front deltoid'], ARRAY['chest press machine'], 'push', true, 'Seated, grip handles at chest level, press forward to lockout.'),

-- =============================================================================
-- PULL PATTERN — HORIZONTAL
-- =============================================================================
('Barbell Row', ARRAY['bent-over row', 'BOR'], ARRAY['lats', 'rhomboids', 'rear deltoid'], ARRAY['biceps', 'erectors', 'traps'], ARRAY['barbell'], 'pull', true, 'Hinge to ~45 degrees, overhand grip, row bar to lower chest, control down.'),
('Pendlay Row', ARRAY['pendlay'], ARRAY['lats', 'rhomboids'], ARRAY['biceps', 'rear deltoid', 'traps'], ARRAY['barbell'], 'pull', true, 'Bar dead on floor each rep, explosive row to lower chest, lower under control.'),
('Dumbbell Row', ARRAY['DB row', 'single arm row'], ARRAY['lats', 'rhomboids'], ARRAY['biceps', 'rear deltoid'], ARRAY['dumbbell', 'bench'], 'pull', true, 'One knee on bench, row dumbbell to hip, keep back flat.'),
('Cable Row', ARRAY['seated cable row', 'low cable row'], ARRAY['lats', 'rhomboids', 'rear deltoid'], ARRAY['biceps', 'traps'], ARRAY['cable machine'], 'pull', true, 'Seated, feet on platform, row handle to abdomen, squeeze shoulder blades.'),
('T-Bar Row', ARRAY['t-bar', 'landmine row'], ARRAY['lats', 'rhomboids'], ARRAY['biceps', 'rear deltoid', 'erectors'], ARRAY['t-bar machine', 'barbell'], 'pull', true, 'Straddle bar, grip handle, row to chest, controlled descent.'),
('Machine Row', ARRAY['chest supported row', 'hammer strength row'], ARRAY['lats', 'rhomboids'], ARRAY['biceps', 'rear deltoid'], ARRAY['row machine'], 'pull', true, 'Chest supported, row handles to sides, squeeze shoulder blades at top.'),
('Inverted Row', ARRAY['body row', 'australian pull-up'], ARRAY['lats', 'rhomboids', 'rear deltoid'], ARRAY['biceps', 'core'], ARRAY['barbell', 'rings', 'TRX'], 'pull', true, 'Hang under bar at angle, pull chest to bar, lower with control.'),
('Face Pull', ARRAY['face pulls'], ARRAY['rear deltoid', 'rotator cuff'], ARRAY['traps', 'rhomboids'], ARRAY['cable machine'], 'pull', false, 'Cable at face height, rope attachment, pull to face with elbows high and wide.'),

-- =============================================================================
-- PULL PATTERN — VERTICAL
-- =============================================================================
('Pull-Up', ARRAY['pullup', 'pull up'], ARRAY['lats'], ARRAY['biceps', 'rear deltoid', 'core'], ARRAY['pull-up bar'], 'pull', true, 'Overhand grip, dead hang start, pull chest to bar, lower fully.'),
('Chin-Up', ARRAY['chinup', 'chin up'], ARRAY['lats', 'biceps'], ARRAY['rear deltoid', 'core'], ARRAY['pull-up bar'], 'pull', true, 'Underhand grip, dead hang, pull chest to bar, lower fully.'),
('Neutral Grip Pull-Up', ARRAY['hammer pull-up', 'parallel grip pull-up'], ARRAY['lats', 'biceps'], ARRAY['rear deltoid'], ARRAY['pull-up bar with neutral grip'], 'pull', true, 'Parallel grip, pull chest to bar, lower with control.'),
('Weighted Pull-Up', ARRAY['weighted pullup'], ARRAY['lats'], ARRAY['biceps', 'rear deltoid'], ARRAY['pull-up bar', 'dip belt'], 'pull', true, 'Add weight via belt or vest, standard pull-up execution.'),
('Lat Pulldown', ARRAY['pulldown', 'cable pulldown'], ARRAY['lats'], ARRAY['biceps', 'rear deltoid'], ARRAY['cable machine'], 'pull', true, 'Wide overhand grip, pull bar to upper chest, controlled return.'),
('Close Grip Pulldown', ARRAY['close grip lat pulldown'], ARRAY['lats', 'biceps'], ARRAY['rear deltoid'], ARRAY['cable machine'], 'pull', true, 'Neutral or underhand close grip, pull to chest, squeeze lats at bottom.'),
('Straight Arm Pulldown', ARRAY['straight arm pull-down', 'lat prayer'], ARRAY['lats'], ARRAY['triceps long head', 'core'], ARRAY['cable machine'], 'pull', false, 'Arms straight, hinge from shoulders, pull bar to thighs, return overhead.'),

-- =============================================================================
-- ARM — BICEPS
-- =============================================================================
('Barbell Curl', ARRAY['BB curl', 'straight bar curl'], ARRAY['biceps'], ARRAY['forearms', 'brachialis'], ARRAY['barbell'], 'pull', false, 'Underhand grip, curl bar to shoulders, lower fully with control.'),
('Dumbbell Curl', ARRAY['DB curl', 'alternating curl'], ARRAY['biceps'], ARRAY['forearms', 'brachialis'], ARRAY['dumbbell'], 'pull', false, 'Alternating or simultaneous, curl with supination, full range.'),
('Hammer Curl', ARRAY['neutral grip curl'], ARRAY['brachialis', 'biceps'], ARRAY['forearms'], ARRAY['dumbbell'], 'pull', false, 'Neutral grip (thumbs up), curl to shoulder, lower fully.'),
('Incline Dumbbell Curl', ARRAY['incline curl'], ARRAY['biceps'], ARRAY['forearms'], ARRAY['dumbbell', 'bench'], 'pull', false, 'Recline on incline bench, arms hang, curl fully for long head stretch.'),
('Preacher Curl', ARRAY['spider curl', 'EZ bar preacher'], ARRAY['biceps'], ARRAY['brachialis'], ARRAY['preacher bench', 'EZ bar', 'dumbbell'], 'pull', false, 'Upper arm on pad, curl to full contraction, lower with control.'),
('Cable Curl', ARRAY['low cable curl'], ARRAY['biceps'], ARRAY['forearms'], ARRAY['cable machine'], 'pull', false, 'Standing or seated, cable provides constant tension through full range.'),
('Concentration Curl', ARRAY['concentration'], ARRAY['biceps'], ARRAY[], ARRAY['dumbbell'], 'pull', false, 'Seated, elbow on inner thigh, curl dumbbell toward shoulder.'),

-- =============================================================================
-- ARM — TRICEPS
-- =============================================================================
('Skull Crusher', ARRAY['lying tricep extension', 'EZ bar skull crusher'], ARRAY['triceps'], ARRAY[], ARRAY['barbell', 'EZ bar', 'dumbbell', 'bench'], 'push', false, 'Lie on bench, bar to forehead, extend arms to lockout, lower with control.'),
('Tricep Pushdown', ARRAY['cable pushdown', 'rope pushdown'], ARRAY['triceps'], ARRAY[], ARRAY['cable machine'], 'push', false, 'Cable overhead, push handle down to lockout, controlled return.'),
('Overhead Tricep Extension', ARRAY['french press', 'overhead extension'], ARRAY['triceps long head'], ARRAY[], ARRAY['dumbbell', 'cable machine', 'EZ bar'], 'push', false, 'Arms overhead, lower weight behind head, extend to lockout.'),
('Tricep Dips', ARRAY['bench dips', 'bodyweight dips'], ARRAY['triceps'], ARRAY['chest', 'front deltoid'], ARRAY['dip bars', 'bench', 'bodyweight'], 'push', false, 'Upright torso, lower until upper arms parallel, press up.'),
('Diamond Push-Up', ARRAY['triangle push-up'], ARRAY['triceps'], ARRAY['chest'], ARRAY['bodyweight'], 'push', false, 'Hands forming diamond shape, lower chest to hands, press up.'),
('Kickback', ARRAY['tricep kickback', 'DB kickback'], ARRAY['triceps'], ARRAY[], ARRAY['dumbbell', 'cable machine'], 'push', false, 'Hinge forward, upper arm parallel to floor, extend forearm back to lockout.'),

-- =============================================================================
-- CARRY PATTERN
-- =============================================================================
('Farmer Carry', ARRAY['farmer walk', 'farmers walk'], ARRAY['traps', 'forearms', 'core'], ARRAY['glutes', 'quadriceps'], ARRAY['dumbbell', 'kettlebell', 'barbell'], 'carry', true, 'Heavy weights at sides, walk tall, brace core, short controlled steps.'),
('Suitcase Carry', ARRAY['suitcase walk', 'single arm carry'], ARRAY['core', 'traps', 'forearms'], ARRAY['obliques'], ARRAY['dumbbell', 'kettlebell'], 'carry', true, 'Weight on one side only, resist lateral lean, walk tall.'),
('Overhead Carry', ARRAY['waiter walk'], ARRAY['shoulders', 'core', 'traps'], ARRAY['triceps'], ARRAY['dumbbell', 'kettlebell'], 'carry', true, 'Weight locked out overhead, core tight, walk without letting weight drift.'),
('Yoke Carry', ARRAY['yoke walk'], ARRAY['traps', 'core', 'glutes'], ARRAY['quadriceps'], ARRAY['yoke'], 'carry', true, 'Weight across upper back/shoulders, controlled fast steps.'),

-- =============================================================================
-- ROTATE PATTERN / CORE
-- =============================================================================
('Plank', ARRAY['front plank'], ARRAY['core'], ARRAY['shoulders', 'glutes'], ARRAY['bodyweight'], 'other', false, 'Forearms on floor, body straight, brace through core and glutes.'),
('Side Plank', ARRAY['lateral plank'], ARRAY['obliques', 'core'], ARRAY['shoulders', 'glutes'], ARRAY['bodyweight'], 'rotate', false, 'One forearm, stack feet, lift hip, hold position.'),
('Dead Bug', ARRAY['dead bug'], ARRAY['core'], ARRAY['hip flexors'], ARRAY['bodyweight'], 'other', false, 'Lie on back, lower opposite arm/leg while keeping low back flat.'),
('McGill Big 3 — Bird Dog', ARRAY['bird dog'], ARRAY['core', 'erectors'], ARRAY['glutes', 'shoulders'], ARRAY['bodyweight'], 'other', false, 'On all fours, extend opposite arm and leg, hold 10 sec, alternate.'),
('McGill Big 3 — Curl Up', ARRAY['mcgill curl up', 'curl up'], ARRAY['core'], ARRAY[], ARRAY['bodyweight'], 'other', false, 'Hands under low back, one knee bent, lift head and shoulders slightly.'),
('McGill Big 3 — Side Plank', ARRAY['mcgill side plank'], ARRAY['obliques', 'core'], ARRAY['glutes'], ARRAY['bodyweight'], 'rotate', false, 'Staggered feet, forearm on floor, lift hips, hold or pulse.'),
('Pallof Press', ARRAY['pallof', 'anti-rotation press'], ARRAY['core', 'obliques'], ARRAY['shoulders'], ARRAY['cable machine', 'band'], 'rotate', false, 'Cable at chest height, press straight out and return, resist rotation.'),
('Cable Woodchop', ARRAY['wood chop', 'woodchop'], ARRAY['obliques', 'core'], ARRAY['shoulders'], ARRAY['cable machine'], 'rotate', true, 'High-to-low or low-to-high rotation, pivot feet, control the rotation.'),
('Russian Twist', ARRAY['seated twist'], ARRAY['obliques'], ARRAY['core'], ARRAY['bodyweight', 'plate', 'dumbbell'], 'rotate', false, 'Seated, lean back, rotate torso side to side.'),
('Ab Wheel', ARRAY['ab roller'], ARRAY['core'], ARRAY['lats', 'shoulders'], ARRAY['ab wheel'], 'other', false, 'On knees, roll forward until torso near parallel, pull back using core.'),
('Hanging Leg Raise', ARRAY['hanging knee raise', 'HLR'], ARRAY['core', 'hip flexors'], ARRAY['lats'], ARRAY['pull-up bar'], 'other', false, 'Dead hang, raise straight legs to parallel or above, lower with control.'),
('L-Sit', ARRAY['l sit'], ARRAY['core', 'hip flexors'], ARRAY['triceps', 'shoulders'], ARRAY['parallel bars', 'bodyweight'], 'other', false, 'Support on bars or floor, legs extended parallel, hold.'),
('Cable Crunch', ARRAY['kneeling cable crunch'], ARRAY['core'], ARRAY[], ARRAY['cable machine'], 'other', false, 'Kneel below cable, rope behind head, crunch down, hold contraction.'),

-- =============================================================================
-- BACK / TRAPS / REAR DELT
-- =============================================================================
('Shrug', ARRAY['barbell shrug', 'dumbbell shrug', 'trap shrug'], ARRAY['traps'], ARRAY['forearms'], ARRAY['barbell', 'dumbbell', 'cable machine'], 'pull', false, 'Elevate shoulders toward ears, hold briefly, lower fully.'),
('Rack Pull', ARRAY['rack pull', 'partial deadlift'], ARRAY['erectors', 'traps', 'hamstrings'], ARRAY['glutes', 'lats'], ARRAY['barbell', 'rack'], 'hinge', true, 'Deadlift from pins set at knee or mid-shin height.'),
('Rear Delt Fly', ARRAY['reverse fly', 'bent over fly'], ARRAY['rear deltoid', 'rhomboids'], ARRAY['traps'], ARRAY['dumbbell', 'cable machine'], 'pull', false, 'Hinge forward, raise arms to sides in arc, squeeze shoulder blades.'),

-- =============================================================================
-- CALVES / LOWER LEG
-- =============================================================================
('Standing Calf Raise', ARRAY['calf raise'], ARRAY['calves'], ARRAY[], ARRAY['calf raise machine', 'bodyweight', 'dumbbell'], 'other', false, 'Rise onto toes fully, pause, lower heel below starting point.'),
('Seated Calf Raise', ARRAY['seated calf'], ARRAY['soleus'], ARRAY['calves'], ARRAY['seated calf raise machine', 'dumbbell'], 'other', false, 'Seated with weight on thighs, rise onto toes, full range.'),
('Donkey Calf Raise', ARRAY['donkey calf'], ARRAY['calves'], ARRAY[], ARRAY['donkey calf machine', 'bodyweight'], 'other', false, 'Hinged forward, weight on lower back/hips, raise onto toes.'),
('Tibialis Raise', ARRAY['tib raise', 'toe raise'], ARRAY['tibialis anterior'], ARRAY[], ARRAY['bodyweight', 'tib bar'], 'other', false, 'Heels on ground, raise toes toward shins as high as possible.'),

-- =============================================================================
-- CARDIO / CONDITIONING
-- =============================================================================
('Treadmill Run', ARRAY['running', 'jogging'], ARRAY['quadriceps', 'hamstrings', 'calves'], ARRAY['glutes', 'core'], ARRAY['treadmill'], 'cardio', false, 'Maintain comfortable stride, land midfoot, keep torso upright.'),
('Rowing Machine', ARRAY['erg', 'rowing', 'row machine'], ARRAY['lats', 'hamstrings', 'glutes'], ARRAY['biceps', 'core', 'quadriceps'], ARRAY['rowing machine'], 'cardio', true, 'Drive with legs first, then lean back, then pull handle to lower chest.'),
('Cycling / Bike', ARRAY['stationary bike', 'spin bike', 'cycling'], ARRAY['quadriceps', 'hamstrings', 'calves'], ARRAY['glutes', 'core'], ARRAY['bike', 'stationary bike'], 'cardio', false, 'Maintain cadence, adjust resistance, keep slight bend in knee at bottom.'),
('Jump Rope', ARRAY['skipping rope', 'jump rope'], ARRAY['calves', 'core'], ARRAY['shoulders', 'forearms'], ARRAY['jump rope'], 'cardio', false, 'Light on feet, wrists turn rope, land softly on balls of feet.'),
('Box Jump', ARRAY['box jump'], ARRAY['quadriceps', 'glutes', 'calves'], ARRAY['hamstrings', 'core'], ARRAY['box'], 'squat', true, 'Load hips, explode up, land softly on top of box with bent knees.'),
('Burpee', ARRAY['burpees'], ARRAY['quadriceps', 'chest', 'shoulders'], ARRAY['core', 'hamstrings', 'calves'], ARRAY['bodyweight'], 'cardio', true, 'Squat down, jump feet back to plank, push-up optional, jump feet forward, jump up.'),
('Battle Ropes', ARRAY['battle rope'], ARRAY['shoulders', 'core'], ARRAY['arms', 'back'], ARRAY['battle ropes'], 'cardio', false, 'Alternate or simultaneous waves, maintain slight squat, core tight.'),
('Sled Push', ARRAY['prowler push', 'sled'], ARRAY['quadriceps', 'glutes', 'calves'], ARRAY['chest', 'shoulders', 'core'], ARRAY['sled', 'prowler'], 'carry', true, 'Hands on handles, low drive angle, aggressive leg drive.'),
('Sled Pull', ARRAY['sled drag'], ARRAY['hamstrings', 'glutes'], ARRAY['back', 'core'], ARRAY['sled'], 'pull', true, 'Walk forward pulling sled behind, or face sled and row it toward you.'),
('Air Bike', ARRAY['assault bike', 'echo bike'], ARRAY['quadriceps', 'shoulders', 'core'], ARRAY['hamstrings', 'chest'], ARRAY['air bike'], 'cardio', true, 'Push and pull handles while pedaling, pace can be sprints or steady state.'),
('Stair Climber', ARRAY['stairmaster', 'step mill'], ARRAY['glutes', 'quadriceps', 'calves'], ARRAY['hamstrings', 'core'], ARRAY['stair climber machine'], 'cardio', false, 'Steady climbing pace, stand upright, full steps not just toes.'),

-- =============================================================================
-- MOBILITY / WARM-UP
-- =============================================================================
('Band Pull Apart', ARRAY['band pull-apart'], ARRAY['rear deltoid', 'rhomboids'], ARRAY['rotator cuff'], ARRAY['resistance band'], 'pull', false, 'Hold band at chest width, pull apart to full extension behind body.'),
('Cat-Cow', ARRAY['cat cow', 'spinal flexion extension'], ARRAY['erectors', 'core'], ARRAY[], ARRAY['bodyweight'], 'other', false, 'On all fours, alternate arching (cow) and rounding (cat) spine slowly.'),
('Hip Flexor Stretch', ARRAY['couch stretch', 'kneeling hip flexor'], ARRAY['hip flexors'], ARRAY['quadriceps'], ARRAY['bodyweight'], 'other', false, 'Kneeling lunge position, tuck pelvis, drive hips forward until stretch felt.'),
('World's Greatest Stretch', ARRAY['world greatest stretch'], ARRAY['hip flexors', 'thoracic spine', 'hamstrings'], ARRAY['glutes', 'core'], ARRAY['bodyweight'], 'other', false, 'Lunge forward, hand inside foot, rotate toward front leg reaching arm up.'),
('Leg Swing', ARRAY['hip swing', 'leg swings'], ARRAY['hip flexors', 'hamstrings'], ARRAY['glutes'], ARRAY['bodyweight'], 'other', false, 'Hold support, swing leg forward and back with control, progress range.'),
('Thoracic Extension', ARRAY['thoracic mob', 'foam roller thoracic'], ARRAY['thoracic spine'], ARRAY['lats', 'erectors'], ARRAY['foam roller', 'bodyweight'], 'other', false, 'Foam roller perpendicular to spine, hands behind head, extend over roller.'),
('Ankle Circles', ARRAY['ankle mobility'], ARRAY['calves', 'tibialis'], ARRAY[], ARRAY['bodyweight'], 'other', false, 'Lift foot, rotate ankle through full range both directions.'),
('Inchworm', ARRAY['walk out', 'inchworm walkout'], ARRAY['hamstrings', 'core', 'shoulders'], ARRAY['chest'], ARRAY['bodyweight'], 'other', false, 'Bend forward, walk hands out to plank, walk feet to hands, stand.'),
('Glute Activation — Clamshell', ARRAY['clamshell'], ARRAY['glutes', 'hip abductors'], ARRAY[], ARRAY['bodyweight', 'resistance band'], 'other', false, 'Lie on side, knees bent, rotate top knee up like a clamshell, keep hips still.'),
('Monster Walk', ARRAY['band monster walk', 'lateral band walk'], ARRAY['glutes', 'hip abductors'], ARRAY[], ARRAY['resistance band'], 'other', false, 'Band around ankles, squat position, walk laterally keeping tension.'),
('Foam Rolling', ARRAY['foam roll', 'self myofascial release', 'SMR'], ARRAY[], ARRAY[], ARRAY['foam roller'], 'other', false, 'Slow passes over tight areas, pause on tender spots for 30-60 seconds.'),

-- =============================================================================
-- OLYMPIC / POWER
-- =============================================================================
('Power Clean', ARRAY['clean', 'power clean'], ARRAY['glutes', 'hamstrings', 'traps'], ARRAY['quadriceps', 'core', 'shoulders'], ARRAY['barbell'], 'hinge', true, 'Pull bar explosively from floor, shrug and pull under to front rack position.'),
('Hang Clean', ARRAY['hang power clean'], ARRAY['glutes', 'hamstrings', 'traps'], ARRAY['quadriceps', 'shoulders'], ARRAY['barbell'], 'hinge', true, 'Start from hang position above knees, explosive pull and receive in front rack.'),
('Power Snatch', ARRAY['snatch'], ARRAY['glutes', 'hamstrings', 'traps', 'shoulders'], ARRAY['quadriceps', 'core'], ARRAY['barbell'], 'hinge', true, 'Wide grip, pull explosively, receive overhead with arms locked.'),
('Clean and Jerk', ARRAY['clean & jerk'], ARRAY['full body'], ARRAY[], ARRAY['barbell'], 'hinge', true, 'Clean to front rack, dip and drive bar overhead, split or squat jerk.'),
('Thruster', ARRAY['thrusters'], ARRAY['quadriceps', 'glutes', 'shoulders'], ARRAY['core', 'triceps'], ARRAY['barbell', 'dumbbell', 'kettlebell'], 'squat', true, 'Front squat into overhead press in one continuous movement.');
