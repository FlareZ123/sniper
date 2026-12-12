import SecondBoundary93

namespace CycleTwelve93
open SecondBoundary93
set_option linter.unusedSectionVars false

-- A partial edge oracle reports none for an unspecified adjacency. Every
-- rejection must use only specified edges or specified nonedges.
def Agrees {V : Type} (P : V → V → Option Bool) (R : V → V → Bool) : Prop :=
  ∀ a b c, P a b = some c → R a b = c

structure State (V : Type) where
  a : V
  b : V
  pairs : List (V × V)

variable {V : Type} [BEq V] [LawfulBEq V]
variable {R : V → V → Bool} (S : System R)

def State.Live (s : State V) : Prop := S.live s.a s.b s.pairs

def knownClean (P : V → V → Option Bool) (a b : V) (p : V×V) : Bool :=
  (P a p.1 == some false) && (P a p.2 == some false) &&
  (P b p.1 == some false) && (P b p.2 == some false)

def partialStateOK (P : V → V → Option Bool) (s : State V) : Bool :=
  s.pairs.all fun p => !(knownClean P s.a s.b p)

theorem partialStateOK_of_live {P : V → V → Option Bool} (ha : Agrees P R)
    {s : State V} (h : s.Live S) : partialStateOK P s = true := by
  apply List.all_eq_true.mpr
  intro p hp
  cases e : knownClean P s.a s.b p with
  | false => rfl
  | true =>
    unfold knownClean at e
    simp only [Bool.and_eq_true, beq_iff_eq] at e
    obtain ⟨⟨⟨h1,h2⟩,h3⟩,h4⟩ := e
    have hh := S.hits h hp
    simp [hit,count,bit,ha _ _ _ h1,ha _ _ _ h2,ha _ _ _ h3,ha _ _ _ h4] at hh

-- Try the four orientations of defect and selected pair. Only a *known*
-- unique cross incidence may be used. The tail has all other matched pairs.
def orientMove (P : V → V → Option Bool) (a b c d : V) (tail : List (V×V)) : List (State V) :=
  if (P a c == some true) && (P b c == some false) &&
      (P a d == some false) && (P b d == some false) then
    [⟨a,c,(b,d)::tail⟩]
  else []

theorem orientMove_live {P : V → V → Option Bool} (ha : Agrees P R)
    {a b c d : V} {tail : List (V×V)} {t : State V}
    (h : S.live a b ((c,d)::tail)) (ht : t ∈ orientMove P a b c d tail) : t.Live S := by
  unfold orientMove at ht
  split at ht
  next hc =>
    simp at ht
    subst t
    simp only [Bool.and_eq_true,beq_iff_eq] at hc
    exact S.move h (ha _ _ _ hc.1.1.1) (ha _ _ _ hc.1.1.2) (ha _ _ _ hc.1.2) (ha _ _ _ hc.2)
  next => simp at ht

def movesAt (P : V → V → Option Bool) (s : State V) (p : V×V) : List (State V) :=
  let tail := s.pairs.erase p
  orientMove P s.a s.b p.1 p.2 tail ++
  orientMove P s.a s.b p.2 p.1 tail ++
  orientMove P s.b s.a p.1 p.2 tail ++
  orientMove P s.b s.a p.2 p.1 tail

theorem movesAt_live {P : V → V → Option Bool} (ha : Agrees P R)
    {s t : State V} {p : V×V} (h : s.Live S) (hp : p ∈ s.pairs)
    (ht : t ∈ movesAt P s p) : t.Live S := by
  have h0 := S.perm (List.perm_cons_erase hp) h
  have h1 := S.turn h0
  have h2 := S.flip h0
  have h3 := S.turn h2
  simp only [movesAt, List.mem_append] at ht
  rcases ht with ((ht|ht)|ht)|ht
  · exact orientMove_live S ha h0 ht
  · exact orientMove_live S ha h1 ht
  · exact orientMove_live S ha h2 ht
  · exact orientMove_live S ha h3 ht

def moves (P : V → V → Option Bool) (s : State V) : List (State V) :=
  s.pairs.flatMap (movesAt P s)

theorem moves_live {P : V → V → Option Bool} (ha : Agrees P R)
    {s t : State V} (h : s.Live S) (ht : t ∈ moves P s) : t.Live S := by
  obtain ⟨p,hp,ht'⟩ := List.mem_flatMap.mp ht
  exact movesAt_live S ha h hp ht'

-- A bounded partial-graph search never rejects an actually live matching,
-- regardless of the depth bound. This checks soundness, not a rank heuristic.
def survives (P : V → V → Option Bool) : Nat → State V → Bool
  | 0, s => partialStateOK P s
  | d+1, s => partialStateOK P s && (moves P s).all (survives P d)

theorem survives_of_live {P : V → V → Option Bool} (ha : Agrees P R)
    (d : Nat) {s : State V} (h : s.Live S) : survives P d s = true := by
  induction d generalizing s with
  | zero => exact partialStateOK_of_live S ha h
  | succ d ih =>
    simp only [survives, Bool.and_eq_true]
    exact ⟨partialStateOK_of_live S ha h, List.all_eq_true.mpr (fun _ ht => ih (moves_live S ha h ht))⟩

