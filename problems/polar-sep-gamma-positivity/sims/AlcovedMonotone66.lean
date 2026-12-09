import Std

/-! Core of the simultaneous constraint-inclusion theorem for Gorenstein type-A
alcoved polytopes. The weighted residue bijection and Ehrhart counting are
established separately. Here we verify the new class-membership invariance,
reflection of exact failure patterns, Boolean inversion, and difference signs. -/
namespace AlcovedMonotone66

-- A run partition fixes the relative order of any vertices in distinct runs.
theorem crossRunOrder {V : Type} (run pos : V → Nat) (p : V → Int)
    (hconst : ∀ a b, run a=run b → p a=p b)
    (horder : ∀ a b, run a < run b → pos a < pos b)
    (a b : V) (hne : p a ≠ p b) : pos a < pos b ↔ run a < run b := by
  have hr : run a ≠ run b := fun he => hne (hconst a b he)
  constructor
  · intro h
    by_cases hlt : run a < run b
    · exact hlt
    · have hrev := horder b a (by omega)
      omega
  · exact horder a b

-- The slack certificate forces opposite parity on every candidate tight arc.
theorem tightParity (k c ha hb ma mb : Int) (hslack : k*c-ma+mb=1) (htight : ha-hb=c) :
    (ma-k*ha)%2 ≠ (mb-k*hb)%2 := by
  have h := congrArg (fun x : Int => k*x) htight
  rw [Int.mul_sub] at h
  omega

-- Root-outgoing, root-incoming, and nonroot arc tests, in the actual residue model.
def Allowed {V : Type} [DecidableEq V] (r : V) (h : V → Int) (run : V → Nat)
    (a b : V) (c : Int) : Prop :=
  if a=r then -c <= h b
  else if b=r then h a <= c-1
  else h a-h b<c ∨ (h a-h b=c ∧ run a<run b)

def reflectHeight {V : Type} [DecidableEq V] (r : V) (h : V → Int) (v : V) : Int :=
  if v=r then 0 else -1-h v

def reflectRun {V : Type} (N : Nat) (run : V → Nat) (v : V) : Nat := N-run v

-- No assumption about the old or added arcs being facets is used.
theorem allowedReflect {V : Type} [DecidableEq V] (r a b : V) (h : V → Int) (run : V → Nat)
    (c : Int) (N : Nat) (hne : a ≠ b) (ha : run a <= N) (hb : run b <= N) :
    Allowed r h run a b c ↔
    Allowed r (reflectHeight r h) (reflectRun N run) b a c := by
  by_cases har : a=r
  · have hbr : b≠r := by intro he; exact hne (har.trans he.symm)
    simp [Allowed, reflectHeight, har, hbr]
    omega
  · by_cases hbr : b=r
    · simp [Allowed, reflectHeight, har, hbr]
      omega
    · simp [Allowed, reflectHeight, reflectRun, har, hbr]
      omega

-- The allowed-class test is unchanged by internal permutation of each run.
theorem allowedUsingOrder {V : Type} [DecidableEq V] (r a b : V) (h : V → Int)
    (run pos : V → Nat) (m : V → Int) (k c : Int)
    (hconst : ∀ x y, run x=run y → (m x-k*h x)%2=(m y-k*h y)%2)
    (horder : ∀ x y, run x<run y → pos x<pos y)
    (hslack : k*c-m a+m b=1) :
    Allowed r h run a b c ↔ Allowed r h pos a b c := by
  by_cases ha : a=r
  · simp [Allowed, ha]
  · by_cases hb : b=r
    · simp [Allowed, ha,hb]
    · simp only [Allowed, ha,hb, ite_false]
      constructor
      · intro hh
        rcases hh with hh|⟨he,hr⟩
        · exact Or.inl hh
        · exact Or.inr ⟨he,horder a b hr⟩
      · intro hh
        rcases hh with hh|⟨he,hp⟩
        · exact Or.inl hh
        · have hn := tightParity k c (h a) (h b) (m a) (m b) hslack he
          have hr := crossRunOrder run pos (fun v => (m v-k*h v)%2) hconst horder a b hn
          exact Or.inr ⟨he,hr.mp hp⟩

