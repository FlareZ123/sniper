import Lean

/-! Kernel certificate for the scalar rank-six projection in the two
remaining prime fields 11 and 13. All arithmetic is exact Nat modulo q.
The normalized coefficient ranges are explicit in `normalized11` and
`normalized13`. `squareClasses*` and `cubeClasses*` certify that the
leading coefficients can be normalized by a nonzero coordinate scaling.
The analytic GL(2) covariance and rank-two bridge are in the manuscript. -/
namespace Club6ScalarSmallNat48

structure Sextic where
  p0 : Nat
  p1 : Nat
  p2 : Nat
  p3 : Nat
  p4 : Nat

-- x^6 + p4*x^4 + p3*x^3 + p2*x^2 + p1*x + p0.
def value (q : Nat) (p : Sextic) (a : Nat) : Nat :=
  (((((a*a+p.p4)*a+p.p3)*a+p.p2)*a+p.p1)*a+p.p0)%q

-- Coefficient of s^3*t^3 in P(s*(1,a)+t*(0,1)).
def middleInf (q : Nat) (p : Sextic) (a : Nat) : Nat :=
  (p.p3+4*p.p4*a+20*a^3)%q

-- Coefficient of s^3*t^3 in P(s*(1,0)+t*(1,b)).
def middleZero (q : Nat) (p : Sextic) (b : Nat) : Nat :=
  (20*p.p0+10*p.p1*b+4*p.p2*b^2+p.p3*b^3)%q

def discPlus (q prod c d k : Nat) : Nat := ((c+2*k*d^3)^2+32*prod)%q
def discMinus (q prod c d k : Nat) : Nat :=
  ((c+(q-(2*k*d^3)%q))^2+32*prod)%q

def square (q x : Nat) : Bool := (List.range q).any (fun t => t*t%q == x)
def pairGood (q prod c d k : Nat) : Bool :=
  square q (discPlus q prod c d k) || square q (discMinus q prod c d k)

-- Good includes both orders of each basis pair. The second branch uses
-- only the three finite pairs (0,b), b=1,2,3.
def Good (q : Nat) (p : Sextic) (k : Nat) : Prop :=
  (∃ a, a < q ∧ ∃ t, t < q ∧
    (t*t%q=discPlus q (value q p a) (middleInf q p a) 1 k ∨
     t*t%q=discMinus q (value q p a) (middleInf q p a) 1 k)) ∨
  (∃ b, (b=1 ∨ b=2 ∨ b=3) ∧ ∃ t, t < q ∧
    (t*t%q=discPlus q (p.p0*value q p b%q) (middleZero q p b) b k ∨
     t*t%q=discMinus q (p.p0*value q p b%q) (middleZero q p b) b k))

-- A packed integer contains q^2 masks of width q, in (prod,c) order.
-- The literal integer is not trusted: MaskSpec is checked separately.
def mask (q tab prod c : Nat) : Nat := (tab >>> ((prod*q+c)*q)) &&& (2^q-1)
def MaskSpec (q tab d : Nat) : Prop :=
  ∀ prod c k, prod < q → c < q → k < q →
    (mask q tab prod c).testBit k = pairGood q prod c d k

def maskSpecBool (q tab d : Nat) : Bool :=
  (List.range q).all (fun prod => (List.range q).all (fun c =>
    (List.range q).all (fun k =>
      (mask q tab prod c).testBit k == pairGood q prod c d k)))

theorem maskSpecSound {q tab d : Nat} (h : maskSpecBool q tab d = true) : MaskSpec q tab d := by
  intro prod c k hp hc hk
  have h1 := (List.all_eq_true.mp h) prod (List.mem_range.mpr hp)
  have h2 := (List.all_eq_true.mp h1) c (List.mem_range.mpr hc)
  have h3 := (List.all_eq_true.mp h2) k (List.mem_range.mpr hk)
  exact beq_iff_eq.mp h3

def union : List Nat → Nat
  | [] => 0
  | x::xs => x ||| union xs

