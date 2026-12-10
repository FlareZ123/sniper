import Std
set_option warningAsError true
namespace LineChart53

-- A line gate has forced v = alpha * f.  A nonzero scalar
-- multiple of f cannot be in the allowed residue subspace S
-- when f is not in S.  This isolates exactly the two branches.
theorem binary_line_filter {F V : Type} [DecidableEq F]
    (zero one : F) (subOne : F → F) (smul : F → V → V)
    (f : V) (S : V → Prop)
    (hz : zero ≠ one) (hsub : ∀ a, subOne a = zero ↔ a = one)
    (hzero : S (smul zero f))
    (hclose : ∀ a, a ≠ zero → S (smul a f) → S f)
    (hself : ¬ S f) (alpha : F) :
    (alpha = zero ∨ (alpha ≠ zero ∧ S (smul (subOne alpha) f))) ↔
      alpha = zero ∨ alpha = one := by
  constructor
  · intro h
    rcases h with h | ⟨_, hs⟩
    · exact Or.inl h
    · by_cases he : subOne alpha = zero
      · exact Or.inr ((hsub alpha).mp he)
      · exact False.elim (hself (hclose _ he hs))
  · intro h
    rcases h with h | h
    · exact Or.inl h
    · right
      have h' : alpha ≠ zero := by
        intro he
        exact hz (he.symm.trans h)
      have hd : subOne alpha = zero := (hsub alpha).mpr h
      exact ⟨h', by rw [hd]; exact hzero⟩

-- The zero-root condition uses the residue obstruction on ALL
-- potentially active acting characters, not just a matched profile.
theorem zero_root_filter {V : Type} (z v : V) (S : V → V → Prop)
    (hself : ∀ x, x ≠ z → ¬ S x x)
    (hvalid : v = z ∨ (v ≠ z ∧ S v v)) : v = z := by
  rcases hvalid with h | ⟨hn,hs⟩
  · exact h
  · exact False.elim (hself _ hn hs)

-- A nonpositive log-ratio A can be corrected ONCE, for the
-- entire d-factor chart, using a long gate of shift -A*d-C.
-- For strictly negative A, this shift is legal for sufficiently
-- large d, irrespective of the fixed offset C.
theorem correction_shift (A C d : Int) (hA : A ≤ -1)
    (hd : 0 ≤ d) (hCd : C ≤ d) :
    0 ≤ -A*d-C ∧ A*d+C+(-A*d-C)=0 := by
  have ha : 1 ≤ -A := by omega
  have hh := Int.mul_le_mul_of_nonneg_right ha hd
  constructor
  · simp only [Int.one_mul] at hh
    omega
  · grind

def uncorrectedChart (y q : Rat) : Nat → Rat
  | 0 => 1
  | d+1 => uncorrectedChart y q d * (y*(1+q^(2^d)))

def carryProduct (q : Rat) : Nat → Rat
  | 0 => 1
  | d+1 => carryProduct q d * (1+q^(2^d))

theorem factor_constant_once (y q : Rat) (d : Nat) :
    uncorrectedChart y q d = y^d * carryProduct q d := by
  induction d with
  | zero => simp [uncorrectedChart,carryProduct]
  | succ d ih =>
    simp only [uncorrectedChart,carryProduct,ih,Rat.pow_succ]
    grind

theorem one_long_correction (y q r : Rat) (d : Nat)
    (h : r*y^d=1) :
    r*uncorrectedChart y q d=carryProduct q d := by
  rw [factor_constant_once]
  grind

-- Heterogeneous chart covering: one matching term has a very
-- large valuation. All unmatched terms can incur different
-- linear losses. This is the precise sum bound used in the proof.
theorem sum_losses (xs : List (Int × Int))
    (h : ∀ x ∈ xs, -x.2 ≤ x.1) :
    -(xs.map Prod.snd).sum ≤ (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons,List.sum_cons]
    omega

theorem covered_precision (xs : List (Int × Int)) (E : Int)
    (h : ∀ x ∈ xs, -x.2 ≤ x.1)
    (hl : ∀ x ∈ xs, 0 ≤ x.2)
    (hm : ∃ x ∈ xs, E ≤ x.1) :
    E-(xs.map Prod.snd).sum ≤ (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp at hm
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxl := hl x (by simp)
    have ht := fun y hy => h y (List.mem_cons_of_mem x hy)
    have hlt := fun y hy => hl y (List.mem_cons_of_mem x hy)
    rcases hm with ⟨y,hy,hyE⟩
    rcases List.mem_cons.mp hy with rfl | hym
    · have hsum := sum_losses xs ht
      simp only [List.map_cons,List.sum_cons]
      omega
    · have hsum := ih ht hlt ⟨y,hym,hyE⟩
      simp only [List.map_cons,List.sum_cons]
      omega

-- Per-coordinate rank of the new line gate plus j=1 shear
-- is p-1+c, and the old pure line gate costs 2(p-1).
theorem small_line_rank_saving (p c : Nat) (hc : c < p-1) :
    p-1+c < 2*(p-1) := by omega

theorem abelian_quotient_rank_saving (p : Nat) (hp : 3 ≤ p) :
    p < 2*(p-1) ∧ p < p*(p-1) := by
  constructor
  · omega
  · have h : 2 ≤ p-1 := by omega
    have hh := Nat.mul_le_mul_left p h
    omega

-- For powerful class-two sources with elementary abelianization:
-- the stable inactive shear exponent is (p-1)*a, active constant
-- a-1; the length chosen in the manuscript is nonnegative, legal
-- for exponent p^2, and gives the prescribed binary weight.
theorem example_length (p a w : Nat) (hp : 3 ≤ p) (ha : 2 ≤ a)
    (hw : a ≤ w) :
    let n := (p-2)*a+1+w
    2*(p-1) ≤ n ∧ n+(a-1) = (p-1)*a+w := by
  dsimp only
  have hp' : p-2+1=p-1 := by omega
  have hpa : (p-2+1)*a=(p-1)*a := congrArg (fun x => x*a) hp'
  rw [Nat.add_mul, Nat.one_mul] at hpa
  have hma := Nat.mul_le_mul_left (p-1) ha
  omega

theorem example_zero_exponent (p a : Nat) (hp : 1 ≤ p) :
    a+(p-1)*a=p*a := by
  have hh : p-1+1=p := by omega
  have h := congrArg (fun x => x*a) hh
  rw [Nat.add_mul,Nat.one_mul] at h
  omega

#print axioms binary_line_filter
#print axioms zero_root_filter
#print axioms correction_shift
#print axioms factor_constant_once
#print axioms one_long_correction
#print axioms sum_losses
#print axioms covered_precision
#print axioms small_line_rank_saving
#print axioms abelian_quotient_rank_saving
#print axioms example_length
#print axioms example_zero_exponent
end LineChart53
