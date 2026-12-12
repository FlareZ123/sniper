import Std

namespace RelationProfile44

-- The integer exponent cancellation used in multiplicative lattice inversion.
theorem sum_add_map (xs : List α) (f g : α → Int) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem transpose_sum (xs : List α) (ys : List β) (f : α → β → Int) :
    (xs.map (fun x => (ys.map (f x)).sum)).sum =
      (ys.map (fun y => (xs.map (fun x => f x y)).sum)).sum := by
  induction xs with
  | nil =>
    induction ys with
    | nil => simp
    | cons y ys ih => simpa using ih
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    rw [sum_add_map]

theorem sum_mul_map (xs : List α) (f : α → Int) (z : Int) :
    (xs.map (fun x => f x * z)).sum = (xs.map f).sum * z := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.add_mul]

theorem sum_zero_map (xs : List α) (f : α → Int)
    (h : ∀ x ∈ xs, f x = 0) : (xs.map f).sum = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, f y = 0 := fun y hy => h y (by simp [hy])
    simp [hx, ih ht]

theorem mobius_projected_exponents (ls : List α) (qs : List β)
    (mu : α → β → Int) (z : β → Int)
    (h : ∀ q ∈ qs, (ls.map (fun l => mu l q)).sum = 0) :
    (ls.map (fun l => (qs.map (fun q => mu l q * z q)).sum)).sum = 0 := by
  rw [transpose_sum]
  apply sum_zero_map
  intro q hq
  rw [sum_mul_map, h q hq, Int.zero_mul]

-- Integral falling-factorial factors: divided-power coefficients of an
-- automorphism-weighted generator vanish at its proposed exact order.
def falling (n : Int) : Nat → Int
  | 0 => 1
  | j+1 => n * falling (n-1) j

theorem falling_weight_dvd (M n a c : Int) (j : Nat) (h : M ∣ n*a) :
    M ∣ falling n (j+1) * a^(j+1) * c := by
  obtain ⟨k,hk⟩ := h
  refine ⟨k * falling (n-1) j * a^j * c, ?_⟩
  calc
    falling n (j+1) * a^(j+1) * c = (n*a) * (falling (n-1) j * a^j * c) := by
      simp only [falling, Int.pow_succ]
      ac_rfl
    _ = M * (k * falling (n-1) j * a^j * c) := by rw [hk]; ac_rfl

theorem exact_weight_period (M a n : Nat) (hM : 0 < M) :
    M ∣ n*a ↔ (M / Nat.gcd M a) ∣ n := by
  have hp := Nat.gcd_pos_of_pos_left a hM
  have hdiv := Nat.div_mul_cancel (Nat.gcd_dvd_left M a)
  calc
    M ∣ n*a ↔ M ∣ n * Nat.gcd M a := Nat.dvd_mul_gcd_iff_dvd_mul.symm
    _ ↔ (M / Nat.gcd M a) * Nat.gcd M a ∣ n * Nat.gcd M a := by rw [hdiv]
    _ ↔ (M / Nat.gcd M a) ∣ n := Nat.mul_dvd_mul_iff_right hp

-- Unit-triangular recovery of weighted full-support counts, without
-- division by a nonunit automorphism order.
def Cong (M : Int) : List Int → List Int → Prop
  | [], [] => True
  | x::xs, y::ys => M ∣ x-y ∧ Cong M xs ys
  | _, _ => False

def dot : List Int → List Int → Int
  | a::as, x::xs => a*x + dot as xs
  | _, _ => 0

theorem dot_congr (M : Int) (r xs ys : List Int) (h : Cong M xs ys) :
    M ∣ dot r xs - dot r ys := by
  induction r generalizing xs ys with
  | nil => simp [dot]
  | cons a r ih =>
    cases xs with
    | nil => cases ys <;> simp [Cong, dot] at *
    | cons x xs =>
      cases ys with
      | nil => simp [Cong] at h
      | cons y ys =>
        obtain ⟨hxy,ht⟩ := h
        have h1 : M ∣ a*(x-y) := by
          obtain ⟨k,hk⟩ := hxy
          exact ⟨a*k, by rw [hk]; ac_rfl⟩
        have h2 := ih xs ys ht
        have hh := Int.dvd_add h1 h2
        have he : dot (a::r) (x::xs) - dot (a::r) (y::ys) =
            a*(x-y)+(dot r xs-dot r ys) := by
          simp only [dot, Int.mul_sub]
          omega
        rw [he]
        exact hh

def upper : List (List Int) → List Int → List Int
  | r::rs, x::xs => (x + dot r xs)::upper rs xs
  | _, _ => []

theorem upper_injective_mod (M : Int) (rows : List (List Int)) (xs ys : List Int)
    (hx : xs.length = rows.length) (hy : ys.length = rows.length)
    (h : Cong M (upper rows xs) (upper rows ys)) : Cong M xs ys := by
  induction rows generalizing xs ys with
  | nil =>
    have hx' : xs=[] := List.length_eq_zero_iff.mp hx
    have hy' : ys=[] := List.length_eq_zero_iff.mp hy
    simp [hx',hy',Cong]
  | cons r rs ih =>
    cases xs with
    | nil => simp at hx
    | cons x xs =>
      cases ys with
      | nil => simp at hy
      | cons y ys =>
        simp only [upper,Cong] at h
        have ht := ih xs ys (by simpa using hx) (by simpa using hy) h.2
        have hd := dot_congr M r xs ys ht
        have hh := Int.dvd_sub h.1 hd
        change M ∣ x-y ∧ Cong M xs ys
        refine ⟨?_,ht⟩
        have he : x + dot r xs - (y + dot r ys) - (dot r xs - dot r ys) = x-y := by omega
        rwa [he] at hh

#print axioms transpose_sum
#print axioms mobius_projected_exponents
#print axioms falling_weight_dvd
#print axioms exact_weight_period
#print axioms dot_congr
#print axioms upper_injective_mod

end RelationProfile44
