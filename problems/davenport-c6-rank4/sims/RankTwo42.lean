import Std

namespace DavenportRankTwo42

/-- Vector codes x+5y for (x,y) in F_5^2. Tensor code a+5b+25c+125d
represents T000=a, T001=b, T011=c, T111=d. -/
def cov (t x y : Nat) : Nat :=
  let a := t % 5
  let b := t / 5 % 5
  let c := t / 25 % 5
  let d := t / 125 % 5
  let p := x % 5
  let q := x / 5 % 5
  let r := y % 5
  let s := y / 5 % 5
  (a*p*r + b*(p*s+q*r) + c*q*s)%5 +
  5*((b*p*r + c*(p*s+q*r) + d*q*s)%5)

def dot (c z : Nat) : Nat := ((c%5)*(z%5)+(c/5%5)*(z/5%5))%5
def tv (t x y z : Nat) : Nat := dot (cov t x y) z

theorem cov_lt (t x y : Nat) : cov t x y < 25 := by
  simp only [cov]
  have := Nat.mod_lt ((t%5)*(x%5)*(y%5)+(t/5%5)*((x%5)*(y/5%5)+(x/5%5)*(y%5))+(t/25%5)*(x/5%5)*(y/5%5)) (by decide : 0<5)
  have := Nat.mod_lt ((t/5%5)*(x%5)*(y%5)+(t/25%5)*((x%5)*(y/5%5)+(x/5%5)*(y%5))+(t/125%5)*(x/5%5)*(y/5%5)) (by decide : 0<5)
  omega

structure Row where
  x : Nat
  y : Nat
  z : Nat
  w : Nat
  deriving DecidableEq, Repr

def Row.at (r : Row) (i : Nat) : Nat :=
  match i with
  | 0 => r.x
  | 1 => r.y
  | 2 => r.z
  | _ => r.w

def inRange (r : Row) : Prop := r.x < 25 ∧ r.y < 25 ∧ r.z < 25 ∧ r.w < 25

def g1 (t : Nat) (r : Row) : Bool :=
  tv t r.x r.y r.z == 1 && tv t r.x r.y r.w == 1 &&
  tv t r.x r.z r.w == 1 && tv t r.y r.z r.w == 1

def noTriple (r : Row) : Bool :=
  !(r.x == r.y && r.y == r.z) && !(r.x == r.y && r.y == r.w) &&
  !(r.x == r.z && r.z == r.w) && !(r.y == r.z && r.z == r.w)

def sorted (r : Row) : Bool := r.x <= r.y && r.y <= r.z && r.z <= r.w

def minFirst (r : Row) : Bool := r.x <= r.y && r.x <= r.z && r.x <= r.w

def lineTable : Array (List Nat) := #[ [],
  [1, 6, 11, 16, 21],
  [3, 8, 13, 18, 23],
  [2, 7, 12, 17, 22],
  [4, 9, 14, 19, 24],
  [5, 6, 7, 8, 9],
  [1, 5, 14, 18, 22],
  [3, 5, 12, 19, 21],
  [2, 5, 13, 16, 24],
  [4, 5, 11, 17, 23],
  [15, 16, 17, 18, 19],
  [1, 9, 12, 15, 23],
  [3, 7, 11, 15, 24],
  [2, 8, 14, 15, 21],
  [4, 6, 13, 15, 22],
  [10, 11, 12, 13, 14],
  [1, 8, 10, 17, 24],
  [3, 9, 10, 16, 22],
  [2, 6, 10, 19, 23],
  [4, 7, 10, 18, 21],
  [20, 21, 22, 23, 24],
  [1, 7, 13, 19, 20],
  [3, 6, 14, 17, 20],
  [2, 9, 11, 18, 20],
  [4, 8, 12, 16, 20] ]

theorem lineTable_check : (List.range 25).all (fun c =>
    lineTable[c]! == (List.range 25).filter (fun z => dot c z == 1)) = true := by decide

def linePts (t x y : Nat) : List Nat := lineTable[cov t x y]!

theorem linePts_eq (t x y : Nat) : linePts t x y =
    (List.range 25).filter (fun z => tv t x y z == 1) := by
  have h := List.all_eq_true.mp lineTable_check (cov t x y) (List.mem_range.mpr (cov_lt t x y))
  exact beq_iff_eq.mp h

def rows (t : Nat) : List Row :=
  (List.range 25).flatMap fun x =>
  (List.range 25).flatMap fun y =>
  (linePts t x y).flatMap fun z =>
  (linePts t x y).filterMap fun w =>
    let r : Row := ⟨x,y,z,w⟩
    if g1 t r && noTriple r then some r else none

def inds : List Nat := [0,1,2,3]

def cDomain (t : Nat) (a b : Row) (k : Nat) : List Nat :=
  (linePts t a.x (b.at k)).filter fun c =>
    inds.all fun i => tv t (a.at i) (b.at (i ^^^ k)) c == 1

def cRows (t : Nat) (a b : Row) : List Row :=
  (cDomain t a b 0).flatMap fun x =>
  (cDomain t a b 1).flatMap fun y =>
  (cDomain t a b 2).flatMap fun z =>
  (cDomain t a b 3).map fun w => ⟨x,y,z,w⟩

def g2 (t : Nat) (a b c : Row) : Bool :=
  inds.all fun k => inds.all fun i =>
    tv t (a.at i) (b.at (i ^^^ k)) (c.at k) == 1

def g3 (t : Nat) (a b c : Row) : Bool :=
  inds.all fun j => inds.all fun k =>
    ((inds.foldl (fun s i => s + tv t (a.at i) (b.at (i ^^^ j)) (c.at (i ^^^ k))) 0) % 5 == 2)

def hasWitness (t : Nat) : Bool :=
  let rs := rows t
  let as := rs.filter sorted
  let bs := rs.filter minFirst
  as.any fun a => bs.any fun b => (cRows t a b).any (g3 t a b)

/-- Literal finite enumeration coverage, independently proved rather than assumed. -/
theorem row_mem (t : Nat) (r : Row) (hr : inRange r)
    (h1 : g1 t r = true) (hn : noTriple r = true) : r ∈ rows t := by
  rcases r with ⟨x,y,z,w⟩
  rcases hr with ⟨hx,hy,hz,hw⟩
  simp only [g1, Bool.and_eq_true, beq_iff_eq] at h1
  rcases h1 with ⟨⟨⟨hxyz,hxyw⟩,hxzw⟩,hyzw⟩
  simp only [rows,List.mem_flatMap,List.mem_range,List.mem_filterMap,List.mem_filter,linePts_eq]
  refine ⟨x,hx,y,hy,z,⟨hz,?h⟩,w,⟨hw,?hw⟩,?_⟩
  · simp [hxyz]
  · simp [hxyw]
  · simp [g1,hxyz,hxyw,hxzw,hyzw,hn]

/-- The good-cross conditions put the third row into the explicitly generated product. -/
theorem crows_mem (t : Nat) (a b c : Row) (hc : inRange c)
    (h2 : g2 t a b c = true) : c ∈ cRows t a b := by
  rcases c with ⟨x,y,z,w⟩
  rcases hc with ⟨hx,hy,hz,hw⟩
  simp only [g2, List.all_eq_true] at h2
  simp only [cRows,List.mem_flatMap,List.mem_map]
  refine ⟨x,?_ ,y,?_,z,?_,w,?_,rfl⟩
  all_goals
    simp only [cDomain,List.mem_filter,linePts_eq,List.mem_range]
  · exact ⟨⟨hx,h2 0 (by decide) 0 (by decide)⟩, by
      rw [List.all_eq_true]; exact h2 0 (by decide)⟩
  · exact ⟨⟨hy,h2 1 (by decide) 0 (by decide)⟩, by
      rw [List.all_eq_true]; exact h2 1 (by decide)⟩
  · exact ⟨⟨hz,h2 2 (by decide) 0 (by decide)⟩, by
      rw [List.all_eq_true]; exact h2 2 (by decide)⟩
  · exact ⟨⟨hw,h2 3 (by decide) 0 (by decide)⟩, by
      rw [List.all_eq_true]; exact h2 3 (by decide)⟩

theorem witness_sound (t : Nat) (a b c : Row)
    (ha : inRange a) (hb : inRange b) (hc : inRange c)
    (ha1 : g1 t a = true) (hb1 : g1 t b = true)
    (han : noTriple a = true) (hbn : noTriple b = true)
    (has : sorted a = true) (hbm : minFirst b = true)
    (h2 : g2 t a b c = true) (h3 : g3 t a b c = true) :
    hasWitness t = true := by
  simp only [hasWitness,List.any_eq_true,List.mem_filter]
  exact ⟨a,⟨row_mem t a ha ha1 han,has⟩,b,⟨row_mem t b hb hb1 hbn,hbm⟩,
    c,crows_mem t a b c hc h2,h3⟩

-- All six tensor orbits are covered by explicit changes of basis.
def detNZ (u v : Nat) : Bool :=
  (u%5*(v/5%5) + 5 - (u/5%5*(v%5))%5) % 5 != 0

def changeTensor (t u v : Nat) : Nat :=
  tv t u u u + 5*tv t u u v + 25*tv t u v v + 125*tv t v v v

def orbit (t : Nat) : List Nat :=
  (List.range 25).flatMap fun u =>
  ((List.range 25).filter (detNZ u)).map fun v => changeTensor t u v

def reps : List Nat := [0,125,25,130,255,276]

def orbitUnion : List Nat := reps.flatMap orbit