-- The literal cyclic labels are 0,...,5. Outside good pairs are 6-7,
-- 8-9,10-11. Each outside vertex's core adjacency is a six-bit mask.
abbrev PairMask := BitVec 6 × BitVec 6
abbrev Triple := PairMask × PairMask × PairMask
abbrev Cube := BitVec 12 × BitVec 12

def cyc (a b : Nat) : Bool := decide (a < 6 ∧ b < 6) &&
  (decide ((a+1)%6=b) || decide ((b+1)%6=a))

def outerMask (t : Triple) (v : Nat) : BitVec 6 :=
  match v with
  | 6 => t.1.1 | 7 => t.1.2
  | 8 => t.2.1.1 | 9 => t.2.1.2
  | 10 => t.2.2.1 | 11 => t.2.2.2
  | _ => 0

-- Lexicographic order of the twelve allowed external cross-pair edges.
def extIndex (a b : Nat) : Nat :=
  match a,b with
  | 6,8 => 0 | 6,9 => 1 | 6,10 => 2 | 6,11 => 3
  | 7,8 => 4 | 7,9 => 5 | 7,10 => 6 | 7,11 => 7
  | 8,10 => 8 | 8,11 => 9 | 9,10 => 10 | 9,11 => 11
  | _,_ => 12

def adj (t : Triple) (mask : BitVec 12) (a b : Nat) : Bool :=
  let u := min a b
  let v := max a b
  if v < 6 then cyc u v
  else if u < 6 then (outerMask t v).getLsbD u
  else if extIndex u v < 12 then mask.getLsbD (extIndex u v)
  else false

def partialAdj (t : Triple) (k v : BitVec 12) (a b : Nat) : Option Bool :=
  let x := min a b
  let y := max a b
  if y < 6 then some (cyc x y)
  else if x < 6 then some ((outerMask t y).getLsbD x)
  else if extIndex x y < 12 then
    if k.getLsbD (extIndex x y) then some (v.getLsbD (extIndex x y)) else none
  else some false

theorem partialAdj_agrees (t : Triple) (m k v : BitVec 12) (hm : m &&& k = v) :
    Agrees (partialAdj t k v) (adj t m) := by
  intro a b c hc
  by_cases hy : max a b < 6
  · have hh : cyc (min a b) (max a b) = c := by simpa [partialAdj,hy] using hc
    simpa [adj,hy] using hh
  · by_cases hx : min a b < 6
    · have hh : (outerMask t (max a b)).getLsbD (min a b) = c := by
        simpa [partialAdj,hy,hx] using hc
      simpa [adj,hy,hx] using hh
    · by_cases hj : extIndex (min a b) (max a b) < 12
      · by_cases hk : k.getLsbD (extIndex (min a b) (max a b)) = true
        · have hh : v.getLsbD (extIndex (min a b) (max a b)) = c := by
            simpa [partialAdj,hy,hx,hj,hk] using hc
          have he := congrArg (fun z : BitVec 12 => z.getLsbD (extIndex (min a b) (max a b))) hm
          rw [BitVec.getLsbD_and, hk, Bool.and_true] at he
          simpa [adj,hy,hx,hj] using he.trans hh
        · simp only [partialAdj,hy,hx,hj,ite_false,ite_true,hk] at hc
          simp at hc
      · have hh : false = c := by simpa [partialAdj,hy,hx,hj] using hc
        simpa [adj,hy,hx,hj] using hh

-- Incidence arithmetic is on four-bit unsigned words. All sums below
-- are <=12 before reduction, so their mathematical values never wrap.
def cb (b : Bool) : BitVec 4 := if b then 1 else 0

def all6 (f : Nat → Bool) : Bool := f 0 && f 1 && f 2 && f 3 && f 4 && f 5

def coreCount (p : PairMask) (i : Nat) : BitVec 4 :=
  cb (p.1.getLsbD i) + cb (p.2.getLsbD i)

def coreMass (p : PairMask) : BitVec 4 :=
  coreCount p 0 + coreCount p 1 + coreCount p 2 +
  coreCount p 3 + coreCount p 4 + coreCount p 5

-- Necessary one-step core checks for an outside pair. If i has its
-- unique neighbor f in this pair and its cyclic neighbor i+dir has none,
-- moving there forces a hit on the other same-parity core pair. The two
-- remaining core pairs can have at most three incidences in total.
def coreMoveOK (p : PairMask) (i dir : Nat) : Bool :=
  if (coreCount p i == 1) && (coreCount p ((i+dir)%6) == 0) then
    let f := if p.1.getLsbD i then p.1 else p.2
    let e := cb (f.getLsbD ((i+2)%6)) + cb (f.getLsbD ((i+4)%6))
    let o := 1 + cb (f.getLsbD ((i+6-dir)%6)) + cb (f.getLsbD ((i+3)%6))
    (1 : BitVec 4).ule e && (e+o).ule 3
  else true