theorem unionBit (xs : List Nat) (i : Nat) :
    (union xs).testBit i = true ↔ ∃ x, x ∈ xs ∧ x.testBit i = true := by
  induction xs with
  | nil => simp [union]
  | cons x xs ih => simp [union,Nat.testBit_or,ih]

def transMasks (q : Nat) (p : Sextic) (t1 : Nat) : List Nat :=
  (List.range q).map (fun a => mask q t1 (value q p a) (middleInf q p a))

def extraMasks (q : Nat) (p : Sextic) (t1 t2 t3 : Nat) : List Nat :=
  [mask q t1 (p.p0*value q p 1%q) (middleZero q p 1),
   mask q t2 (p.p0*value q p 2%q) (middleZero q p 2),
   mask q t3 (p.p0*value q p 3%q) (middleZero q p 3)]

def rootTest (q : Nat) (p : Sextic) : Bool :=
  (List.range q).any (fun a => value q p a == 0)

def check (q : Nat) (p : Sextic) (t1 t2 t3 : Nat) : Bool :=
  if rootTest q p then true else
    let m := union (transMasks q p t1)
    if m == 2^q-1 then true else
      (m ||| union (extraMasks q p t1 t2 t3)) == 2^q-1

theorem pairGoodSound {q prod c d k : Nat} (h : pairGood q prod c d k = true) :
    ∃ t, t < q ∧ (t*t%q=discPlus q prod c d k ∨ t*t%q=discMinus q prod c d k) := by
  simp [pairGood, square, List.any_eq_true,List.mem_range] at h
  rcases h with ⟨t,ht,he⟩|⟨t,ht,he⟩
  · exact ⟨t,ht,Or.inl he⟩
  · exact ⟨t,ht,Or.inr he⟩

theorem checkSound (q : Nat) (p : Sextic) (t1 t2 t3 : Nat)
    (hq : 0 < q) (s1 : MaskSpec q t1 1) (s2 : MaskSpec q t2 2) (s3 : MaskSpec q t3 3)
    (hc : check q p t1 t2 t3 = true)
    (hn : ∀ a, a < q → value q p a ≠ 0) : ∀ k, k < q → Good q p k := by
  have hr : rootTest q p = false := by
    simp [rootTest,List.any_eq_false,List.mem_range]
    exact hn
  intro k hk
  have hf : (2^q-1).testBit k = true := by
    rw [Nat.testBit_two_pow_sub_one]
    exact decide_eq_true hk
  have htrans : (union (transMasks q p t1)).testBit k = true → Good q p k := by
    intro h
    obtain ⟨m,hm,hbit⟩ := (unionBit _ _).mp h
    obtain ⟨a,ha,he⟩ := List.mem_map.mp hm
    rw [← he] at hbit
    have va : value q p a < q := Nat.mod_lt _ hq
    have ca : middleInf q p a < q := Nat.mod_lt _ hq
    rw [s1 (value q p a) (middleInf q p a) k va ca hk] at hbit
    exact Or.inl ⟨a,List.mem_range.mp ha,pairGoodSound hbit⟩
  have hextra : (union (extraMasks q p t1 t2 t3)).testBit k = true → Good q p k := by
    intro h
    obtain ⟨m,hm,hbit⟩ := (unionBit _ _).mp h
    simp [extraMasks] at hm
    rcases hm with he|he|he
    · rw [he] at hbit
      have vp : p.p0*value q p 1%q < q := Nat.mod_lt _ hq
      have cp : middleZero q p 1 < q := Nat.mod_lt _ hq
      rw [s1 (p.p0*value q p 1%q) (middleZero q p 1) k vp cp hk] at hbit
      exact Or.inr ⟨1,Or.inl rfl,pairGoodSound hbit⟩
    · rw [he] at hbit
      have vp : p.p0*value q p 2%q < q := Nat.mod_lt _ hq
      have cp : middleZero q p 2 < q := Nat.mod_lt _ hq
      rw [s2 (p.p0*value q p 2%q) (middleZero q p 2) k vp cp hk] at hbit
      exact Or.inr ⟨2,Or.inr (Or.inl rfl),pairGoodSound hbit⟩
    · rw [he] at hbit
      have vp : p.p0*value q p 3%q < q := Nat.mod_lt _ hq
      have cp : middleZero q p 3 < q := Nat.mod_lt _ hq
      rw [s3 (p.p0*value q p 3%q) (middleZero q p 3) k vp cp hk] at hbit
      exact Or.inr ⟨3,Or.inr (Or.inr rfl),pairGoodSound hbit⟩
  simp only [check,hr,Bool.false_eq_true,ite_false] at hc
  split at hc
  · rename_i h
    have he : union (transMasks q p t1) = 2^q-1 := by simpa using h
    exact htrans (he ▸ hf)
  · have he : (union (transMasks q p t1) ||| union (extraMasks q p t1 t2 t3)) = 2^q-1 := by simpa using hc
    have hb : (union (transMasks q p t1) ||| union (extraMasks q p t1 t2 t3)).testBit k = true := he ▸ hf
    rw [Nat.testBit_or,Bool.or_eq_true] at hb
    exact hb.elim htrans hextra

