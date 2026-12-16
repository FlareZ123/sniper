import Std

namespace DiameterKernel46

-- All arithmetic in the geodesic attachment-interval argument.
theorem overlap_not_diametral (r sx sy gap D : Nat)
    (hr : 1 <= r) (hsize : sx + sy <= r)
    (hgap : gap <= sx + 1) (hD : 4*r <= D) : sx+sy+gap < D := by
  omega

theorem disjoint_pair_bound (D a b sx sy r : Nat)
    (hab : b <= a) (ha : a <= D) (_hsize : sx+sy <= r)
    (hdist : D <= sx+sy+(a-b)) : b + (D-a) <= sx+sy := by
  omega

theorem interval_budget (s a b : Nat)
    (hs : 1 <= s) (_hab : a <= b) (hspan : b-a <= s+1) :
    b-a+2 <= s+3 /\ s+3 <= 4*s := by omega

def budget : List Nat -> Nat
  | [] => 0
  | s::ss => s+3+budget ss

theorem budget_le (ss : List Nat) (hp : forall s, s ∈ ss -> 1 <= s) :
    budget ss <= 4*ss.sum := by
  induction ss with
  | nil => simp [budget]
  | cons s ss ih =>
    have hs := hp s (by simp)
    have ht := ih (fun t ht => hp t (by simp [ht]))
    simp only [budget, List.sum_cons]
    omega

theorem budget_eq_singletons (ss : List Nat)
    (hp : forall s, s ∈ ss -> 1 <= s)
    (he : budget ss = 4*ss.sum) : forall s, s ∈ ss -> s=1 := by
  induction ss with
  | nil => simp
  | cons s ss ih =>
    have hs := hp s (by simp)
    have hpos : forall t, t ∈ ss -> 1 <= t := fun t ht => hp t (by simp [ht])
    have ht := budget_le ss hpos
    simp only [budget, List.sum_cons] at he
    have hs1 : s=1 := by omega
    have hte : budget ss = 4*ss.sum := by omega
    intro t hmem
    simp only [List.mem_cons] at hmem
    rcases hmem with h | h
    · omega
    · exact ih hpos hte t h

-- E is the union of outside components containing diameter endpoints.
-- Only their boundary edge indices can be blocked inside the central gap.
theorem common_bridge_pigeonhole (r e D B A other ends : Nat)
    (he : e <= r) (hD : 4*r <= D) (hB : B <= e)
    (hA : D <= A+e) (hother : other <= 4*(r-e))
    (hends : ends <= e) (hstrict : 0 < e \/ 4*r < D) :
    other+ends < A-B := by omega

-- For j, a degree-cut crossing is 1 iff j is strictly above one degree
-- and weakly below the other.
def cut (j a b : Nat) : Nat :=
  if (a < j /\ j <= b) \/ (b < j /\ j <= a) then 1 else 0

theorem cut_split (j a b c : Nat) (h : (a <= b /\ b <= c) \/ (c <= b /\ b <= a)) :
    cut j a c = cut j a b + cut j b c := by
  unfold cut
  split <;> split <;> split <;> omega

-- At a positive-diameter connected witness with precisely two leaves,
-- all degrees at most 3, 6r high-low edges require at least 2r degree-3
-- and 3r-1 degree-2 vertices. Here n=D+r+1 and h,t count these.
theorem sharp_lower (r D h t : Nat)
    (hn : h+t+2 = D+r+1) (hhi : 6*r <= 3*h)
    (hlo : 6*r <= 2*t+2) : 4*r <= D := by omega

theorem witness_counts (r : Nat) (hr : 1 <= r) :
    2*r + (3*r-1) + 2 = 4*r+1+r /\ 3*(2*r)=6*r /\ 2*(3*r-1)+2=6*r := by omega

-- Strictly convex lower equality: positive integer cut counts at the
-- first two levels must both be one, and any higher positive cut costs
-- additional positive variation (handled in the mathematical proof).
theorem two_positive_cut_equality (A B v2 v3 : Nat)
    (hA : 0 < A) (hB : 0 < B) (h2 : 1 <= v2) (h3 : 1 <= v3)
    (heq : A*v2+B*v3 = A+B) : v2=1 /\ v3=1 := by
  have ha := Nat.mul_le_mul_left A h2
  have hb := Nat.mul_le_mul_left B h3
  constructor
  · by_cases hn : v2=1
    · exact hn
    · have h : 2 <= v2 := by omega
      have hh := Nat.mul_le_mul_left A h
      simp [Nat.mul_succ] at ha hb hh
      omega
  · by_cases hn : v3=1
    · exact hn
    · have h : 2 <= v3 := by omega
      have hh := Nat.mul_le_mul_left B h
      simp [Nat.mul_succ] at ha hb hh
      omega

#print axioms overlap_not_diametral
#print axioms disjoint_pair_bound
#print axioms interval_budget
#print axioms budget_le
#print axioms budget_eq_singletons
#print axioms common_bridge_pigeonhole
#print axioms cut_split
#print axioms sharp_lower
#print axioms witness_counts
#print axioms two_positive_cut_equality
end DiameterKernel46