-- A labelled failure pattern is a Boolean vector of arbitrary finite length.
inductive Pattern : Nat → Type where
  | nil : Pattern 0
  | cons {n : Nat} : Bool → Pattern n → Pattern (n+1)

-- T(W)(S) = sum W(F) over F disjoint from S.  This definition enumerates every
-- Boolean vector once, by whether its first coordinate belongs to F.
def avoidSum : {n : Nat} → (Pattern n → Int) → Pattern n → Int
  | 0, W, .nil => W .nil
  | n+1, W, .cons b S =>
    if b then avoidSum (fun F : Pattern n => W (.cons false F)) S
    else avoidSum (fun F : Pattern n => W (.cons false F)) S +
         avoidSum (fun F : Pattern n => W (.cons true F)) S

-- Boolean incidence transform is injective, over arbitrary integer coefficients.
-- Thus equality of every reflected subfamily Ehrhart numerator forces equality
-- of each exact failure-pattern numerator, not just of their sum.
theorem avoidSumInjective {n : Nat} (W U : Pattern n → Int)
    (he : ∀ S, avoidSum W S = avoidSum U S) : ∀ F, W F=U F := by
  induction n with
  | zero =>
    intro F
    cases F
    exact he .nil
  | succ n ih =>
    have he0 : ∀ S : Pattern n,
        avoidSum (fun F => W (.cons false F)) S = avoidSum (fun F => U (.cons false F)) S := by
      intro S
      have h := he (.cons true S)
      simpa [avoidSum] using h
    have he1 : ∀ S : Pattern n,
        avoidSum (fun F => W (.cons true F)) S = avoidSum (fun F => U (.cons true F)) S := by
      intro S
      have h := he (.cons false S)
      simp only [avoidSum, Bool.false_eq_true, ite_false] at h
      have h0 := he0 S
      omega
    have h0 := ih (fun F => W (.cons false F)) (fun F => U (.cons false F)) he0
    have h1 := ih (fun F => W (.cons true F)) (fun F => U (.cons true F)) he1
    intro F
    cases F with
    | cons b F => cases b <;> first | exact h0 F | exact h1 F

-- Adding one constraint removes exactly the weights whose pattern contains it.
-- Repeated use gives the mixed inclusion-exclusion identity for any number of
-- added distinct constraints (reorder optional arc coordinates as necessary).
theorem firstDifference {n : Nat} (W : Pattern (n+1) → Int) (S : Pattern n) :
    avoidSum W (.cons false S) - avoidSum W (.cons true S) =
      avoidSum (fun F : Pattern n => W (.cons true F)) S := by
  simp [avoidSum] <;> omega

theorem avoidSumNonneg {n : Nat} (W : Pattern n → Int) (h : ∀ F, 0<=W F) (S : Pattern n) :
    0 <= avoidSum W S := by
  induction n with
  | zero => cases S; exact h .nil
  | succ n ih =>
    cases S with
    | cons b S =>
      have h0 := ih (fun F => W (.cons false F)) (fun F => h (.cons false F)) S
      have h1 := ih (fun F => W (.cons true F)) (fun F => h (.cons true F)) S
      cases b <;> simp only [avoidSum, Bool.false_eq_true, ite_false, ite_true] <;> omega

theorem firstDifferenceNonneg {n : Nat} (W : Pattern (n+1) → Int) (h : ∀ F, 0<=W F) (S : Pattern n) :
    0 <= avoidSum W (.cons false S) - avoidSum W (.cons true S) := by
  rw [firstDifference]
  exact avoidSumNonneg _ (fun F => h (.cons true F)) _

-- Cancellation of (1-z)(L-H)=0 in coefficient form.  No finite degree bound
-- or algebraic assumption about the polynomial ring is needed.
theorem lowHighCancel (L H : Nat → Int) (h0 : L 0=H 0)
    (hs : ∀ i, L (i+1)+H i=H (i+1)+L i) : ∀ i, L i=H i := by
  intro i
  induction i with
  | zero => exact h0
  | succ i ih => have h := hs i; omega

#print axioms crossRunOrder
#print axioms tightParity
#print axioms allowedReflect
#print axioms allowedUsingOrder
#print axioms avoidSumInjective
#print axioms firstDifference
#print axioms avoidSumNonneg
#print axioms firstDifferenceNonneg
#print axioms lowHighCancel
end AlcovedMonotone66
