import Orthogonality106

namespace Reliability106

/-- The exact one-coordinate L2-to-L4 contraction after clearing denominators.
Weights b,a correspond to centered states -a,b.  The integer k is inverse
noise strength. For positive a,b, the condition holds uniformly whenever
(a+b)^2/(a*b) is uniformly bounded and k is chosen sufficiently large. -/
theorem one_bit_fourth (a b k A B : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hk : 2 ≤ k)
    (hscale : 3*(a+b)^2 ≤ k^4*a*b) :
    b*(k*A-a*B)^4+a*(k*A+b*B)^4 ≤
      (a+b)*k^4*(A^2+a*b*B^2)^2 := by
  have hk2 : 4 ≤ k^2 := by
    have h := Int.mul_nonneg (show 0 ≤ k-2 by omega) (show 0 ≤ k+2 by omega)
    grind
  have hk2pos : 0 ≤ k^2 := by omega
  have hcoef1 : 0 ≤ 2*k^4-8*k^2 := by
    have h := Int.mul_nonneg (show 0 ≤ k^2 by omega) (show 0 ≤ 2*k^2-8 by omega)
    grind
  have hab : 0 ≤ a*b := Int.mul_nonneg ha hb
  have hcoef2 : 0 ≤ k^4*a*b - (a^2-a*b+b^2+2*(b-a)^2) := by grind
  have hA2 : 0 ≤ A^2 := by exact Int.sq_nonneg A
  have hB2 : 0 ≤ B^2 := by exact Int.sq_nonneg B
  have hB4 : 0 ≤ B^4 := by
    have h := Int.mul_nonneg hB2 hB2
    grind
  have hterm1 : 0 ≤ (2*k^4-8*k^2)*A^2*B^2 := Int.mul_nonneg (Int.mul_nonneg hcoef1 hA2) hB2
  have hterm2 : 0 ≤ 2*(k*A*B-(b-a)*B^2)^2 := by
    have h := Int.sq_nonneg (k*A*B-(b-a)*B^2)
    grind
  have hterm3 : 0 ≤ (k^4*a*b-(a^2-a*b+b^2+2*(b-a)^2))*B^4 := Int.mul_nonneg hcoef2 hB4
  have hfactor : 0 ≤ (a+b)*a*b := Int.mul_nonneg (Int.mul_nonneg (by omega) ha) hb
  have hsum : 0 ≤ (2*k^4-8*k^2)*A^2*B^2 + 2*(k*A*B-(b-a)*B^2)^2 +
      (k^4*a*b-(a^2-a*b+b^2+2*(b-a)^2))*B^4 := by omega
  have hdiff := Int.mul_nonneg hfactor hsum
  grind

/-- Finite product sum, unnormalized. -/
def bsum (a b : Int) : (n : Nat) → (List Bool → Int) → Int
  | 0, f => f []
  | n+1, f => b * bsum a b n (fun xs => f (false::xs)) +
              a * bsum a b n (fun xs => f (true::xs))

theorem bsum_add (a b : Int) (n : Nat) (f g : List Bool → Int) :
    bsum a b n (fun xs => f xs + g xs) = bsum a b n f + bsum a b n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih => simp only [bsum, ih]; grind

theorem bsum_mul (a b c : Int) (n : Nat) (f : List Bool → Int) :
    bsum a b n (fun xs => c*f xs) = c*bsum a b n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => simp only [bsum, ih]; grind

theorem bsum_nonneg (a b : Int) (n : Nat) (f : List Bool → Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hf : ∀ xs, 0 ≤ f xs) : 0 ≤ bsum a b n f := by
  induction n generalizing f with
  | zero => exact hf []
  | succ n ih =>
    simp only [bsum]
    exact Int.add_nonneg (Int.mul_nonneg hb (ih _ (fun xs => hf (false::xs))))
      (Int.mul_nonneg ha (ih _ (fun xs => hf (true::xs))))