-- Fixed high coefficients; three nested finite ranges cover all remaining
-- coefficients, including the zero constant (discarded only if a root).
def block (q t1 t2 t3 p3 p4 : Nat) : Bool :=
  (List.range q).all (fun p0 => (List.range q).all (fun p1 =>
    (List.range q).all (fun p2 => check q ⟨p0,p1,p2,p3,p4⟩ t1 t2 t3)))

theorem blockSound {q t1 t2 t3 : Nat} (p : Sextic)
    (hb : block q t1 t2 t3 p.p3 p.p4 = true)
    (h0 : p.p0 < q) (h1 : p.p1 < q) (h2 : p.p2 < q) : check q p t1 t2 t3 = true := by
  have hb0 := (List.all_eq_true.mp hb) p.p0 (List.mem_range.mpr h0)
  have hb1 := (List.all_eq_true.mp hb0) p.p1 (List.mem_range.mpr h1)
  have hb2 := (List.all_eq_true.mp hb1) p.p2 (List.mem_range.mpr h2)
  cases p
  exact hb2

-- Nonzero leading coefficients can be normalized by division by a square
-- (p4 != 0) or by a cube (p4 = 0, p3 != 0).
theorem squareClasses11 : ∀ x : Fin 11, x = 0 ∨ ∃ c : Fin 11, c ≠ 0 ∧ (x=c*c ∨ x=2*c*c) := by decide
theorem squareClasses13 : ∀ x : Fin 13, x = 0 ∨ ∃ c : Fin 13, c ≠ 0 ∧ (x=c*c ∨ x=2*c*c) := by decide
theorem cubeClasses11 : ∀ x : Fin 11, x = 0 ∨ ∃ c : Fin 11, c ≠ 0 ∧ x=c*c*c := by decide
theorem cubeClasses13 : ∀ x : Fin 13, x = 0 ∨ ∃ c : Fin 13, c ≠ 0 ∧ (x=c*c*c ∨ x=2*c*c*c ∨ x=4*c*c*c) := by decide

def t11_1 : Nat := 23363891944894133438387677199588327408252736297239535184414962432967324990259968097985073359421983683659620396389675913693025581382254687793673830469940556243344197123885784103300903185773148718409706625996190967664736629919011622978203770566191826241075338932720291866160388344348699168037083600149894188244860132623034667507818379991211535487454645334464307633094965535033609343688185219662317879295
theorem t11_1Spec : MaskSpec 11 t11_1 1 := by
  apply maskSpecSound
  decide
def t11_2 : Nat := 43537269274943312095623447317995944254714074207389074963218657608880686894333593847196548154400509864130704586762180548372929285672087726019622025856841535651420522771327375632286631182031627300610975186269144833284216964672366658882031537111357979044202289029836249247136651067347203307100153722215854321744309982829254053347286213579188148799285067760058629310793446163008868501094913380853242396671
theorem t11_2Spec : MaskSpec 11 t11_2 2 := by
  apply maskSpecSound
  decide
