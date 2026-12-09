import Lean
set_option Elab.async false
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace RankTwoSupport13
abbrev Vec4 := Int × Int × Int × Int
def ray (k : Int) : Nat → Vec4
  | 0 => (1,0,0,0) | 1 => (0,1,0,0) | 2 => (-1,-1,k,0)
  | 3 => (0,0,1,0) | 4 => (0,0,0,1) | 5 => (0,0,-1,-1)
  | 6 => (0,0,1,1) | 7 => (0,0,2,1) | 8 => (1,0,2,1)
  | 9 => (0,-1,k+2,1) | 10 => (2,0,2,1) | 11 => (1,1,0,0)
  | _ => (0,0,0,0)
def det4 (u v w z : Vec4) : Int :=
  let (a,b,c,d) := u; let (e,f,g,h) := v; let (i,j,l,m) := w; let (n,o,p,q) := z
  (a*f-b*e)*(l*q-m*p) - (a*g-c*e)*(j*q-m*o) + (a*h-d*e)*(j*p-l*o)
  + (b*g-c*f)*(i*q-m*n) - (b*h-d*f)*(i*p-l*n) + (c*h-d*g)*(i*o-j*n)
def quads (i : Nat) : List (Nat × Nat × Nat × Nat) :=
  ((List.range 12).filter (i < ·)).flatMap fun j =>
  ((List.range 12).filter (j < ·)).flatMap fun l =>
  ((List.range 12).filter (l < ·)).map fun m => (i,j,l,m)
def d (k : Int) (q : Nat × Nat × Nat × Nat) : Int :=
  let (i,j,l,m) := q; det4 (ray k i) (ray k j) (ray k l) (ray k m)
def rootOK (q : Nat × Nat × Nat × Nat) : Bool :=
  let a := d 0 q; let b := d 1 q - a
  b == 0 || a == 0 || 2*a == b || a == b || a == 2*b
def rootsChunk (i : Nat) : Bool := (quads i).all rootOK
theorem roots_0 : rootsChunk 0 = true := by decide +kernel
theorem roots_1 : rootsChunk 1 = true := by decide +kernel
theorem roots_2 : rootsChunk 2 = true := by decide +kernel
theorem roots_3 : rootsChunk 3 = true := by decide +kernel
theorem roots_4 : rootsChunk 4 = true := by decide +kernel
theorem roots_5 : rootsChunk 5 = true := by decide +kernel
theorem roots_6 : rootsChunk 6 = true := by decide +kernel
theorem roots_7 : rootsChunk 7 = true := by decide +kernel
theorem roots_8 : rootsChunk 8 = true := by decide +kernel
theorem roots_9 : rootsChunk 9 = true := by decide +kernel
theorem roots_10 : rootsChunk 10 = true := by decide +kernel
theorem roots_11 : rootsChunk 11 = true := by decide +kernel

-- A rank table packs 64 entries of three bits into each integer. A good
-- table packs 64 Boolean entries per integer. Neither table is trusted:
-- all 4096 local recurrence and coloop checks are kernel-checked below.
def bits (m : Nat) := (List.range 12).filter fun i => m.testBit i
def rankAt (r : List Nat) (s : Nat) : Nat := ((r.getD (s/64) 0) >>> (3*(s%64))) &&& 7
def goodAt (g : List Nat) (s : Nat) : Bool := (g.getD (s/64) 0).testBit (s%64)
def detMask (k : Int) (s : Nat) : Int := match bits s with
  | [i,j,l,m] => d k (i,j,l,m)
  | _ => 0
def rankOK (k : Int) (r : List Nat) (s : Nat) : Bool :=
  let bs := bits s; let p := bs.length; let h := rankAt r s
  if s == 0 then h == 0 else
  h <= 4 && h <= p &&
  (if p == 4 then (h == 4) == (detMask k s != 0)
   else if p < 4 then (h == p) == ((List.range 12).any fun i =>
      !s.testBit i && rankAt r (s ||| (2^i)) == p+1)
   else true) &&
  (h == p || h == bs.foldl (fun m i => max m (rankAt r (s ^^^ (2^i)))) 0)
def goodOK (r g : List Nat) (s : Nat) : Bool :=
  goodAt g s == (s != 0 && (bits s).all fun i => rankAt r s == rankAt r (s ^^^ (2^i)))
def adj (i : Nat) : Nat :=
  ([386, 513, 3328, 80, 1928, 1984, 40, 3121, 2101, 2098, 180, 900] : List Nat).getD i 0
def neigh (s : Nat) := (bits s).foldl (fun a i => a ||| adj i) 0
def grow (s : Nat) (p : Nat × Nat) : Nat × Nat :=
  (p.1 ||| (neigh p.2 &&& s), p.2 ||| (neigh p.1 &&& s))
