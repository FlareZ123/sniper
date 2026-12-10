import Std

/-! Agent 7: exact two-contraction strong-puncture lift classification.
Every finite block is checked by ordinary kernel decide, not native_decide.
Graph-to-bitmask and one-step weak-lift interface are analytic (see manuscript).
-/
namespace MedicoDoubleLift7
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def vs4 := List.range 16
def dirs4 : List Nat := [1,2,4,8]
def vs5 := List.range 32
def dirs5 : List Nat := [1,2,4,8,16]
def has (f x : Nat) : Bool := f.testBit x
def bitMask4 (b : Nat) : Nat :=
  if b == 1 then 43690 else if b == 2 then 52428 else if b == 4 then 61680 else 65280
def bitMask5 (b : Nat) : Nat :=
  if b == 1 then 2863311530 else if b == 2 then 3435973836 else if b == 4 then 4042322160 else if b == 8 then 4278255360 else 4294901760
def iso4 (f : Nat) : Bool :=
  vs4.all fun x => !has f x ||
    let candidates := dirs4.foldl (fun m b =>
      if has f (x ^^^ b) then
        m &&& (if x &&& b != 0 then bitMask4 b else 65535 ^^^ bitMask4 b)
      else m) 65535
    f &&& candidates == (1 <<< x)
def iso5 (f : Nat) : Bool :=
  vs5.all fun x => !has f x ||
    let candidates := dirs5.foldl (fun m b =>
      if has f (x ^^^ b) then
        m &&& (if x &&& b != 0 then bitMask5 b else 4294967295 ^^^ bitMask5 b)
      else m) 4294967295
    f &&& candidates == (1 <<< x)
def boundary4 (f b : Nat) : Nat := f &&& (f >>> b) &&& (65535 ^^^ bitMask4 b)
def boundary5 (f b : Nat) : Nat := f &&& (f >>> b) &&& (4294967295 ^^^ bitMask5 b)
def am4 (f : Nat) : Bool := iso4 f && dirs4.all (fun b => iso4 (boundary4 f b))
def am5 (f : Nat) : Bool := iso5 f && dirs5.all (fun b => iso5 (boundary5 f b))
def noStrong4 (f : Nat) : Bool :=
  dirs4.all fun outside =>
    [0,outside].all fun base =>
      let face := if base == 0 then 65535 ^^^ bitMask4 outside else bitMask4 outside
      f &&& face != (face ^^^ (1 <<< base))
def liftFirst (code : Nat) : Nat :=
  ((List.range 8).filter (· != 0)).zipIdx.foldl (fun s (x,i) =>
    let t := code / (3^i) % 3 + 1
    let lo := if t &&& 1 != 0 then 1 <<< x else 0
    let hi := if t &&& 2 != 0 then 1 <<< (x+8) else 0
    s ||| lo ||| hi) 0

def firstMasks : List Nat := [64682,64698,64686,64204,64220,61168,61172,64206,61170]
def finalMasks : List Nat := [3433754784,4037725320,2865557696,4039944840,2867907776,3438324384]
def firstCheck (code : Nat) : Bool :=
  let f := liftFirst code
  !am4 f || !noStrong4 f || firstMasks.contains f

def block (p : Nat → Bool) (start : Nat) : Bool :=
  (List.range 81).all fun k => p (start+k)