def t11_3 : Nat := 35027893613748719319968528341549674105657339293745161524679184519410832070036498272063695993247190844169541810088849401624869533870435024491833630590475946623746465960859563789483354833668276591746837260946286835740357767355028390031117914044991773808876868982661915152433509575843010352101886163233544846311023883720889320683438296271425256281802581133612336530928748324942148771387553816639766003711
theorem t11_3Spec : MaskSpec 11 t11_3 3 := by
  apply maskSpecSound
  decide
def t13_1 : Nat := 22518751468576636940783331271229543142081244494312163106789531633810069331071571516136574665350812401439745903468016902574455678697031252633519819629052998083424769210638439076686367657220690658687657138041033432291206601313949683124528728722576958182253247624254466096937319076190965399397120548169994852419989173848462506087357248569772050069501610500241112569369472142292066565152723321680965668171621712965134174094469192667301249161640227753119650229088876346907268134790319017567361049828220676890260428289090261688679696843510572758482775777788036658405925851341302013180281470625977001385367346532392175703872676364247166232227800103435078349339523809279
theorem t13_1Spec : MaskSpec 13 t13_1 1 := by
  apply maskSpecSound
  decide
def t13_2 : Nat := 21571532343385436674893308293417997874057704053050197057671479115148093153342617269890258725218437924708715274952426110486745606086420819786340987739057512533390316608885243568508768854678207591348266179123379203421410231183260336687250072136556353434422599009269719666129198440048156701890897441014919553777481001596372708065622758037236515959281349900310734689274057404915106282057029578890170791321281423059378543564271028306602541740539465745761840235098559877273990273344196268533015774975632879471250750834777949981615759538901776027992464015283146173469155581453215393998949579510767880333622577704842658342645926796640469272135148053999444428377846448127
theorem t13_2Spec : MaskSpec 13 t13_2 2 := by
  apply maskSpecSound
  decide
def t13_3 : Nat := 22518751468576636940783331271229543142081244494312163106789531633810069331071571516136574665350812401439745903468016902574455678697031252633519819629052998083424769210638439076686367657220690658687657138041033432291206601313949683124528728722576958182253247624254466096937319076190965399397120548169994852419989173848462506087357248569772050069501610500241112569369472142292066565152723321680965668171621712965134174094469192667301249161640227753119650229088876346907268134790319017567361049828220676890260428289090261688679696843510572758482775777788036658405925851341302013180281470625977001385367346532392175703872676364247166232227800103435078349339523809279
theorem t13_3Spec : MaskSpec 13 t13_3 3 := by
  apply maskSpecSound
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_1_0 : block 11 t11_1 t11_2 t11_3 0 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_1_1 : block 11 t11_1 t11_2 t11_3 1 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_1_2 : block 11 t11_1 t11_2 t11_3 2 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_1_3 : block 11 t11_1 t11_2 t11_3 3 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_1_4 : block 11 t11_1 t11_2 t11_3 4 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_1_5 : block 11 t11_1 t11_2 t11_3 5 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_1_6 : block 11 t11_1 t11_2 t11_3 6 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_1_7 : block 11 t11_1 t11_2 t11_3 7 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_1_8 : block 11 t11_1 t11_2 t11_3 8 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_1_9 : block 11 t11_1 t11_2 t11_3 9 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_1_10 : block 11 t11_1 t11_2 t11_3 10 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_2_0 : block 11 t11_1 t11_2 t11_3 0 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_2_1 : block 11 t11_1 t11_2 t11_3 1 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_2_2 : block 11 t11_1 t11_2 t11_3 2 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_2_3 : block 11 t11_1 t11_2 t11_3 3 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_2_4 : block 11 t11_1 t11_2 t11_3 4 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_2_5 : block 11 t11_1 t11_2 t11_3 5 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_2_6 : block 11 t11_1 t11_2 t11_3 6 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_2_7 : block 11 t11_1 t11_2 t11_3 7 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_2_8 : block 11 t11_1 t11_2 t11_3 8 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_2_9 : block 11 t11_1 t11_2 t11_3 9 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_2_10 : block 11 t11_1 t11_2 t11_3 10 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_0_0 : block 11 t11_1 t11_2 t11_3 0 0 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11_0_1 : block 11 t11_1 t11_2 t11_3 1 0 = true := by decide