def orbitBlock0 : List (Nat × Nat × Nat × Nat) := [ (0,0,1,5), (1,125,5,1), (2,125,15,1), (3,125,10,1), (4,125,20,1), (5,25,5,1), (6,25,7,1), (7,25,9,1), (8,25,6,1), (9,25,8,1), (10,25,5,2), (11,25,7,2), (12,25,9,2), (13,25,6,2), (14,25,8,2), (15,25,5,3), (16,25,7,3), (17,25,9,3), (18,25,6,3), (19,25,8,3), (20,25,5,4), (21,25,7,4), (22,25,9,4), (23,25,6,4), (24,25,8,4) ]
theorem orbitBlock0_valid : orbitBlock0.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock0_codes : orbitBlock0.map Prod.fst = (List.range 25).map (fun n => 0+n) := by decide
def orbitBlock1 : List (Nat × Nat × Nat × Nat) := [ (25,25,1,5), (26,130,5,1), (27,255,5,1), (28,255,16,6), (29,130,20,2), (30,255,2,21), (31,130,21,2), (32,25,9,10), (33,130,7,4), (34,255,7,4), (35,255,2,18), (36,255,10,21), (37,130,22,2), (38,25,6,5), (39,130,6,1), (40,255,2,12), (41,255,10,6), (42,130,22,3), (43,25,6,20), (44,130,6,4), (45,255,2,9), (46,130,21,3), (47,25,9,15), (48,130,7,1), (49,255,7,1) ]
theorem orbitBlock1_valid : orbitBlock1.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock1_codes : orbitBlock1.map Prod.fst = (List.range 25).map (fun n => 25+n) := by decide
def orbitBlock2 : List (Nat × Nat × Nat × Nat) := [ (50,25,2,5), (51,255,10,1), (52,130,15,2), (53,130,10,1), (54,255,7,6), (55,255,1,6), (56,25,7,20), (57,255,5,17), (58,130,17,3), (59,130,11,4), (60,255,1,13), (61,130,16,2), (62,130,12,4), (63,255,16,2), (64,25,8,10), (65,255,1,17), (66,130,16,3), (67,130,12,1), (68,255,16,3), (69,25,8,15), (70,255,1,24), (71,25,7,5), (72,255,5,12), (73,130,17,2), (74,130,11,1) ]
theorem orbitBlock2_valid : orbitBlock2.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock2_codes : orbitBlock2.map Prod.fst = (List.range 25).map (fun n => 50+n) := by decide
def orbitBlock3 : List (Nat × Nat × Nat × Nat) := [ (75,25,2,10), (76,255,10,2), (77,130,15,1), (78,130,10,2), (79,255,7,12), (80,255,1,9), (81,130,16,1), (82,130,12,2), (83,255,16,1), (84,25,8,5), (85,255,1,12), (86,25,7,15), (87,255,5,6), (88,130,17,1), (89,130,11,3), (90,255,1,18), (91,25,7,10), (92,255,5,21), (93,130,17,4), (94,130,11,2), (95,255,1,21), (96,130,16,4), (97,130,12,3), (98,255,16,4), (99,25,8,20) ]
theorem orbitBlock3_valid : orbitBlock3.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock3_codes : orbitBlock3.map Prod.fst = (List.range 25).map (fun n => 75+n) := by decide
def orbitBlock4 : List (Nat × Nat × Nat × Nat) := [ (100,25,1,10), (101,130,5,2), (102,255,5,2), (103,255,16,12), (104,130,20,1), (105,255,2,24), (106,255,10,12), (107,130,22,1), (108,25,6,15), (109,130,6,3), (110,255,2,17), (111,130,21,4), (112,25,9,20), (113,130,7,3), (114,255,7,3), (115,255,2,13), (116,130,21,1), (117,25,9,5), (118,130,7,2), (119,255,7,2), (120,255,2,6), (121,255,10,17), (122,130,22,4), (123,25,6,10), (124,130,6,2) ]
theorem orbitBlock4_valid : orbitBlock4.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock4_codes : orbitBlock4.map Prod.fst = (List.range 25).map (fun n => 100+n) := by decide
def orbitBlock5 : List (Nat × Nat × Nat × Nat) := [ (125,125,1,5), (126,130,21,24), (127,130,12,21), (128,130,17,24), (129,130,6,21), (130,130,1,5), (131,25,7,13), (132,276,3,19), (133,276,2,19), (134,25,8,18), (135,255,1,10), (136,276,1,7), (137,130,15,16), (138,130,10,16), (139,276,4,7), (140,255,2,10), (141,130,5,16), (142,276,3,7), (143,276,2,7), (144,130,20,16), (145,130,2,5), (146,276,1,19), (147,25,9,22), (148,25,6,7), (149,276,4,19) ]
theorem orbitBlock5_valid : orbitBlock5.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock5_codes : orbitBlock5.map Prod.fst = (List.range 25).map (fun n => 125+n) := by decide
def orbitBlock6 : List (Nat × Nat × Nat × Nat) := [ (150,25,1,7), (151,25,7,18), (152,276,16,1), (153,130,7,5), (154,276,4,10), (155,130,2,21), (156,125,5,6), (157,130,15,21), (158,130,7,24), (159,130,11,24), (160,25,5,22), (161,276,6,1), (162,276,16,19), (163,25,6,13), (164,130,6,5), (165,130,1,16), (166,276,6,7), (167,255,5,22), (168,276,2,17), (169,130,6,16), (170,255,1,22), (171,130,21,16), (172,276,3,6), (173,276,9,7), (174,130,11,16) ]
theorem orbitBlock6_valid : orbitBlock6.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock6_codes : orbitBlock6.map Prod.fst = (List.range 25).map (fun n => 150+n) := by decide
def orbitBlock7 : List (Nat × Nat × Nat × Nat) := [ (175,25,2,7), (176,276,6,19), (177,276,3,10), (178,25,6,22), (179,130,11,5), (180,255,2,22), (181,276,1,6), (182,130,22,16), (183,130,17,16), (184,276,13,7), (185,130,2,16), (186,255,10,22), (187,130,12,16), (188,276,9,6), (189,276,4,17), (190,25,5,13), (191,276,6,10), (192,130,12,5), (193,276,9,19), (194,25,8,7), (195,130,1,24), (196,130,5,21), (197,130,22,24), (198,125,10,6), (199,130,11,21) ]
theorem orbitBlock7_valid : orbitBlock7.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock7_codes : orbitBlock7.map Prod.fst = (List.range 25).map (fun n => 175+n) := by decide
def orbitBlock8 : List (Nat × Nat × Nat × Nat) := [ (200,25,2,13), (201,130,16,5), (202,25,9,7), (203,276,2,10), (204,276,13,10), (205,255,2,23), (206,276,6,17), (207,130,12,19), (208,130,7,19), (209,276,4,6), (210,130,2,19), (211,276,1,17), (212,276,16,17), (213,130,17,19), (214,255,7,10), (215,25,5,18), (216,25,7,22), (217,276,16,10), (218,130,17,5), (219,276,13,1), (220,130,1,21), (221,130,16,24), (222,125,15,6), (223,130,7,21), (224,130,20,21) ]
theorem orbitBlock8_valid : orbitBlock8.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock8_codes : orbitBlock8.map Prod.fst = (List.range 25).map (fun n => 200+n) := by decide
def orbitBlock9 : List (Nat × Nat × Nat × Nat) := [ (225,25,1,13), (226,276,1,10), (227,130,22,5), (228,276,9,10), (229,25,8,13), (230,130,2,24), (231,130,16,21), (232,130,22,21), (233,130,10,21), (234,125,20,6), (235,25,5,7), (236,130,21,5), (237,25,9,18), (238,276,9,1), (239,276,13,19), (240,130,1,19), (241,130,21,19), (242,276,3,17), (243,255,16,10), (244,276,13,6), (245,255,1,23), (246,130,16,19), (247,276,16,6), (248,276,2,6), (249,130,6,19) ]
theorem orbitBlock9_valid : orbitBlock9.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock9_codes : orbitBlock9.map Prod.fst = (List.range 25).map (fun n => 225+n) := by decide
def orbitBlock10 : List (Nat × Nat × Nat × Nat) := [ (250,125,1,15), (251,130,21,12), (252,130,12,13), (253,130,17,12), (254,130,6,13), (255,255,1,5), (256,276,1,16), (257,130,15,22), (258,130,10,22), (259,276,4,16), (260,130,2,15), (261,276,1,22), (262,25,9,11), (263,25,6,16), (264,276,4,22), (265,130,1,15), (266,25,7,9), (267,276,3,22), (268,276,2,22), (269,25,8,24), (270,255,2,5), (271,130,5,22), (272,276,3,16), (273,276,2,16), (274,130,20,22) ]
theorem orbitBlock10_valid : orbitBlock10.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock10_codes : orbitBlock10.map Prod.fst = (List.range 25).map (fun n => 250+n) := by decide
def orbitBlock11 : List (Nat × Nat × Nat × Nat) := [ (275,25,1,9), (276,276,1,5), (277,130,22,15), (278,276,9,5), (279,25,8,9), (280,25,5,16), (281,130,21,15), (282,25,9,24), (283,276,9,3), (284,276,13,22), (285,255,1,14), (286,130,16,22), (287,276,16,18), (288,276,2,18), (289,130,6,22), (290,130,2,12), (291,130,16,13), (292,130,22,13), (293,130,10,12), (294,125,20,16), (295,130,1,22), (296,130,21,22), (297,276,3,21), (298,255,16,5), (299,276,13,18) ]
theorem orbitBlock11_valid : orbitBlock11.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock11_codes : orbitBlock11.map Prod.fst = (List.range 25).map (fun n => 275+n) := by decide
def orbitBlock12 : List (Nat × Nat × Nat × Nat) := [ (300,25,2,9), (301,130,16,15), (302,25,9,16), (303,276,2,5), (304,276,13,5), (305,130,2,22), (306,276,1,21), (307,276,16,21), (308,130,17,22), (309,255,7,5), (310,130,1,13), (311,130,16,12), (312,125,15,16), (313,130,7,13), (314,130,20,12), (315,255,2,14), (316,276,6,21), (317,130,12,22), (318,130,7,22), (319,276,4,18), (320,25,5,24), (321,25,7,11), (322,276,16,5), (323,130,17,15), (324,276,13,3) ]
theorem orbitBlock12_valid : orbitBlock12.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock12_codes : orbitBlock12.map Prod.fst = (List.range 25).map (fun n => 300+n) := by decide
def orbitBlock13 : List (Nat × Nat × Nat × Nat) := [ (325,25,2,11), (326,276,6,22), (327,276,3,5), (328,25,6,11), (329,130,11,15), (330,130,2,23), (331,255,10,11), (332,130,12,23), (333,276,9,18), (334,276,4,21), (335,130,1,12), (336,130,5,12), (337,130,22,12), (338,125,10,16), (339,130,11,13), (340,255,2,11), (341,276,1,18), (342,130,22,23), (343,130,17,23), (344,276,13,16), (345,25,5,9), (346,276,6,5), (347,130,12,15), (348,276,9,22), (349,25,8,16) ]
theorem orbitBlock13_valid : orbitBlock13.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock13_codes : orbitBlock13.map Prod.fst = (List.range 25).map (fun n => 325+n) := by decide
def orbitBlock14 : List (Nat × Nat × Nat × Nat) := [ (350,25,1,11), (351,25,7,24), (352,276,16,3), (353,130,7,15), (354,276,4,5), (355,25,5,11), (356,276,6,3), (357,276,16,22), (358,25,6,9), (359,130,6,15), (360,255,1,11), (361,130,21,23), (362,276,3,18), (363,276,9,16), (364,130,11,23), (365,130,2,13), (366,125,5,16), (367,130,15,12), (368,130,7,12), (369,130,11,12), (370,130,1,23), (371,276,6,16), (372,255,5,11), (373,276,2,21), (374,130,6,23) ]
theorem orbitBlock14_valid : orbitBlock14.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock14_codes : orbitBlock14.map Prod.fst = (List.range 25).map (fun n => 350+n) := by decide
def orbitBlock15 : List (Nat × Nat × Nat × Nat) := [ (375,125,1,10), (376,130,21,18), (377,130,12,17), (378,130,17,18), (379,130,6,17), (380,255,2,20), (381,130,5,7), (382,276,3,14), (383,276,2,14), (384,130,20,7), (385,130,1,10), (386,25,7,21), (387,276,3,8), (388,276,2,8), (389,25,8,6), (390,130,2,10), (391,276,1,8), (392,25,9,19), (393,25,6,14), (394,276,4,8), (395,255,1,20), (396,276,1,14), (397,130,15,7), (398,130,10,7), (399,276,4,14) ]
theorem orbitBlock15_valid : orbitBlock15.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock15_codes : orbitBlock15.map Prod.fst = (List.range 25).map (fun n => 375+n) := by decide
def orbitBlock16 : List (Nat × Nat × Nat × Nat) := [ (400,25,1,6), (401,276,1,20), (402,130,22,10), (403,276,9,20), (404,25,8,21), (405,130,1,8), (406,130,21,8), (407,276,3,9), (408,255,16,19), (409,276,13,12), (410,130,2,18), (411,130,16,17), (412,130,22,17), (413,130,10,17), (414,125,20,11), (415,255,1,16), (416,130,16,8), (417,276,16,12), (418,276,2,12), (419,130,6,8), (420,25,5,14), (421,130,21,10), (422,25,9,6), (423,276,9,2), (424,276,13,8) ]
theorem orbitBlock16_valid : orbitBlock16.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock16_codes : orbitBlock16.map Prod.fst = (List.range 25).map (fun n => 400+n) := by decide
def orbitBlock17 : List (Nat × Nat × Nat × Nat) := [ (425,25,2,6), (426,130,16,10), (427,25,9,14), (428,276,2,20), (429,276,13,20), (430,25,5,6), (431,25,7,19), (432,276,16,20), (433,130,17,10), (434,276,13,2), (435,255,2,16), (436,276,6,9), (437,130,12,8), (438,130,7,8), (439,276,4,12), (440,130,1,17), (441,130,16,18), (442,125,15,11), (443,130,7,17), (444,130,20,17), (445,130,2,8), (446,276,1,9), (447,276,16,9), (448,130,17,8), (449,255,7,19) ]
theorem orbitBlock17_valid : orbitBlock17.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock17_codes : orbitBlock17.map Prod.fst = (List.range 25).map (fun n => 425+n) := by decide
def orbitBlock18 : List (Nat × Nat × Nat × Nat) := [ (450,25,2,14), (451,276,6,8), (452,276,3,20), (453,25,6,19), (454,130,11,10), (455,25,5,21), (456,276,6,20), (457,130,12,10), (458,276,9,8), (459,25,8,14), (460,255,2,19), (461,276,1,12), (462,130,22,7), (463,130,17,7), (464,276,13,14), (465,130,1,18), (466,130,5,17), (467,130,22,18), (468,125,10,11), (469,130,11,17), (470,130,2,7), (471,255,10,16), (472,130,12,7), (473,276,9,12), (474,276,4,9) ]
theorem orbitBlock18_valid : orbitBlock18.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock18_codes : orbitBlock18.map Prod.fst = (List.range 25).map (fun n => 450+n) := by decide
def orbitBlock19 : List (Nat × Nat × Nat × Nat) := [ (475,25,1,14), (476,25,7,6), (477,276,16,2), (478,130,7,10), (479,276,4,20), (480,130,1,7), (481,276,6,14), (482,255,5,16), (483,276,2,9), (484,130,6,7), (485,130,2,17), (486,125,5,11), (487,130,15,17), (488,130,7,18), (489,130,11,18), (490,255,1,19), (491,130,21,7), (492,276,3,12), (493,276,9,14), (494,130,11,7), (495,25,5,19), (496,276,6,2), (497,276,16,8), (498,25,6,21), (499,130,6,10) ]
theorem orbitBlock19_valid : orbitBlock19.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock19_codes : orbitBlock19.map Prod.fst = (List.range 25).map (fun n => 475+n) := by decide
def orbitBlock20 : List (Nat × Nat × Nat × Nat) := [ (500,125,1,20), (501,130,21,6), (502,130,12,9), (503,130,17,6), (504,130,6,9), (505,130,2,20), (506,276,1,11), (507,25,9,8), (508,25,6,23), (509,276,4,11), (510,255,2,15), (511,130,5,11), (512,276,3,23), (513,276,2,23), (514,130,20,11), (515,255,1,15), (516,276,1,23), (517,130,15,11), (518,130,10,11), (519,276,4,23), (520,130,1,20), (521,25,7,17), (522,276,3,11), (523,276,2,11), (524,25,8,12) ]
theorem orbitBlock20_valid : orbitBlock20.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock20_codes : orbitBlock20.map Prod.fst = (List.range 25).map (fun n => 500+n) := by decide
def orbitBlock21 : List (Nat × Nat × Nat × Nat) := [ (525,25,1,8), (526,25,7,12), (527,276,16,4), (528,130,7,20), (529,276,4,15), (530,255,1,8), (531,130,21,14), (532,276,3,24), (533,276,9,23), (534,130,11,14), (535,130,1,14), (536,276,6,23), (537,255,5,7), (538,276,2,13), (539,130,6,14), (540,25,5,8), (541,276,6,4), (542,276,16,11), (543,25,6,17), (544,130,6,20), (545,130,2,9), (546,125,5,21), (547,130,15,6), (548,130,7,6), (549,130,11,6) ]
theorem orbitBlock21_valid : orbitBlock21.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock21_codes : orbitBlock21.map Prod.fst = (List.range 25).map (fun n => 525+n) := by decide
def orbitBlock22 : List (Nat × Nat × Nat × Nat) := [ (550,25,2,8), (551,276,6,11), (552,276,3,15), (553,25,6,8), (554,130,11,20), (555,130,1,6), (556,130,5,6), (557,130,22,6), (558,125,10,21), (559,130,11,9), (560,25,5,17), (561,276,6,15), (562,130,12,20), (563,276,9,11), (564,25,8,23), (565,130,2,14), (566,255,10,7), (567,130,12,14), (568,276,9,24), (569,276,4,13), (570,255,2,8), (571,276,1,24), (572,130,22,14), (573,130,17,14), (574,276,13,23) ]
theorem orbitBlock22_valid : orbitBlock22.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock22_codes : orbitBlock22.map Prod.fst = (List.range 25).map (fun n => 550+n) := by decide
def orbitBlock23 : List (Nat × Nat × Nat × Nat) := [ (575,25,2,12), (576,130,16,20), (577,25,9,23), (578,276,2,15), (579,276,13,15), (580,130,1,9), (581,130,16,6), (582,125,15,21), (583,130,7,9), (584,130,20,6), (585,25,5,12), (586,25,7,8), (587,276,16,15), (588,130,17,20), (589,276,13,4), (590,130,2,11), (591,276,1,13), (592,276,16,13), (593,130,17,11), (594,255,7,8), (595,255,2,7), (596,276,6,13), (597,130,12,11), (598,130,7,11), (599,276,4,24) ]
theorem orbitBlock23_valid : orbitBlock23.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock23_codes : orbitBlock23.map Prod.fst = (List.range 25).map (fun n => 575+n) := by decide
def orbitBlock24 : List (Nat × Nat × Nat × Nat) := [ (600,25,1,12), (601,276,1,15), (602,130,22,20), (603,276,9,15), (604,25,8,17), (605,255,1,7), (606,130,16,11), (607,276,16,24), (608,276,2,24), (609,130,6,11), (610,130,1,11), (611,130,21,11), (612,276,3,13), (613,255,16,8), (614,276,13,24), (615,25,5,23), (616,130,21,20), (617,25,9,12), (618,276,9,4), (619,276,13,11), (620,130,2,6), (621,130,16,9), (622,130,22,9), (623,130,10,6), (624,125,20,21) ]
theorem orbitBlock24_valid : orbitBlock24.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true := by decide
theorem orbitBlock24_codes : orbitBlock24.map Prod.fst = (List.range 25).map (fun n => 600+n) := by decide
theorem orbitBlock_sound (ws : List (Nat × Nat × Nat × Nat)) (off : Nat)
    (hv : ws.all (fun (t,r,u,v) => reps.contains r && u < 25 && v < 25 && detNZ u v && changeTensor r u v == t) = true)
    (hc : ws.map Prod.fst = (List.range 25).map (fun n => off+n))
    (t : Nat) (ht : off ≤ t ∧ t < off+25) :
    ∃ r ∈ reps, ∃ u < 25, ∃ v < 25, detNZ u v = true ∧ changeTensor r u v = t := by
  have hm : t ∈ ws.map Prod.fst := by
    rw [hc,List.mem_map]
    exact ⟨t-off,List.mem_range.mpr (by omega),by omega⟩
  obtain ⟨⟨tt,r,u,v⟩,hmem,hcode⟩ := List.mem_map.mp hm
  have h := List.all_eq_true.mp hv _ hmem
  simp only [Bool.and_eq_true, List.contains_iff_mem, decide_eq_true_eq, beq_iff_eq] at h
  rcases h with ⟨⟨⟨⟨hr,hu⟩,hv⟩,hd⟩,he⟩
  exact ⟨r,hr,u,hu,v,hv,hd,he.trans hcode⟩