def profileOK (p : PairMask) : Bool :=
  p.1.ule p.2 && (coreMass p == 4) &&
  all6 (fun i =>
    let h := coreCount p i+coreCount p ((i+1)%6)
    (1 : BitVec 4).ule h && h.ule 2 && coreMoveOK p i 1 && coreMoveOK p i 5)

def profileList : List PairMask :=
  [(1,21),(1,42),(2,21),(2,42),(4,21),(4,42),(5,17),(5,20),(5,40),
   (8,21),(8,42),(10,17),(10,34),(10,40),(16,21),(16,42),(17,20),
   (20,34),(21,32),(32,42),(34,40)]

-- Complete bounded enumeration, split into 64 short kernel reductions.
-- No native evaluation or external SAT trust is used in this table.
def masks6 : List (BitVec 6) := (List.range 64).map (BitVec.ofNat 6)

theorem memMasks6 (a : BitVec 6) : a ∈ masks6 := by
  have ha := a.isLt
  apply List.mem_map.mpr
  refine ⟨a.toNat,List.mem_range.mpr (by simpa using ha),?_⟩
  rw [BitVec.ofNat_toNat,BitVec.setWidth_eq]

def profileRowOK (a : BitVec 6) : Bool :=
  masks6.all fun b => !(profileOK (a,b)) || profileList.contains (a,b)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow0 : profileRowOK 0 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow1 : profileRowOK 1 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow2 : profileRowOK 2 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow3 : profileRowOK 3 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow4 : profileRowOK 4 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow5 : profileRowOK 5 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow6 : profileRowOK 6 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow7 : profileRowOK 7 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow8 : profileRowOK 8 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow9 : profileRowOK 9 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow10 : profileRowOK 10 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow11 : profileRowOK 11 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow12 : profileRowOK 12 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow13 : profileRowOK 13 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow14 : profileRowOK 14 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow15 : profileRowOK 15 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow16 : profileRowOK 16 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow17 : profileRowOK 17 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow18 : profileRowOK 18 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow19 : profileRowOK 19 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow20 : profileRowOK 20 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow21 : profileRowOK 21 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow22 : profileRowOK 22 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow23 : profileRowOK 23 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow24 : profileRowOK 24 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow25 : profileRowOK 25 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow26 : profileRowOK 26 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow27 : profileRowOK 27 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow28 : profileRowOK 28 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow29 : profileRowOK 29 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow30 : profileRowOK 30 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow31 : profileRowOK 31 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow32 : profileRowOK 32 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow33 : profileRowOK 33 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow34 : profileRowOK 34 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow35 : profileRowOK 35 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow36 : profileRowOK 36 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow37 : profileRowOK 37 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow38 : profileRowOK 38 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow39 : profileRowOK 39 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow40 : profileRowOK 40 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow41 : profileRowOK 41 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow42 : profileRowOK 42 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow43 : profileRowOK 43 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow44 : profileRowOK 44 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow45 : profileRowOK 45 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow46 : profileRowOK 46 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow47 : profileRowOK 47 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow48 : profileRowOK 48 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow49 : profileRowOK 49 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow50 : profileRowOK 50 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow51 : profileRowOK 51 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow52 : profileRowOK 52 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow53 : profileRowOK 53 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow54 : profileRowOK 54 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow55 : profileRowOK 55 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow56 : profileRowOK 56 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow57 : profileRowOK 57 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow58 : profileRowOK 58 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow59 : profileRowOK 59 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow60 : profileRowOK 60 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow61 : profileRowOK 61 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow62 : profileRowOK 62 = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow63 : profileRowOK 63 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem profileRow_all (n : Nat) (hn : n<64) : profileRowOK (BitVec.ofNat 6 n) = true := by
  have hc : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 ∨ n=15 ∨ n=16 ∨ n=17 ∨ n=18 ∨ n=19 ∨ n=20 ∨ n=21 ∨ n=22 ∨ n=23 ∨ n=24 ∨ n=25 ∨ n=26 ∨ n=27 ∨ n=28 ∨ n=29 ∨ n=30 ∨ n=31 ∨ n=32 ∨ n=33 ∨ n=34 ∨ n=35 ∨ n=36 ∨ n=37 ∨ n=38 ∨ n=39 ∨ n=40 ∨ n=41 ∨ n=42 ∨ n=43 ∨ n=44 ∨ n=45 ∨ n=46 ∨ n=47 ∨ n=48 ∨ n=49 ∨ n=50 ∨ n=51 ∨ n=52 ∨ n=53 ∨ n=54 ∨ n=55 ∨ n=56 ∨ n=57 ∨ n=58 ∨ n=59 ∨ n=60 ∨ n=61 ∨ n=62 ∨ n=63 := by omega
  rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact profileRow0
  · exact profileRow1
  · exact profileRow2
  · exact profileRow3
  · exact profileRow4
  · exact profileRow5
  · exact profileRow6
  · exact profileRow7
  · exact profileRow8
  · exact profileRow9
  · exact profileRow10
  · exact profileRow11
  · exact profileRow12
  · exact profileRow13
  · exact profileRow14
  · exact profileRow15
  · exact profileRow16
  · exact profileRow17
  · exact profileRow18
  · exact profileRow19
  · exact profileRow20
  · exact profileRow21
  · exact profileRow22
  · exact profileRow23
  · exact profileRow24
  · exact profileRow25
  · exact profileRow26
  · exact profileRow27
  · exact profileRow28
  · exact profileRow29
  · exact profileRow30
  · exact profileRow31
  · exact profileRow32
  · exact profileRow33
  · exact profileRow34
  · exact profileRow35
  · exact profileRow36
  · exact profileRow37
  · exact profileRow38
  · exact profileRow39
  · exact profileRow40
  · exact profileRow41
  · exact profileRow42
  · exact profileRow43
  · exact profileRow44
  · exact profileRow45
  · exact profileRow46
  · exact profileRow47
  · exact profileRow48
  · exact profileRow49
  · exact profileRow50
  · exact profileRow51
  · exact profileRow52
  · exact profileRow53
  · exact profileRow54
  · exact profileRow55
  · exact profileRow56
  · exact profileRow57
  · exact profileRow58
  · exact profileRow59
  · exact profileRow60
  · exact profileRow61
  · exact profileRow62
  · exact profileRow63