theorem normalized11 (p : Sextic)
    (h0 : p.p0 < 11) (h1 : p.p1 < 11) (h2 : p.p2 < 11) (h3 : p.p3 < 11)
    (hnorm : p.p4=1 ∨ p.p4=2 ∨ (p.p4=0 ∧ (p.p3=0 ∨ p.p3=1)))
    (hn : ∀ a, a < 11 → value 11 p a ≠ 0) : ∀ k, k < 11 → Good 11 p k := by
  have hb : block 11 t11_1 t11_2 t11_3 p.p3 p.p4 = true := by
    rcases hnorm with h4|h4|⟨h4,hs⟩
    · rw [h4]
      have hs : p.p3=0 ∨ p.p3=1 ∨ p.p3=2 ∨ p.p3=3 ∨ p.p3=4 ∨ p.p3=5 ∨ p.p3=6 ∨ p.p3=7 ∨ p.p3=8 ∨ p.p3=9 ∨ p.p3=10 := by omega
      rcases hs with h|h|h|h|h|h|h|h|h|h|h <;> rw [h]
      · exact block11_1_0
      · exact block11_1_1
      · exact block11_1_2
      · exact block11_1_3
      · exact block11_1_4
      · exact block11_1_5
      · exact block11_1_6
      · exact block11_1_7
      · exact block11_1_8
      · exact block11_1_9
      · exact block11_1_10
    · rw [h4]
      have hs : p.p3=0 ∨ p.p3=1 ∨ p.p3=2 ∨ p.p3=3 ∨ p.p3=4 ∨ p.p3=5 ∨ p.p3=6 ∨ p.p3=7 ∨ p.p3=8 ∨ p.p3=9 ∨ p.p3=10 := by omega
      rcases hs with h|h|h|h|h|h|h|h|h|h|h <;> rw [h]
      · exact block11_2_0
      · exact block11_2_1
      · exact block11_2_2
      · exact block11_2_3
      · exact block11_2_4
      · exact block11_2_5
      · exact block11_2_6
      · exact block11_2_7
      · exact block11_2_8
      · exact block11_2_9
      · exact block11_2_10
    · rw [h4]
      rcases hs with h|h <;> rw [h]
      · exact block11_0_0
      · exact block11_0_1
  exact checkSound 11 p t11_1 t11_2 t11_3 (by decide) t11_1Spec t11_2Spec t11_3Spec (blockSound p hb h0 h1 h2) hn

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_0 : block 13 t13_1 t13_2 t13_3 0 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_1 : block 13 t13_1 t13_2 t13_3 1 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_2 : block 13 t13_1 t13_2 t13_3 2 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_3 : block 13 t13_1 t13_2 t13_3 3 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_4 : block 13 t13_1 t13_2 t13_3 4 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_5 : block 13 t13_1 t13_2 t13_3 5 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_6 : block 13 t13_1 t13_2 t13_3 6 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_7 : block 13 t13_1 t13_2 t13_3 7 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_8 : block 13 t13_1 t13_2 t13_3 8 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_9 : block 13 t13_1 t13_2 t13_3 9 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_10 : block 13 t13_1 t13_2 t13_3 10 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_11 : block 13 t13_1 t13_2 t13_3 11 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_1_12 : block 13 t13_1 t13_2 t13_3 12 1 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_0 : block 13 t13_1 t13_2 t13_3 0 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_1 : block 13 t13_1 t13_2 t13_3 1 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_2 : block 13 t13_1 t13_2 t13_3 2 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_3 : block 13 t13_1 t13_2 t13_3 3 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_4 : block 13 t13_1 t13_2 t13_3 4 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_5 : block 13 t13_1 t13_2 t13_3 5 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_6 : block 13 t13_1 t13_2 t13_3 6 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_7 : block 13 t13_1 t13_2 t13_3 7 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_8 : block 13 t13_1 t13_2 t13_3 8 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_9 : block 13 t13_1 t13_2 t13_3 9 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_10 : block 13 t13_1 t13_2 t13_3 10 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_11 : block 13 t13_1 t13_2 t13_3 11 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_2_12 : block 13 t13_1 t13_2 t13_3 12 2 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_0_0 : block 13 t13_1 t13_2 t13_3 0 0 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_0_1 : block 13 t13_1 t13_2 t13_3 1 0 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_0_2 : block 13 t13_1 t13_2 t13_3 2 0 = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block13_0_4 : block 13 t13_1 t13_2 t13_3 4 0 = true := by decide

