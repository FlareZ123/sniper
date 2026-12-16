import Std

/-! Finite-cell equivalence and absence of nonzero nonnegative signed
relations, for any additive factorization equivalence with finite
principal-divisibility ideals. No geometry or numerical computation is
assumed for these abstract combinatorial lemmas. -/
namespace SignedCellOmega34

abbrev Counts (n : Nat) := Fin n → Nat

def Below {n : Nat} (a v : Counts n) : Prop := ∀ j, a j ≤ v j

def zeroV {n : Nat} : Counts n := fun _ => 0

def addV {n : Nat} (a b : Counts n) : Counts n := fun j => a j + b j

def subV {n : Nat} (a b : Counts n) : Counts n := fun j => a j - b j

def unitV {n : Nat} (i : Fin n) : Counts n := fun j => if i=j then 1 else 0

def clamp {n : Nat} (C v : Counts n) : Counts n := fun j => min (C j) (v j)

def FreeOn {n : Nat} (C b w : Counts n) : Prop := ∀ j, w j > 0 → b j = C j

abbrev Ideals (n : Nat) := Fin n → List (Counts n)

def Covered {n : Nat} (B : Ideals n) (i : Fin n) (v : Counts n) : Prop :=
  ∃ a ∈ B i, Below a v

def Fits {n : Nat} (B : Ideals n) (C : Counts n) : Prop :=
  ∀ i, ∀ a ∈ B i, Below a C

def AllowedSupport {n : Nat} (B : Ideals n) (b u : Counts n) : Prop :=
  ∀ i, u i > 0 → ¬ Covered B i b

theorem below_clamp_iff {n : Nat} {C a v : Counts n} (h : Below a C) :
    Below a (clamp C v) ↔ Below a v := by
  constructor
  · intro ha j
    have hj := ha j
    change a j ≤ min (C j) (v j) at hj
    omega
  · intro ha j
    have hc := h j
    have hv := ha j
    change a j ≤ min (C j) (v j)
    omega

theorem covered_clamp_iff {n : Nat} {B : Ideals n} {C v : Counts n}
    (h : Fits B C) (i : Fin n) : Covered B i (clamp C v) ↔ Covered B i v := by
  constructor <;> rintro ⟨a,ha,hav⟩
  · exact ⟨a,ha,(below_clamp_iff (h i a ha)).mp hav⟩
  · exact ⟨a,ha,(below_clamp_iff (h i a ha)).mpr hav⟩

theorem clamp_below {n : Nat} (C v : Counts n) : Below (clamp C v) C := by
  intro j
  change min (C j) (v j) ≤ C j
  omega

theorem clamp_decomp {n : Nat} (C v : Counts n) :
    addV (clamp C v) (subV v C) = v := by
  funext j
  simp [addV, clamp, subV]
  omega

theorem residual_free {n : Nat} (C v : Counts n) :
    FreeOn C (clamp C v) (subV v C) := by
  intro j h
  change v j - C j > 0 at h
  change min (C j) (v j) = C j
  omega

theorem clamp_cell {n : Nat} {C b w : Counts n} (hb : Below b C)
    (hw : FreeOn C b w) : clamp C (addV b w) = b := by
  funext j
  have hbj := hb j
  by_cases hj : w j = 0
  · simp [clamp, addV, hj]
    omega
  · have hh := hw j (by omega)
    simp [clamp, addV, hh]

