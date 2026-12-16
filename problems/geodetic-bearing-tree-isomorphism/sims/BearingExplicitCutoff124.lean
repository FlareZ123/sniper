import Std

/- Arithmetic interfaces for the forbidden-shape compression and cutoff proof.
   No graph-theoretic hypotheses or real logarithm bounds are formalized here. -/
namespace BearingExplicitCutoff124

def budget (b : Nat) : Nat -> Nat
  | 0 => 0
  | i + 1 => b * budget b i + b

-- Counts are stored in reverse order of first occurrence. The tail sum
-- bounds the position of the first occurrence of the current type.
def Good (b : Nat) : List Nat -> Prop
  | [] => True
  | k :: ks => Good b ks /\ k <= (b - 1) * ks.sum + b

theorem one_step (b s k : Nat) (hb : 1 <= b)
    (hk : k <= (b - 1) * s + b) : k + s <= b * s + b := by
  have he : (b - 1 + 1) * s = b * s := by
    congr 1
    omega
  rw [Nat.add_mul, Nat.one_mul] at he
  omega

theorem good_sum_le (b : Nat) (hb : 1 <= b) (xs : List Nat)
    (hg : Good b xs) : xs.sum <= budget b xs.length := by
  induction xs with
  | nil => simp [budget]
  | cons k ks ih =>
    have ht : Good b ks := hg.1
    have hk : k <= (b - 1) * ks.sum + b := hg.2
    have hs := ih ht
    have h1 := one_step b ks.sum k hb hk
    have h2 := Nat.mul_le_mul_left b hs
    simp only [List.sum_cons, List.length_cons, budget]
    omega

theorem budget_step (b i : Nat) (hb : 1 <= b) :
    budget b i <= budget b (i + 1) := by
  have h := Nat.mul_le_mul_right (budget b i) hb
  rw [Nat.one_mul] at h
  simp only [budget]
  omega

theorem budget_mono (b i j : Nat) (hb : 1 <= b) (h : i <= j) :
    budget b i <= budget b j := by
  induction h with
  | refl => exact Nat.le_refl _
  | step h ih => exact Nat.le_trans ih (budget_step b _ hb)

theorem repeat_count_obstruction (b : Nat) (hb : 1 <= b)
    (xs : List Nat) (hlen : xs.length <= b)
    (hlarge : budget b b < xs.sum) : Not (Good b xs) := by
  intro hg
  exact Nat.not_lt_of_ge (Nat.le_trans (good_sum_le b hb xs hg)
    (budget_mono b xs.length b hb hlen)) hlarge

-- Exact cross-multiplied rational gap: u/v <= 1 - 1/Q.
theorem integer_gap (u v Q : Nat) (hu : u < v) (hv : v <= Q) :
    u * Q + v <= v * Q := by
  have h := Nat.mul_le_mul_right Q (show u + 1 <= v by omega)
  rw [Nat.add_mul, Nat.one_mul] at h
  omega

-- If k simple cycles of length at most b and a remainder of length < b
-- cover a long walk, there must be at least J cycles.
theorem enough_cycles (b J k s ell : Nat) (hb : 1 <= b)
    (hs : s < b) (hcover : ell <= b*k+s)
    (hlong : b*J+b-1 <= ell) : J <= k := by
  by_cases hn : J <= k
  · exact hn
  · have hk : k+1 <= J := by omega
    have hm := Nat.mul_le_mul_left b hk
    rw [Nat.mul_add, Nat.mul_one] at hm
    omega

#print axioms one_step
#print axioms good_sum_le
#print axioms budget_step
#print axioms budget_mono
#print axioms repeat_count_obstruction
#print axioms integer_gap
#print axioms enough_cycles
end BearingExplicitCutoff124
