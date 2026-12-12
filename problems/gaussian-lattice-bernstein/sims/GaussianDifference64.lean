import Std

namespace GaussianDifference64

abbrev Signal := Int -> Int

def diff (h c : Int) (f : Signal) : Signal := fun t => f (t+h) - c*f t

def diffs (xs : List (Int × Int)) (f : Signal) : Signal :=
  match xs with
  | [] => f
  | (h,c)::ys => diffs ys (diff h c f)

-- Translation differences commute, including their exponential-root weights.
theorem diff_commute (h c k d : Int) (f : Signal) :
    diff h c (diff k d f) = diff k d (diff h c f) := by
  funext t
  simp only [diff, Int.mul_sub]
  rw [show t+h+k = t+k+h by omega]
  rw [← Int.mul_assoc, ← Int.mul_assoc, Int.mul_comm c d]
  omega

-- Split an arbitrary short difference into two differences with long steps.
theorem diff_split (h a c d : Int) (f : Signal) (t : Int) :
    diff h c f t = diff (h+a) (c*d) f (t-a) - c*diff a d f (t-a) := by
  simp only [diff, Int.mul_sub, Int.mul_assoc]
  rw [show t-a+(h+a)=t+h by omega, show t-a+a=t by omega]
  omega

-- An eigenfunction of one translation remains an eigenfunction after any difference.
theorem preserve_eigen (h c k d : Int) (f : Signal)
    (hf : ∀ t, f (t+h) = c*f t) : ∀ t, diff k d f (t+h) = c*diff k d f t := by
  intro t
  simp only [diff]
  rw [show t+h+k=t+k+h by omega, hf (t+k), hf t, Int.mul_sub]
  rw [← Int.mul_assoc, ← Int.mul_assoc, Int.mul_comm d c]

theorem diffs_zero (xs : List (Int × Int)) : diffs xs (fun _ => 0) = fun _ => 0 := by
  induction xs with
  | nil => rfl
  | cons hd tl ih =>
    obtain ⟨h,c⟩ := hd
    simp only [diffs]
    have he : diff h c (fun _ => 0) = fun _ => 0 := by
      funext t; simp [diff]
    rw [he, ih]

-- A factor corresponding to any eigen-root annihilates the whole product.
theorem diffs_annihilate (xs : List (Int × Int)) (h c : Int) (f : Signal)
    (hm : (h,c) ∈ xs) (hf : ∀ t, f (t+h) = c*f t) :
    diffs xs f = fun _ => 0 := by
  induction xs generalizing f with
  | nil => simp at hm
  | cons hd tl ih =>
    obtain ⟨k,d⟩ := hd
    rcases List.mem_cons.mp hm with hm | hm
    · have h1 : h=k := congrArg Prod.fst hm
      have h2 : c=d := congrArg Prod.snd hm
      subst k; subst d
      have he : diff h c f = fun _ => 0 := by
        funext t; simp [diff, hf]
      simp only [diffs, he, diffs_zero]
    · exact ih (diff k d f) hm (preserve_eigen h c k d f hf)

-- Normalization by 1+weight bounds both unsigned coefficient numerators.
theorem normalized_coeff (w : Nat) : 1 ≤ 1+w ∧ w ≤ 1+w := by omega

-- Bounded shifts retain the sign of the distance from a root outside its enlarged window.
theorem far_shift_left (u a r k : Int) (h : u+r+k < a) (hs : 0 ≤ k) :
    u-k+r < a := by omega
theorem far_shift_right (u a r k : Int) (h : a+r+k < u) :
    a+r < u-k := by omega

#print axioms diff_commute
#print axioms diff_split
#print axioms preserve_eigen
#print axioms diffs_annihilate
#print axioms normalized_coeff
#print axioms far_shift_left
#print axioms far_shift_right
end GaussianDifference64