theorem orbit_cover (t : Nat) (ht : t < 625) :
    ∃ r ∈ reps, ∃ u < 25, ∃ v < 25, detNZ u v = true ∧ changeTensor r u v = t := by
  by_cases h0 : t < 25
  · exact orbitBlock_sound orbitBlock0 0 orbitBlock0_valid orbitBlock0_codes t (by omega)
  by_cases h1 : t < 50
  · exact orbitBlock_sound orbitBlock1 25 orbitBlock1_valid orbitBlock1_codes t (by omega)
  by_cases h2 : t < 75
  · exact orbitBlock_sound orbitBlock2 50 orbitBlock2_valid orbitBlock2_codes t (by omega)
  by_cases h3 : t < 100
  · exact orbitBlock_sound orbitBlock3 75 orbitBlock3_valid orbitBlock3_codes t (by omega)
  by_cases h4 : t < 125
  · exact orbitBlock_sound orbitBlock4 100 orbitBlock4_valid orbitBlock4_codes t (by omega)
  by_cases h5 : t < 150
  · exact orbitBlock_sound orbitBlock5 125 orbitBlock5_valid orbitBlock5_codes t (by omega)
  by_cases h6 : t < 175
  · exact orbitBlock_sound orbitBlock6 150 orbitBlock6_valid orbitBlock6_codes t (by omega)
  by_cases h7 : t < 200
  · exact orbitBlock_sound orbitBlock7 175 orbitBlock7_valid orbitBlock7_codes t (by omega)
  by_cases h8 : t < 225
  · exact orbitBlock_sound orbitBlock8 200 orbitBlock8_valid orbitBlock8_codes t (by omega)
  by_cases h9 : t < 250
  · exact orbitBlock_sound orbitBlock9 225 orbitBlock9_valid orbitBlock9_codes t (by omega)
  by_cases h10 : t < 275
  · exact orbitBlock_sound orbitBlock10 250 orbitBlock10_valid orbitBlock10_codes t (by omega)
  by_cases h11 : t < 300
  · exact orbitBlock_sound orbitBlock11 275 orbitBlock11_valid orbitBlock11_codes t (by omega)
  by_cases h12 : t < 325
  · exact orbitBlock_sound orbitBlock12 300 orbitBlock12_valid orbitBlock12_codes t (by omega)
  by_cases h13 : t < 350
  · exact orbitBlock_sound orbitBlock13 325 orbitBlock13_valid orbitBlock13_codes t (by omega)
  by_cases h14 : t < 375
  · exact orbitBlock_sound orbitBlock14 350 orbitBlock14_valid orbitBlock14_codes t (by omega)
  by_cases h15 : t < 400
  · exact orbitBlock_sound orbitBlock15 375 orbitBlock15_valid orbitBlock15_codes t (by omega)
  by_cases h16 : t < 425
  · exact orbitBlock_sound orbitBlock16 400 orbitBlock16_valid orbitBlock16_codes t (by omega)
  by_cases h17 : t < 450
  · exact orbitBlock_sound orbitBlock17 425 orbitBlock17_valid orbitBlock17_codes t (by omega)
  by_cases h18 : t < 475
  · exact orbitBlock_sound orbitBlock18 450 orbitBlock18_valid orbitBlock18_codes t (by omega)
  by_cases h19 : t < 500
  · exact orbitBlock_sound orbitBlock19 475 orbitBlock19_valid orbitBlock19_codes t (by omega)
  by_cases h20 : t < 525
  · exact orbitBlock_sound orbitBlock20 500 orbitBlock20_valid orbitBlock20_codes t (by omega)
  by_cases h21 : t < 550
  · exact orbitBlock_sound orbitBlock21 525 orbitBlock21_valid orbitBlock21_codes t (by omega)
  by_cases h22 : t < 575
  · exact orbitBlock_sound orbitBlock22 550 orbitBlock22_valid orbitBlock22_codes t (by omega)
  by_cases h23 : t < 600
  · exact orbitBlock_sound orbitBlock23 575 orbitBlock23_valid orbitBlock23_codes t (by omega)
  exact orbitBlock_sound orbitBlock24 600 orbitBlock24_valid orbitBlock24_codes t (by omega)

def aRows (t : Nat) := (rows t).filter sorted
def bRows (t : Nat) := (rows t).filter minFirst

