import Std
open Lean.Grind

/-! Decomposed adjacent-relation bilinear constraint theorem. The ambient
finite-dimensional rank/cardinality interpretation is proved in the manuscript.
The exact F2 witness union bound is also checked with kernel reduction. -/
namespace NormalGapRelations35

variable {F : Type} [Field F] {K L Q : Type}
abbrev Vec (F I : Type) := I → F
abbrev PairVec (F I Q : Type) := Vec F I × Vec F Q

def zvec {I : Type} : Vec F I := fun _ => 0
def vadd {I : Type} (x y : Vec F I) : Vec F I := fun i => x i + y i
def vsmul {I : Type} (a : F) (x : Vec F I) : Vec F I := fun i => a * x i

def pzero {I Q : Type} : PairVec F I Q := (zvec,zvec)
def padd {I Q : Type} (x y : PairVec F I Q) : PairVec F I Q := (vadd x.1 y.1,vadd x.2 y.2)
def psmul {I Q : Type} (a : F) (x : PairVec F I Q) : PairVec F I Q := (vsmul a x.1,vsmul a x.2)

def Linear {I : Type} (T : Vec F I → Vec F I) : Prop :=
  (∀ x y, T (vadd x y) = vadd (T x) (T y)) ∧ (∀ a x, T (vsmul a x) = vsmul a (T x))

def Bilinear (B : PairVec F K Q → PairVec F L Q → F) : Prop :=
  (∀ x y z, B (padd x y) z = B x z + B y z) ∧
  (∀ a x y, B (psmul a x) y = a * B x y) ∧
  (∀ x y z, B x (padd y z) = B x y + B x z) ∧
  (∀ a x y, B x (psmul a y) = a * B x y)

def Qbilinear (C : Vec F Q → Vec F Q → F) : Prop :=
  (∀ x y z, C (vadd x y) z = C x z + C y z) ∧
  (∀ a x y, C (vsmul a x) y = a * C x y) ∧
  (∀ x y z, C x (vadd y z) = C x y + C x z) ∧
  (∀ a x y, C x (vsmul a y) = a * C x y)

@[simp] theorem zadd {I : Type} (x : Vec F I) : vadd zvec x = x := by
  funext i; simp [vadd,zvec]; grind
@[simp] theorem addz {I : Type} (x : Vec F I) : vadd x zvec = x := by
  funext i; simp [vadd,zvec]; grind
@[simp] theorem zsmul {I : Type} (x : Vec F I) : vsmul 0 x = zvec := by
  funext i; simp [vsmul,zvec]; grind

@[simp] theorem split_pair {I Q : Type} (x : PairVec F I Q) :
    padd (x.1,zvec) (zvec,x.2) = x := by simp [padd]
@[simp] theorem smul_pair_zero {I Q : Type} (x : PairVec F I Q) :
    psmul 0 x = pzero := by simp [psmul,pzero]

theorem bilinear_left_zero (B : PairVec F K Q → PairVec F L Q → F) (hB : Bilinear B)
    (y : PairVec F L Q) : B pzero y = 0 := by
  have h := hB.2.1 0 pzero y
  rw [smul_pair_zero] at h
  grind

theorem bilinear_right_zero (B : PairVec F K Q → PairVec F L Q → F) (hB : Bilinear B)
    (x : PairVec F K Q) : B x pzero = 0 := by
  have h := hB.2.2.2 0 x pzero
  rw [smul_pair_zero] at h
  grind

def Compatible (T : Vec F Q → Vec F Q) (x : PairVec F K Q) (y : PairVec F L Q) : Prop :=
  y.2 = T x.2

def Commutes (T : Vec F Q → Vec F Q) (B : PairVec F K Q → PairVec F L Q → F) : Prop :=
  ∀ x y x' y', Compatible T x y → Compatible T x' y' → B x y' = B x' y

def twist (T : Vec F Q → Vec F Q) (B : PairVec F K Q → PairVec F L Q → F)
    (q r : Vec F Q) : F := B (zvec,q) (zvec,T r)

def lift (U : Vec F Q → Vec F Q) (C : Vec F Q → Vec F Q → F)
    (x : PairVec F K Q) (y : PairVec F L Q) : F := C x.2 (U y.2)

theorem left_kernel_zero (T U : Vec F Q → Vec F Q) (B : PairVec F K Q → PairVec F L Q → F)
    (hB : Bilinear B) (hT0 : T zvec = zvec) (hTU : ∀ q, T (U q) = q)
    (h : Commutes T B) (k : Vec F K) (y : PairVec F L Q) : B (k,zvec) y = 0 := by
  have hc := h (k,zvec) pzero (zvec,U y.2) y (by simp [Compatible,pzero,hT0]) (by simp [Compatible,hTU])
  rw [hc,bilinear_right_zero B hB]

