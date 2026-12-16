import Std

namespace OddUnitSplit58

def countLE (x : Nat) : List Nat → Nat
  | [] => 0
  | a::as => (if a ≤ x then 1 else 0) + countLE x as

def countEQ (x : Nat) : List Nat → Nat
  | [] => 0
  | a::as => (if a = x then 1 else 0) + countEQ x as

/-- Unit intervals contribute exactly their start multiplicity to prefix balance. -/
theorem unit_prefix_balance (L : List Nat) (x : Nat) :
    countLE x L = countLE x (L.map Nat.succ) + countEQ x L := by
  induction L with
  | nil => rfl
  | cons a as ih =>
    simp only [countLE, countEQ, List.map_cons]
    by_cases h : a = x
    · subst a
      have hn : ¬ x.succ ≤ x := by omega
      simp only [Nat.le_refl, ite_true, hn, ite_false]
      omega
    · by_cases h' : a < x
      · have h1 : a ≤ x := by omega
        have h2 : a.succ ≤ x := by omega
        simp [h, h1, h2, ih]; omega
      · have h1 : ¬ a ≤ x := by omega
        have h2 : ¬ a.succ ≤ x := by omega
        simp [h, h1, h2, ih]

/-- A nonnegative projected carry bounded by literal carry has the same
    first zero at the end of an actual positive even interval if the
    pending even matching crosses every earlier coordinate. -/
theorem projected_first_zero (Q q : Nat → Nat) (a b : Nat)
    (hle : ∀ x, Q x ≤ q x) (hb : q b = 0)
    (hpos : ∀ x, a ≤ x → x < b → 0 < Q x) :
    Q b = 0 ∧ ∀ x, a ≤ x → x < b → Q x ≠ 0 := by
  constructor
  · have := hle b; omega
  · intro x hx hy; have := hpos x hx hy; omega

/-- Earlier positive interval starts and ends become permanent barriers:
    no later positive interval can cross either barrier. -/
theorem laminar_after_barriers (a b l r : Nat)
    (_hab : a < b) (_hlr : l < r)
    (ha : ¬ (l ≤ a ∧ a < r)) (hb : ¬ (l ≤ b ∧ b < r)) :
    r ≤ a ∨ (a < l ∧ r ≤ b) ∨ b < l := by
  omega

/-- Exterior-chain starts increase and endpoints decrease, hence their
    lengths are pairwise distinct. -/
theorem exterior_length_strict (a b c d : Nat)
    (h1 : a < c) (h2 : d < b) (h3 : c ≤ d) : d-c < b-a := by omega

/-- Two single merges giving the same signed multiplicity difference use
    the same unordered positive lengths. -/
def delta (x y d : Nat) : Int :=
    (if d = x+y then 1 else 0) - (if d = x then 1 else 0) - (if d = y then 1 else 0)

theorem merge_pair_unique (x y u v : Nat) (hx : 0 < x) (hy : 0 < y)
    (hu : 0 < u) (hv : 0 < v) (he : ∀ d, delta x y d = delta u v d) :
    (x = u ∧ y = v) ∨ (x = v ∧ y = u) := by
  have hsum : x+y = u+v := by
    by_cases heq : x+y = u+v
    · exact heq
    rcases Nat.lt_or_gt_of_ne heq with h | h
    · have h1 : u+v ≠ x+y := by omega
      have h2 : u+v ≠ x := by omega
      have h3 : u+v ≠ y := by omega
      have h4 : u+v ≠ u := by omega
      have h5 : u+v ≠ v := by omega
      have hh := he (u+v)
      simp only [delta, h1, h2, h3, h4, h5, ite_true, ite_false, eq_self] at hh
      omega
    · have h1 : x+y ≠ u+v := by omega
      have h2 : x+y ≠ u := by omega
      have h3 : x+y ≠ v := by omega
      have h4 : x+y ≠ x := by omega
      have h5 : x+y ≠ y := by omega
      have hh := he (x+y)
      simp only [delta, h1, h2, h3, h4, h5, ite_true, ite_false, eq_self] at hh
      omega
  by_cases hxu : x = u
  · left; omega
  · by_cases hxv : x = v
    · right; omega
    · have h1 : x ≠ x+y := by omega
      have h2 : x ≠ u+v := by omega
      have hh := he x
      by_cases hxy : x = y <;> simp only [delta, h1, h2, hxu, hxv, hxy, ite_true, ite_false, eq_self] at hh <;> omega

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem fact_merge (a b : Nat) : fact (a+1)*fact (b+1) ≤ fact (a+b+1) := by
  induction b with
  | zero => simp [fact]
  | succ b ih =>
    calc
      fact (a+1)*fact (b+1+1) = (b+2)*(fact (a+1)*fact (b+1)) := by
        rw [show fact (b+1+1) = (b+2)*fact (b+1) by rfl]; ac_rfl
      _ ≤ (a+b+2)*fact (a+b+1) := Nat.mul_le_mul (by omega) ih
      _ = fact (a+(b+1)+1) := by
        rw [fact]; congr 1 <;> omega

/-- If at least two internal length types are nonempty, retaining one
    exterior endpoint per type costs at most 2*m! in total. -/
theorem fact_two_types (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    fact (a+1)*fact (b+1) ≤ 2*fact (a+b) := by
  induction b with
  | zero => omega
  | succ b ih =>
    by_cases hz : b = 0
    · subst b; simp [fact, Nat.mul_comm]
    · have hb' : 1 ≤ b := by omega
      have h := ih hb'
      calc
        fact (a+1)*fact (b+1+1) = (b+2)*(fact (a+1)*fact (b+1)) := by
          rw [show fact (b+1+1) = (b+2)*fact (b+1) by rfl]; ac_rfl
        _ ≤ (a+b+1)*(2*fact (a+b)) := Nat.mul_le_mul (by omega) h
        _ = 2*fact (a+(b+1)) := by
          rw [show a+(b+1) = (a+b)+1 by omega, fact]; ac_rfl

theorem fact_one_optional_mass (m : Nat) (hm : 2 ≤ m) :
    2*(2*(m+1)*fact m) ≤ fact (m+2) := by
  calc
    2*(2*(m+1)*fact m) = 4*((m+1)*fact m) := by simp only [Nat.mul_assoc]; rw [← Nat.mul_assoc 2 2]
    _ ≤ (m+2)*((m+1)*fact m) := Nat.mul_le_mul_right _ (by omega)
    _ = fact (m+2) := by rw [fact, fact]

theorem fact_one_optional_assembly (f m : Nat) (hf : 1 ≤ f) :
    fact (f+1)*fact (m+2) ≤ 2*fact (m+f+1) := by
  have h := fact_two_types f (m+1) hf (by omega)
  simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using h

theorem fact_no_optional (f m : Nat) (hf : 1 ≤ f) :
    fact f * fact (m+1) ≤ fact (f+m) := by
  obtain ⟨g, hg⟩ : ∃ g, f = g+1 := ⟨f-1, by omega⟩
  subst f
  simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using fact_merge g m

theorem parity_budget (k m p δ : Nat) (hd : δ ≤ 1) (h : k+m = p+δ) :
    min k m ≤ (p+1)/2 := by omega

#print axioms unit_prefix_balance
#print axioms projected_first_zero
#print axioms laminar_after_barriers
#print axioms exterior_length_strict
#print axioms merge_pair_unique
#print axioms fact_merge
#print axioms fact_two_types
#print axioms fact_one_optional_mass
#print axioms fact_one_optional_assembly
#print axioms fact_no_optional
#print axioms parity_budget
end OddUnitSplit58
