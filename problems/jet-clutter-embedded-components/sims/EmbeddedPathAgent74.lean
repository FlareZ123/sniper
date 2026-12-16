import Std

/-! Coefficient-level proof for the characteristic-free P5 jet witness.
    No characteristic assumptions. The formal coordinate-change / completed
    local-ring interpretation is proved in the accompanying manuscript. -/
namespace EmbeddedPathAgent74

universe u

section Recurrence
variable {R : Type u} [Zero R] [Mul R]

def iter (a : R) : Nat → R → R
  | 0, b => b
  | n+1, b => a * iter a n b

-- The degree 1,...,s equations of (t-a)w(t)=0 determine all
-- the coefficients below the top coefficient b=w_s.
theorem downward (a : R) (s : Nat) (w : Nat → R)
    (h : ∀ j, j < s → w j = a * w (j+1)) :
    ∀ d, d ≤ s → w (s-d) = iter a d (w s) := by
  intro d
  induction d with
  | zero => intro _; simp [iter]
  | succ d ih =>
    intro hd
    have hl : s-(d+1) < s := by omega
    have he : s-(d+1)+1 = s-d := by omega
    rw [h _ hl, he, ih (by omega)]
    rfl

theorem constant_equation (a : R) (s : Nat) (w : Nat → R)
    (h : ∀ j, j < s → w j = a * w (j+1)) :
    a * w 0 = 0 ↔ iter a (s+1) (w s) = 0 := by
  have hw := downward a s w h s (Nat.le_refl s)
  simp only [Nat.sub_self] at hw
  rw [hw]
  rfl

-- All coefficient equations for the second root are implied by the
-- top equation a*b=c*b, provided multiplication is commutative and
-- associative; this also works in nonreduced rings.
theorem iter_compatible (assoc : ∀ a b c : R, (a*b)*c = a*(b*c))
    (comm : ∀ a b : R, a*b = b*a) (a c b : R)
    (h : a*b = c*b) : ∀ n, a * iter a n b = c * iter a n b := by
  intro n
  induction n with
  | zero => exact h
  | succ n ih =>
    change a * (a * iter a n b) = c * (a * iter a n b)
    calc
      a * (a * iter a n b) = a * (c * iter a n b) := congrArg (fun x => a*x) ih
      _ = (a*c) * iter a n b := (assoc _ _ _).symm
      _ = (c*a) * iter a n b := congrArg (fun x => x * iter a n b) (comm a c)
      _ = c * (a * iter a n b) := assoc _ _ _

theorem two_root_equations (assoc : ∀ a b c : R, (a*b)*c = a*(b*c))
    (comm : ∀ a b : R, a*b = b*a) (a c : R) (s : Nat) (w : Nat → R)
    (hs : 1 ≤ s) (h : ∀ j, j < s → w j = a * w (j+1))
    (h0 : a*w 0 = 0) :
    ((∀ j, j < s → w j = c*w (j+1)) ∧ c*w 0 = 0) ↔ a*w s = c*w s := by
  constructor
  · intro hc
    have ht := h (s-1) (by omega)
    have ht' := hc.1 (s-1) (by omega)
    have e : s-1+1=s := by omega
    rw [e] at ht ht'
    exact ht.symm.trans ht'
  · intro hb
    have hw (j : Nat) (hj : j ≤ s) : w j = iter a (s-j) (w s) := by
      have hd := downward a s w h (s-j) (by omega)
      have e : s-(s-j)=j := by omega
      simpa only [e] using hd
    have eq (j : Nat) (hj : j ≤ s) : a*w j = c*w j := by
      rw [hw j hj]
      exact iter_compatible assoc comm a c (w s) hb _
    refine ⟨?_, ?_⟩
    · intro j hj
      exact (h j hj).trans (eq (j+1) (by omega))
    · exact (eq 0 (by omega)).symm.trans h0
end Recurrence

section Socle
variable {R : Type u} [Zero R] [One R] [Add R] [Sub R]

-- A coefficient array for formal series in x,y,b. Monomial shifts are
-- exact multiplication by x^a y^c b^d.
abbrev Series (R : Type u) := Nat → Nat → Nat → R

def shift (a c d : Nat) (f : Series R) : Series R := fun i j l =>
  if a ≤ i ∧ c ≤ j ∧ d ≤ l then f (i-a) (j-c) (l-d) else 0

def monomial (a c d : Nat) : Series R := fun i j l =>
  if i=a ∧ j=c ∧ l=d then 1 else 0

def zeroSeries : Series R := fun _ _ _ => 0

-- Coefficientwise ideal membership in (x^k, y^k, (x-y)b).
-- For actual formal series this is literally the three-generator ideal.
def InIdeal (k : Nat) (f : Series R) : Prop :=
  ∃ P Q T : Series R, ∀ i j l,
    f i j l = shift k 0 0 P i j l + shift 0 k 0 Q i j l +
      (shift 1 0 1 T i j l - shift 0 1 1 T i j l)