theorem bsum_mono (a b : Int) (n : Nat) (f g : List Bool → Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (h : ∀ xs, f xs ≤ g xs) : bsum a b n f ≤ bsum a b n g := by
  induction n generalizing f g with
  | zero => exact h []
  | succ n ih =>
    simp only [bsum]
    have h0 := Int.mul_le_mul_of_nonneg_left (ih _ _ (fun xs => h (false::xs))) hb
    have h1 := Int.mul_le_mul_of_nonneg_left (ih _ _ (fun xs => h (true::xs))) ha
    omega

theorem bsum_square (a b u v : Int) (n : Nat) (f g : List Bool → Int) :
    bsum a b n (fun xs => (u*f xs+v*g xs)^2) =
      u^2*bsum a b n (fun xs => f xs^2) +
      2*u*v*bsum a b n (fun xs => f xs*g xs) +
      v^2*bsum a b n (fun xs => g xs^2) := by
  have h : (fun xs => (u*f xs+v*g xs)^2) =
      (fun xs => (u^2*f xs^2+2*u*v*(f xs*g xs))+v^2*g xs^2) := by
    funext xs; grind
  rw [h, bsum_add, bsum_add, bsum_mul, bsum_mul, bsum_mul]

/-- Weighted finite Cauchy–Schwarz, without division or square roots. -/
theorem bsum_cs (a b : Int) (n : Nat) (f g : List Bool → Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (bsum a b n (fun xs => f xs*g xs))^2 ≤
      bsum a b n (fun xs => f xs^2) * bsum a b n (fun xs => g xs^2) := by
  let X := bsum a b n (fun xs => f xs^2)
  let Y := bsum a b n (fun xs => g xs^2)
  let Z := bsum a b n (fun xs => f xs*g xs)
  change Z^2 ≤ X*Y
  have hX : 0 ≤ X := bsum_nonneg a b n _ ha hb (fun xs => Int.sq_nonneg (f xs))
  have hY : 0 ≤ Y := bsum_nonneg a b n _ ha hb (fun xs => Int.sq_nonneg (g xs))
  have hquad (u v : Int) : 0 ≤ u^2*X+2*u*v*Z+v^2*Y := by
    have h := bsum_nonneg a b n (fun xs => (u*f xs+v*g xs)^2) ha hb
      (fun xs => Int.sq_nonneg _)
    rw [bsum_square] at h
    exact h
  by_cases hy : 0 < Y
  · have hh := hquad Y (-Z)
    have hprod : 0 ≤ Y*(X*Y-Z^2) := by grind
    have h := Int.nonneg_of_mul_nonneg_right hprod hy
    omega
  · have hy0 : Y = 0 := by omega
    have hz : Z = 0 := by
      apply Classical.byContradiction
      intro hn
      have h := hquad 1 (-(X+1)*Z)
      have hz2 : 1 ≤ Z^2 := by
        have hs := Int.sq_nonneg Z
        by_cases hp : 0 < Z
        · have hh := Int.mul_self_le_mul_self (show (0:Int) ≤ 1 by decide) (show 1 ≤ Z by omega)
          grind
        · have hh := Int.mul_self_le_mul_self (show (0:Int) ≤ 1 by decide) (show 1 ≤ -Z by omega)
          grind
      have hh := Int.mul_nonneg (show 0 ≤ X+1 by omega) (show 0 ≤ Z^2-1 by omega)
      grind
    simp [hz, hy0]

/-- Unnormalized tensor noise: multiplying T_(1/k) by (k*(a+b))^n.
For each x, the first-coordinate output is k*(b*g0+a*g1)+centered(x)*(g1-g0). -/
def noise (a b k : Int) : (n : Nat) → (List Bool → Int) → List Bool → Int
  | 0, f, _ => f []
  | _+1, _, [] => 0
  | n+1, f, x::xs =>
    let g0 := noise a b k n (fun ys => f (false::ys)) xs
    let g1 := noise a b k n (fun ys => f (true::ys)) xs
    k*(b*g0+a*g1)+(if x then b else -a)*(g1-g0)

/-- The local contraction in terms of actual values of a function. -/
theorem one_bit_values (a b k u v : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hk : 2 ≤ k)
    (hscale : 3*(a+b)^2 ≤ k^4*a*b) :
    b*(k*(b*u+a*v)-a*(v-u))^4+a*(k*(b*u+a*v)+b*(v-u))^4 ≤
      (k^4*(a+b)^3)*(b*u^2+a*v^2)^2 := by
  have h := one_bit_fourth a b k (b*u+a*v) (v-u) ha hb hk hscale
  grind

/-- Kernel-checked L2-to-L4 tensorization for arbitrary dimension and every
    integer function on the cube, with nonnegative Bernoulli weights.
    Divide by the normalizing powers to recover the probability statement. -/
theorem tensor_fourth (a b k : Int) (n : Nat) (f : List Bool → Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hk : 2 ≤ k)
    (hscale : 3*(a+b)^2 ≤ k^4*a*b) :
    bsum a b n (fun xs => (noise a b k n f xs)^4) ≤
      (k^4*(a+b)^3)^n*(bsum a b n (fun xs => f xs^2))^2 := by
  induction n generalizing f with
  | zero => simp [bsum, noise]; grind
  | succ n ih =>
    let f0 := fun xs => f (false::xs)
    let f1 := fun xs => f (true::xs)
    let g0 := noise a b k n f0
    let g1 := noise a b k n f1
    let C := k^4*(a+b)^3
    let X := bsum a b n (fun xs => f0 xs^2)
    let Y := bsum a b n (fun xs => f1 xs^2)
    let U := bsum a b n (fun xs => g0 xs^4)
    let V := bsum a b n (fun xs => g1 xs^4)
    let Z := bsum a b n (fun xs => g0 xs^2*g1 xs^2)
    have hC : 0 ≤ C := by
      dsimp [C]
      exact Int.mul_nonneg (Int.pow_nonneg (show 0 ≤ k by omega))
        (Int.pow_nonneg (show 0 ≤ a+b by omega))
    have hCn : 0 ≤ C^n := Int.pow_nonneg hC
    have hX : 0 ≤ X := bsum_nonneg a b n _ ha hb (fun _ => Int.sq_nonneg _)
    have hY : 0 ≤ Y := bsum_nonneg a b n _ ha hb (fun _ => Int.sq_nonneg _)
    have hU : 0 ≤ U := bsum_nonneg a b n _ ha hb (fun _ => Int.pow_nonneg_of_even (by decide))
    have hV : 0 ≤ V := bsum_nonneg a b n _ ha hb (fun _ => Int.pow_nonneg_of_even (by decide))
    have hZ : 0 ≤ Z := bsum_nonneg a b n _ ha hb (fun _ => Int.mul_nonneg (Int.sq_nonneg _) (Int.sq_nonneg _))
    have hIU : U ≤ C^n*X^2 := ih f0
    have hIV : V ≤ C^n*Y^2 := ih f1
    have hcs := bsum_cs a b n (fun xs => g0 xs^2) (fun xs => g1 xs^2) ha hb
    have hcs' : Z^2 ≤ U*V := by
      have h0 : (fun xs => (g0 xs^2)^2) = (fun xs => g0 xs^4) := by funext xs; grind
      have h1 : (fun xs => (g1 xs^2)^2) = (fun xs => g1 xs^4) := by funext xs; grind
      rw [h0,h1] at hcs
      exact hcs
    have hprod : U*V ≤ (C^n*X^2)*(C^n*Y^2) :=
      Int.mul_le_mul hIU hIV hV (Int.mul_nonneg hCn (Int.sq_nonneg _))
    have hZ2 : Z^2 ≤ (C^n*X*Y)^2 := by have h := Int.le_trans hcs' hprod; grind
    have hZbound : Z ≤ C^n*X*Y := by
      apply Classical.byContradiction
      intro h
      have hh := Int.mul_self_lt_mul_self (Int.mul_nonneg (Int.mul_nonneg hCn hX) hY)
        (show C^n*X*Y < Z by omega)
      grind
    have hnoise : bsum a b (n+1) (fun xs => (noise a b k (n+1) f xs)^4) =
        bsum a b n (fun xs => b*(k*(b*g0 xs+a*g1 xs)-a*(g1 xs-g0 xs))^4 +
          a*(k*(b*g0 xs+a*g1 xs)+b*(g1 xs-g0 xs))^4) := by
      simp only [bsum, noise, Bool.false_eq_true, ↓reduceIte]
      rw [bsum_add, bsum_mul, bsum_mul]
      simp [g0, g1, f0, f1, Int.sub_eq_add_neg, Int.neg_mul]
    have hlocal := bsum_mono a b n _ (fun xs => C*(b*g0 xs^2+a*g1 xs^2)^2) ha hb
      (fun xs => one_bit_values a b k (g0 xs) (g1 xs) ha hb hk hscale)
    rw [bsum_mul, bsum_square] at hlocal
    have h0 : (fun xs => (g0 xs^2)^2) = (fun xs => g0 xs^4) := by funext xs; grind
    have h1 : (fun xs => (g1 xs^2)^2) = (fun xs => g1 xs^4) := by funext xs; grind
    rw [h0,h1] at hlocal
    have hloc : bsum a b n (fun xs => b*(k*(b*g0 xs+a*g1 xs)-a*(g1 xs-g0 xs))^4 +
          a*(k*(b*g0 xs+a*g1 xs)+b*(g1 xs-g0 xs))^4) ≤ C*(b^2*U+2*b*a*Z+a^2*V) := hlocal
    have hA := Int.mul_le_mul_of_nonneg_left hIU (Int.sq_nonneg b)
    have hB := Int.mul_le_mul_of_nonneg_left hIV (Int.sq_nonneg a)
    have hD := Int.mul_le_mul_of_nonneg_left hZbound (Int.mul_nonneg (Int.mul_nonneg (show (0:Int) ≤ 2 by decide) hb) ha)
    have htotal : b^2*U+2*b*a*Z+a^2*V ≤ C^n*(b*X+a*Y)^2 := by grind
    have hfinal := Int.le_trans hloc (Int.mul_le_mul_of_nonneg_left htotal hC)
    rw [hnoise]
    change _ ≤ C^(n+1)*(b*X+a*Y)^2
    rw [Int.pow_succ]
    grind

/-- Linearity of the exact scaled tensor noise operator. -/
theorem noise_add (a b k : Int) (n : Nat) (f g : List Bool → Int) (xs : List Bool) :
    noise a b k n (fun ys => f ys+g ys) xs = noise a b k n f xs+noise a b k n g xs := by
  induction n generalizing f g xs with
  | zero => rfl
  | succ n ih =>
    cases xs with
    | nil => simp [noise]
    | cons x xs => simp only [noise, ih]; grind

theorem noise_mul (a b k c : Int) (n : Nat) (f : List Bool → Int) (xs : List Bool) :
    noise a b k n (fun ys => c*f ys) xs = c*noise a b k n f xs := by
  induction n generalizing f xs with
  | zero => rfl
  | succ n ih =>
    cases xs with
    | nil => simp [noise]
    | cons x xs => simp only [noise, ih]; grind

def absentCount : List Bool → Nat
  | [] => 0
  | false::ss => absentCount ss+1
  | true::ss => absentCount ss

def occupiedCount : List Bool → Nat
  | [] => 0
  | false::ss => occupiedCount ss
  | true::ss => occupiedCount ss+1

theorem counts_sum (ss : List Bool) : absentCount ss+occupiedCount ss = ss.length := by
  induction ss with
  | nil => rfl
  | cons s ss ih => cases s <;> simp [absentCount, occupiedCount] <;> omega

/-- The mask monomials are exactly the eigenbasis of the scaled noise operator.
Each absent bit contributes k*(a+b), each occupied bit a+b. -/
theorem noise_monomial (a b k : Int) (ss xs : List Bool) (h : xs.length = ss.length) :
    noise a b k ss.length (monomial a b ss) xs =
      (a+b)^ss.length*k^(absentCount ss)*monomial a b ss xs := by
  induction ss generalizing xs with
  | nil => simp [noise, monomial, absentCount]
  | cons s ss ih =>
    cases xs with
    | nil => simp at h
    | cons x xs =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      cases s with
      | false =>
        simp only [List.length_cons, noise, monomial, Bool.false_eq_true, ↓reduceIte,
          Int.one_mul, absentCount, Int.pow_succ]
        rw [ih xs h]
        grind
      | true =>
        simp only [List.length_cons, noise, monomial, ↓reduceIte, absentCount, Int.pow_succ]
        simp only [centered, Bool.false_eq_true, ↓reduceIte]
        rw [noise_mul, noise_mul, ih xs h]
        cases x <;> simp <;> grind

#print axioms one_bit_fourth
#print axioms bsum_cs
#print axioms tensor_fourth
#print axioms noise_monomial

end Reliability106