def floodAux : Nat → Nat → (Nat × Nat) → Nat × Nat
  | 0, _, p => p
  | n+1, s, p => let q := grow s p; if q == p then p else floodAux n s q
def flood (s i : Nat) := floodAux 12 s (2^i,0)
def comps : Nat → Nat → Nat → Option (List (Nat × Nat))
  | 0, _, left => if left == 0 then some [] else none
  | n+1, s, left =>
    if left == 0 then some [] else
    let p := flood s ((bits left).headD 0)
    if p.1 &&& p.2 != 0 then none else do
      let ps ← comps n s (left &&& (4095 ^^^ (p.1 ||| p.2)))
      return p :: ps
-- Every possible perpendicular-axis class is a union of some components,
-- independently choosing the orientation of each component's bipartition.
def classes (ps : List (Nat × Nat)) : List (Nat × Nat) :=
  ps.foldl (fun acc (a,b) => acc.flatMap fun (c,d) =>
    [(c,d),(c ||| a,d ||| b),(c ||| b,d ||| a)]) [(0,0)]
def cover (g : List Nat) (s : Nat) (ps : List (Nat × Nat)) : Nat :=
  (classes ps).foldl (fun m (a,b) =>
    if goodAt g (s ^^^ a) && goodAt g (s ^^^ b) then m ||| a ||| b else m) 0
def admissible (g : List Nat) (s : Nat) : Bool := goodAt g s &&
  match comps 12 s s with
  | none => false
  | some ps => cover g s ps == s
def chunk (k : Int) (r g : List Nat) (n : Nat) : Bool :=
  (List.range 64).all fun i =>
    let s := 64*n+i
    rankOK k r s && goodOK r g s &&
      admissible g s == (s == 1615 || s == 3663)