def badMasks5 : List (Nat × Nat) := [
  (255,254),
  (255,253),
  (255,251),
  (255,239),
  (65280,65024),
  (65280,64768),
  (65280,64256),
  (65280,61184),
  (16711680,16646144),
  (16711680,16580608),
  (16711680,16449536),
  (16711680,15663104),
  (4278190080,4261412864),
  (4278190080,4244635648),
  (4278190080,4211081216),
  (4278190080,4009754624),
  (3855,3854),
  (3855,3853),
  (3855,3851),
  (3855,3599),
  (61680,61664),
  (61680,61648),
  (61680,61616),
  (61680,57584),
  (252641280,252575744),
  (252641280,252510208),
  (252641280,252379136),
  (252641280,235864064),
  (4042260480,4041211904),
  (4042260480,4040163328),
  (4042260480,4038066176),
  (4042260480,3773825024),
  (983055,983054),
  (983055,983053),
  (983055,983051),
  (983055,917519),
  (15728880,15728864),
  (15728880,15728848),
  (15728880,15728816),
  (15728880,14680304),
  (251662080,251661824),
  (251662080,251661568),
  (251662080,251661056),
  (251662080,234884864),
  (4026593280,4026589184),
  (4026593280,4026585088),
  (4026593280,4026576896),
  (4026593280,3758157824),
  (13107,13106),
  (13107,13105),
  (13107,13091),
  (13107,12851),
  (52428,52424),
  (52428,52420),
  (52428,52364),
  (52428,51404),
  (858980352,858914816),
  (858980352,858849280),
  (858980352,857931776),
  (858980352,842203136),
  (3435921408,3435659264),
  (3435921408,3435397120),
  (3435921408,3431727104),
  (3435921408,3368812544),
  (3342387,3342386),
  (3342387,3342385),
  (3342387,3342371),
  (3342387,3276851),
  (13369548,13369544),
  (13369548,13369540),
  (13369548,13369484),
  (13369548,13107404),
  (855651072,855650816),
  (855651072,855650560),
  (855651072,855646976),
  (855651072,838873856),
  (3422604288,3422603264),
  (3422604288,3422602240),
  (3422604288,3422587904),
  (3422604288,3355495424),
  (50529027,50529026),
  (50529027,50529025),
  (50529027,50528771),
  (50529027,50463491),
  (202116108,202116104),
  (202116108,202116100),
  (202116108,202115084),
  (202116108,201853964),
  (808464432,808464416),
  (808464432,808464400),
  (808464432,808460336),
  (808464432,807415856),
  (3233857728,3233857664),
  (3233857728,3233857600),
  (3233857728,3233841344),
  (3233857728,3229663424),
  (21845,21844),
  (21845,21841),
  (21845,21829),
  (21845,21589),
  (43690,43688),
  (43690,43682),
  (43690,43658),
  (43690,43178),
  (1431633920,1431568384),
  (1431633920,1431371776),
  (1431633920,1430585344),
  (1431633920,1414856704),
  (2863267840,2863136768),
  (2863267840,2862743552),
  (2863267840,2861170688),
  (2863267840,2829713408),
  (5570645,5570644),
  (5570645,5570641),
  (5570645,5570629),
  (5570645,5505109),
  (11141290,11141288),
  (11141290,11141282),
  (11141290,11141258),
  (11141290,11010218),
  (1426085120,1426084864),
  (1426085120,1426084096),
  (1426085120,1426081024),
  (1426085120,1409307904),
  (2852170240,2852169728),
  (2852170240,2852168192),
  (2852170240,2852162048),
  (2852170240,2818615808),
  (84215045,84215044),
  (84215045,84215041),
  (84215045,84214789),
  (84215045,84149509),
  (168430090,168430088),
  (168430090,168430082),
  (168430090,168429578),
  (168430090,168299018),
  (1347440720,1347440704),
  (1347440720,1347440656),
  (1347440720,1347436624),
  (1347440720,1346392144),
  (2694881440,2694881408),
  (2694881440,2694881312),
  (2694881440,2694873248),
  (2694881440,2692784288),
  (286331153,286331152),
  (286331153,286331137),
  (286331153,286330897),
  (286331153,286265617),
  (572662306,572662304),
  (572662306,572662274),
  (572662306,572661794),
  (572662306,572531234),
  (1145324612,1145324608),
  (1145324612,1145324548),
  (1145324612,1145323588),
  (1145324612,1145062468),
  (2290649224,2290649216),
  (2290649224,2290649096),
  (2290649224,2290647176),
  (2290649224,2290124936)]
def noBad5 (f : Nat) : Bool := badMasks5.all (fun (face,mask) => f &&& face != mask)

-- A row specifies the projected four-mask P, a fixed-one facet bit f,
-- and a missing singleton a on that facet.  Its two remaining free bits b,c
-- are chosen in both orders.  The 10-vertex weak-lift exception fixes every
-- fibre within this facet.  Outside it there are <=4 nonempty fibres.
structure Row where
  p : Nat
  f : Nat
  a : Nat
  b : Nat
  c : Nat
  deriving Repr

def rows : List Row := [
  ⟨64682,1,8,2,4⟩,
  ⟨64682,1,8,4,2⟩,
  ⟨64698,1,8,2,4⟩,
  ⟨64698,1,8,4,2⟩,
  ⟨64686,1,8,2,4⟩,
  ⟨64686,1,8,4,2⟩,
  ⟨64204,2,8,1,4⟩,
  ⟨64204,2,8,4,1⟩,
  ⟨64220,2,8,1,4⟩,
  ⟨64220,2,8,4,1⟩,
  ⟨61168,4,8,1,2⟩,
  ⟨61168,4,8,2,1⟩,
  ⟨61172,4,8,1,2⟩,
  ⟨61172,4,8,2,1⟩,
  ⟨64206,2,8,1,4⟩,
  ⟨64206,2,8,4,1⟩,
  ⟨61170,4,8,1,2⟩,
  ⟨61170,4,8,2,1⟩]