theorem right_kernel_zero (T : Vec F Q → Vec F Q) (B : PairVec F K Q → PairVec F L Q → F)
    (hB : Bilinear B) (hT0 : T zvec = zvec)
    (h : Commutes T B) (k : Vec F L) (x : PairVec F K Q) : B x (k,zvec) = 0 := by
  have hc := h x (zvec,T x.2) pzero (k,zvec) (by simp [Compatible]) (by simp [Compatible,pzero,hT0])
  rw [hc,bilinear_left_zero B hB]

theorem twist_symmetric (T : Vec F Q → Vec F Q) (B : PairVec F K Q → PairVec F L Q → F)
    (h : Commutes T B) : ∀ q r, twist T B q r = twist T B r q := by
  intro q r
  exact h (zvec,q) (zvec,T q) (zvec,r) (zvec,T r) rfl rfl

theorem twist_bilinear (T : Vec F Q → Vec F Q) (B : PairVec F K Q → PairVec F L Q → F)
    (hT : Linear T) (hB : Bilinear B) : Qbilinear (twist T B) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro x y z
    have hb := hB.1 (zvec,x) (zvec,y) (zvec,T z)
    simpa [padd,twist] using hb
  · intro a x y
    have hz : vsmul a (zvec : Vec F K) = zvec := by funext i; simp [vsmul,zvec]; grind
    have hb := hB.2.1 a (zvec,x) (zvec,T y)
    simpa [psmul,twist,hz] using hb
  · intro x y z
    have hb := hB.2.2.1 (zvec,x) (zvec,T y) (zvec,T z)
    simpa [padd,twist,hT.1] using hb
  · intro a x y
    have hz : vsmul a (zvec : Vec F L) = zvec := by funext i; simp [vsmul,zvec]; grind
    have hb := hB.2.2.2 a (zvec,x) (zvec,T y)
    simpa [psmul,twist,hz,hT.2] using hb

theorem lift_bilinear (U : Vec F Q → Vec F Q) (C : Vec F Q → Vec F Q → F)
    (hU : Linear U) (hC : Qbilinear C) : Bilinear (lift (K:=K) (L:=L) U C) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro x y z; exact hC.1 x.2 y.2 (U z.2)
  · intro a x y; exact hC.2.1 a x.2 (U y.2)
  · intro x y z; simp [lift,padd,hU.1,hC.2.2.1]
  · intro a x y; simp [lift,psmul,hU.2,hC.2.2.2]