def hasForA (t : Nat) (a : Row) (bs : List Row) : Bool :=
  bs.any fun b => (cRows t a b).any (g3 t a b)

theorem any_false_of_all (l : List Row) (f : Row → Bool)
    (h : ∀ a ∈ l, f a = false) : l.any f = false := by
  cases e : l.any f with
  | false => rfl
  | true =>
    obtain ⟨a,ha,hf⟩ := List.any_eq_true.mp e
    rw [h a ha] at hf
    contradiction


def aData25 : List Row := [
  ⟨1,5,5,6⟩,
  ⟨1,5,7,9⟩,
  ⟨1,5,8,8⟩,
  ⟨1,6,6,9⟩,
  ⟨1,6,7,8⟩,
  ⟨1,8,9,9⟩,
  ⟨1,20,20,21⟩,
  ⟨1,20,22,24⟩,
  ⟨1,20,23,23⟩,
  ⟨1,21,21,24⟩,
  ⟨1,21,22,23⟩,
  ⟨1,23,24,24⟩,
  ⟨4,10,10,14⟩,
  ⟨4,10,11,13⟩,
  ⟨4,10,12,12⟩,
  ⟨4,11,11,12⟩,
  ⟨4,11,14,14⟩,
  ⟨4,12,13,14⟩,
  ⟨4,15,15,19⟩,
  ⟨4,15,16,18⟩,
  ⟨4,15,17,17⟩,
  ⟨4,16,16,17⟩,
  ⟨4,16,19,19⟩,
  ⟨4,17,18,19⟩,
  ⟨5,5,11,21⟩,
  ⟨5,5,16,16⟩,
  ⟨5,14,14,17⟩,
  ⟨6,6,15,23⟩,
  ⟨6,14,19,21⟩,
  ⟨6,16,20,20⟩,
  ⟨6,17,17,22⟩,
  ⟨7,12,12,21⟩,
  ⟨8,8,14,18⟩,
  ⟨8,10,21,21⟩,
  ⟨9,9,10,10⟩,
  ⟨9,9,24,24⟩,
  ⟨9,14,15,15⟩,
  ⟨10,10,19,24⟩,
  ⟨11,11,16,16⟩,
  ⟨11,11,20,20⟩,
  ⟨12,19,19,20⟩,
  ⟨13,19,23,23⟩,
  ⟨15,15,24,24⟩
]

