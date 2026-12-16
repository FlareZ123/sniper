import Std

namespace SharedCore20

def fd : List Nat → (Nat → Int) → Nat → Int
  | [], f, n => f n
  | h :: hs, f, n => fd hs f (n+h) - fd hs f n

def mass : List Nat → (Nat → Int) → Nat → Int
  | [], f, n => f n
  | h :: hs, f, n => mass hs f (n+h) + mass hs f n

def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN f n + f n

theorem fd_bounds (hs : List Nat) (f : Nat → Int)
    (hf : ∀ n, 0 ≤ f n) (n : Nat) :
    -mass hs f n ≤ fd hs f n ∧ fd hs f n ≤ mass hs f n := by
  induction hs generalizing n with
  | nil => have hh := hf n; simp [fd,mass]; omega
  | cons h hs ih =>
    have a := ih (n+h)
    have b := ih n
    simp only [fd,mass]
    omega

theorem mass_periodic (hs : List Nat) (f : Nat → Int) (P : Nat)
    (hp : ∀ n, f (n+P) = f n) (n : Nat) : mass hs f (n+P) = mass hs f n := by
  induction hs generalizing n with
  | nil => exact hp n
  | cons h hs ih =>
    simp only [mass]
    rw [show n+P+h = n+h+P by omega, ih (n+h), ih n]

theorem sumN_add (f g : Nat → Int) (P : Nat) :
    sumN (fun n => f n+g n) P = sumN f P + sumN g P := by
  induction P with
  | zero => rfl
  | succ P ih => simp only [sumN,ih]; omega

theorem sumN_mono (f g : Nat → Int) (P : Nat) (h : ∀ n, f n ≤ g n) :
    sumN f P ≤ sumN g P := by
  induction P with
  | zero => simp [sumN]
  | succ P ih => simp only [sumN]; have hh := h P; omega

theorem sumN_const (c : Int) (P : Nat) : sumN (fun _ => c) P = (P : Int)*c := by
  induction P with
  | zero => simp [sumN]
  | succ P ih => simp [sumN,ih,Int.add_mul]

theorem sumN_scale (f : Nat → Int) (c : Int) (P : Nat) :
    sumN (fun n => c*f n) P = c*sumN f P := by
  induction P with
  | zero => simp [sumN]
  | succ P ih => simp [sumN,ih,Int.mul_add]

theorem sumN_shift_one (f : Nat → Int) (P : Nat) :
    sumN (fun n => f (n+1)) P = sumN f P + f P - f 0 := by
  induction P with
  | zero => simp [sumN]
  | succ P ih => simp only [sumN,ih]; omega

theorem sumN_shift_periodic (f : Nat → Int) (P h : Nat)
    (hp : ∀ n, f (n+P) = f n) : sumN (fun n => f (n+h)) P = sumN f P := by
  induction h with
  | zero => simp
  | succ h ih =>
    have hh := sumN_shift_one (fun n => f (n+h)) P
    have hP : f (P+h) = f h := by rw [Nat.add_comm P h,hp]
    rw [hP] at hh
    have heq : (fun n => f (n+(h+1))) = (fun n => f (n+1+h)) := by
      funext n; congr 1; omega
    rw [heq,hh,ih]; simp

theorem sum_mass (hs : List Nat) (f : Nat → Int) (P : Nat)
    (hp : ∀ n, f (n+P) = f n) :
    sumN (mass hs f) P = (2 : Int)^hs.length * sumN f P := by
  induction hs with
  | nil => simp [mass]
  | cons h hs ih =>
    have hper := mass_periodic hs f P hp
    change sumN (fun n => mass hs f (n+h)+mass hs f n) P = _
    rw [sumN_add, sumN_shift_periodic (mass hs f) P h hper, ih]
    simp only [List.length_cons, Int.pow_succ]
    rw [show (2:Int)^hs.length * 2 = (2:Int)^hs.length + 2^hs.length by omega, Int.add_mul]

theorem far_residue (D x M : Int) (hD : 0 < D)
    (hx : -M ≤ x ∧ x ≤ M)
    (hr : D ≤ 3*(x%D) ∧ 3*(x%D) ≤ 2*D) : D ≤ 3*M := by
  have he := Int.emod_add_mul_ediv x D
  by_cases h : 0 ≤ x / D
  · have hm := Int.mul_nonneg (Int.le_of_lt hD) h
    omega
  · have hq : x / D ≤ -1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hq (Int.le_of_lt hD)
    simp at hm
    omega

-- A constant mixed-difference residue in the middle third of the circle
-- consumes at least 1/(3*2^length) of the scaled cyclic mass.
theorem fractional_mass_gate (hs : List Nat) (f : Nat → Int) (P : Nat) (D : Int)
    (hD : 0 < D) (hf : ∀ n, 0 ≤ f n) (hp : ∀ n, f (n+P) = f n)
    (hr : ∀ n, D ≤ 3*(fd hs f n % D) ∧ 3*(fd hs f n % D) ≤ 2*D) :
    (P : Int)*D ≤ 3*(2:Int)^hs.length * sumN f P := by
  have hpoint : ∀ n, D ≤ 3*mass hs f n := fun n =>
    far_residue D (fd hs f n) (mass hs f n) hD (fd_bounds hs f hf n) (hr n)
  have hsum := sumN_mono (fun _ => D) (fun n => 3*mass hs f n) P hpoint
  rw [sumN_const, sumN_scale, sum_mass hs f P hp] at hsum
  simpa [Int.mul_assoc] using hsum

#print axioms fd_bounds
#print axioms mass_periodic
#print axioms sumN_shift_periodic
#print axioms sum_mass
#print axioms far_residue
#print axioms fractional_mass_gate
end SharedCore20