theorem lift_commutes (T U : Vec F Q → Vec F Q) (C : Vec F Q → Vec F Q → F)
    (hUT : ∀ q, U (T q) = q) (hC : ∀ q r, C q r = C r q) :
    Commutes T (lift (K:=K) (L:=L) U C) := by
  intro x y x' y' hxy hxy'
  unfold Compatible at hxy hxy'
  simp [lift,hxy,hxy',hUT,hC]

theorem twist_lift (T U : Vec F Q → Vec F Q) (C : Vec F Q → Vec F Q → F)
    (hUT : ∀ q, U (T q) = q) : twist T (lift (K:=K) (L:=L) U C) = C := by
  funext q r; simp [twist,lift,hUT]

theorem lift_twist (T U : Vec F Q → Vec F Q) (B : PairVec F K Q → PairVec F L Q → F)
    (hB : Bilinear B) (hT0 : T zvec = zvec) (hTU : ∀ q, T (U q) = q)
    (h : Commutes T B) : lift U (twist T B) = B := by
  funext x y
  have hb1 := hB.1 (x.1,zvec) (zvec,x.2) y
  rw [split_pair,left_kernel_zero T U B hB hT0 hTU h] at hb1
  have hb2 := hB.2.2.1 (zvec,x.2) (y.1,zvec) (zvec,y.2)
  rw [split_pair,right_kernel_zero T B hB hT0 h] at hb2
  simp [lift,twist,hTU]
  grind

-- A commuting form on the relation is uniquely a symmetric bilinear form
-- on the quotient, transported through the second coordinate isomorphism.
theorem commute_iff_symmetric_parameter (T U : Vec F Q → Vec F Q)
    (B : PairVec F K Q → PairVec F L Q → F) (hB : Bilinear B)
    (hT : Linear T) (hU : Linear U) (hT0 : T zvec = zvec)
    (hTU : ∀ q, T (U q) = q) (hUT : ∀ q, U (T q) = q) :
    Commutes T B ↔ ∃ C : Vec F Q → Vec F Q → F,
      Qbilinear C ∧ (∀ q r, C q r = C r q) ∧ lift U C = B := by
  constructor
  · intro h
    exact ⟨twist T B,twist_bilinear T B hT hB,twist_symmetric T B h,lift_twist T U B hB hT0 hTU h⟩
  · rintro ⟨C,hC,hs,he⟩
    rw [← he]
    exact lift_commutes T U C hUT hs

#print axioms left_kernel_zero
#print axioms right_kernel_zero
#print axioms twist_symmetric
#print axioms twist_bilinear
#print axioms lift_bilinear
#print axioms lift_commutes
#print axioms twist_lift
#print axioms lift_twist
#print axioms commute_iff_symmetric_parameter

-- Characteristic-two alternating quotient form and the trivial central
-- component. A Jordan basis has I_i=N(J_i), H_j fixed and J_i preimages.
-- The matrix of an alternating form is symmetric in this characteristic.
inductive JordanIndex (I H : Type) where
  | im : I → JordanIndex I H
  | fixed : H → JordanIndex I H
  | pre : I → JordanIndex I H

def jordanN {I H : Type} : JordanIndex I H → Option (JordanIndex I H)
  | .pre i => some (.im i)
  | _ => none

def evalOpt {A : Type} (f : A → F) : Option A → F
  | some x => f x
  | none => 0

def SelfAdjointN {I H : Type} (A : JordanIndex I H → JordanIndex I H → F) : Prop :=
  ∀ x y, evalOpt (fun z => A z y) (jordanN x) = evalOpt (A x) (jordanN y)

def JordanConstraints {I H : Type} (A : JordanIndex I H → JordanIndex I H → F) : Prop :=
  (∀ i j, A (.im i) (.im j) = 0) ∧
  (∀ i h, A (.im i) (.fixed h) = 0) ∧
  (∀ i j, A (.im i) (.pre j) = A (.im j) (.pre i))

theorem selfAdjoint_iff {I H : Type} (A : JordanIndex I H → JordanIndex I H → F)
    (hs : ∀ x y, A x y = A y x) : SelfAdjointN A ↔ JordanConstraints A := by
  constructor
  · intro hn
    refine ⟨?_,?_,?_⟩
    · intro i j
      exact hn (.pre i) (.im j)
    · intro i h
      exact hn (.pre i) (.fixed h)
    · intro i j
      have hh := hn (.pre i) (.pre j)
      change A (.im i) (.pre j) = A (.pre i) (.im j) at hh
      rw [hs (.pre i) (.im j)] at hh
      exact hh
  · intro ⟨hii,hih,hij⟩ x y
    cases x <;> cases y <;> simp only [jordanN,evalOpt]
    · rw [hii]
    · rename_i h j
      rw [hs (.fixed h) (.im j),hih]
    · exact hii _ _
    · exact hih _ _
    · rename_i i j
      rw [hs (.pre i) (.im j)]
      exact hij _ _

#print axioms selfAdjoint_iff

-- Exact union-bound arithmetic. Gaussian coefficient via the quotient of
-- counts of injective ordered tuples; integrality/counting proved in prose.
def prod (f : Nat → Nat) (k : Nat) : Nat := (List.range k).foldl (fun x i => x * f i) 1
def gauss (n k : Nat) : Nat := if k <= n then
  prod (fun i => 2^n-2^i) k / prod (fun i => 2^k-2^i) k else 0
def gl (n : Nat) : Nat := prod (fun i => 2^n-2^i) n
def invRank (q v : Nat) : Nat := gauss q v * gauss (q-v) (q-2*v) * gl v
def invCount (q : Nat) : Nat := (List.range (q/2+1)).foldl (fun acc v => acc+invRank q v) 0
def choose2 (n : Nat) : Nat := n*(n-1)/2
def cRegular (D k : Nat) : Nat := choose2 D-k*(k-1)
def cTrivial (D k v : Nat) : Nat := choose2 (D-k)-choose2 (D-2*k)+v*(D-2*k-v-1)

def regularNumerator (d D s : Nat) : Nat :=
  (List.range (D/2+1)).foldl (fun acc k => acc + gauss d (D-k) * gauss (D-k) k * invCount (D-2*k) * 2^(s*(choose2 D-cRegular D k))) 0

-- For d=31,s=6, exclude invariant abelian projection dimension 10.
set_option exponentiation.threshold 1000 in
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem regular_witness : regularNumerator 31 10 6 < 2^(6*choose2 10) := by decide

-- One additional central scalar (fixed by the shift), alternating cross
-- form, gives a slightly smaller witness; common denominator 2^270.
def mixedNumerator (d D s t E : Nat) : Nat :=
  (List.range (D/2+1)).foldl (fun acc k =>
    acc + (List.range ((D-2*k)/2+1)).foldl (fun acc' v =>
      acc' + gauss d (D-k) * gauss (D-k) k * invRank (D-2*k) v * 2^(E-s*cRegular D k-t*cTrivial D k v)) 0) 0

set_option exponentiation.threshold 1000 in
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem mixed_witness : mixedNumerator 30 9 6 1 270 < 2^270 := by decide

theorem regular_sizes : 2*31+2*6+1=75 ∧ 31+2*6=43 ∧ 2*6+9=21 ∧ 43>2*21 := by decide
theorem mixed_sizes : 2*30+2*6+1+1=74 ∧ 30+2*6+1=43 ∧ 2*6+1+8=21 ∧ 43>2*21 := by decide

#print axioms regular_witness
#print axioms mixed_witness
#print axioms regular_sizes
#print axioms mixed_sizes
end NormalGapRelations35