def bData25 : List Row := [
  ⟨1,5,5,6⟩,
  ⟨1,5,6,5⟩,
  ⟨1,5,7,9⟩,
  ⟨1,5,8,8⟩,
  ⟨1,5,9,7⟩,
  ⟨1,6,5,5⟩,
  ⟨1,6,6,9⟩,
  ⟨1,6,7,8⟩,
  ⟨1,6,8,7⟩,
  ⟨1,6,9,6⟩,
  ⟨1,7,5,9⟩,
  ⟨1,7,6,8⟩,
  ⟨1,7,8,6⟩,
  ⟨1,7,9,5⟩,
  ⟨1,8,5,8⟩,
  ⟨1,8,6,7⟩,
  ⟨1,8,7,6⟩,
  ⟨1,8,8,5⟩,
  ⟨1,8,9,9⟩,
  ⟨1,9,5,7⟩,
  ⟨1,9,6,6⟩,
  ⟨1,9,7,5⟩,
  ⟨1,9,8,9⟩,
  ⟨1,9,9,8⟩,
  ⟨1,20,20,21⟩,
  ⟨1,20,21,20⟩,
  ⟨1,20,22,24⟩,
  ⟨1,20,23,23⟩,
  ⟨1,20,24,22⟩,
  ⟨1,21,20,20⟩,
  ⟨1,21,21,24⟩,
  ⟨1,21,22,23⟩,
  ⟨1,21,23,22⟩,
  ⟨1,21,24,21⟩,
  ⟨1,22,20,24⟩,
  ⟨1,22,21,23⟩,
  ⟨1,22,23,21⟩,
  ⟨1,22,24,20⟩,
  ⟨1,23,20,23⟩,
  ⟨1,23,21,22⟩,
  ⟨1,23,22,21⟩,
  ⟨1,23,23,20⟩,
  ⟨1,23,24,24⟩,
  ⟨1,24,20,22⟩,
  ⟨1,24,21,21⟩,
  ⟨1,24,22,20⟩,
  ⟨1,24,23,24⟩,
  ⟨1,24,24,23⟩,
  ⟨4,10,10,14⟩,
  ⟨4,10,11,13⟩,
  ⟨4,10,12,12⟩,
  ⟨4,10,13,11⟩,
  ⟨4,10,14,10⟩,
  ⟨4,11,10,13⟩,
  ⟨4,11,11,12⟩,
  ⟨4,11,12,11⟩,
  ⟨4,11,13,10⟩,
  ⟨4,11,14,14⟩,
  ⟨4,12,10,12⟩,
  ⟨4,12,11,11⟩,
  ⟨4,12,12,10⟩,
  ⟨4,12,13,14⟩,
  ⟨4,12,14,13⟩,
  ⟨4,13,10,11⟩,
  ⟨4,13,11,10⟩,
  ⟨4,13,12,14⟩,
  ⟨4,13,14,12⟩,
  ⟨4,14,10,10⟩,
  ⟨4,14,11,14⟩,
  ⟨4,14,12,13⟩,
  ⟨4,14,13,12⟩,
  ⟨4,14,14,11⟩,
  ⟨4,15,15,19⟩,
  ⟨4,15,16,18⟩,
  ⟨4,15,17,17⟩,
  ⟨4,15,18,16⟩,
  ⟨4,15,19,15⟩,
  ⟨4,16,15,18⟩,
  ⟨4,16,16,17⟩,
  ⟨4,16,17,16⟩,
  ⟨4,16,18,15⟩,
  ⟨4,16,19,19⟩,
  ⟨4,17,15,17⟩,
  ⟨4,17,16,16⟩,
  ⟨4,17,17,15⟩,
  ⟨4,17,18,19⟩,
  ⟨4,17,19,18⟩,
  ⟨4,18,15,16⟩,
  ⟨4,18,16,15⟩,
  ⟨4,18,17,19⟩,
  ⟨4,18,19,17⟩,
  ⟨4,19,15,15⟩,
  ⟨4,19,16,19⟩,
  ⟨4,19,17,18⟩,
  ⟨4,19,18,17⟩,
  ⟨4,19,19,16⟩,
  ⟨5,5,11,21⟩,
  ⟨5,5,16,16⟩,
  ⟨5,5,21,11⟩,
  ⟨5,11,5,21⟩,
  ⟨5,11,21,5⟩,
  ⟨5,14,14,17⟩,
  ⟨5,14,17,14⟩,
  ⟨5,16,5,16⟩,
  ⟨5,16,16,5⟩,
  ⟨5,17,14,14⟩,
  ⟨5,21,5,11⟩,
  ⟨5,21,11,5⟩,
  ⟨6,6,15,23⟩,
  ⟨6,6,23,15⟩,
  ⟨6,14,19,21⟩,
  ⟨6,14,21,19⟩,
  ⟨6,15,6,23⟩,
  ⟨6,15,23,6⟩,
  ⟨6,16,20,20⟩,
  ⟨6,17,17,22⟩,
  ⟨6,17,22,17⟩,
  ⟨6,19,14,21⟩,
  ⟨6,19,21,14⟩,
  ⟨6,20,16,20⟩,
  ⟨6,20,20,16⟩,
  ⟨6,21,14,19⟩,
  ⟨6,21,19,14⟩,
  ⟨6,22,17,17⟩,
  ⟨6,23,6,15⟩,
  ⟨6,23,15,6⟩,
  ⟨7,12,12,21⟩,
  ⟨7,12,21,12⟩,
  ⟨7,21,12,12⟩,
  ⟨8,8,14,18⟩,
  ⟨8,8,18,14⟩,
  ⟨8,10,21,21⟩,
  ⟨8,14,8,18⟩,
  ⟨8,14,18,8⟩,
  ⟨8,18,8,14⟩,
  ⟨8,18,14,8⟩,
  ⟨8,21,10,21⟩,
  ⟨8,21,21,10⟩,
  ⟨9,9,10,10⟩,
  ⟨9,9,24,24⟩,
  ⟨9,10,9,10⟩,
  ⟨9,10,10,9⟩,
  ⟨9,14,15,15⟩,
  ⟨9,15,14,15⟩,
  ⟨9,15,15,14⟩,
  ⟨9,24,9,24⟩,
  ⟨9,24,24,9⟩,
  ⟨10,10,19,24⟩,
  ⟨10,10,24,19⟩,
  ⟨10,19,10,24⟩,
  ⟨10,19,24,10⟩,
  ⟨10,24,10,19⟩,
  ⟨10,24,19,10⟩,
  ⟨11,11,16,16⟩,
  ⟨11,11,20,20⟩,
  ⟨11,16,11,16⟩,
  ⟨11,16,16,11⟩,
  ⟨11,20,11,20⟩,
  ⟨11,20,20,11⟩,
  ⟨12,19,19,20⟩,
  ⟨12,19,20,19⟩,
  ⟨12,20,19,19⟩,
  ⟨13,19,23,23⟩,
  ⟨13,23,19,23⟩,
  ⟨13,23,23,19⟩,
  ⟨15,15,24,24⟩,
  ⟨15,24,15,24⟩,
  ⟨15,24,24,15⟩
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem aData25_eq : aRows 25 = aData25 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bData25_eq : bRows 25 = bData25 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_0 : hasForA 25 ⟨1,5,5,6⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_1 : hasForA 25 ⟨1,5,7,9⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_2 : hasForA 25 ⟨1,5,8,8⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_3 : hasForA 25 ⟨1,6,6,9⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_4 : hasForA 25 ⟨1,6,7,8⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_5 : hasForA 25 ⟨1,8,9,9⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_6 : hasForA 25 ⟨1,20,20,21⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_7 : hasForA 25 ⟨1,20,22,24⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_8 : hasForA 25 ⟨1,20,23,23⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_9 : hasForA 25 ⟨1,21,21,24⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_10 : hasForA 25 ⟨1,21,22,23⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_11 : hasForA 25 ⟨1,23,24,24⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_12 : hasForA 25 ⟨4,10,10,14⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_13 : hasForA 25 ⟨4,10,11,13⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_14 : hasForA 25 ⟨4,10,12,12⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_15 : hasForA 25 ⟨4,11,11,12⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_16 : hasForA 25 ⟨4,11,14,14⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_17 : hasForA 25 ⟨4,12,13,14⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_18 : hasForA 25 ⟨4,15,15,19⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_19 : hasForA 25 ⟨4,15,16,18⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_20 : hasForA 25 ⟨4,15,17,17⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_21 : hasForA 25 ⟨4,16,16,17⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_22 : hasForA 25 ⟨4,16,19,19⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_23 : hasForA 25 ⟨4,17,18,19⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_24 : hasForA 25 ⟨5,5,11,21⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_25 : hasForA 25 ⟨5,5,16,16⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_26 : hasForA 25 ⟨5,14,14,17⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_27 : hasForA 25 ⟨6,6,15,23⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_28 : hasForA 25 ⟨6,14,19,21⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_29 : hasForA 25 ⟨6,16,20,20⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_30 : hasForA 25 ⟨6,17,17,22⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_31 : hasForA 25 ⟨7,12,12,21⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_32 : hasForA 25 ⟨8,8,14,18⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_33 : hasForA 25 ⟨8,10,21,21⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_34 : hasForA 25 ⟨9,9,10,10⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_35 : hasForA 25 ⟨9,9,24,24⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_36 : hasForA 25 ⟨9,14,15,15⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_37 : hasForA 25 ⟨10,10,19,24⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_38 : hasForA 25 ⟨11,11,16,16⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_39 : hasForA 25 ⟨11,11,20,20⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_40 : hasForA 25 ⟨12,19,19,20⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_41 : hasForA 25 ⟨13,19,23,23⟩ bData25 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_25_42 : hasForA 25 ⟨15,15,24,24⟩ bData25 = false := by decide

theorem no25 : hasWitness 25 = false := by
  change (aRows 25).any (fun a => hasForA 25 a (bRows 25)) = false
  rw [aData25_eq,bData25_eq]
  apply any_false_of_all
  intro a ha
  simp only [aData25,List.mem_cons,List.mem_nil_iff,or_false] at ha
  rcases ha with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst a

  · exact no_25_0

  · exact no_25_1

  · exact no_25_2

  · exact no_25_3

  · exact no_25_4

  · exact no_25_5

  · exact no_25_6

  · exact no_25_7

  · exact no_25_8

  · exact no_25_9

  · exact no_25_10

  · exact no_25_11

  · exact no_25_12

  · exact no_25_13

  · exact no_25_14

  · exact no_25_15

  · exact no_25_16

  · exact no_25_17

  · exact no_25_18

  · exact no_25_19

  · exact no_25_20

  · exact no_25_21

  · exact no_25_22

  · exact no_25_23

  · exact no_25_24

  · exact no_25_25

  · exact no_25_26

  · exact no_25_27

  · exact no_25_28

  · exact no_25_29

  · exact no_25_30

  · exact no_25_31

  · exact no_25_32

  · exact no_25_33

  · exact no_25_34

  · exact no_25_35

  · exact no_25_36

  · exact no_25_37

  · exact no_25_38

  · exact no_25_39

  · exact no_25_40

  · exact no_25_41

  · exact no_25_42

def aData130 : List Row := [
  ⟨1,1,5,6⟩,
  ⟨1,1,7,9⟩,
  ⟨1,1,8,8⟩,
  ⟨1,6,14,14⟩,
  ⟨1,6,22,22⟩,
  ⟨1,9,19,20⟩,
  ⟨2,2,20,22⟩,
  ⟨2,2,21,21⟩,
  ⟨2,2,23,24⟩,
  ⟨2,8,21,21⟩,
  ⟨2,10,19,24⟩,
  ⟨2,14,21,21⟩,
  ⟨2,15,21,21⟩,
  ⟨3,3,20,23⟩,
  ⟨3,3,21,22⟩,
  ⟨3,3,24,24⟩,
  ⟨3,7,24,24⟩,
  ⟨3,10,16,21⟩,
  ⟨3,11,24,24⟩,
  ⟨3,15,24,24⟩,
  ⟨4,4,5,9⟩,
  ⟨4,4,6,8⟩,
  ⟨4,4,7,7⟩,
  ⟨4,6,16,20⟩,
  ⟨4,9,11,11⟩,
  ⟨4,9,23,23⟩,
  ⟨5,6,14,22⟩,
  ⟨5,9,11,23⟩,
  ⟨6,8,8,16⟩,
  ⟨6,8,20,20⟩,
  ⟨7,7,9,19⟩,
  ⟨7,7,24,24⟩,
  ⟨7,9,20,20⟩,
  ⟨7,11,24,24⟩,
  ⟨7,15,24,24⟩,
  ⟨8,8,21,21⟩,
  ⟨8,14,21,21⟩,
  ⟨8,15,21,21⟩,
  ⟨10,10,21,22⟩,
  ⟨10,10,23,24⟩,
  ⟨11,11,14,14⟩,
  ⟨11,11,24,24⟩,
  ⟨11,15,24,24⟩,
  ⟨14,14,21,21⟩,
  ⟨14,15,21,21⟩,
  ⟨15,15,21,21⟩,
  ⟨15,15,22,23⟩,
  ⟨15,15,24,24⟩,
  ⟨16,21,22,22⟩,
  ⟨19,23,23,24⟩
]

def bData130 : List Row := [
  ⟨1,1,5,6⟩,
  ⟨1,1,6,5⟩,
  ⟨1,1,7,9⟩,
  ⟨1,1,8,8⟩,
  ⟨1,1,9,7⟩,
  ⟨1,5,1,6⟩,
  ⟨1,5,6,1⟩,
  ⟨1,6,1,5⟩,
  ⟨1,6,5,1⟩,
  ⟨1,6,14,14⟩,
  ⟨1,6,22,22⟩,
  ⟨1,7,1,9⟩,
  ⟨1,7,9,1⟩,
  ⟨1,8,1,8⟩,
  ⟨1,8,8,1⟩,
  ⟨1,9,1,7⟩,
  ⟨1,9,7,1⟩,
  ⟨1,9,19,20⟩,
  ⟨1,9,20,19⟩,
  ⟨1,14,6,14⟩,
  ⟨1,14,14,6⟩,
  ⟨1,19,9,20⟩,
  ⟨1,19,20,9⟩,
  ⟨1,20,9,19⟩,
  ⟨1,20,19,9⟩,
  ⟨1,22,6,22⟩,
  ⟨1,22,22,6⟩,
  ⟨2,2,20,22⟩,
  ⟨2,2,21,21⟩,
  ⟨2,2,22,20⟩,
  ⟨2,2,23,24⟩,
  ⟨2,2,24,23⟩,
  ⟨2,8,21,21⟩,
  ⟨2,10,19,24⟩,
  ⟨2,10,24,19⟩,
  ⟨2,14,21,21⟩,
  ⟨2,15,21,21⟩,
  ⟨2,19,10,24⟩,
  ⟨2,19,24,10⟩,
  ⟨2,20,2,22⟩,
  ⟨2,20,22,2⟩,
  ⟨2,21,2,21⟩,
  ⟨2,21,8,21⟩,
  ⟨2,21,14,21⟩,
  ⟨2,21,15,21⟩,
  ⟨2,21,21,2⟩,
  ⟨2,21,21,8⟩,
  ⟨2,21,21,14⟩,
  ⟨2,21,21,15⟩,
  ⟨2,22,2,20⟩,
  ⟨2,22,20,2⟩,
  ⟨2,23,2,24⟩,
  ⟨2,23,24,2⟩,
  ⟨2,24,2,23⟩,
  ⟨2,24,10,19⟩,
  ⟨2,24,19,10⟩,
  ⟨2,24,23,2⟩,
  ⟨3,3,20,23⟩,
  ⟨3,3,21,22⟩,
  ⟨3,3,22,21⟩,
  ⟨3,3,23,20⟩,
  ⟨3,3,24,24⟩,
  ⟨3,7,24,24⟩,
  ⟨3,10,16,21⟩,
  ⟨3,10,21,16⟩,
  ⟨3,11,24,24⟩,
  ⟨3,15,24,24⟩,
  ⟨3,16,10,21⟩,
  ⟨3,16,21,10⟩,
  ⟨3,20,3,23⟩,
  ⟨3,20,23,3⟩,
  ⟨3,21,3,22⟩,
  ⟨3,21,10,16⟩,
  ⟨3,21,16,10⟩,
  ⟨3,21,22,3⟩,
  ⟨3,22,3,21⟩,
  ⟨3,22,21,3⟩,
  ⟨3,23,3,20⟩,
  ⟨3,23,20,3⟩,
  ⟨3,24,3,24⟩,
  ⟨3,24,7,24⟩,
  ⟨3,24,11,24⟩,
  ⟨3,24,15,24⟩,
  ⟨3,24,24,3⟩,
  ⟨3,24,24,7⟩,
  ⟨3,24,24,11⟩,
  ⟨3,24,24,15⟩,
  ⟨4,4,5,9⟩,
  ⟨4,4,6,8⟩,
  ⟨4,4,7,7⟩,
  ⟨4,4,8,6⟩,
  ⟨4,4,9,5⟩,
  ⟨4,5,4,9⟩,
  ⟨4,5,9,4⟩,
  ⟨4,6,4,8⟩,
  ⟨4,6,8,4⟩,
  ⟨4,6,16,20⟩,
  ⟨4,6,20,16⟩,
  ⟨4,7,4,7⟩,
  ⟨4,7,7,4⟩,
  ⟨4,8,4,6⟩,
  ⟨4,8,6,4⟩,
  ⟨4,9,4,5⟩,
  ⟨4,9,5,4⟩,
  ⟨4,9,11,11⟩,
  ⟨4,9,23,23⟩,
  ⟨4,11,9,11⟩,
  ⟨4,11,11,9⟩,
  ⟨4,16,6,20⟩,
  ⟨4,16,20,6⟩,
  ⟨4,20,6,16⟩,
  ⟨4,20,16,6⟩,
  ⟨4,23,9,23⟩,
  ⟨4,23,23,9⟩,
  ⟨5,6,14,22⟩,
  ⟨5,6,22,14⟩,
  ⟨5,9,11,23⟩,
  ⟨5,9,23,11⟩,
  ⟨5,11,9,23⟩,
  ⟨5,11,23,9⟩,
  ⟨5,14,6,22⟩,
  ⟨5,14,22,6⟩,
  ⟨5,22,6,14⟩,
  ⟨5,22,14,6⟩,
  ⟨5,23,9,11⟩,
  ⟨5,23,11,9⟩,
  ⟨6,8,8,16⟩,
  ⟨6,8,16,8⟩,
  ⟨6,8,20,20⟩,
  ⟨6,16,8,8⟩,
  ⟨6,20,8,20⟩,
  ⟨6,20,20,8⟩,
  ⟨7,7,9,19⟩,
  ⟨7,7,19,9⟩,
  ⟨7,7,24,24⟩,
  ⟨7,9,7,19⟩,
  ⟨7,9,19,7⟩,
  ⟨7,9,20,20⟩,
  ⟨7,11,24,24⟩,
  ⟨7,15,24,24⟩,
  ⟨7,19,7,9⟩,
  ⟨7,19,9,7⟩,
  ⟨7,20,9,20⟩,
  ⟨7,20,20,9⟩,
  ⟨7,24,7,24⟩,
  ⟨7,24,11,24⟩,
  ⟨7,24,15,24⟩,
  ⟨7,24,24,7⟩,
  ⟨7,24,24,11⟩,
  ⟨7,24,24,15⟩,
  ⟨8,8,21,21⟩,
  ⟨8,14,21,21⟩,
  ⟨8,15,21,21⟩,
  ⟨8,21,8,21⟩,
  ⟨8,21,14,21⟩,
  ⟨8,21,15,21⟩,
  ⟨8,21,21,8⟩,
  ⟨8,21,21,14⟩,
  ⟨8,21,21,15⟩,
  ⟨10,10,21,22⟩,
  ⟨10,10,22,21⟩,
  ⟨10,10,23,24⟩,
  ⟨10,10,24,23⟩,
  ⟨10,21,10,22⟩,
  ⟨10,21,22,10⟩,
  ⟨10,22,10,21⟩,
  ⟨10,22,21,10⟩,
  ⟨10,23,10,24⟩,
  ⟨10,23,24,10⟩,
  ⟨10,24,10,23⟩,
  ⟨10,24,23,10⟩,
  ⟨11,11,14,14⟩,
  ⟨11,11,24,24⟩,
  ⟨11,14,11,14⟩,
  ⟨11,14,14,11⟩,
  ⟨11,15,24,24⟩,
  ⟨11,24,11,24⟩,
  ⟨11,24,15,24⟩,
  ⟨11,24,24,11⟩,
  ⟨11,24,24,15⟩,
  ⟨14,14,21,21⟩,
  ⟨14,15,21,21⟩,
  ⟨14,21,14,21⟩,
  ⟨14,21,15,21⟩,
  ⟨14,21,21,14⟩,
  ⟨14,21,21,15⟩,
  ⟨15,15,21,21⟩,
  ⟨15,15,22,23⟩,
  ⟨15,15,23,22⟩,
  ⟨15,15,24,24⟩,
  ⟨15,21,15,21⟩,
  ⟨15,21,21,15⟩,
  ⟨15,22,15,23⟩,
  ⟨15,22,23,15⟩,
  ⟨15,23,15,22⟩,
  ⟨15,23,22,15⟩,
  ⟨15,24,15,24⟩,
  ⟨15,24,24,15⟩,
  ⟨16,21,22,22⟩,
  ⟨16,22,21,22⟩,
  ⟨16,22,22,21⟩,
  ⟨19,23,23,24⟩,
  ⟨19,23,24,23⟩,
  ⟨19,24,23,23⟩
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem aData130_eq : aRows 130 = aData130 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bData130_eq : bRows 130 = bData130 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_0 : hasForA 130 ⟨1,1,5,6⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_1 : hasForA 130 ⟨1,1,7,9⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_2 : hasForA 130 ⟨1,1,8,8⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_3 : hasForA 130 ⟨1,6,14,14⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_4 : hasForA 130 ⟨1,6,22,22⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_5 : hasForA 130 ⟨1,9,19,20⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_6 : hasForA 130 ⟨2,2,20,22⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_7 : hasForA 130 ⟨2,2,21,21⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_8 : hasForA 130 ⟨2,2,23,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_9 : hasForA 130 ⟨2,8,21,21⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_10 : hasForA 130 ⟨2,10,19,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_11 : hasForA 130 ⟨2,14,21,21⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_12 : hasForA 130 ⟨2,15,21,21⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_13 : hasForA 130 ⟨3,3,20,23⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_14 : hasForA 130 ⟨3,3,21,22⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_15 : hasForA 130 ⟨3,3,24,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_16 : hasForA 130 ⟨3,7,24,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_17 : hasForA 130 ⟨3,10,16,21⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_18 : hasForA 130 ⟨3,11,24,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_19 : hasForA 130 ⟨3,15,24,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_20 : hasForA 130 ⟨4,4,5,9⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_21 : hasForA 130 ⟨4,4,6,8⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_22 : hasForA 130 ⟨4,4,7,7⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_23 : hasForA 130 ⟨4,6,16,20⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_24 : hasForA 130 ⟨4,9,11,11⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_25 : hasForA 130 ⟨4,9,23,23⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_26 : hasForA 130 ⟨5,6,14,22⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_27 : hasForA 130 ⟨5,9,11,23⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_28 : hasForA 130 ⟨6,8,8,16⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_29 : hasForA 130 ⟨6,8,20,20⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_30 : hasForA 130 ⟨7,7,9,19⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_31 : hasForA 130 ⟨7,7,24,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_32 : hasForA 130 ⟨7,9,20,20⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_33 : hasForA 130 ⟨7,11,24,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_34 : hasForA 130 ⟨7,15,24,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_35 : hasForA 130 ⟨8,8,21,21⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_36 : hasForA 130 ⟨8,14,21,21⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_37 : hasForA 130 ⟨8,15,21,21⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_38 : hasForA 130 ⟨10,10,21,22⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_39 : hasForA 130 ⟨10,10,23,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_40 : hasForA 130 ⟨11,11,14,14⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_41 : hasForA 130 ⟨11,11,24,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_42 : hasForA 130 ⟨11,15,24,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_43 : hasForA 130 ⟨14,14,21,21⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_44 : hasForA 130 ⟨14,15,21,21⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_45 : hasForA 130 ⟨15,15,21,21⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_46 : hasForA 130 ⟨15,15,22,23⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_47 : hasForA 130 ⟨15,15,24,24⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_48 : hasForA 130 ⟨16,21,22,22⟩ bData130 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_130_49 : hasForA 130 ⟨19,23,23,24⟩ bData130 = false := by decide

theorem no130 : hasWitness 130 = false := by
  change (aRows 130).any (fun a => hasForA 130 a (bRows 130)) = false
  rw [aData130_eq,bData130_eq]
  apply any_false_of_all
  intro a ha
  simp only [aData130,List.mem_cons,List.mem_nil_iff,or_false] at ha
  rcases ha with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst a

  · exact no_130_0

  · exact no_130_1

  · exact no_130_2

  · exact no_130_3

  · exact no_130_4

  · exact no_130_5

  · exact no_130_6

  · exact no_130_7

  · exact no_130_8

  · exact no_130_9

  · exact no_130_10

  · exact no_130_11

  · exact no_130_12

  · exact no_130_13

  · exact no_130_14

  · exact no_130_15

  · exact no_130_16

  · exact no_130_17

  · exact no_130_18

  · exact no_130_19

  · exact no_130_20

  · exact no_130_21

  · exact no_130_22

  · exact no_130_23

  · exact no_130_24

  · exact no_130_25

  · exact no_130_26

  · exact no_130_27

  · exact no_130_28

  · exact no_130_29

  · exact no_130_30

  · exact no_130_31

  · exact no_130_32

  · exact no_130_33

  · exact no_130_34

  · exact no_130_35

  · exact no_130_36

  · exact no_130_37

  · exact no_130_38

  · exact no_130_39

  · exact no_130_40

  · exact no_130_41

  · exact no_130_42

  · exact no_130_43

  · exact no_130_44

  · exact no_130_45

  · exact no_130_46

  · exact no_130_47

  · exact no_130_48

  · exact no_130_49

def aData255 : List Row := [
  ⟨1,1,5,6⟩,
  ⟨1,1,7,9⟩,
  ⟨1,1,8,8⟩,
  ⟨1,10,18,23⟩,
  ⟨1,13,16,16⟩,
  ⟨1,14,14,20⟩,
  ⟨2,2,20,22⟩,
  ⟨2,2,21,21⟩,
  ⟨2,2,23,24⟩,
  ⟨2,8,12,12⟩,
  ⟨2,9,9,10⟩,
  ⟨2,14,18,18⟩,
  ⟨3,3,20,23⟩,
  ⟨3,3,21,22⟩,
  ⟨3,3,24,24⟩,
  ⟨3,6,6,10⟩,
  ⟨3,7,13,13⟩,
  ⟨3,11,17,17⟩,
  ⟨4,4,5,9⟩,
  ⟨4,4,6,8⟩,
  ⟨4,4,7,7⟩,
  ⟨4,10,17,22⟩,
  ⟨4,11,11,20⟩,
  ⟨4,12,19,19⟩,
  ⟨5,5,16,18⟩,
  ⟨5,5,17,19⟩,
  ⟨5,7,7,11⟩,
  ⟨5,8,8,14⟩,
  ⟨6,6,9,9⟩,
  ⟨6,6,16,22⟩,
  ⟨6,21,21,23⟩,
  ⟨7,7,17,17⟩,
  ⟨8,8,18,18⟩,
  ⟨9,9,19,23⟩,
  ⟨9,22,24,24⟩,
  ⟨10,16,24,24⟩,
  ⟨10,19,21,21⟩,
  ⟨11,11,12,16⟩,
  ⟨11,13,13,24⟩,
  ⟨11,14,15,15⟩,
  ⟨12,12,14,21⟩,
  ⟨12,12,15,15⟩,
  ⟨12,13,22,23⟩,
  ⟨13,13,15,15⟩,
  ⟨13,14,14,19⟩,
  ⟨15,17,17,24⟩,
  ⟨15,18,18,21⟩,
  ⟨16,16,19,19⟩,
  ⟨16,16,20,20⟩,
  ⟨17,18,20,20⟩,
  ⟨19,19,20,20⟩
]

def bData255 : List Row := [
  ⟨1,1,5,6⟩,
  ⟨1,1,6,5⟩,
  ⟨1,1,7,9⟩,
  ⟨1,1,8,8⟩,
  ⟨1,1,9,7⟩,
  ⟨1,5,1,6⟩,
  ⟨1,5,6,1⟩,
  ⟨1,6,1,5⟩,
  ⟨1,6,5,1⟩,
  ⟨1,7,1,9⟩,
  ⟨1,7,9,1⟩,
  ⟨1,8,1,8⟩,
  ⟨1,8,8,1⟩,
  ⟨1,9,1,7⟩,
  ⟨1,9,7,1⟩,
  ⟨1,10,18,23⟩,
  ⟨1,10,23,18⟩,
  ⟨1,13,16,16⟩,
  ⟨1,14,14,20⟩,
  ⟨1,14,20,14⟩,
  ⟨1,16,13,16⟩,
  ⟨1,16,16,13⟩,
  ⟨1,18,10,23⟩,
  ⟨1,18,23,10⟩,
  ⟨1,20,14,14⟩,
  ⟨1,23,10,18⟩,
  ⟨1,23,18,10⟩,
  ⟨2,2,20,22⟩,
  ⟨2,2,21,21⟩,
  ⟨2,2,22,20⟩,
  ⟨2,2,23,24⟩,
  ⟨2,2,24,23⟩,
  ⟨2,8,12,12⟩,
  ⟨2,9,9,10⟩,
  ⟨2,9,10,9⟩,
  ⟨2,10,9,9⟩,
  ⟨2,12,8,12⟩,
  ⟨2,12,12,8⟩,
  ⟨2,14,18,18⟩,
  ⟨2,18,14,18⟩,
  ⟨2,18,18,14⟩,
  ⟨2,20,2,22⟩,
  ⟨2,20,22,2⟩,
  ⟨2,21,2,21⟩,
  ⟨2,21,21,2⟩,
  ⟨2,22,2,20⟩,
  ⟨2,22,20,2⟩,
  ⟨2,23,2,24⟩,
  ⟨2,23,24,2⟩,
  ⟨2,24,2,23⟩,
  ⟨2,24,23,2⟩,
  ⟨3,3,20,23⟩,
  ⟨3,3,21,22⟩,
  ⟨3,3,22,21⟩,
  ⟨3,3,23,20⟩,
  ⟨3,3,24,24⟩,
  ⟨3,6,6,10⟩,
  ⟨3,6,10,6⟩,
  ⟨3,7,13,13⟩,
  ⟨3,10,6,6⟩,
  ⟨3,11,17,17⟩,
  ⟨3,13,7,13⟩,
  ⟨3,13,13,7⟩,
  ⟨3,17,11,17⟩,
  ⟨3,17,17,11⟩,
  ⟨3,20,3,23⟩,
  ⟨3,20,23,3⟩,
  ⟨3,21,3,22⟩,
  ⟨3,21,22,3⟩,
  ⟨3,22,3,21⟩,
  ⟨3,22,21,3⟩,
  ⟨3,23,3,20⟩,
  ⟨3,23,20,3⟩,
  ⟨3,24,3,24⟩,
  ⟨3,24,24,3⟩,
  ⟨4,4,5,9⟩,
  ⟨4,4,6,8⟩,
  ⟨4,4,7,7⟩,
  ⟨4,4,8,6⟩,
  ⟨4,4,9,5⟩,
  ⟨4,5,4,9⟩,
  ⟨4,5,9,4⟩,
  ⟨4,6,4,8⟩,
  ⟨4,6,8,4⟩,
  ⟨4,7,4,7⟩,
  ⟨4,7,7,4⟩,
  ⟨4,8,4,6⟩,
  ⟨4,8,6,4⟩,
  ⟨4,9,4,5⟩,
  ⟨4,9,5,4⟩,
  ⟨4,10,17,22⟩,
  ⟨4,10,22,17⟩,
  ⟨4,11,11,20⟩,
  ⟨4,11,20,11⟩,
  ⟨4,12,19,19⟩,
  ⟨4,17,10,22⟩,
  ⟨4,17,22,10⟩,
  ⟨4,19,12,19⟩,
  ⟨4,19,19,12⟩,
  ⟨4,20,11,11⟩,
  ⟨4,22,10,17⟩,
  ⟨4,22,17,10⟩,
  ⟨5,5,16,18⟩,
  ⟨5,5,17,19⟩,
  ⟨5,5,18,16⟩,
  ⟨5,5,19,17⟩,
  ⟨5,7,7,11⟩,
  ⟨5,7,11,7⟩,
  ⟨5,8,8,14⟩,
  ⟨5,8,14,8⟩,
  ⟨5,11,7,7⟩,
  ⟨5,14,8,8⟩,
  ⟨5,16,5,18⟩,
  ⟨5,16,18,5⟩,
  ⟨5,17,5,19⟩,
  ⟨5,17,19,5⟩,
  ⟨5,18,5,16⟩,
  ⟨5,18,16,5⟩,
  ⟨5,19,5,17⟩,
  ⟨5,19,17,5⟩,
  ⟨6,6,9,9⟩,
  ⟨6,6,16,22⟩,
  ⟨6,6,22,16⟩,
  ⟨6,9,6,9⟩,
  ⟨6,9,9,6⟩,
  ⟨6,16,6,22⟩,
  ⟨6,16,22,6⟩,
  ⟨6,21,21,23⟩,
  ⟨6,21,23,21⟩,
  ⟨6,22,6,16⟩,
  ⟨6,22,16,6⟩,
  ⟨6,23,21,21⟩,
  ⟨7,7,17,17⟩,
  ⟨7,17,7,17⟩,
  ⟨7,17,17,7⟩,
  ⟨8,8,18,18⟩,
  ⟨8,18,8,18⟩,
  ⟨8,18,18,8⟩,
  ⟨9,9,19,23⟩,
  ⟨9,9,23,19⟩,
  ⟨9,19,9,23⟩,
  ⟨9,19,23,9⟩,
  ⟨9,22,24,24⟩,
  ⟨9,23,9,19⟩,
  ⟨9,23,19,9⟩,
  ⟨9,24,22,24⟩,
  ⟨9,24,24,22⟩,
  ⟨10,16,24,24⟩,
  ⟨10,19,21,21⟩,
  ⟨10,21,19,21⟩,
  ⟨10,21,21,19⟩,
  ⟨10,24,16,24⟩,
  ⟨10,24,24,16⟩,
  ⟨11,11,12,16⟩,
  ⟨11,11,16,12⟩,
  ⟨11,12,11,16⟩,
  ⟨11,12,16,11⟩,
  ⟨11,13,13,24⟩,
  ⟨11,13,24,13⟩,
  ⟨11,14,15,15⟩,
  ⟨11,15,14,15⟩,
  ⟨11,15,15,14⟩,
  ⟨11,16,11,12⟩,
  ⟨11,16,12,11⟩,
  ⟨11,24,13,13⟩,
  ⟨12,12,14,21⟩,
  ⟨12,12,15,15⟩,
  ⟨12,12,21,14⟩,
  ⟨12,13,22,23⟩,
  ⟨12,13,23,22⟩,
  ⟨12,14,12,21⟩,
  ⟨12,14,21,12⟩,
  ⟨12,15,12,15⟩,
  ⟨12,15,15,12⟩,
  ⟨12,21,12,14⟩,
  ⟨12,21,14,12⟩,
  ⟨12,22,13,23⟩,
  ⟨12,22,23,13⟩,
  ⟨12,23,13,22⟩,
  ⟨12,23,22,13⟩,
  ⟨13,13,15,15⟩,
  ⟨13,14,14,19⟩,
  ⟨13,14,19,14⟩,
  ⟨13,15,13,15⟩,
  ⟨13,15,15,13⟩,
  ⟨13,19,14,14⟩,
  ⟨15,17,17,24⟩,
  ⟨15,17,24,17⟩,
  ⟨15,18,18,21⟩,
  ⟨15,18,21,18⟩,
  ⟨15,21,18,18⟩,
  ⟨15,24,17,17⟩,
  ⟨16,16,19,19⟩,
  ⟨16,16,20,20⟩,
  ⟨16,19,16,19⟩,
  ⟨16,19,19,16⟩,
  ⟨16,20,16,20⟩,
  ⟨16,20,20,16⟩,
  ⟨17,18,20,20⟩,
  ⟨17,20,18,20⟩,
  ⟨17,20,20,18⟩,
  ⟨19,19,20,20⟩,
  ⟨19,20,19,20⟩,
  ⟨19,20,20,19⟩
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem aData255_eq : aRows 255 = aData255 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bData255_eq : bRows 255 = bData255 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_0 : hasForA 255 ⟨1,1,5,6⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_1 : hasForA 255 ⟨1,1,7,9⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_2 : hasForA 255 ⟨1,1,8,8⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_3 : hasForA 255 ⟨1,10,18,23⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_4 : hasForA 255 ⟨1,13,16,16⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_5 : hasForA 255 ⟨1,14,14,20⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_6 : hasForA 255 ⟨2,2,20,22⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_7 : hasForA 255 ⟨2,2,21,21⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_8 : hasForA 255 ⟨2,2,23,24⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_9 : hasForA 255 ⟨2,8,12,12⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_10 : hasForA 255 ⟨2,9,9,10⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_11 : hasForA 255 ⟨2,14,18,18⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_12 : hasForA 255 ⟨3,3,20,23⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_13 : hasForA 255 ⟨3,3,21,22⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_14 : hasForA 255 ⟨3,3,24,24⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_15 : hasForA 255 ⟨3,6,6,10⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_16 : hasForA 255 ⟨3,7,13,13⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_17 : hasForA 255 ⟨3,11,17,17⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_18 : hasForA 255 ⟨4,4,5,9⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_19 : hasForA 255 ⟨4,4,6,8⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_20 : hasForA 255 ⟨4,4,7,7⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_21 : hasForA 255 ⟨4,10,17,22⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_22 : hasForA 255 ⟨4,11,11,20⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_23 : hasForA 255 ⟨4,12,19,19⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_24 : hasForA 255 ⟨5,5,16,18⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_25 : hasForA 255 ⟨5,5,17,19⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_26 : hasForA 255 ⟨5,7,7,11⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_27 : hasForA 255 ⟨5,8,8,14⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_28 : hasForA 255 ⟨6,6,9,9⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_29 : hasForA 255 ⟨6,6,16,22⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_30 : hasForA 255 ⟨6,21,21,23⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_31 : hasForA 255 ⟨7,7,17,17⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_32 : hasForA 255 ⟨8,8,18,18⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_33 : hasForA 255 ⟨9,9,19,23⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_34 : hasForA 255 ⟨9,22,24,24⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_35 : hasForA 255 ⟨10,16,24,24⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_36 : hasForA 255 ⟨10,19,21,21⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_37 : hasForA 255 ⟨11,11,12,16⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_38 : hasForA 255 ⟨11,13,13,24⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_39 : hasForA 255 ⟨11,14,15,15⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_40 : hasForA 255 ⟨12,12,14,21⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_41 : hasForA 255 ⟨12,12,15,15⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_42 : hasForA 255 ⟨12,13,22,23⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_43 : hasForA 255 ⟨13,13,15,15⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_44 : hasForA 255 ⟨13,14,14,19⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_45 : hasForA 255 ⟨15,17,17,24⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_46 : hasForA 255 ⟨15,18,18,21⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_47 : hasForA 255 ⟨16,16,19,19⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_48 : hasForA 255 ⟨16,16,20,20⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_49 : hasForA 255 ⟨17,18,20,20⟩ bData255 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_255_50 : hasForA 255 ⟨19,19,20,20⟩ bData255 = false := by decide

theorem no255 : hasWitness 255 = false := by
  change (aRows 255).any (fun a => hasForA 255 a (bRows 255)) = false
  rw [aData255_eq,bData255_eq]
  apply any_false_of_all
  intro a ha
  simp only [aData255,List.mem_cons,List.mem_nil_iff,or_false] at ha
  rcases ha with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst a

  · exact no_255_0

  · exact no_255_1

  · exact no_255_2

  · exact no_255_3

  · exact no_255_4

  · exact no_255_5

  · exact no_255_6

  · exact no_255_7

  · exact no_255_8

  · exact no_255_9

  · exact no_255_10

  · exact no_255_11

  · exact no_255_12

  · exact no_255_13

  · exact no_255_14

  · exact no_255_15

  · exact no_255_16

  · exact no_255_17

  · exact no_255_18

  · exact no_255_19

  · exact no_255_20

  · exact no_255_21

  · exact no_255_22

  · exact no_255_23

  · exact no_255_24

  · exact no_255_25

  · exact no_255_26

  · exact no_255_27

  · exact no_255_28

  · exact no_255_29

  · exact no_255_30

  · exact no_255_31

  · exact no_255_32

  · exact no_255_33

  · exact no_255_34

  · exact no_255_35

  · exact no_255_36

  · exact no_255_37

  · exact no_255_38

  · exact no_255_39

  · exact no_255_40

  · exact no_255_41

  · exact no_255_42

  · exact no_255_43

  · exact no_255_44

  · exact no_255_45

  · exact no_255_46

  · exact no_255_47

  · exact no_255_48

  · exact no_255_49

  · exact no_255_50

def aData276 : List Row := [
  ⟨1,5,5,9⟩,
  ⟨1,13,14,15⟩,
  ⟨1,20,20,23⟩,
  ⟨2,2,9,14⟩,
  ⟨2,2,19,24⟩,
  ⟨2,5,18,18⟩,
  ⟨2,7,13,13⟩,
  ⟨2,12,12,16⟩,
  ⟨3,3,9,9⟩,
  ⟨3,3,14,19⟩,
  ⟨3,3,24,24⟩,
  ⟨3,5,11,13⟩,
  ⟨3,8,21,21⟩,
  ⟨3,15,22,23⟩,
  ⟨4,4,6,16⟩,
  ⟨4,4,11,21⟩,
  ⟨4,5,22,24⟩,
  ⟨4,12,19,23⟩,
  ⟨4,15,15,18⟩,
  ⟨5,5,12,12⟩,
  ⟨5,5,23,23⟩,
  ⟨6,8,23,23⟩,
  ⟨7,15,15,21⟩,
  ⟨8,8,10,13⟩,
  ⟨8,8,12,14⟩,
  ⟨8,9,9,18⟩,
  ⟨9,9,23,23⟩,
  ⟨9,10,11,24⟩,
  ⟨9,12,20,20⟩,
  ⟨10,12,22,22⟩,
  ⟨11,11,15,16⟩,
  ⟨11,11,17,18⟩,
  ⟨12,12,13,13⟩,
  ⟨13,13,22,22⟩,
  ⟨13,16,18,18⟩,
  ⟨14,14,20,21⟩,
  ⟨14,14,22,22⟩,
  ⟨14,14,24,24⟩,
  ⟨16,16,20,22⟩,
  ⟨16,16,21,24⟩,
  ⟨17,20,24,24⟩,
  ⟨18,21,21,23⟩
]

def bData276 : List Row := [
  ⟨1,5,5,9⟩,
  ⟨1,5,9,5⟩,
  ⟨1,9,5,5⟩,
  ⟨1,13,14,15⟩,
  ⟨1,13,15,14⟩,
  ⟨1,14,13,15⟩,
  ⟨1,14,15,13⟩,
  ⟨1,15,13,14⟩,
  ⟨1,15,14,13⟩,
  ⟨1,20,20,23⟩,
  ⟨1,20,23,20⟩,
  ⟨1,23,20,20⟩,
  ⟨2,2,9,14⟩,
  ⟨2,2,14,9⟩,
  ⟨2,2,19,24⟩,
  ⟨2,2,24,19⟩,
  ⟨2,5,18,18⟩,
  ⟨2,7,13,13⟩,
  ⟨2,9,2,14⟩,
  ⟨2,9,14,2⟩,
  ⟨2,12,12,16⟩,
  ⟨2,12,16,12⟩,
  ⟨2,13,7,13⟩,
  ⟨2,13,13,7⟩,
  ⟨2,14,2,9⟩,
  ⟨2,14,9,2⟩,
  ⟨2,16,12,12⟩,
  ⟨2,18,5,18⟩,
  ⟨2,18,18,5⟩,
  ⟨2,19,2,24⟩,
  ⟨2,19,24,2⟩,
  ⟨2,24,2,19⟩,
  ⟨2,24,19,2⟩,
  ⟨3,3,9,9⟩,
  ⟨3,3,14,19⟩,
  ⟨3,3,19,14⟩,
  ⟨3,3,24,24⟩,
  ⟨3,5,11,13⟩,
  ⟨3,5,13,11⟩,
  ⟨3,8,21,21⟩,
  ⟨3,9,3,9⟩,
  ⟨3,9,9,3⟩,
  ⟨3,11,5,13⟩,
  ⟨3,11,13,5⟩,
  ⟨3,13,5,11⟩,
  ⟨3,13,11,5⟩,
  ⟨3,14,3,19⟩,
  ⟨3,14,19,3⟩,
  ⟨3,15,22,23⟩,
  ⟨3,15,23,22⟩,
  ⟨3,19,3,14⟩,
  ⟨3,19,14,3⟩,
  ⟨3,21,8,21⟩,
  ⟨3,21,21,8⟩,
  ⟨3,22,15,23⟩,
  ⟨3,22,23,15⟩,
  ⟨3,23,15,22⟩,
  ⟨3,23,22,15⟩,
  ⟨3,24,3,24⟩,
  ⟨3,24,24,3⟩,
  ⟨4,4,6,16⟩,
  ⟨4,4,11,21⟩,
  ⟨4,4,16,6⟩,
  ⟨4,4,21,11⟩,
  ⟨4,5,22,24⟩,
  ⟨4,5,24,22⟩,
  ⟨4,6,4,16⟩,
  ⟨4,6,16,4⟩,
  ⟨4,11,4,21⟩,
  ⟨4,11,21,4⟩,
  ⟨4,12,19,23⟩,
  ⟨4,12,23,19⟩,
  ⟨4,15,15,18⟩,
  ⟨4,15,18,15⟩,
  ⟨4,16,4,6⟩,
  ⟨4,16,6,4⟩,
  ⟨4,18,15,15⟩,
  ⟨4,19,12,23⟩,
  ⟨4,19,23,12⟩,
  ⟨4,21,4,11⟩,
  ⟨4,21,11,4⟩,
  ⟨4,22,5,24⟩,
  ⟨4,22,24,5⟩,
  ⟨4,23,12,19⟩,
  ⟨4,23,19,12⟩,
  ⟨4,24,5,22⟩,
  ⟨4,24,22,5⟩,
  ⟨5,5,12,12⟩,
  ⟨5,5,23,23⟩,
  ⟨5,12,5,12⟩,
  ⟨5,12,12,5⟩,
  ⟨5,23,5,23⟩,
  ⟨5,23,23,5⟩,
  ⟨6,8,23,23⟩,
  ⟨6,23,8,23⟩,
  ⟨6,23,23,8⟩,
  ⟨7,15,15,21⟩,
  ⟨7,15,21,15⟩,
  ⟨7,21,15,15⟩,
  ⟨8,8,10,13⟩,
  ⟨8,8,12,14⟩,
  ⟨8,8,13,10⟩,
  ⟨8,8,14,12⟩,
  ⟨8,9,9,18⟩,
  ⟨8,9,18,9⟩,
  ⟨8,10,8,13⟩,
  ⟨8,10,13,8⟩,
  ⟨8,12,8,14⟩,
  ⟨8,12,14,8⟩,
  ⟨8,13,8,10⟩,
  ⟨8,13,10,8⟩,
  ⟨8,14,8,12⟩,
  ⟨8,14,12,8⟩,
  ⟨8,18,9,9⟩,
  ⟨9,9,23,23⟩,
  ⟨9,10,11,24⟩,
  ⟨9,10,24,11⟩,
  ⟨9,11,10,24⟩,
  ⟨9,11,24,10⟩,
  ⟨9,12,20,20⟩,
  ⟨9,20,12,20⟩,
  ⟨9,20,20,12⟩,
  ⟨9,23,9,23⟩,
  ⟨9,23,23,9⟩,
  ⟨9,24,10,11⟩,
  ⟨9,24,11,10⟩,
  ⟨10,12,22,22⟩,
  ⟨10,22,12,22⟩,
  ⟨10,22,22,12⟩,
  ⟨11,11,15,16⟩,
  ⟨11,11,16,15⟩,
  ⟨11,11,17,18⟩,
  ⟨11,11,18,17⟩,
  ⟨11,15,11,16⟩,
  ⟨11,15,16,11⟩,
  ⟨11,16,11,15⟩,
  ⟨11,16,15,11⟩,
  ⟨11,17,11,18⟩,
  ⟨11,17,18,11⟩,
  ⟨11,18,11,17⟩,
  ⟨11,18,17,11⟩,
  ⟨12,12,13,13⟩,
  ⟨12,13,12,13⟩,
  ⟨12,13,13,12⟩,
  ⟨13,13,22,22⟩,
  ⟨13,16,18,18⟩,
  ⟨13,18,16,18⟩,
  ⟨13,18,18,16⟩,
  ⟨13,22,13,22⟩,
  ⟨13,22,22,13⟩,
  ⟨14,14,20,21⟩,
  ⟨14,14,21,20⟩,
  ⟨14,14,22,22⟩,
  ⟨14,14,24,24⟩,
  ⟨14,20,14,21⟩,
  ⟨14,20,21,14⟩,
  ⟨14,21,14,20⟩,
  ⟨14,21,20,14⟩,
  ⟨14,22,14,22⟩,
  ⟨14,22,22,14⟩,
  ⟨14,24,14,24⟩,
  ⟨14,24,24,14⟩,
  ⟨16,16,20,22⟩,
  ⟨16,16,21,24⟩,
  ⟨16,16,22,20⟩,
  ⟨16,16,24,21⟩,
  ⟨16,20,16,22⟩,
  ⟨16,20,22,16⟩,
  ⟨16,21,16,24⟩,
  ⟨16,21,24,16⟩,
  ⟨16,22,16,20⟩,
  ⟨16,22,20,16⟩,
  ⟨16,24,16,21⟩,
  ⟨16,24,21,16⟩,
  ⟨17,20,24,24⟩,
  ⟨17,24,20,24⟩,
  ⟨17,24,24,20⟩,
  ⟨18,21,21,23⟩,
  ⟨18,21,23,21⟩,
  ⟨18,23,21,21⟩
]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem aData276_eq : aRows 276 = aData276 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem bData276_eq : bRows 276 = bData276 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_0 : hasForA 276 ⟨1,5,5,9⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_1 : hasForA 276 ⟨1,13,14,15⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_2 : hasForA 276 ⟨1,20,20,23⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_3 : hasForA 276 ⟨2,2,9,14⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_4 : hasForA 276 ⟨2,2,19,24⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_5 : hasForA 276 ⟨2,5,18,18⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_6 : hasForA 276 ⟨2,7,13,13⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_7 : hasForA 276 ⟨2,12,12,16⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_8 : hasForA 276 ⟨3,3,9,9⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_9 : hasForA 276 ⟨3,3,14,19⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_10 : hasForA 276 ⟨3,3,24,24⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_11 : hasForA 276 ⟨3,5,11,13⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_12 : hasForA 276 ⟨3,8,21,21⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_13 : hasForA 276 ⟨3,15,22,23⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_14 : hasForA 276 ⟨4,4,6,16⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_15 : hasForA 276 ⟨4,4,11,21⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_16 : hasForA 276 ⟨4,5,22,24⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_17 : hasForA 276 ⟨4,12,19,23⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_18 : hasForA 276 ⟨4,15,15,18⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_19 : hasForA 276 ⟨5,5,12,12⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_20 : hasForA 276 ⟨5,5,23,23⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_21 : hasForA 276 ⟨6,8,23,23⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_22 : hasForA 276 ⟨7,15,15,21⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_23 : hasForA 276 ⟨8,8,10,13⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_24 : hasForA 276 ⟨8,8,12,14⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_25 : hasForA 276 ⟨8,9,9,18⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_26 : hasForA 276 ⟨9,9,23,23⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_27 : hasForA 276 ⟨9,10,11,24⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_28 : hasForA 276 ⟨9,12,20,20⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_29 : hasForA 276 ⟨10,12,22,22⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_30 : hasForA 276 ⟨11,11,15,16⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_31 : hasForA 276 ⟨11,11,17,18⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_32 : hasForA 276 ⟨12,12,13,13⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_33 : hasForA 276 ⟨13,13,22,22⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_34 : hasForA 276 ⟨13,16,18,18⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_35 : hasForA 276 ⟨14,14,20,21⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_36 : hasForA 276 ⟨14,14,22,22⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_37 : hasForA 276 ⟨14,14,24,24⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_38 : hasForA 276 ⟨16,16,20,22⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_39 : hasForA 276 ⟨16,16,21,24⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_40 : hasForA 276 ⟨17,20,24,24⟩ bData276 = false := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_276_41 : hasForA 276 ⟨18,21,21,23⟩ bData276 = false := by decide

theorem no276 : hasWitness 276 = false := by
  change (aRows 276).any (fun a => hasForA 276 a (bRows 276)) = false
  rw [aData276_eq,bData276_eq]
  apply any_false_of_all
  intro a ha
  simp only [aData276,List.mem_cons,List.mem_nil_iff,or_false] at ha
  rcases ha with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst a

  · exact no_276_0

  · exact no_276_1

  · exact no_276_2

  · exact no_276_3

  · exact no_276_4

  · exact no_276_5

  · exact no_276_6

  · exact no_276_7

  · exact no_276_8

  · exact no_276_9

  · exact no_276_10

  · exact no_276_11

  · exact no_276_12

  · exact no_276_13

  · exact no_276_14

  · exact no_276_15

  · exact no_276_16

  · exact no_276_17

  · exact no_276_18

  · exact no_276_19

  · exact no_276_20

  · exact no_276_21

  · exact no_276_22

  · exact no_276_23

  · exact no_276_24

  · exact no_276_25

  · exact no_276_26

  · exact no_276_27

  · exact no_276_28

  · exact no_276_29

  · exact no_276_30

  · exact no_276_31

  · exact no_276_32

  · exact no_276_33

  · exact no_276_34

  · exact no_276_35

  · exact no_276_36

  · exact no_276_37

  · exact no_276_38

  · exact no_276_39

  · exact no_276_40

  · exact no_276_41

theorem rankTwoRepsImpossible (t : Nat) (ht : t ∈ [25,130,255,276]) (a b c : Row)
    (ha : inRange a) (hb : inRange b) (hc : inRange c)
    (ha1 : g1 t a = true) (hb1 : g1 t b = true)
    (han : noTriple a = true) (hbn : noTriple b = true)
    (has : sorted a = true) (hbm : minFirst b = true)
    (h2 : g2 t a b c = true) (h3 : g3 t a b c = true) : False := by
  have hw := witness_sound t a b c ha hb hc ha1 hb1 han hbn has hbm h2 h3
  simp only [List.mem_cons,List.mem_nil_iff,or_false] at ht
  rcases ht with h|h|h|h <;> subst t
  · rw [no25] at hw; contradiction
  · rw [no130] at hw; contradiction
  · rw [no255] at hw; contradiction
  · rw [no276] at hw; contradiction

#print axioms orbit_cover
#print axioms rankTwoRepsImpossible
#print axioms witness_sound

end DavenportRankTwo42