theorem profile_mem (a b : BitVec 6) (hp : profileOK (a,b) = true) : (a,b) ∈ profileList := by
  have ha : a.toNat<64 := by simpa using a.isLt
  have hh := profileRow_all a.toNat ha
  rw [BitVec.ofNat_toNat,BitVec.setWidth_eq] at hh
  have hb := List.all_eq_true.mp hh b (memMasks6 b)
  simp [hp] at hb
  exact hb

def pairLE (a b : PairMask) : Bool := a.1.ult b.1 || ((a.1 == b.1) && a.2.ule b.2)

def tripleOK (t : Triple) : Bool :=
  pairLE t.1 t.2.1 && pairLE t.2.1 t.2.2 &&
  all6 (fun i => (coreCount t.1 i+coreCount t.2.1 i+coreCount t.2.2 i)==2)

def tripleList : List Triple :=
  [((1,21),(4,42),(16,42)), ((1,21),(8,42),(20,34)), ((1,21),(10,40),(20,34)),
   ((1,42),(4,21),(16,42)), ((1,42),(4,42),(16,21)), ((1,42),(4,42),(17,20)),
   ((1,42),(5,20),(16,42)), ((1,42),(8,21),(20,34)), ((2,21),(5,40),(16,42)),
   ((2,21),(8,21),(32,42)), ((2,21),(8,21),(34,40)), ((2,21),(8,42),(21,32)),
   ((2,21),(10,40),(21,32)), ((2,42),(5,40),(16,21)), ((2,42),(5,40),(17,20)),
   ((2,42),(8,21),(21,32)), ((4,21),(10,17),(32,42)), ((4,21),(10,17),(34,40)),
   ((4,42),(5,17),(16,42)), ((4,42),(10,17),(21,32)), ((5,17),(8,42),(20,34)),
   ((5,17),(10,40),(20,34)), ((5,20),(10,17),(32,42)), ((5,20),(10,17),(34,40)),
   ((5,40),(10,17),(20,34)), ((5,40),(10,34),(16,21)), ((5,40),(10,34),(17,20)),
   ((8,21),(10,34),(21,32))]

def tripleCellOK (p q : PairMask) : Bool :=
  profileList.all fun r => !(tripleOK (p,q,r)) || tripleList.contains (p,q,r)