def genericRanks : List Nat := [3585355095042939980830718508121249731857525183422294201416, 3585355095042939980830718508121249731941853156330680723089, 3585355095042939980830742244324141867937545818943393736337, 3585355095042939980830742244324141867937545818943394035930, 3586911910063844462215663114019893296722777863429724939921, 3586911910063844462215663114019893296723949080877628274906, 3586911910063844462215663443688277518577857807614005589714, 3586911910063844462215663443688277518577857807614005627163, 3586890957975122844585873263334249922531003531660622669457, 3586890957975122844585873263334249922532158986508890683610, 3586890957975122844585873588565857043587264808006806780122, 3586890957975122844585873588565857043587264808006806816995, 3586915277363817579334736488663741845402058787324420794586, 3586915277363817579334736488663741845403211990372740905251, 3586915277363817579334736813261523666344203111122305399067, 3586915277363817579334736813261523666344203111122305435940, 3586911910063844462215663114019893296722777863429724939921, 3586911910063844462215663114019893296723949080877628274906, 3586911910063844462215663443688277518577857807614005589714, 3586911910063844462215663443688277518577857807614005627163, 3586911910063844462215663443688277518577857807614005589714, 3586911910063844462215663443688277518577857807614005627163, 3586911910063844462215663443688277518577857807614005589714, 3586911910063844462215663443688277518577857807614005627163, 3586915277363817579334736813182295503829938492053767960794, 3586915277363817579334736813182295503829938773528761485603, 3586915277363817579334736813261523666344203111122305399067, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305399067, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305399067, 3586915277363817579334736813261523666344203111122305435940, 3585382407587166375241003973403107773419766640993194845329, 3585382407587166375241003973403107773419931344065281537754, 3585382407587166375241004019751582844264568836288492484314, 3585382407587166375241004019751582844264568836288492484899, 3586915277363817579334736813182295503829938491985048516314, 3586915277363817579334736813182295503829938773528761485603, 3586915277363817579334736813261523666344203111122305435355, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813182295503829938491985048516314, 3586915277363817579334736813182295503829938773528761485603, 3586915277363817579334736813261523666344203111122305435939, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111053569177891, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813182295503829938491985048516314, 3586915277363817579334736813182295503829938773528761485603, 3586915277363817579334736813261523666344203111122305435355, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435355, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435355, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435939, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940]
def genericGood : List Nat := [9331458427911700480, 9331599171867639808, 9331882291816824832, 9331882291816923520, 14033993247114657792, 14033993247119032960, 14033993521996808194, 14033993530586874560, 11863788190823350272, 11863788190825751680, 11863788208003515424, 11863788345444574340, 17935841190717458448, 17935841259711686792, 17940362657681426464, 17940362795123538120, 14033993247114657792, 14033993247119032960, 14033993521996808194, 14033993530586874560, 14106333690539851778, 14106333699129983936, 14106333690539851779, 14106333703424951232, 17940362657681426464, 17940362795123538120, 17940362657681426480, 17940362863843014856, 18229723349033733152, 18229723486475844812, 18229723349033733168, 18229723555195321548, 10993286690411417608, 10993445057005092864, 10995706237027352576, 10995706237027915920, 17072280738245640192, 17072280738246487264, 17072280738245697548, 17072280789786094816, 16927600401159553024, 16927600401160268512, 16927600444109941440, 16927600444109941482, 18446725308711082368, 18446744000695103214, 18446744073709547200, 18446744073709551615, 17072280738245640192, 17072280738246487264, 17072280738245697548, 17072280789786094816, 18229723503654920204, 18229723555195321584, 18229723503654924300, 18229723555195321584, 18446744069414514368, 18446744069414584318, 18446744073709551552, 18446744073709551615, 18446744073709547200, 18446744073709551615, 18446744073709551552, 18446744073709551615]
theorem generic_0 : chunk (2) genericRanks genericGood 0 = true := by decide +kernel
theorem generic_1 : chunk (2) genericRanks genericGood 1 = true := by decide +kernel
theorem generic_2 : chunk (2) genericRanks genericGood 2 = true := by decide +kernel
theorem generic_3 : chunk (2) genericRanks genericGood 3 = true := by decide +kernel
theorem generic_4 : chunk (2) genericRanks genericGood 4 = true := by decide +kernel
theorem generic_5 : chunk (2) genericRanks genericGood 5 = true := by decide +kernel
theorem generic_6 : chunk (2) genericRanks genericGood 6 = true := by decide +kernel
theorem generic_7 : chunk (2) genericRanks genericGood 7 = true := by decide +kernel
theorem generic_8 : chunk (2) genericRanks genericGood 8 = true := by decide +kernel
theorem generic_9 : chunk (2) genericRanks genericGood 9 = true := by decide +kernel
theorem generic_10 : chunk (2) genericRanks genericGood 10 = true := by decide +kernel
theorem generic_11 : chunk (2) genericRanks genericGood 11 = true := by decide +kernel
theorem generic_12 : chunk (2) genericRanks genericGood 12 = true := by decide +kernel
theorem generic_13 : chunk (2) genericRanks genericGood 13 = true := by decide +kernel
theorem generic_14 : chunk (2) genericRanks genericGood 14 = true := by decide +kernel
theorem generic_15 : chunk (2) genericRanks genericGood 15 = true := by decide +kernel
theorem generic_16 : chunk (2) genericRanks genericGood 16 = true := by decide +kernel
theorem generic_17 : chunk (2) genericRanks genericGood 17 = true := by decide +kernel
theorem generic_18 : chunk (2) genericRanks genericGood 18 = true := by decide +kernel
theorem generic_19 : chunk (2) genericRanks genericGood 19 = true := by decide +kernel
theorem generic_20 : chunk (2) genericRanks genericGood 20 = true := by decide +kernel
theorem generic_21 : chunk (2) genericRanks genericGood 21 = true := by decide +kernel
theorem generic_22 : chunk (2) genericRanks genericGood 22 = true := by decide +kernel
theorem generic_23 : chunk (2) genericRanks genericGood 23 = true := by decide +kernel
theorem generic_24 : chunk (2) genericRanks genericGood 24 = true := by decide +kernel
theorem generic_25 : chunk (2) genericRanks genericGood 25 = true := by decide +kernel
theorem generic_26 : chunk (2) genericRanks genericGood 26 = true := by decide +kernel
theorem generic_27 : chunk (2) genericRanks genericGood 27 = true := by decide +kernel
theorem generic_28 : chunk (2) genericRanks genericGood 28 = true := by decide +kernel
theorem generic_29 : chunk (2) genericRanks genericGood 29 = true := by decide +kernel
theorem generic_30 : chunk (2) genericRanks genericGood 30 = true := by decide +kernel
theorem generic_31 : chunk (2) genericRanks genericGood 31 = true := by decide +kernel
theorem generic_32 : chunk (2) genericRanks genericGood 32 = true := by decide +kernel
theorem generic_33 : chunk (2) genericRanks genericGood 33 = true := by decide +kernel
theorem generic_34 : chunk (2) genericRanks genericGood 34 = true := by decide +kernel
theorem generic_35 : chunk (2) genericRanks genericGood 35 = true := by decide +kernel
theorem generic_36 : chunk (2) genericRanks genericGood 36 = true := by decide +kernel
theorem generic_37 : chunk (2) genericRanks genericGood 37 = true := by decide +kernel
theorem generic_38 : chunk (2) genericRanks genericGood 38 = true := by decide +kernel
theorem generic_39 : chunk (2) genericRanks genericGood 39 = true := by decide +kernel
theorem generic_40 : chunk (2) genericRanks genericGood 40 = true := by decide +kernel
theorem generic_41 : chunk (2) genericRanks genericGood 41 = true := by decide +kernel
theorem generic_42 : chunk (2) genericRanks genericGood 42 = true := by decide +kernel
theorem generic_43 : chunk (2) genericRanks genericGood 43 = true := by decide +kernel
theorem generic_44 : chunk (2) genericRanks genericGood 44 = true := by decide +kernel
theorem generic_45 : chunk (2) genericRanks genericGood 45 = true := by decide +kernel
theorem generic_46 : chunk (2) genericRanks genericGood 46 = true := by decide +kernel
theorem generic_47 : chunk (2) genericRanks genericGood 47 = true := by decide +kernel
theorem generic_48 : chunk (2) genericRanks genericGood 48 = true := by decide +kernel
theorem generic_49 : chunk (2) genericRanks genericGood 49 = true := by decide +kernel
theorem generic_50 : chunk (2) genericRanks genericGood 50 = true := by decide +kernel
theorem generic_51 : chunk (2) genericRanks genericGood 51 = true := by decide +kernel
theorem generic_52 : chunk (2) genericRanks genericGood 52 = true := by decide +kernel
theorem generic_53 : chunk (2) genericRanks genericGood 53 = true := by decide +kernel
theorem generic_54 : chunk (2) genericRanks genericGood 54 = true := by decide +kernel
theorem generic_55 : chunk (2) genericRanks genericGood 55 = true := by decide +kernel
theorem generic_56 : chunk (2) genericRanks genericGood 56 = true := by decide +kernel
theorem generic_57 : chunk (2) genericRanks genericGood 57 = true := by decide +kernel
theorem generic_58 : chunk (2) genericRanks genericGood 58 = true := by decide +kernel
theorem generic_59 : chunk (2) genericRanks genericGood 59 = true := by decide +kernel
theorem generic_60 : chunk (2) genericRanks genericGood 60 = true := by decide +kernel
theorem generic_61 : chunk (2) genericRanks genericGood 61 = true := by decide +kernel
theorem generic_62 : chunk (2) genericRanks genericGood 62 = true := by decide +kernel
theorem generic_63 : chunk (2) genericRanks genericGood 63 = true := by decide +kernel
theorem generic_all : (List.range 64).map (chunk (2) genericRanks genericGood) = List.replicate 64 true := by
  change [chunk (2) genericRanks genericGood 0, chunk (2) genericRanks genericGood 1, chunk (2) genericRanks genericGood 2, chunk (2) genericRanks genericGood 3, chunk (2) genericRanks genericGood 4, chunk (2) genericRanks genericGood 5, chunk (2) genericRanks genericGood 6, chunk (2) genericRanks genericGood 7, chunk (2) genericRanks genericGood 8, chunk (2) genericRanks genericGood 9, chunk (2) genericRanks genericGood 10, chunk (2) genericRanks genericGood 11, chunk (2) genericRanks genericGood 12, chunk (2) genericRanks genericGood 13, chunk (2) genericRanks genericGood 14, chunk (2) genericRanks genericGood 15, chunk (2) genericRanks genericGood 16, chunk (2) genericRanks genericGood 17, chunk (2) genericRanks genericGood 18, chunk (2) genericRanks genericGood 19, chunk (2) genericRanks genericGood 20, chunk (2) genericRanks genericGood 21, chunk (2) genericRanks genericGood 22, chunk (2) genericRanks genericGood 23, chunk (2) genericRanks genericGood 24, chunk (2) genericRanks genericGood 25, chunk (2) genericRanks genericGood 26, chunk (2) genericRanks genericGood 27, chunk (2) genericRanks genericGood 28, chunk (2) genericRanks genericGood 29, chunk (2) genericRanks genericGood 30, chunk (2) genericRanks genericGood 31, chunk (2) genericRanks genericGood 32, chunk (2) genericRanks genericGood 33, chunk (2) genericRanks genericGood 34, chunk (2) genericRanks genericGood 35, chunk (2) genericRanks genericGood 36, chunk (2) genericRanks genericGood 37, chunk (2) genericRanks genericGood 38, chunk (2) genericRanks genericGood 39, chunk (2) genericRanks genericGood 40, chunk (2) genericRanks genericGood 41, chunk (2) genericRanks genericGood 42, chunk (2) genericRanks genericGood 43, chunk (2) genericRanks genericGood 44, chunk (2) genericRanks genericGood 45, chunk (2) genericRanks genericGood 46, chunk (2) genericRanks genericGood 47, chunk (2) genericRanks genericGood 48, chunk (2) genericRanks genericGood 49, chunk (2) genericRanks genericGood 50, chunk (2) genericRanks genericGood 51, chunk (2) genericRanks genericGood 52, chunk (2) genericRanks genericGood 53, chunk (2) genericRanks genericGood 54, chunk (2) genericRanks genericGood 55, chunk (2) genericRanks genericGood 56, chunk (2) genericRanks genericGood 57, chunk (2) genericRanks genericGood 58, chunk (2) genericRanks genericGood 59, chunk (2) genericRanks genericGood 60, chunk (2) genericRanks genericGood 61, chunk (2) genericRanks genericGood 62, chunk (2) genericRanks genericGood 63] = [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
  rw [generic_0, generic_1, generic_2, generic_3, generic_4, generic_5, generic_6, generic_7, generic_8, generic_9, generic_10, generic_11, generic_12, generic_13, generic_14, generic_15, generic_16, generic_17, generic_18, generic_19, generic_20, generic_21, generic_22, generic_23, generic_24, generic_25, generic_26, generic_27, generic_28, generic_29, generic_30, generic_31, generic_32, generic_33, generic_34, generic_35, generic_36, generic_37, generic_38, generic_39, generic_40, generic_41, generic_42, generic_43, generic_44, generic_45, generic_46, generic_47, generic_48, generic_49, generic_50, generic_51, generic_52, generic_53, generic_54, generic_55, generic_56, generic_57, generic_58, generic_59, generic_60, generic_61, generic_62, generic_63]
def exceptionalRanks : List Nat := [3585355095042939980830718508121249731857525183422294201416, 3585355095042939980830718508121249731941853156330680723089, 3585355095042939980830742244324141867937545818943393736337, 3585355095042939980830742244324141867937545818943394035930, 3586911910063844462215663114019893296648990887134886733457, 3586911910063844462215663114019893296723949080877628274906, 3586911910063844462215663443688277518577857807614005589714, 3586911910063844462215663443688277518577857807614005627163, 3586890957975122844585873263334249922457054425779199125137, 3586890957975122844585873263334249922532158986508890683610, 3586890957975122844585873588565857043587264808006806780122, 3586890957975122844585873588565857043587264808006806816995, 3586915277363817579334736488663741845328253796631073106138, 3586915277363817579334736488663741845403211990372740905251, 3586915277363817579334736813261523666344203111122305399067, 3586915277363817579334736813261523666344203111122305435940, 3586911910063844462215663114019893296722777863429724939921, 3586911910063844462215663114019893296723949080877628274906, 3586911910063844462215663443688277518577857807614005589714, 3586911910063844462215663443688277518577857807614005627163, 3586911910063844462215663443688277518577857807614005589714, 3586911910063844462215663443688277518577857807614005627163, 3586911910063844462215663443688277518577857807614005589714, 3586911910063844462215663443688277518577857807614005627163, 3586915277363817579334736813182295503829920477655258478810, 3586915277363817579334736813182295503829938773528761485603, 3586915277363817579334736813261523666344203111122305399067, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305399067, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305399067, 3586915277363817579334736813261523666344203111122305435940, 3585382407587166375241003973403107773419766640993194845329, 3585382407587166375241003973403107773419931344065281537754, 3585382407587166375241004019751582844264568836288492484314, 3585382407587166375241004019751582844264568836288492484899, 3586915277363817579334736813182295503829938491985048516314, 3586915277363817579334736813182295503829938773528761485603, 3586915277363817579334736813261523666344203111122305435355, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813182295503829774110598649493210, 3586915277363817579334736813182295503829938773528761485603, 3586915277363817579334736813261523666344203111122305435939, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111053569177891, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813182295503829938491985048516314, 3586915277363817579334736813182295503829938773528761485603, 3586915277363817579334736813261523666344203111122305435355, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435355, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435355, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435939, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940, 3586915277363817579334736813261523666344203111122305435940]
def exceptionalGood : List Nat := [9331458427911700480, 9331599171867639808, 9331882291816824832, 9331882291816923520, 14015978847527239680, 14033993247114838656, 14033993521992613890, 14033993530586874560, 11862662290841272320, 11863788190825489536, 11863788208003253280, 11863788345444574340, 17917826791129516048, 17935841259707492488, 17940362657677232160, 17940362795123538120, 14033993247114657792, 14033993247119032960, 14033993521996808194, 14033993530586874560, 14106333690535657474, 14106333699129983936, 14106333690539851779, 14106333703424951232, 17940362657676707872, 17940362795123538120, 17940362657681426480, 17940362863843014856, 18229723349029276704, 18229723486475844812, 18229723349033733168, 18229723555195321548, 10993286690411417608, 10993445057005092864, 10995706237027352576, 10995706237027915920, 17072280738241445888, 17072280738246487264, 17072280738245697548, 17072280789786094816, 16924785651210649600, 16927600401159613152, 16927600444109286080, 16927600444109941482, 18446725308705970560, 18446744000695103214, 18446744073709547200, 18446744073709551615, 17072280738245640192, 17072280738246487264, 17072280738245697548, 17072280789786094816, 18229723503654920204, 18229723555195321584, 18229723503654924300, 18229723555195321584, 18446744069413596864, 18446744069414584318, 18446744073709551552, 18446744073709551615, 18446744073709547200, 18446744073709551615, 18446744073709551552, 18446744073709551615]
theorem exceptional_0 : chunk (-2) exceptionalRanks exceptionalGood 0 = true := by decide +kernel
theorem exceptional_1 : chunk (-2) exceptionalRanks exceptionalGood 1 = true := by decide +kernel
theorem exceptional_2 : chunk (-2) exceptionalRanks exceptionalGood 2 = true := by decide +kernel
theorem exceptional_3 : chunk (-2) exceptionalRanks exceptionalGood 3 = true := by decide +kernel
theorem exceptional_4 : chunk (-2) exceptionalRanks exceptionalGood 4 = true := by decide +kernel
theorem exceptional_5 : chunk (-2) exceptionalRanks exceptionalGood 5 = true := by decide +kernel
theorem exceptional_6 : chunk (-2) exceptionalRanks exceptionalGood 6 = true := by decide +kernel
theorem exceptional_7 : chunk (-2) exceptionalRanks exceptionalGood 7 = true := by decide +kernel
theorem exceptional_8 : chunk (-2) exceptionalRanks exceptionalGood 8 = true := by decide +kernel
theorem exceptional_9 : chunk (-2) exceptionalRanks exceptionalGood 9 = true := by decide +kernel
theorem exceptional_10 : chunk (-2) exceptionalRanks exceptionalGood 10 = true := by decide +kernel
theorem exceptional_11 : chunk (-2) exceptionalRanks exceptionalGood 11 = true := by decide +kernel
theorem exceptional_12 : chunk (-2) exceptionalRanks exceptionalGood 12 = true := by decide +kernel
theorem exceptional_13 : chunk (-2) exceptionalRanks exceptionalGood 13 = true := by decide +kernel
theorem exceptional_14 : chunk (-2) exceptionalRanks exceptionalGood 14 = true := by decide +kernel
theorem exceptional_15 : chunk (-2) exceptionalRanks exceptionalGood 15 = true := by decide +kernel
theorem exceptional_16 : chunk (-2) exceptionalRanks exceptionalGood 16 = true := by decide +kernel
theorem exceptional_17 : chunk (-2) exceptionalRanks exceptionalGood 17 = true := by decide +kernel
theorem exceptional_18 : chunk (-2) exceptionalRanks exceptionalGood 18 = true := by decide +kernel
theorem exceptional_19 : chunk (-2) exceptionalRanks exceptionalGood 19 = true := by decide +kernel
theorem exceptional_20 : chunk (-2) exceptionalRanks exceptionalGood 20 = true := by decide +kernel
theorem exceptional_21 : chunk (-2) exceptionalRanks exceptionalGood 21 = true := by decide +kernel
theorem exceptional_22 : chunk (-2) exceptionalRanks exceptionalGood 22 = true := by decide +kernel
theorem exceptional_23 : chunk (-2) exceptionalRanks exceptionalGood 23 = true := by decide +kernel
theorem exceptional_24 : chunk (-2) exceptionalRanks exceptionalGood 24 = true := by decide +kernel
theorem exceptional_25 : chunk (-2) exceptionalRanks exceptionalGood 25 = true := by decide +kernel
theorem exceptional_26 : chunk (-2) exceptionalRanks exceptionalGood 26 = true := by decide +kernel
theorem exceptional_27 : chunk (-2) exceptionalRanks exceptionalGood 27 = true := by decide +kernel
theorem exceptional_28 : chunk (-2) exceptionalRanks exceptionalGood 28 = true := by decide +kernel
theorem exceptional_29 : chunk (-2) exceptionalRanks exceptionalGood 29 = true := by decide +kernel
theorem exceptional_30 : chunk (-2) exceptionalRanks exceptionalGood 30 = true := by decide +kernel
theorem exceptional_31 : chunk (-2) exceptionalRanks exceptionalGood 31 = true := by decide +kernel
theorem exceptional_32 : chunk (-2) exceptionalRanks exceptionalGood 32 = true := by decide +kernel
theorem exceptional_33 : chunk (-2) exceptionalRanks exceptionalGood 33 = true := by decide +kernel
theorem exceptional_34 : chunk (-2) exceptionalRanks exceptionalGood 34 = true := by decide +kernel
theorem exceptional_35 : chunk (-2) exceptionalRanks exceptionalGood 35 = true := by decide +kernel
theorem exceptional_36 : chunk (-2) exceptionalRanks exceptionalGood 36 = true := by decide +kernel
theorem exceptional_37 : chunk (-2) exceptionalRanks exceptionalGood 37 = true := by decide +kernel
theorem exceptional_38 : chunk (-2) exceptionalRanks exceptionalGood 38 = true := by decide +kernel
theorem exceptional_39 : chunk (-2) exceptionalRanks exceptionalGood 39 = true := by decide +kernel
theorem exceptional_40 : chunk (-2) exceptionalRanks exceptionalGood 40 = true := by decide +kernel
theorem exceptional_41 : chunk (-2) exceptionalRanks exceptionalGood 41 = true := by decide +kernel
theorem exceptional_42 : chunk (-2) exceptionalRanks exceptionalGood 42 = true := by decide +kernel
theorem exceptional_43 : chunk (-2) exceptionalRanks exceptionalGood 43 = true := by decide +kernel
theorem exceptional_44 : chunk (-2) exceptionalRanks exceptionalGood 44 = true := by decide +kernel
theorem exceptional_45 : chunk (-2) exceptionalRanks exceptionalGood 45 = true := by decide +kernel
theorem exceptional_46 : chunk (-2) exceptionalRanks exceptionalGood 46 = true := by decide +kernel
theorem exceptional_47 : chunk (-2) exceptionalRanks exceptionalGood 47 = true := by decide +kernel
theorem exceptional_48 : chunk (-2) exceptionalRanks exceptionalGood 48 = true := by decide +kernel
theorem exceptional_49 : chunk (-2) exceptionalRanks exceptionalGood 49 = true := by decide +kernel
theorem exceptional_50 : chunk (-2) exceptionalRanks exceptionalGood 50 = true := by decide +kernel
theorem exceptional_51 : chunk (-2) exceptionalRanks exceptionalGood 51 = true := by decide +kernel
theorem exceptional_52 : chunk (-2) exceptionalRanks exceptionalGood 52 = true := by decide +kernel
theorem exceptional_53 : chunk (-2) exceptionalRanks exceptionalGood 53 = true := by decide +kernel
theorem exceptional_54 : chunk (-2) exceptionalRanks exceptionalGood 54 = true := by decide +kernel
theorem exceptional_55 : chunk (-2) exceptionalRanks exceptionalGood 55 = true := by decide +kernel
theorem exceptional_56 : chunk (-2) exceptionalRanks exceptionalGood 56 = true := by decide +kernel
theorem exceptional_57 : chunk (-2) exceptionalRanks exceptionalGood 57 = true := by decide +kernel
theorem exceptional_58 : chunk (-2) exceptionalRanks exceptionalGood 58 = true := by decide +kernel
theorem exceptional_59 : chunk (-2) exceptionalRanks exceptionalGood 59 = true := by decide +kernel
theorem exceptional_60 : chunk (-2) exceptionalRanks exceptionalGood 60 = true := by decide +kernel
theorem exceptional_61 : chunk (-2) exceptionalRanks exceptionalGood 61 = true := by decide +kernel
theorem exceptional_62 : chunk (-2) exceptionalRanks exceptionalGood 62 = true := by decide +kernel
theorem exceptional_63 : chunk (-2) exceptionalRanks exceptionalGood 63 = true := by decide +kernel
theorem exceptional_all : (List.range 64).map (chunk (-2) exceptionalRanks exceptionalGood) = List.replicate 64 true := by
  change [chunk (-2) exceptionalRanks exceptionalGood 0, chunk (-2) exceptionalRanks exceptionalGood 1, chunk (-2) exceptionalRanks exceptionalGood 2, chunk (-2) exceptionalRanks exceptionalGood 3, chunk (-2) exceptionalRanks exceptionalGood 4, chunk (-2) exceptionalRanks exceptionalGood 5, chunk (-2) exceptionalRanks exceptionalGood 6, chunk (-2) exceptionalRanks exceptionalGood 7, chunk (-2) exceptionalRanks exceptionalGood 8, chunk (-2) exceptionalRanks exceptionalGood 9, chunk (-2) exceptionalRanks exceptionalGood 10, chunk (-2) exceptionalRanks exceptionalGood 11, chunk (-2) exceptionalRanks exceptionalGood 12, chunk (-2) exceptionalRanks exceptionalGood 13, chunk (-2) exceptionalRanks exceptionalGood 14, chunk (-2) exceptionalRanks exceptionalGood 15, chunk (-2) exceptionalRanks exceptionalGood 16, chunk (-2) exceptionalRanks exceptionalGood 17, chunk (-2) exceptionalRanks exceptionalGood 18, chunk (-2) exceptionalRanks exceptionalGood 19, chunk (-2) exceptionalRanks exceptionalGood 20, chunk (-2) exceptionalRanks exceptionalGood 21, chunk (-2) exceptionalRanks exceptionalGood 22, chunk (-2) exceptionalRanks exceptionalGood 23, chunk (-2) exceptionalRanks exceptionalGood 24, chunk (-2) exceptionalRanks exceptionalGood 25, chunk (-2) exceptionalRanks exceptionalGood 26, chunk (-2) exceptionalRanks exceptionalGood 27, chunk (-2) exceptionalRanks exceptionalGood 28, chunk (-2) exceptionalRanks exceptionalGood 29, chunk (-2) exceptionalRanks exceptionalGood 30, chunk (-2) exceptionalRanks exceptionalGood 31, chunk (-2) exceptionalRanks exceptionalGood 32, chunk (-2) exceptionalRanks exceptionalGood 33, chunk (-2) exceptionalRanks exceptionalGood 34, chunk (-2) exceptionalRanks exceptionalGood 35, chunk (-2) exceptionalRanks exceptionalGood 36, chunk (-2) exceptionalRanks exceptionalGood 37, chunk (-2) exceptionalRanks exceptionalGood 38, chunk (-2) exceptionalRanks exceptionalGood 39, chunk (-2) exceptionalRanks exceptionalGood 40, chunk (-2) exceptionalRanks exceptionalGood 41, chunk (-2) exceptionalRanks exceptionalGood 42, chunk (-2) exceptionalRanks exceptionalGood 43, chunk (-2) exceptionalRanks exceptionalGood 44, chunk (-2) exceptionalRanks exceptionalGood 45, chunk (-2) exceptionalRanks exceptionalGood 46, chunk (-2) exceptionalRanks exceptionalGood 47, chunk (-2) exceptionalRanks exceptionalGood 48, chunk (-2) exceptionalRanks exceptionalGood 49, chunk (-2) exceptionalRanks exceptionalGood 50, chunk (-2) exceptionalRanks exceptionalGood 51, chunk (-2) exceptionalRanks exceptionalGood 52, chunk (-2) exceptionalRanks exceptionalGood 53, chunk (-2) exceptionalRanks exceptionalGood 54, chunk (-2) exceptionalRanks exceptionalGood 55, chunk (-2) exceptionalRanks exceptionalGood 56, chunk (-2) exceptionalRanks exceptionalGood 57, chunk (-2) exceptionalRanks exceptionalGood 58, chunk (-2) exceptionalRanks exceptionalGood 59, chunk (-2) exceptionalRanks exceptionalGood 60, chunk (-2) exceptionalRanks exceptionalGood 61, chunk (-2) exceptionalRanks exceptionalGood 62, chunk (-2) exceptionalRanks exceptionalGood 63] = [true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true]
  rw [exceptional_0, exceptional_1, exceptional_2, exceptional_3, exceptional_4, exceptional_5, exceptional_6, exceptional_7, exceptional_8, exceptional_9, exceptional_10, exceptional_11, exceptional_12, exceptional_13, exceptional_14, exceptional_15, exceptional_16, exceptional_17, exceptional_18, exceptional_19, exceptional_20, exceptional_21, exceptional_22, exceptional_23, exceptional_24, exceptional_25, exceptional_26, exceptional_27, exceptional_28, exceptional_29, exceptional_30, exceptional_31, exceptional_32, exceptional_33, exceptional_34, exceptional_35, exceptional_36, exceptional_37, exceptional_38, exceptional_39, exceptional_40, exceptional_41, exceptional_42, exceptional_43, exceptional_44, exceptional_45, exceptional_46, exceptional_47, exceptional_48, exceptional_49, exceptional_50, exceptional_51, exceptional_52, exceptional_53, exceptional_54, exceptional_55, exceptional_56, exceptional_57, exceptional_58, exceptional_59, exceptional_60, exceptional_61, exceptional_62, exceptional_63]
end RankTwoSupport13
#print axioms RankTwoSupport13.roots_0
#print axioms RankTwoSupport13.generic_all
#print axioms RankTwoSupport13.exceptional_all