def row (i : Nat) : Row := rows[i]?.getD ⟨0,1,2,4,8⟩
def weakFace (r : Row) : Nat :=
  vs5.foldl (fun mask x =>
    if x &&& r.f != 0 &&
      ((x &&& 16 == 0 && x &&& r.b != 0) ||
       (x &&& 16 != 0 && !(x &&& r.a != 0 && x &&& r.c == 0))) then
      mask ||| (1 <<< x) else mask) 0
def outside (r : Row) : List Nat := vs4.filter fun x => has r.p x && x &&& r.f == 0
def liftSecond (r : Row) (code : Nat) : Nat :=
  (outside r).zipIdx.foldl (fun s (x,i) =>
    let t := code / (3^i) % 3 + 1
    let lo := if t &&& 1 != 0 then 1 <<< x else 0
    let hi := if t &&& 2 != 0 then 1 <<< (x+16) else 0
    s ||| lo ||| hi) (weakFace r)
def secondCheck (i code : Nat) : Bool :=
  let f := liftSecond (row i) code
  !am5 f || !noBad5 f || finalMasks.contains f

def rowValid (r : Row) : Bool :=
  r.p &&& bitMask4 r.f == bitMask4 r.f ^^^ (1 <<< (r.f ||| r.a)) &&
  (outside r).length <= 4 &&
  (r.a ||| r.b ||| r.c ||| r.f) == 15

theorem rowData : rows.all rowValid = true := by decide
theorem f0 : block firstCheck 0 = true := by decide
theorem f1 : block firstCheck 81 = true := by decide
theorem f2 : block firstCheck 162 = true := by decide
theorem f3 : block firstCheck 243 = true := by decide
theorem f4 : block firstCheck 324 = true := by decide
theorem f5 : block firstCheck 405 = true := by decide
theorem f6 : block firstCheck 486 = true := by decide
theorem f7 : block firstCheck 567 = true := by decide
theorem f8 : block firstCheck 648 = true := by decide
theorem f9 : block firstCheck 729 = true := by decide
theorem f10 : block firstCheck 810 = true := by decide
theorem f11 : block firstCheck 891 = true := by decide
theorem f12 : block firstCheck 972 = true := by decide
theorem f13 : block firstCheck 1053 = true := by decide
theorem f14 : block firstCheck 1134 = true := by decide
theorem f15 : block firstCheck 1215 = true := by decide
theorem f16 : block firstCheck 1296 = true := by decide
theorem f17 : block firstCheck 1377 = true := by decide
theorem f18 : block firstCheck 1458 = true := by decide
theorem f19 : block firstCheck 1539 = true := by decide
theorem f20 : block firstCheck 1620 = true := by decide
theorem f21 : block firstCheck 1701 = true := by decide
theorem f22 : block firstCheck 1782 = true := by decide
theorem f23 : block firstCheck 1863 = true := by decide
theorem f24 : block firstCheck 1944 = true := by decide
theorem f25 : block firstCheck 2025 = true := by decide
theorem f26 : block firstCheck 2106 = true := by decide
theorem first_complete (code : Nat) (hc : code < 2187) : firstCheck code = true := by
  have hq : code / 81 < 27 := by omega
  have hk : code % 81 < 81 := by omega
  have hs : 81 * (code / 81) + code % 81 = code := Nat.div_add_mod code 81
  have hb : block firstCheck (81 * (code / 81)) = true := by
    have H : code / 81 = 0 ∨ code / 81 = 1 ∨ code / 81 = 2 ∨ code / 81 = 3 ∨ code / 81 = 4 ∨ code / 81 = 5 ∨ code / 81 = 6 ∨ code / 81 = 7 ∨ code / 81 = 8 ∨ code / 81 = 9 ∨ code / 81 = 10 ∨ code / 81 = 11 ∨ code / 81 = 12 ∨ code / 81 = 13 ∨ code / 81 = 14 ∨ code / 81 = 15 ∨ code / 81 = 16 ∨ code / 81 = 17 ∨ code / 81 = 18 ∨ code / 81 = 19 ∨ code / 81 = 20 ∨ code / 81 = 21 ∨ code / 81 = 22 ∨ code / 81 = 23 ∨ code / 81 = 24 ∨ code / 81 = 25 ∨ code / 81 = 26 := by omega
    rcases H with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17 | h18 | h19 | h20 | h21 | h22 | h23 | h24 | h25 | h26
    · rw [h0]; exact f0
    · rw [h1]; exact f1
    · rw [h2]; exact f2
    · rw [h3]; exact f3
    · rw [h4]; exact f4
    · rw [h5]; exact f5
    · rw [h6]; exact f6
    · rw [h7]; exact f7
    · rw [h8]; exact f8
    · rw [h9]; exact f9
    · rw [h10]; exact f10
    · rw [h11]; exact f11
    · rw [h12]; exact f12
    · rw [h13]; exact f13
    · rw [h14]; exact f14
    · rw [h15]; exact f15
    · rw [h16]; exact f16
    · rw [h17]; exact f17
    · rw [h18]; exact f18
    · rw [h19]; exact f19
    · rw [h20]; exact f20
    · rw [h21]; exact f21
    · rw [h22]; exact f22
    · rw [h23]; exact f23
    · rw [h24]; exact f24
    · rw [h25]; exact f25
    · rw [h26]; exact f26
  have h := List.all_eq_true.mp hb (code % 81) (List.mem_range.mpr hk)
  change firstCheck (81 * (code / 81) + code % 81) = true at h
  rw [hs] at h
  exact h