def tripleRowOK (p : PairMask) : Bool := profileList.all (tripleCellOK p)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow0 : tripleRowOK (1,21) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow1 : tripleRowOK (1,42) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow2 : tripleRowOK (2,21) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow3 : tripleRowOK (2,42) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow4 : tripleRowOK (4,21) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow5 : tripleRowOK (4,42) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow6 : tripleRowOK (5,17) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow7 : tripleRowOK (5,20) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow8 : tripleRowOK (5,40) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow9 : tripleRowOK (8,21) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow10 : tripleRowOK (8,42) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow11 : tripleRowOK (10,17) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow12 : tripleRowOK (10,34) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow13 : tripleRowOK (10,40) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow14 : tripleRowOK (16,21) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow15 : tripleRowOK (16,42) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow16 : tripleRowOK (17,20) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow17 : tripleRowOK (20,34) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow18 : tripleRowOK (21,32) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow19 : tripleRowOK (32,42) = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow20 : tripleRowOK (34,40) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem tripleRow_all (p : PairMask) (hp : p∈profileList) : tripleRowOK p = true := by
  simp only [profileList,List.mem_cons,List.mem_nil_iff,or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact tripleRow0
  · exact tripleRow1
  · exact tripleRow2
  · exact tripleRow3
  · exact tripleRow4
  · exact tripleRow5
  · exact tripleRow6
  · exact tripleRow7
  · exact tripleRow8
  · exact tripleRow9
  · exact tripleRow10
  · exact tripleRow11
  · exact tripleRow12
  · exact tripleRow13
  · exact tripleRow14
  · exact tripleRow15
  · exact tripleRow16
  · exact tripleRow17
  · exact tripleRow18
  · exact tripleRow19
  · exact tripleRow20

theorem triple_mem (a b c d e f : BitVec 6)
    (hp : (a,b)∈profileList) (hq : (c,d)∈profileList) (hr : (e,f)∈profileList)
    (ht : tripleOK ((a,b),(c,d),(e,f)) = true) : ((a,b),(c,d),(e,f)) ∈ tripleList := by
  have hp' := tripleRow_all (a,b) hp
  have hq' := List.all_eq_true.mp hp' (c,d) hq
  have hh := List.all_eq_true.mp hq' (e,f) hr
  simp [ht] at hh
  exact hh

def canonical (i : Nat) : State Nat :=
  ⟨i%6,(i+1)%6,[((i+5)%6,(i+3)%6),((i+2)%6,(i+4)%6),(6,7),(8,9),(10,11)]⟩

def allCanonical : List (State Nat) := (List.range 6).map canonical

def degreeOK (R : Nat → Nat → Bool) : Bool :=
  (List.range 12).all fun i => decide (((List.range 12).map (fun j => bit (R i j))).sum <= 4)

def partialDegreeOK (P : Nat → Nat → Option Bool) : Bool :=
  (List.range 12).all fun i => decide (((List.range 12).map (fun j => bit (P i j == some true))).sum <= 4)

theorem sum_map_le {A : Type} (l : List A) (f g : A → Nat) (h : ∀ x, f x <= g x) :
    (l.map f).sum <= (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons,List.sum_cons]; have hh := h a; omega

theorem partialDegreeOK_of_agree {P : Nat → Nat → Option Bool} {R : Nat → Nat → Bool}
    (ha : Agrees P R) (hd : degreeOK R = true) : partialDegreeOK P = true := by
  apply List.all_eq_true.mpr
  intro i hi
  have hh := of_decide_eq_true (List.all_eq_true.mp hd i hi)
  apply decide_eq_true
  apply Nat.le_trans (sum_map_le _ _ _ ?_) hh
  intro j
  cases e : (P i j == some true) with
  | false => simp [bit]
  | true => have hr := ha i j true (beq_iff_eq.mp e); simp [bit,hr]

def reject (t : Triple) (cube : Cube) : Bool :=
  let P := partialAdj t cube.1 cube.2
  !(partialDegreeOK P && allCanonical.all (survives P 3))

theorem rejection_sound (t : Triple) (m : BitVec 12) (c : Cube) (S : System (adj t m))
    (hd : degreeOK (adj t m) = true) (hl : ∀ i, i<6 → (canonical i).Live S)
    (hr : reject t c = true) (hm : m &&& c.1 = c.2) : False := by
  have ha := partialAdj_agrees t m c.1 c.2 hm
  have hpd := partialDegreeOK_of_agree ha hd
  have hps : allCanonical.all (survives (partialAdj t c.1 c.2) 3) = true := by
    apply List.all_eq_true.mpr
    intro s hs
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hs
    subst s
    exact survives_of_live S ha 3 (hl i (List.mem_range.mp hi))
  simp [reject,hpd,hps] at hr

def matchesCube (m : BitVec 12) (c : Cube) : Bool := (m &&& c.1) == c.2

theorem excluded_by_cover (t : Triple) (m : BitVec 12) (cs : List Cube) (S : System (adj t m))
    (hd : degreeOK (adj t m) = true) (hl : ∀ i, i<6 → (canonical i).Live S)
    (hr : cs.all (reject t) = true) (hc : cs.any (matchesCube m) = true) : False := by
  obtain ⟨c,hc1,hc2⟩ := List.any_eq_true.mp hc
  exact rejection_sound t m c S hd hl (List.all_eq_true.mp hr c hc1) (beq_iff_eq.mp hc2)

-- The exceptional forbidden graph: two sides of six, each divided into
-- three twin pairs; all cross edges except the three diagonal K2,2 blocks.
def target (a b : Nat) : Bool :=
  let u := min a b
  let v := max a b
  decide (u<6 ∧ 6<=v ∧ v<12 ∧ u/2 != (v-6)/2)

def relabelCheck (t : Triple) (m : BitVec 12) (ord : List Nat) : Bool :=
  (List.range 12).all fun i => (List.range 12).all fun j =>
    adj t m (ord.getD i 12) (ord.getD j 12) == target i j

def Exceptional (t : Triple) (m : BitVec 12) : Prop :=
  ∃ ord : List Nat, ord.Perm (List.range 12) ∧ relabelCheck t m ord = true

-- A finite cover by verified partial rejection cubes, with at most one
-- surviving external mask. Coverage follows by twelve individual bit
-- equalities, with kernel reduction and no native computation.
theorem classify_from_cover (t : Triple) (m expected : BitVec 12) (cs : List Cube)
    (S : System (adj t m)) (hd : degreeOK (adj t m) = true)
    (hl : ∀ i, i<6 → (canonical i).Live S)
    (hcheck : cs.all (reject t) = true)
    (hcover : m=expected ∨ cs.any (matchesCube m) = true)
    (hex : Exceptional t expected) : Exceptional t m := by
  rcases hcover with he | hc
  · subst m; exact hex
  · exact False.elim (excluded_by_cover t m cs S hd hl hcheck hc)

def cubes21 : List Cube := [(1,0),(8,0),(11,11),(13,13),(32,0),(128,0),(176,176),(224,224),(256,0),(648,648),(1024,0),(2184,2184)]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cubes21_checked : cubes21.all (reject ((5,17),(10,40),(20,34))) = true := by decide

theorem cubes21_cover (m : BitVec 12) : m = 1449 ∨ cubes21.any (matchesCube m) = true := by
  by_cases hc : cubes21.any (matchesCube m) = true
  · exact Or.inr hc
  · apply Or.inl
    have forbid : ∀ c : Cube, c∈cubes21 → m &&& c.1 ≠ c.2 := by
      intro c hmem he
      exact hc (List.any_eq_true.mpr ⟨c,hmem,beq_iff_eq.mpr he⟩)
    have h0 : m.getLsbD 0 = true := by
      cases hb : m.getLsbD 0 with
      | false =>
        exfalso
        apply forbid (1,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h3 : m.getLsbD 3 = true := by
      cases hb : m.getLsbD 3 with
      | false =>
        exfalso
        apply forbid (8,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h5 : m.getLsbD 5 = true := by
      cases hb : m.getLsbD 5 with
      | false =>
        exfalso
        apply forbid (32,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h7 : m.getLsbD 7 = true := by
      cases hb : m.getLsbD 7 with
      | false =>
        exfalso
        apply forbid (128,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h8 : m.getLsbD 8 = true := by
      cases hb : m.getLsbD 8 with
      | false =>
        exfalso
        apply forbid (256,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h10 : m.getLsbD 10 = true := by
      cases hb : m.getLsbD 10 with
      | false =>
        exfalso
        apply forbid (1024,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h1 : m.getLsbD 1 = false := by
      cases hb : m.getLsbD 1 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (11,11) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h3]
    have h2 : m.getLsbD 2 = false := by
      cases hb : m.getLsbD 2 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (13,13) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h3]
    have h4 : m.getLsbD 4 = false := by
      cases hb : m.getLsbD 4 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (176,176) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h5,h7]
    have h6 : m.getLsbD 6 = false := by
      cases hb : m.getLsbD 6 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (224,224) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h5,h7]
    have h9 : m.getLsbD 9 = false := by
      cases hb : m.getLsbD 9 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (648,648) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h3,h7]
    have h11 : m.getLsbD 11 = false := by
      cases hb : m.getLsbD 11 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (2184,2184) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h3,h7]
    apply BitVec.eq_of_getLsbD_eq
    intro z hz
    have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
    rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp [← BitVec.getLsbD_eq_getElem,h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exceptional21 : Exceptional ((5,17),(10,40),(20,34)) 1449 := by
  exact ⟨[4, 9, 0, 11, 2, 8, 1, 6, 3, 10, 5, 7], by decide, by decide⟩

def cubes23 : List Cube := [(1,0),(4,0),(7,7),(13,13),(16,0),(128,0),(176,176),(208,208),(273,273),(529,529),(1024,0),(2048,0)]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cubes23_checked : cubes23.all (reject ((5,20),(10,17),(34,40))) = true := by decide

theorem cubes23_cover (m : BitVec 12) : m = 3221 ∨ cubes23.any (matchesCube m) = true := by
  by_cases hc : cubes23.any (matchesCube m) = true
  · exact Or.inr hc
  · apply Or.inl
    have forbid : ∀ c : Cube, c∈cubes23 → m &&& c.1 ≠ c.2 := by
      intro c hmem he
      exact hc (List.any_eq_true.mpr ⟨c,hmem,beq_iff_eq.mpr he⟩)
    have h0 : m.getLsbD 0 = true := by
      cases hb : m.getLsbD 0 with
      | false =>
        exfalso
        apply forbid (1,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h2 : m.getLsbD 2 = true := by
      cases hb : m.getLsbD 2 with
      | false =>
        exfalso
        apply forbid (4,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h4 : m.getLsbD 4 = true := by
      cases hb : m.getLsbD 4 with
      | false =>
        exfalso
        apply forbid (16,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h7 : m.getLsbD 7 = true := by
      cases hb : m.getLsbD 7 with
      | false =>
        exfalso
        apply forbid (128,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h10 : m.getLsbD 10 = true := by
      cases hb : m.getLsbD 10 with
      | false =>
        exfalso
        apply forbid (1024,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h11 : m.getLsbD 11 = true := by
      cases hb : m.getLsbD 11 with
      | false =>
        exfalso
        apply forbid (2048,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h1 : m.getLsbD 1 = false := by
      cases hb : m.getLsbD 1 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (7,7) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h2]
    have h3 : m.getLsbD 3 = false := by
      cases hb : m.getLsbD 3 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (13,13) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h2]
    have h5 : m.getLsbD 5 = false := by
      cases hb : m.getLsbD 5 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (176,176) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h4,h7]
    have h6 : m.getLsbD 6 = false := by
      cases hb : m.getLsbD 6 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (208,208) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h4,h7]
    have h8 : m.getLsbD 8 = false := by
      cases hb : m.getLsbD 8 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (273,273) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h4]
    have h9 : m.getLsbD 9 = false := by
      cases hb : m.getLsbD 9 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (529,529) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h4]
    apply BitVec.eq_of_getLsbD_eq
    intro z hz
    have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
    rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp [← BitVec.getLsbD_eq_getElem,h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exceptional23 : Exceptional ((5,20),(10,17),(34,40)) 3221 := by
  exact ⟨[4, 11, 0, 10, 2, 8, 1, 6, 3, 7, 5, 9], by decide, by decide⟩

def cubes24 : List Cube := [(1,0),(8,0),(11,11),(13,13),(32,0),(64,0),(112,112),(224,224),(256,0),(769,769),(1344,1344),(2048,0)]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cubes24_checked : cubes24.all (reject ((5,40),(10,17),(20,34))) = true := by decide

theorem cubes24_cover (m : BitVec 12) : m = 2409 ∨ cubes24.any (matchesCube m) = true := by
  by_cases hc : cubes24.any (matchesCube m) = true
  · exact Or.inr hc
  · apply Or.inl
    have forbid : ∀ c : Cube, c∈cubes24 → m &&& c.1 ≠ c.2 := by
      intro c hmem he
      exact hc (List.any_eq_true.mpr ⟨c,hmem,beq_iff_eq.mpr he⟩)
    have h0 : m.getLsbD 0 = true := by
      cases hb : m.getLsbD 0 with
      | false =>
        exfalso
        apply forbid (1,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h3 : m.getLsbD 3 = true := by
      cases hb : m.getLsbD 3 with
      | false =>
        exfalso
        apply forbid (8,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h5 : m.getLsbD 5 = true := by
      cases hb : m.getLsbD 5 with
      | false =>
        exfalso
        apply forbid (32,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h6 : m.getLsbD 6 = true := by
      cases hb : m.getLsbD 6 with
      | false =>
        exfalso
        apply forbid (64,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h8 : m.getLsbD 8 = true := by
      cases hb : m.getLsbD 8 with
      | false =>
        exfalso
        apply forbid (256,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h11 : m.getLsbD 11 = true := by
      cases hb : m.getLsbD 11 with
      | false =>
        exfalso
        apply forbid (2048,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h1 : m.getLsbD 1 = false := by
      cases hb : m.getLsbD 1 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (11,11) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h3]
    have h2 : m.getLsbD 2 = false := by
      cases hb : m.getLsbD 2 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (13,13) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h3]
    have h4 : m.getLsbD 4 = false := by
      cases hb : m.getLsbD 4 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (112,112) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h5,h6]
    have h7 : m.getLsbD 7 = false := by
      cases hb : m.getLsbD 7 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (224,224) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h5,h6]
    have h9 : m.getLsbD 9 = false := by
      cases hb : m.getLsbD 9 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (769,769) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h8]
    have h10 : m.getLsbD 10 = false := by
      cases hb : m.getLsbD 10 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (1344,1344) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h6,h8]
    apply BitVec.eq_of_getLsbD_eq
    intro z hz
    have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
    rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp [← BitVec.getLsbD_eq_getElem,h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exceptional24 : Exceptional ((5,40),(10,17),(20,34)) 2409 := by
  exact ⟨[4, 7, 0, 11, 2, 8, 1, 6, 3, 10, 5, 9], by decide, by decide⟩

def cubes26 : List Cube := [(1,0),(2,0),(7,7),(11,11),(64,0),(128,0),(208,208),(224,224),(512,0),(769,769),(1024,0),(2688,2688)]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cubes26_checked : cubes26.all (reject ((5,40),(10,34),(17,20))) = true := by decide

theorem cubes26_cover (m : BitVec 12) : m = 1731 ∨ cubes26.any (matchesCube m) = true := by
  by_cases hc : cubes26.any (matchesCube m) = true
  · exact Or.inr hc
  · apply Or.inl
    have forbid : ∀ c : Cube, c∈cubes26 → m &&& c.1 ≠ c.2 := by
      intro c hmem he
      exact hc (List.any_eq_true.mpr ⟨c,hmem,beq_iff_eq.mpr he⟩)
    have h0 : m.getLsbD 0 = true := by
      cases hb : m.getLsbD 0 with
      | false =>
        exfalso
        apply forbid (1,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h1 : m.getLsbD 1 = true := by
      cases hb : m.getLsbD 1 with
      | false =>
        exfalso
        apply forbid (2,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h6 : m.getLsbD 6 = true := by
      cases hb : m.getLsbD 6 with
      | false =>
        exfalso
        apply forbid (64,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h7 : m.getLsbD 7 = true := by
      cases hb : m.getLsbD 7 with
      | false =>
        exfalso
        apply forbid (128,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h9 : m.getLsbD 9 = true := by
      cases hb : m.getLsbD 9 with
      | false =>
        exfalso
        apply forbid (512,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h10 : m.getLsbD 10 = true := by
      cases hb : m.getLsbD 10 with
      | false =>
        exfalso
        apply forbid (1024,0) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb]
      | true => rfl
    have h2 : m.getLsbD 2 = false := by
      cases hb : m.getLsbD 2 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (7,7) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h1]
    have h3 : m.getLsbD 3 = false := by
      cases hb : m.getLsbD 3 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (11,11) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h1]
    have h4 : m.getLsbD 4 = false := by
      cases hb : m.getLsbD 4 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (208,208) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h6,h7]
    have h5 : m.getLsbD 5 = false := by
      cases hb : m.getLsbD 5 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (224,224) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h6,h7]
    have h8 : m.getLsbD 8 = false := by
      cases hb : m.getLsbD 8 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (769,769) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h0,h9]
    have h11 : m.getLsbD 11 = false := by
      cases hb : m.getLsbD 11 with
      | false => rfl
      | true =>
        exfalso
        apply forbid (2688,2688) (by decide)
        apply BitVec.eq_of_getLsbD_eq
        intro z hz
        have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
        rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [BitVec.getLsbD_and, ← BitVec.getLsbD_eq_getElem,hb,h7,h9]
    apply BitVec.eq_of_getLsbD_eq
    intro z hz
    have he : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 := by omega
    rcases he with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp [← BitVec.getLsbD_eq_getElem,h0,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exceptional26 : Exceptional ((5,40),(10,34),(17,20)) 1731 := by
  exact ⟨[4, 7, 0, 9, 2, 8, 1, 6, 3, 11, 5, 10], by decide, by decide⟩

-- Full finite residual theorem on the 28 normalized core triples.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem classify_triple (t : Triple) (m : BitVec 12) (S : System (adj t m))
    (ht : t ∈ tripleList) (hd : degreeOK (adj t m) = true)
    (hl : ∀ i, i<6 → (canonical i).Live S) : Exceptional t m := by
  simp only [tripleList,List.mem_cons,List.mem_nil_iff,or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact classify_from_cover _ m _ cubes21 S hd hl cubes21_checked (cubes21_cover m) exceptional21
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact classify_from_cover _ m _ cubes23 S hd hl cubes23_checked (cubes23_cover m) exceptional23
  · exact classify_from_cover _ m _ cubes24 S hd hl cubes24_checked (cubes24_cover m) exceptional24
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))
  · exact classify_from_cover _ m _ cubes26 S hd hl cubes26_checked (cubes26_cover m) exceptional26
  · exact False.elim (rejection_sound _ m (0,0) S hd hl (by decide) (by simp))

-- Final theorem: given the three literal profile tests and row sums
-- (derived from the incidence budget and first forced move in the proof),
-- no actual one-defect live induced cycle can remain except the graph
-- explicitly certified isomorphic to the exceptional target.
theorem classify_profiles (a b c d e f : BitVec 6) (m : BitVec 12)
    (S : System (adj ((a,b),(c,d),(e,f)) m))
    (hp : profileOK (a,b) = true) (hq : profileOK (c,d) = true)
    (hr : profileOK (e,f) = true)
    (ht : tripleOK ((a,b),(c,d),(e,f)) = true)
    (hd : degreeOK (adj ((a,b),(c,d),(e,f)) m) = true)
    (hl : ∀ i, i<6 → (canonical i).Live S) : Exceptional ((a,b),(c,d),(e,f)) m :=
  classify_triple _ m S (triple_mem a b c d e f (profile_mem a b hp) (profile_mem c d hq) (profile_mem e f hr) ht) hd hl

#print axioms partialStateOK_of_live
#print axioms orientMove_live
#print axioms movesAt_live
#print axioms moves_live
#print axioms survives_of_live
#print axioms partialAdj_agrees
#print axioms profile_mem
#print axioms triple_mem
#print axioms partialDegreeOK_of_agree
#print axioms rejection_sound
#print axioms excluded_by_cover
#print axioms classify_from_cover
#print axioms cubes21_checked
#print axioms cubes21_cover
#print axioms exceptional21
#print axioms cubes23_checked
#print axioms cubes23_cover
#print axioms exceptional23
#print axioms cubes24_checked
#print axioms cubes24_cover
#print axioms exceptional24
#print axioms cubes26_checked
#print axioms cubes26_cover
#print axioms exceptional26
#print axioms classify_triple
#print axioms classify_profiles
end CycleTwelve93
