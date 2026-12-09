import Std

namespace MeteredNewton18

def delta (f : Nat → Int) (n : Nat) : Int := f (n+1) - f n

def diffs : Nat → (Nat → Int) → Nat → Int
  | 0, f => f
  | d+1, f => diffs d (delta f)

def DegreeLE (d : Nat) (f : Nat → Int) : Prop := ∀ n, diffs (d+1) f n = 0

theorem diff_add (j : Nat) (f g : Nat → Int) (n : Nat) :
    diffs j (fun i => f i + g i) n = diffs j f n + diffs j g n := by
  induction j generalizing f g n with
  | zero => rfl
  | succ j ih =>
    simp only [diffs]
    have he : delta (fun i => f i + g i) = (fun i => delta f i + delta g i) := by
      funext i; simp only [delta]; omega
    rw [he, ih]

theorem diff_smul (j : Nat) (f : Nat → Int) (c : Int) (n : Nat) :
    diffs j (fun i => c * f i) n = c * diffs j f n := by
  induction j generalizing f n with
  | zero => rfl
  | succ j ih =>
    simp only [diffs]
    have he : delta (fun i => c * f i) = (fun i => c * delta f i) := by
      funext i; simp only [delta, Int.mul_sub]
    rw [he, ih]

theorem diff_zero (j : Nat) (n : Nat) : diffs j (fun _ => 0) n = 0 := by
  induction j generalizing n with
  | zero => rfl
  | succ j ih =>
    simp only [diffs]
    have he : delta (fun _ => 0) = (fun _ => 0) := by funext i; rfl
    rw [he, ih]

theorem diff_commute (j : Nat) (f : Nat → Int) :
    diffs j (delta f) = delta (diffs j f) := by
  induction j generalizing f with
  | zero => rfl
  | succ j ih => simp only [diffs]; exact ih (delta f)

theorem degree_const (c : Int) : DegreeLE 0 (fun _ => c) := by
  intro n; simp [diffs, delta]

theorem degree_succ {d : Nat} {f : Nat → Int} (h : DegreeLE d f) : DegreeLE (d+1) f := by
  intro n
  change diffs (d+1) (delta f) n = 0
  rw [diff_commute]
  change diffs (d+1) f (n+1) - diffs (d+1) f n = 0
  rw [h (n+1), h n]; rfl

theorem degree_add {d : Nat} {f g : Nat → Int} (hf : DegreeLE d f) (hg : DegreeLE d g) :
    DegreeLE d (fun i => f i + g i) := by
  intro n; rw [diff_add, hf, hg]; rfl

theorem degree_smul {d : Nat} {f : Nat → Int} (hf : DegreeLE d f) (c : Int) :
    DegreeLE d (fun i => c * f i) := by
  intro n; rw [diff_smul, hf]; simp

theorem delta_linear_mul (f : Nat → Int) (c : Int) :
    delta (fun n => (Int.ofNat n+c)*f n) =
      (fun n => (Int.ofNat n+(c+1))*delta f n + f n) := by
  funext n
  have hn : Int.ofNat (n+1) = Int.ofNat n + 1 := by simp
  simp only [delta, hn]
  grind

theorem degree_linear_mul (d : Nat) (f : Nat → Int) (c : Int) (hf : DegreeLE d f) :
    DegreeLE (d+1) (fun n => (Int.ofNat n+c)*f n) := by
  induction d generalizing f c with
  | zero =>
    have hz : delta f = (fun _ => 0) := by funext n; exact hf n
    intro n
    change delta (delta (fun n => (Int.ofNat n+c)*f n)) n = 0
    rw [delta_linear_mul, hz]
    simp only [Int.mul_zero, Int.zero_add]
    exact hf n
  | succ d ih =>
    have hd : DegreeLE d (delta f) := hf
    have hprod := ih (delta f) (c+1) hd
    have h' := degree_add hprod hf
    intro n
    change diffs (d+2) (delta (fun n => (Int.ofNat n+c)*f n)) n = 0
    rw [delta_linear_mul]
    exact h' n

theorem nondecreasing_of_delta (f : Nat → Int) (hd : ∀ n, 0 ≤ delta f n) :
    ∀ n, f 0 ≤ f n := by
  intro n; induction n with
  | zero => exact Int.le_refl _
  | succ n ih => have h := hd n; simp only [delta] at h; omega

theorem lower_of_initial_diffs (d : Nat) (f : Nat → Int) (hd : DegreeLE d f)
    (hc : ∀ j, j ≤ d → 0 ≤ diffs j f 0) : ∀ n, f 0 ≤ f n := by
  induction d generalizing f with
  | zero => apply nondecreasing_of_delta; intro n; have h := hd n; exact Int.le_of_eq h.symm
  | succ d ih =>
    have hh : DegreeLE d (delta f) := hd
    have hs : ∀ j, j ≤ d → 0 ≤ diffs j (delta f) 0 := by
      intro j hj; exact hc (j+1) (by omega)
    have hm := ih (delta f) hh hs
    apply nondecreasing_of_delta; intro n; have h0 := hs 0 (by omega); exact Int.le_trans h0 (hm n)

theorem positive_of_initial_diffs (d : Nat) (f : Nat → Int) (hd : DegreeLE d f)
    (hc : ∀ j, j ≤ d → 0 ≤ diffs j f 0) (h0 : 0 < f 0) : ∀ n, 0 < f n := by
  intro n; exact Int.lt_of_lt_of_le h0 (lower_of_initial_diffs d f hd hc n)

theorem vacancy_redistribute (p x y u v : Int) :
    (x-p)*u + (y-x)*v + (y-x)*(u-v) = (y-p)*u := by
  simp only [Int.sub_mul, Int.mul_sub]; omega

theorem vacancy_boundary (x y v : Int) : (y-x)*v + (y-x)*(0-v) = 0 := by
  simp only [Int.mul_sub, Int.mul_zero]; omega

theorem leading_identity (t : Int) :
    t*(t-1)*(t-5) - 2*(t-1)*t*(t-1) + t*t*(t+1) = t*(3-t) := by
  grind

theorem meter_four_poly (n : Int) :
    (n-3)*(2*(2*n^4+6*n^3-3*n^2-40*n-63)) - 4*((n-4)*(n+1)^4)
      = -2*(n^3-9*n^2-87*n-197) := by
  grind

theorem meter_four_twenty : (17 : Int)*731874 - 4*3111696 = -4926 := by decide

#print axioms degree_linear_mul
#print axioms lower_of_initial_diffs
#print axioms positive_of_initial_diffs
#print axioms vacancy_redistribute
#print axioms vacancy_boundary
#print axioms leading_identity
#print axioms meter_four_poly
#print axioms meter_four_twenty
end MeteredNewton18
