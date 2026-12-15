import Std

/-- Signed polynomial for odd mass 11 and even mass 24, excess 8. -/
theorem odd11_polynomial : ∀ i : Fin 23, ∀ j : Fin 49,
    let x : Int := (i.val : Int) - 11
    let y : Int := (j.val : Int) - 24
    x % 4 = 3 → y % 2 = 0 → -8 <= x*y → x*y <= 8 →
    (x*y)^2 - 3*y^2 - 2*(x*y)*y = 0 := by decide

theorem odd11_principal : (8 : Int)^2 - 3*24^2 - 2*8*24 = -2048 := by decide

theorem odd11_support_limit : 6^2 + 1 + 1 < 3*24-32 := by decide

theorem odd11_quotient_constants : ∀ k : Fin 4,
    let n := 64*2^k.val
    (2048/n)%3 ≠ 0 ∧ n-2 > 2*24 := by decide

def sliceRows (M : Nat) : List (Nat × Nat × Nat) :=
  ([1,2,4,8,16] : List Nat).flatMap fun s =>
    (List.range (M/s)).filterMap fun k =>
      let d := M/s
      let a := 512 + 64*s + 16*s*k
      if 80*(d-k) >= 3*M && a >= 24*M && a%(2*M) == 0 then
        some (s,k,a/M)
      else none

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem slice_empty_large : sliceRows 128 = [] ∧ sliceRows 256 = [] ∧
    sliceRows 512 = [] := by decide

theorem slice_64_rows : sliceRows 64 =
    [(1,60,24),(2,28,24),(4,12,24),(8,4,24),(8,5,26),(16,0,24),(16,1,28)] := by decide

theorem slice_32_high_energy : (sliceRows 32).filter (fun a => a.2.2 >= 44) =
    [(16,0,48)] := by decide

theorem parity_fourier_01 : ∀ i j : Fin 17,
    i.val % 4 = 2 → j.val % 4 = 2 → i.val*j.val <= 16 →
    (i.val*j.val = 4 ∧ i.val^2+j.val^2 = 8) ∨
    (i.val*j.val = 12 ∧ i.val^2+j.val^2 = 40) := by decide

theorem support_eight_even_mass : ∀ e : Fin 9,
    e.val = 2 ∨ e.val = 4 ∨ e.val = 6 → (9-e.val)^2+7+e.val^2 < 64 := by decide

theorem support_even_energy (k1 k2 k3 : Nat)
    (hm : k1+2*k2+3*k3=8) (he : k1+4*k2+9*k3=16) :
    (k1=0 ∧ k2=4 ∧ k3=0) ∨ (k1=3 ∧ k2=1 ∧ k3=1) := by omega

theorem directional_budget (m n dA dB : Nat)
    (hm : m <= dA) (hn : n <= dB) (hd : 4*(dA*dB) <= 72) : m*n <= 18 := by
  have h := Nat.mul_le_mul hm hn
  have h2 : dA*dB <= 18 := by omega
  exact Nat.le_trans h h2

theorem small_y_odd_count (m n : Nat) (hm : 4<=m) (hn : n%2=0)
    (h : m*n <= 18) : n<=4 := by
  have h1 := Nat.mul_le_mul_right n hm
  omega

theorem square_mass_24 (q n : Nat) (h : 48<=q+n) (hn : n<=4) : 44<=q := by omega

#print axioms odd11_polynomial
#print axioms odd11_principal
#print axioms odd11_support_limit
#print axioms odd11_quotient_constants
#print axioms slice_empty_large
#print axioms slice_64_rows
#print axioms slice_32_high_energy
#print axioms parity_fourier_01
#print axioms support_eight_even_mass
#print axioms support_even_energy
#print axioms directional_budget
#print axioms small_y_odd_count
#print axioms square_mass_24