theorem normalized13 (p : Sextic)
    (h0 : p.p0 < 13) (h1 : p.p1 < 13) (h2 : p.p2 < 13) (h3 : p.p3 < 13)
    (hnorm : p.p4=1 ∨ p.p4=2 ∨ (p.p4=0 ∧ (p.p3=0 ∨ p.p3=1 ∨ p.p3=2 ∨ p.p3=4)))
    (hn : ∀ a, a < 13 → value 13 p a ≠ 0) : ∀ k, k < 13 → Good 13 p k := by
  have hb : block 13 t13_1 t13_2 t13_3 p.p3 p.p4 = true := by
    rcases hnorm with h4|h4|⟨h4,hs⟩
    · rw [h4]
      have hs : p.p3=0 ∨ p.p3=1 ∨ p.p3=2 ∨ p.p3=3 ∨ p.p3=4 ∨ p.p3=5 ∨ p.p3=6 ∨ p.p3=7 ∨ p.p3=8 ∨ p.p3=9 ∨ p.p3=10 ∨ p.p3=11 ∨ p.p3=12 := by omega
      rcases hs with h|h|h|h|h|h|h|h|h|h|h|h|h <;> rw [h]
      · exact block13_1_0
      · exact block13_1_1
      · exact block13_1_2
      · exact block13_1_3
      · exact block13_1_4
      · exact block13_1_5
      · exact block13_1_6
      · exact block13_1_7
      · exact block13_1_8
      · exact block13_1_9
      · exact block13_1_10
      · exact block13_1_11
      · exact block13_1_12
    · rw [h4]
      have hs : p.p3=0 ∨ p.p3=1 ∨ p.p3=2 ∨ p.p3=3 ∨ p.p3=4 ∨ p.p3=5 ∨ p.p3=6 ∨ p.p3=7 ∨ p.p3=8 ∨ p.p3=9 ∨ p.p3=10 ∨ p.p3=11 ∨ p.p3=12 := by omega
      rcases hs with h|h|h|h|h|h|h|h|h|h|h|h|h <;> rw [h]
      · exact block13_2_0
      · exact block13_2_1
      · exact block13_2_2
      · exact block13_2_3
      · exact block13_2_4
      · exact block13_2_5
      · exact block13_2_6
      · exact block13_2_7
      · exact block13_2_8
      · exact block13_2_9
      · exact block13_2_10
      · exact block13_2_11
      · exact block13_2_12
    · rw [h4]
      rcases hs with h|h|h|h <;> rw [h]
      · exact block13_0_0
      · exact block13_0_1
      · exact block13_0_2
      · exact block13_0_4
  exact checkSound 13 p t13_1 t13_2 t13_3 (by decide) t13_1Spec t13_2Spec t13_3Spec (blockSound p hb h0 h1 h2) hn

#print axioms normalized11
#print axioms normalized13
#print axioms squareClasses11
#print axioms squareClasses13
#print axioms cubeClasses11
#print axioms cubeClasses13
end Club6ScalarSmallNat48