theorem cell_disjoint {n : Nat} {C b b' w w' : Counts n}
    (hb : Below b C) (hb' : Below b' C)
    (hw : FreeOn C b w) (hw' : FreeOn C b' w')
    (he : addV b w = addV b' w') : b = b' := by
  have h := congrArg (clamp C) he
  rwa [clamp_cell hb hw, clamp_cell hb' hw'] at h

theorem covered_cell_iff {n : Nat} {B : Ideals n} {C b w : Counts n}
    (h : Fits B C) (hb : Below b C) (hw : FreeOn C b w) (i : Fin n) :
    Covered B i (addV b w) ↔ Covered B i b := by
  have h' := covered_clamp_iff (v := addV b w) h i
  rw [clamp_cell hb hw] at h'
  exact h'.symm

theorem support_cell_iff {n : Nat} {B : Ideals n} {C b w u : Counts n}
    (h : Fits B C) (hb : Below b C) (hw : FreeOn C b w) :
    AllowedSupport B (addV b w) u ↔ AllowedSupport B b u := by
  constructor <;> intro ha i hi hc
  · exact ha i hi ((covered_cell_iff h hb hw i).mpr hc)
  · exact ha i hi ((covered_cell_iff h hb hw i).mp hc)

-- R is equality of factorization values in the original group completion.
def DivAtom {n : Nat} (R : Counts n → Counts n → Prop) (i : Fin n) (v : Counts n) : Prop :=
  ∃ a, R v (addV (unitV i) a)

def ExactIdeals {n : Nat} (R : Counts n → Counts n → Prop) (B : Ideals n) : Prop :=
  ∀ i v, Covered B i v ↔ DivAtom R i v

def Bullet {n : Nat} (R : Counts n → Counts n → Prop) (p q u : Counts n) : Prop :=
  ∃ v, R (addV u q) (addV p v) ∧ ∀ i, u i > 0 → ¬ DivAtom R i v

def CellBullet {n : Nat} (R : Counts n → Counts n → Prop) (B : Ideals n)
    (C p q u : Counts n) : Prop :=
  ∃ b w, Below b C ∧ FreeOn C b w ∧ AllowedSupport B b u ∧
    R (addV u q) (addV p (addV b w))

-- Exact original bullet predicate for x = Phi(p)-Phi(q), not a proxy.
theorem bullet_cell_iff {n : Nat} {R : Counts n → Counts n → Prop} {B : Ideals n}
    {C p q u : Counts n} (h : Fits B C) (hI : ExactIdeals R B) :
    Bullet R p q u ↔ CellBullet R B C p q u := by
  constructor
  · rintro ⟨v,hrel,hmin⟩
    refine ⟨clamp C v, subV v C, clamp_below C v, residual_free C v, ?_, ?_⟩
    · intro i hi hc
      exact hmin i hi ((hI i v).mp ((covered_clamp_iff h i).mp hc))
    · rw [clamp_decomp]
      exact hrel
  · rintro ⟨b,w,hb,hw,ha,hr⟩
    refine ⟨addV b w,hr,?_⟩
    intro i hi hd
    exact ha i hi ((covered_cell_iff h hb hw i).mp ((hI i (addV b w)).mpr hd))

theorem addV_comm {n : Nat} (a b : Counts n) : addV a b = addV b a := by
  funext j
  simp [addV, Nat.add_comm]

theorem addV_assoc {n : Nat} (a b c : Counts n) : addV (addV a b) c = addV a (addV b c) := by
  funext j
  simp [addV, Nat.add_assoc]

theorem peel_unit {n : Nat} {u : Counts n} {i : Fin n} (hu : u i > 0) :
    addV (unitV i) (subV u (unitV i)) = u := by
  funext j
  by_cases hj : i=j
  · subst j
    simp [unitV,addV,subV]
    omega
  · simp [unitV,addV,subV,hj]

theorem nonzero_coordinate {n : Nat} {u : Counts n} (hu : u ≠ zeroV) :
    ∃ i, u i > 0 := by
  classical
  by_cases hn : ∃ i, u i > 0
  · exact hn
  · exfalso
    apply hu
    funext i
    have h : ¬ u i > 0 := fun hi => hn ⟨i,hi⟩
    change u i = 0
    omega

-- A nonzero nonnegative relation between the + allowed atoms and the
-- - free atoms would place a forbidden atom in the excess cell.
-- This is the combinatorial heart of pointedness. hzero follows from the
-- original positive grading; it only rules out nonzero zero factorizations.
theorem signed_relation_trivial {n : Nat} {R : Counts n → Counts n → Prop}
    {B : Ideals n} {C b u w : Counts n} (h : Fits B C) (hI : ExactIdeals R B)
    (hrefl : ∀ a, R a a) (hsymm : ∀ a b, R a b → R b a)
    (hadd : ∀ a b c d, R a b → R c d → R (addV a c) (addV b d))
    (hzero : ∀ v, R zeroV v → v = zeroV)
    (hb : Below b C) (hw : FreeOn C b w) (ha : AllowedSupport B b u)
    (hr : R u w) : u = zeroV ∧ w = zeroV := by
  have hu : u = zeroV := by
    classical
    by_cases hnu : u = zeroV
    · exact hnu
    · exfalso
      obtain ⟨i,hi⟩ := nonzero_coordinate hnu
      have hr' := hadd w u b b (hsymm u w hr) (hrefl b)
      have he : addV (unitV i) (addV (subV u (unitV i)) b) = addV u b := by
        rw [← addV_assoc, peel_unit hi]
      rw [addV_comm w b, ← he] at hr'
      have hd : DivAtom R i (addV b w) := ⟨addV (subV u (unitV i)) b, hr'⟩
      exact ha i hi ((covered_cell_iff h hb hw i).mp ((hI i (addV b w)).mpr hd))
  exact ⟨hu,hzero w (hu ▸ hr)⟩

-- Positive grade means every path prefix is at most the target grade,
-- so the exact weighted path recurrence needs no other states.
inductive Path {S A : Type} (step : S → A → S) (gain : A → Nat) (z0 : S) : S → Nat → Prop
  | nil : Path step gain z0 z0 0
  | snoc {z v} (h : Path step gain z0 z v) (a : A) :
      Path step gain z0 (step z a) (v + gain a)

inductive BoundedPath {S A : Type} (step : S → A → S) (gain : A → Nat)
    (z0 : S) (grade : S → Int) (U : Int) : S → Nat → Prop
  | nil (h : grade z0 ≤ U) : BoundedPath step gain z0 grade U z0 0
  | snoc {z v} (h : BoundedPath step gain z0 grade U z v) (a : A)
      (ha : grade (step z a) ≤ U) :
      BoundedPath step gain z0 grade U (step z a) (v + gain a)

theorem bounded_path_exact {S A : Type} {step : S → A → S} {gain : A → Nat}
    {z0 z : S} {v : Nat} {grade : S → Int} {U : Int}
    (hstep : ∀ z a, grade z < grade (step z a)) :
    BoundedPath step gain z0 grade U z v ↔ Path step gain z0 z v ∧ grade z ≤ U := by
  constructor
  · intro hp
    induction hp with
    | nil h => exact ⟨Path.nil,h⟩
    | snoc h a ha ih => exact ⟨Path.snoc ih.1 a,ha⟩
  · rintro ⟨hp,hz⟩
    induction hp with
    | nil => exact BoundedPath.nil hz
    | @snoc z v h a ih =>
      exact BoundedPath.snoc (ih (Int.le_trans (Int.le_of_lt (hstep z a)) hz)) a hz

-- Given exact predecessor maxima, taking the best extension loses no
-- candidate because future state/weight increment depend only on the edge.
theorem extension_dominates (old best gain : Nat) (h : old ≤ best) :
    old+gain ≤ best+gain := by omega

#print axioms below_clamp_iff
#print axioms covered_clamp_iff
#print axioms clamp_below
#print axioms clamp_decomp
#print axioms residual_free
#print axioms clamp_cell
#print axioms cell_disjoint
#print axioms covered_cell_iff
#print axioms support_cell_iff
#print axioms bullet_cell_iff
#print axioms signed_relation_trivial
#print axioms bounded_path_exact
#print axioms extension_dominates
end SignedCellOmega34
