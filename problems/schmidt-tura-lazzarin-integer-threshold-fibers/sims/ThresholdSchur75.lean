import Std

namespace ThresholdSchur75

/-- `a` is a list of zero-block multiplicities, `y` is a list of clique
prefix sums; pairs are aligned. `r` is the current Schur parameter. -/
def tri (K r k : Rat) : List (Rat × Rat) → Rat
  | [] => 0
  | [(a,y)] => (r-k-a)*y*y
  | (a,y)::(b,z)::rest =>
      (K+r-a)*y*y - 2*K*y*z + tri K K k ((b,z)::rest)

def next (K r a : Rat) : Rat := K*(r-a)/(K+r-a)

theorem tri_shift (K r s k a y : Rat) (rest : List (Rat × Rat)) :
    tri K r k ((a,y)::rest) = tri K s k ((a,y)::rest)+(r-s)*y*y := by
  cases rest with
  | nil => simp [tri]; grind
  | cons p tail => cases p; simp [tri]; grind

theorem pivot_identity (K r a y z : Rat) (h : K+r-a ≠ 0) :
    (K+r-a)*y*y - 2*K*y*z + K*z*z =
      (K+r-a)*(y-K/(K+r-a)*z)*(y-K/(K+r-a)*z) + next K r a*z*z := by
  unfold next
  grind [Rat.div_def, Rat.mul_inv_cancel]

theorem tri_step (K r k a y b z : Rat) (rest : List (Rat × Rat))
    (h : K+r-a ≠ 0) :
    tri K r k ((a,y)::(b,z)::rest) =
      (K+r-a)*(y-K/(K+r-a)*z)*(y-K/(K+r-a)*z) +
        tri K (next K r a) k ((b,z)::rest) := by
  simp only [tri]
  -- fold the shifted first diagonal back into the tail
  have hs := tri_shift K K (next K r a) k b z rest
  have hp := pivot_identity K r a y z h
  grind

/-- Positive leading pivots, zero final pivot; no graph assumptions hidden. -/
def good (K r k : Rat) : List Rat → Prop
  | [] => False
  | [a] => r = k+a
  | a::b::rest => 0 < K+r-a ∧ good K (next K r a) k (b::rest)

theorem tri_nonnegative (K r k : Rat) (xs : List (Rat × Rat))
    (h : good K r k (xs.map Prod.fst)) : 0 ≤ tri K r k xs := by
  induction xs generalizing r with
  | nil => simp [good] at h
  | cons p tail ih =>
    rcases p with ⟨a,y⟩
    cases tail with
    | nil =>
      simp [good] at h
      have hz : r-k-a=0 := by grind
      simp [tri,hz]
    | cons q rest =>
      rcases q with ⟨b,z⟩
      simp only [List.map_cons, good] at h
      have hd : K+r-a ≠ 0 := by grind
      rw [tri_step K r k a y b z rest hd]
      have hn := ih (r := next K r a) h.2
      have hs : 0 ≤ (y-K/(K+r-a)*z)*(y-K/(K+r-a)*z) := by
        rcases Rat.nonneg_total (y-K/(K+r-a)*z) with hpos | hneg
        · exact Rat.mul_nonneg hpos hpos
        · have hh := Rat.mul_nonneg hneg hneg
          rw [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg] at hh
          exact hh
      have hp := Rat.mul_nonneg (Rat.le_of_lt h.1) hs
      rw [← Rat.mul_assoc] at hp
      exact Rat.add_nonneg hp hn

/-- The actual prefix-coordinate quadratic form after eliminating independent
vertices. The `prev` coordinate is the preceding prefix sum, initially zero. -/
def energy (K k prev : Rat) : List (Rat × Rat) → Rat
  | [] => 0
  | [(a,y)] => K*(y-prev)*(y-prev)-a*y*y-k*y*y
  | (a,y)::(b,z)::rest =>
      K*(y-prev)*(y-prev)-a*y*y + energy K k y ((b,z)::rest)

theorem energy_tri (K k prev a y : Rat) (rest : List (Rat × Rat)) :
    energy K k prev ((a,y)::rest) =
      tri K K k ((a,y)::rest)-2*K*prev*y+K*prev*prev := by
  induction rest generalizing prev a y with
  | nil => simp only [energy,tri]; grind
  | cons p tail ih =>
      rcases p with ⟨b,z⟩
      simp only [energy,tri]
      rw [ih (prev := y) (a := b) (y := z)]
      grind

theorem good_zero (K r k : Rat) (hK : 0 < K) (as : List Rat)
    (h : good K r k as) : ∃ xs : List (Rat × Rat),
      xs.map Prod.fst = as ∧ (∀ p ∈ xs, 0 < p.2) ∧ tri K r k xs = 0 := by
  induction as generalizing r with
  | nil => simp [good] at h
  | cons a rest ih =>
    cases rest with
    | nil =>
      refine ⟨[(a,1)], rfl, ?_, ?_⟩
      · intro p hp; simp at hp; rw [hp]; change (0 : Rat) < 1; decide
      · simp [good] at h
        simp [tri]
        grind
    | cons b tail =>
      simp only [good] at h
      obtain ⟨xs,hxs,hpos,hzero⟩ := ih (r := next K r a) h.2
      cases xs with
      | nil => simp at hxs
      | cons p rest =>
        rcases p with ⟨b',z⟩
        simp only [List.map_cons, List.cons.injEq] at hxs
        have hz : 0 < z := hpos (b',z) (by simp)
        have hd : K+r-a ≠ 0 := by grind
        let y := K/(K+r-a)*z
        have hy : 0 < y := by
          unfold y
          rw [Rat.div_def]
          exact Rat.mul_pos (Rat.mul_pos hK (Rat.inv_pos.mpr h.1)) hz
        refine ⟨(a,y)::(b',z)::rest, ?_, ?_, ?_⟩
        · simp [hxs.1,hxs.2]
        · intro p hp
          simp only [List.mem_cons] at hp
          rcases hp with he | hb | hr
          · rw [he]; exact hy
          · rw [hb]; exact hz
          · exact hpos p (by simp [hr])
        · rw [tri_step K r k a y b' z rest hd,hzero]
          simp [y, Rat.sub_eq_add_neg, Rat.add_neg_cancel, Rat.add_zero]

#print axioms energy_tri
#print axioms good_zero
#print axioms tri_shift
#print axioms pivot_identity
#print axioms tri_step
#print axioms tri_nonnegative

end ThresholdSchur75
