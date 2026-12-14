import Std

namespace CountDual104

def sumN : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n+1, f => sumN n f + f n

theorem sumN_add (n : Nat) (f g : Nat → Nat) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_mul_right (n : Nat) (f : Nat → Nat) (a : Nat) :
    sumN n (fun i => f i * a) = sumN n f * a := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih, Nat.add_mul]

theorem sumN_mul_left (n : Nat) (f : Nat → Nat) (a : Nat) :
    sumN n (fun i => a * f i) = a * sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih, Nat.mul_add]

theorem sumN_zero (n : Nat) : sumN n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN, ih]

theorem sumN_swap (n m : Nat) (f : Nat → Nat → Nat) :
    sumN n (fun i => sumN m (fun j => f i j)) =
    sumN m (fun j => sumN n (fun i => f i j)) := by
  induction n with
  | zero => simp only [sumN]; exact (sumN_zero m).symm
  | succ n ih => simp only [sumN, ih, sumN_add]

theorem sumN_mod_congr (p n : Nat) (f g : Nat → Nat)
    (h : ∀ i, i < n → f i % p = g i % p) :
    sumN n f % p = sumN n g % p := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [Nat.add_mod, Nat.add_mod (sumN n g)]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

-- A finite modular dual certificate is independent of the elimination algorithm.
theorem dual_sound (p r c : Nat) (A : Nat → Nat → Nat) (w b x : Nat → Nat)
    (hrow : ∀ i, i < r → sumN c (fun j => A i j * x j) % p = b i % p)
    (hcol : ∀ j, j < c → sumN r (fun i => w i * A i j) % p = 0)
    (hrhs : sumN r (fun i => w i * b i) % p ≠ 0) : False := by
  apply hrhs
  have h1 : sumN r (fun i => w i * b i) % p =
      sumN r (fun i => w i * sumN c (fun j => A i j * x j)) % p := by
    apply sumN_mod_congr
    intro i hi
    rw [Nat.mul_mod, Nat.mul_mod (w i) (sumN c _), hrow i hi]
  rw [h1]
  simp only [← sumN_mul_left]
  rw [sumN_swap]
  have heq : (fun j => sumN r (fun i => w i * (A i j * x j))) =
      (fun j => sumN r (fun i => w i * A i j) * x j) := by
    funext j
    simp only [← sumN_mul_right, Nat.mul_assoc]
  rw [heq]
  have hz : sumN c (fun j => sumN r (fun i => w i * A i j) * x j) % p =
      sumN c (fun _ => 0) % p := by
    apply sumN_mod_congr
    intro j hj
    rw [Nat.mul_mod, hcol j hj]
    simp
  rw [hz, sumN_zero]
  simp

-- Verify the small-field affine averaging formula on every possible group.
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

def inv5 (x : Nat) : Nat := match x % 5 with
  | 1 => 1 | 2 => 3 | 3 => 2 | 4 => 4 | _ => 0

def kraw (n d r : Nat) : Nat :=
  (sumN (d+1) (fun j => (if j%2=0 then 1 else 4) * choose r j * choose (n-r) (d-j))) % 5

def avg (n d r : Nat) : Nat := (kraw n d r * inv5 (choose n d)) % 5

def center (n r : Nat) : Nat := (n + 10 - 2*r) % 5

def eval (coeff : List Nat) (x : Nat) : Nat :=
  match coeff with | [] => 0 | a::cs => (a + x * eval cs x) % 5

-- Explicit coefficients of the average of a squarefree d-sign monomial;
-- coefficient lists are in ascending power order in x=n-2r.
def coeffs : Nat → Nat → List Nat
  | _, 0 => [1]
  | 1, 1 => [0,1]
  | 2, 1 => [0,3]
  | 2, 2 => [4,0,3]
  | 3, 1 => [0,2]
  | 3, 2 => [2,0,1]
  | 3, 3 => [0,3,0,1]
  | 4, 1 => [0,4]
  | 4, 2 => [3,0,3]
  | 4, 3 => [0,0,0,4]
  | 4, 4 => [1,0,1,0,4]
  | _, _ => []

-- Literal Krawtchouk checks: all n,d,r with 0<=d,r<=n<=4.
theorem average_table : (List.range 5).all (fun n =>
    (List.range (n+1)).all (fun d =>
      (List.range (n+1)).all (fun r =>
        eval (coeffs n d) (center n r) == avg n d r))) = true := by decide

theorem invertible_denominators : (List.range 5).all (fun n =>
    (List.range (n+1)).all (fun d =>
      (choose n d * inv5 (choose n d)) % 5 == 1)) = true := by decide

theorem degree_parity : (List.range 5).all (fun n =>
    (List.range (n+1)).all (fun d =>
      (coeffs n d).length <= d+1 &&
      (List.range (coeffs n d).length).all (fun k =>
        k%2 == d%2 || ((coeffs n d)[k]!) == 0))) = true := by decide

#print axioms dual_sound
#print axioms average_table
#print axioms invertible_denominators
#print axioms degree_parity
end CountDual104
