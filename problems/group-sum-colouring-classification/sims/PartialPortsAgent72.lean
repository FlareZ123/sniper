import Std

namespace PartialPorts72

def fall (x : Int) : Nat → Int
  | 0 => 1
  | n+1 => fall x n * (x - (n : Int))

def sumFrom (f : Nat → Int) (start : Nat) : Nat → Int
  | 0 => 0
  | n+1 => f start + sumFrom f (start+1) n

theorem dvd_mul_right_of_dvd {p a : Int} (h : p ∣ a) (b : Int) : p ∣ a*b := by
  obtain ⟨k,hk⟩ := h
  exact ⟨k*b, by rw [hk, Int.mul_assoc]⟩

theorem dvd_mul_left_of_dvd {p a : Int} (h : p ∣ a) (b : Int) : p ∣ b*a := by
  rw [Int.mul_comm]
  exact dvd_mul_right_of_dvd h b

theorem dvd_pow_succ {p x : Int} (h : p ∣ x) (n : Nat) : p ∣ x^(n+1) := by
  rw [Int.pow_succ]
  exact dvd_mul_left_of_dvd h _

theorem dvd_fall_ge_two (x : Int) (n : Nat) : x-1 ∣ fall x (n+2) := by
  induction n with
  | zero =>
    simp [fall]
  | succ n ih =>
    change x-1 ∣ fall x (n+2)*(x-((n+2 : Nat) : Int))
    exact dvd_mul_right_of_dvd ih _

theorem dvd_fall_shift (x : Int) (n : Nat) : x-1 ∣ fall (x-1) (n+1) := by
  induction n with
  | zero => simp [fall]
  | succ n ih =>
    change x-1 ∣ fall (x-1) (n+1)*(x-1-((n+1 : Nat) : Int))
    exact dvd_mul_right_of_dvd ih _

theorem sum_dvd (p : Int) (f : Nat → Int) (hf : ∀ i, p ∣ f i) (start n : Nat) :
    p ∣ sumFrom f start n := by
  induction n generalizing start with
  | zero => exact Int.dvd_zero p
  | succ n ih => exact Int.dvd_add (hf start) (ih (start+1))

theorem sum_dvd_positive (p : Int) (f : Nat → Int) (hf : ∀ i, 0<i → p ∣ f i)
    (start n : Nat) (hs : 0<start) : p ∣ sumFrom f start n := by
  induction n generalizing start with
  | zero => exact Int.dvd_zero p
  | succ n ih => exact Int.dvd_add (hf start hs) (ih (start+1) (by omega))

theorem diagonal_terms (x : Int) (d : Nat) (hd : 0<d) (c : Nat → Int)
    (hc : c 0=0) (k : Nat) : x-1 ∣ c k * fall x k * (x-(k:Int))^d := by
  cases k with
  | zero => simp [hc]
  | succ k =>
    cases k with
    | zero =>
      obtain ⟨n,rfl⟩ : ∃ n, d=n+1 := ⟨d-1, by omega⟩
      change x-1 ∣ c 1 * fall x 1 * (x-1)^(n+1)
      apply dvd_mul_left_of_dvd
      exact dvd_pow_succ (Int.dvd_refl (x-1)) n
    | succ k =>
      apply dvd_mul_right_of_dvd
      apply dvd_mul_left_of_dvd
      exact dvd_fall_ge_two x k

theorem offdiagonal_terms (x : Int) (d : Nat) (c : Nat → Int) (k : Nat) (hk : 0<k) :
    x-1 ∣ c k * fall (x-1) k * (x-(k:Int))^d := by
  obtain ⟨n,rfl⟩ : ∃ n, k=n+1 := ⟨k-1, by omega⟩
  apply dvd_mul_right_of_dvd
  apply dvd_mul_left_of_dvd
  exact dvd_fall_shift x n

theorem diagonal_divisible (x : Int) (d u : Nat) (hd : 0<d) (c : Nat → Int) (hc : c 0=0) :
    x-1 ∣ sumFrom (fun k => c k * fall x k * (x-(k:Int))^d) 0 (u+1) := by
  apply sum_dvd
  exact diagonal_terms x d hd c hc

theorem offdiagonal_congruence (x : Int) (d u : Nat) (c : Nat → Int) (hc : c 0=1) :
    x-1 ∣ sumFrom (fun k => c k * fall (x-1) k * (x-(k:Int))^d) 0 (u+1) - x^d := by
  simp only [sumFrom, hc, fall, Int.mul_one, Int.one_mul, Int.ofNat_zero, Int.sub_zero, Nat.zero_add]
  have he (v : Int) : x^d+v-x^d=v := by omega
  rw [he]
  exact sum_dvd_positive (x-1) _ (offdiagonal_terms x d c) 1 u (by omega)

theorem power_congruence (x : Int) (n : Nat) : x-1 ∣ x^n-1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Int.pow_succ]
    have he : x^n*x-1 = (x^n-1)*x+(x-1) := by grind
    rw [he]
    exact Int.dvd_add (dvd_mul_right_of_dvd ih x) (Int.dvd_refl _)

theorem regular_sector_unit (x p a b : Int) (d : Nat) (hp : 1<p)
    (hx : p ∣ x-1) (ha : x-1 ∣ a) (hb : x-1 ∣ b-x^d) : ¬ p ∣ a+x*b := by
  have h1 := Int.dvd_trans hx ha
  have h2 := Int.dvd_trans hx hb
  have h3 := Int.dvd_trans hx (power_congruence x (d+1))
  have h4 := dvd_mul_left_of_dvd h2 x
  have he : a+x*b-1 = a+x*(b-x^d)+(x^(d+1)-1) := by
    rw [Int.pow_succ]
    grind
  have h5 : p ∣ a+x*b-1 := by rw [he]; exact Int.dvd_add (Int.dvd_add h1 h4) h3
  intro h6
  have h7 := Int.dvd_sub h6 h5
  have h8 : a+x*b-(a+x*b-1)=1 := by omega
  rw [h8] at h7
  have h9 := Int.emod_eq_zero_of_dvd h7
  rw [Int.emod_eq_of_lt (by omega) hp] at h9
  omega

theorem derivative_magnitude (t l g r b c : Int) (ht : 2≤t) (hl : 2≤l)
    (hg : 0<g) (hr : 0<r) (hb : 0<b) (hc : 0<c) :
    0 < (t*l-1)*g*r+t*(l-1)*b*r+t*c*g := by
  have htl : 0<t*l-1 := by
    have := Int.mul_le_mul_of_nonneg_left hl (show 0≤t by omega)
    omega
  have hl1 : 0<l-1 := by omega
  have hA := Int.mul_pos (Int.mul_pos htl hg) hr
  have hB := Int.mul_pos (Int.mul_pos (Int.mul_pos (show 0<t by omega) hl1) hb) hr
  have hC := Int.mul_pos (Int.mul_pos (show 0<t by omega) hc) hg
  omega

theorem two_link_budget (s t d1 d2 : Nat) (ht : s≤2*t) (h1 : t≤d1) (h2 : t≤d2) : s≤d1+d2 := by omega

theorem port_choices (s : Nat) (hs : 4≤s) : s≤2*(s-2) ∧ s≤2*(s-1) := by omega

#print axioms diagonal_divisible
#print axioms offdiagonal_congruence
#print axioms regular_sector_unit
#print axioms derivative_magnitude
#print axioms two_link_budget
#print axioms port_choices
end PartialPorts72
