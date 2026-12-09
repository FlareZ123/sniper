import Std

namespace FourierBernstein31

def diff (b : Int) (f : Nat → Int) (t : Nat) : Int := f (t+1) - b*f t

def applyDiffs : List Int → (Nat → Int) → Nat → Int
  | [], f => f
  | b::bs, f => applyDiffs bs (diff b f)

def rootProduct (a : Int) : List Int → Int
  | [] => 1
  | b::bs => (a-b) * rootProduct a bs

theorem diff_exp (a b c : Int) (t : Nat) :
    diff b (fun u => c*a^u) t = (c*(a-b))*a^t := by
  simp [diff, Int.pow_succ]
  grind

theorem applyDiffs_exp (bs : List Int) (a c : Int) (t : Nat) :
    applyDiffs bs (fun u => c*a^u) t = (c*rootProduct a bs)*a^t := by
  induction bs generalizing c with
  | nil => simp [applyDiffs, rootProduct]
  | cons b bs ih =>
    have he : diff b (fun u => c*a^u) = (fun u => (c*(a-b))*a^u) := by
      funext u
      exact diff_exp a b c u
    simp only [applyDiffs, he, ih, rootProduct]
    grind

theorem rootProduct_zero_of_mem (bs : List Int) (a : Int) (h : a ∈ bs) :
    rootProduct a bs = 0 := by
  induction bs with
  | nil => simp at h
  | cons b bs ih =>
    simp only [List.mem_cons] at h
    rcases h with rfl | h
    · simp [rootProduct]
    · simp [rootProduct, ih h]

theorem annihilate_exp (bs : List Int) (a c : Int) (h : a ∈ bs) (t : Nat) :
    applyDiffs bs (fun u => c*a^u) t = 0 := by
  rw [applyDiffs_exp, rootProduct_zero_of_mem bs a h]
  simp

theorem applyDiffs_add (bs : List Int) (f g : Nat → Int) (t : Nat) :
    applyDiffs bs (fun u => f u + g u) t =
      applyDiffs bs f t + applyDiffs bs g t := by
  induction bs generalizing f g with
  | nil => rfl
  | cons b bs ih =>
    have he : diff b (fun u => f u + g u) = (fun u => diff b f u + diff b g u) := by
      funext u
      simp [diff]
      grind
    simp only [applyDiffs, he, ih]

theorem applyDiffs_zero (bs : List Int) (t : Nat) :
    applyDiffs bs (fun _ => 0) t = 0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have he : diff b (fun _ => 0) = (fun _ => 0) := by
      funext u
      simp [diff]
    simp [applyDiffs, he, ih]

def expSum : List (Int × Int) → Nat → Int
  | [], _ => 0
  | (a,c)::ps, t => c*a^t + expSum ps t

theorem annihilate_expSum (bs : List Int) (ps : List (Int × Int))
    (h : ∀ p ∈ ps, p.1 ∈ bs) (t : Nat) : applyDiffs bs (expSum ps) t = 0 := by
  induction ps with
  | nil => exact applyDiffs_zero bs t
  | cons p ps ih =>
    rcases p with ⟨a,c⟩
    have hhead : a ∈ bs := h (a,c) (by simp)
    have htail : ∀ p ∈ ps, p.1 ∈ bs := fun p hp => h p (by simp [hp])
    have he : expSum ((a,c)::ps) = (fun u => c*a^u + expSum ps u) := rfl
    rw [he, applyDiffs_add, annihilate_exp bs a c hhead, ih htail]
    simp

theorem subspace_exponent_numerator (d k m : Nat) (h : d = k+m) :
    d+k = 2*k+m := by omega

theorem high_recurrence_sample_range (n j : Nat) (hn : 0 < n) (hj : j < n) :
    n ≤ n+j ∧ n+j < 2*n ∧ n+j < 4*n := by omega

#print axioms diff_exp
#print axioms applyDiffs_exp
#print axioms annihilate_expSum
#print axioms subspace_exponent_numerator
#print axioms high_recurrence_sample_range
end FourierBernstein31