theorem s0 : block (secondCheck 0) 0 = true := by decide
theorem s1 : block (secondCheck 1) 0 = true := by decide
theorem s2 : block (secondCheck 2) 0 = true := by decide
theorem s3 : block (secondCheck 3) 0 = true := by decide
theorem s4 : block (secondCheck 4) 0 = true := by decide
theorem s5 : block (secondCheck 5) 0 = true := by decide
theorem s6 : block (secondCheck 6) 0 = true := by decide
theorem s7 : block (secondCheck 7) 0 = true := by decide
theorem s8 : block (secondCheck 8) 0 = true := by decide
theorem s9 : block (secondCheck 9) 0 = true := by decide
theorem s10 : block (secondCheck 10) 0 = true := by decide
theorem s11 : block (secondCheck 11) 0 = true := by decide
theorem s12 : block (secondCheck 12) 0 = true := by decide
theorem s13 : block (secondCheck 13) 0 = true := by decide
theorem s14 : block (secondCheck 14) 0 = true := by decide
theorem s15 : block (secondCheck 15) 0 = true := by decide
theorem s16 : block (secondCheck 16) 0 = true := by decide
theorem s17 : block (secondCheck 17) 0 = true := by decide
theorem second_complete (i code : Nat) (hi : i < 18) (hc : code < 81) : secondCheck i code = true := by
  have hb : block (secondCheck i) 0 = true := by
    have H : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨ i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 ∨ i = 12 ∨ i = 13 ∨ i = 14 ∨ i = 15 ∨ i = 16 ∨ i = 17 := by omega
    rcases H with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17
    · rw [h0]; exact s0
    · rw [h1]; exact s1
    · rw [h2]; exact s2
    · rw [h3]; exact s3
    · rw [h4]; exact s4
    · rw [h5]; exact s5
    · rw [h6]; exact s6
    · rw [h7]; exact s7
    · rw [h8]; exact s8
    · rw [h9]; exact s9
    · rw [h10]; exact s10
    · rw [h11]; exact s11
    · rw [h12]; exact s12
    · rw [h13]; exact s13
    · rw [h14]; exact s14
    · rw [h15]; exact s15
    · rw [h16]; exact s16
    · rw [h17]; exact s17
  have h := List.all_eq_true.mp hb code (List.mem_range.mpr hc)
  simpa using h

-- All final masks really are AM, NoBad and project to the strong puncture.
def projectLow (f b : Nat) : Nat := (f ||| (f >>> b)) &&& (4294967295 ^^^ bitMask5 b)
def exactExample (f : Nat) : Bool := am5 f && noBad5 f &&
  (projectLow (projectLow f 16) 8 == 254)
theorem allSix : finalMasks.all exactExample = true := by decide

#print axioms rowData
#print axioms first_complete
#print axioms second_complete
#print axioms allSix
end MedicoDoubleLift7