theorem shift_zero (a c d : Nat) :
    shift a c d (zeroSeries : Series R) = zeroSeries := by
  funext i j l
  unfold shift zeroSeries
  split <;> rfl

theorem shift_monomial (a c d e f g : Nat) :
    shift a c d (monomial e f g : Series R) = monomial (a+e) (c+f) (d+g) := by
  funext i j l
  unfold shift monomial
  by_cases h : a ≤ i ∧ c ≤ j ∧ d ≤ l
  · rw [if_pos h]
    have he : (i-a=e ∧ j-c=f ∧ l-d=g) ↔ (i=a+e ∧ j=c+f ∧ l=d+g) := by omega
    simp only [he]
  · rw [if_neg h]
    have he : ¬ (i=a+e ∧ j=c+f ∧ l=d+g) := by omega
    rw [if_neg he]

theorem witness_nonzero (k : Nat) (hk : 1 ≤ k)
    (one_ne_zero : (1 : R) ≠ 0) (zero_add : ∀ a : R, 0+a=a)
    (sub_self : ∀ a : R, a-a=0) :
    ¬ InIdeal k (monomial (k-1) (k-1) 0 : Series R) := by
  rintro ⟨P,Q,T,h⟩
  have he := h (k-1) (k-1) 0
  have hn : ¬ k ≤ k-1 := by omega
  simp [monomial, shift, hn, zero_add, sub_self] at he
  exact one_ne_zero he

theorem x_annihilates (k : Nat) (hk : 1 ≤ k)
    (zero_add : ∀ a : R, 0+a=a) (add_zero : ∀ a : R, a+0=a)
    (sub_self : ∀ a : R, a-a=0) :
    InIdeal k (shift 1 0 0 (monomial (k-1) (k-1) 0 : Series R)) := by
  refine ⟨monomial 0 (k-1) 0, zeroSeries, zeroSeries, ?_⟩
  intro i j l
  rw [shift_monomial, shift_monomial, shift_zero, shift_zero, shift_zero]
  have he : 1+(k-1)=k := by omega
  simp [he, zeroSeries, add_zero, sub_self]

theorem y_annihilates (k : Nat) (hk : 1 ≤ k)
    (zero_add : ∀ a : R, 0+a=a) (add_zero : ∀ a : R, a+0=a)
    (sub_self : ∀ a : R, a-a=0) :
    InIdeal k (shift 0 1 0 (monomial (k-1) (k-1) 0 : Series R)) := by
  refine ⟨zeroSeries, monomial (k-1) 0 0, zeroSeries, ?_⟩
  intro i j l
  rw [shift_monomial, shift_monomial, shift_zero, shift_zero, shift_zero]
  have he : 1+(k-1)=k := by omega
  simp [he, zeroSeries, zero_add, add_zero, sub_self]

theorem b_annihilates (k : Nat) (hk : 2 ≤ k)
    (zero_add : ∀ a : R, 0+a=a) (add_zero : ∀ a : R, a+0=a)
    (sub_self : ∀ a : R, a-a=0) (sub_zero : ∀ a : R, a-0=a)
    (add_sub_cancel : ∀ a b : R, b+(a-b)=a) :
    InIdeal k (shift 0 0 1 (monomial (k-1) (k-1) 0 : Series R)) := by
  refine ⟨zeroSeries, monomial (k-2) 0 1, monomial (k-2) (k-1) 0, ?_⟩
  intro i j l
  rw [shift_monomial, shift_monomial, shift_monomial, shift_monomial, shift_zero]
  have he : 1+(k-2)=k-1 := by omega
  have hf : 1+(k-1)=k := by omega
  simp only [Nat.zero_add, Nat.add_zero, he, hf, zeroSeries, zero_add]
  exact (add_sub_cancel _ _).symm

-- The socle witness survives at b=0 and is killed by all three variables.
theorem socle_witness (k : Nat) (hk : 2 ≤ k)
    (one_ne_zero : (1 : R) ≠ 0) (zero_add : ∀ a : R, 0+a=a)
    (add_zero : ∀ a : R, a+0=a) (sub_self : ∀ a : R, a-a=0)
    (sub_zero : ∀ a : R, a-0=a) (add_sub_cancel : ∀ a b : R, b+(a-b)=a) :
    let m : Series R := monomial (k-1) (k-1) 0
    (¬ InIdeal k m) ∧ InIdeal k (shift 1 0 0 m) ∧
      InIdeal k (shift 0 1 0 m) ∧ InIdeal k (shift 0 0 1 m) := by
  exact ⟨witness_nonzero k (by omega) one_ne_zero zero_add sub_self,
    x_annihilates k (by omega) zero_add add_zero sub_self,
    y_annihilates k (by omega) zero_add add_zero sub_self,
    b_annihilates k hk zero_add add_zero sub_self sub_zero add_sub_cancel⟩
end Socle

#print axioms downward
#print axioms constant_equation
#print axioms two_root_equations
#print axioms shift_monomial
#print axioms witness_nonzero
#print axioms socle_witness
end EmbeddedPathAgent74
