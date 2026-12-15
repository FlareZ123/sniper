import Mahler141

namespace MahlerThreeDiff141
open Mahler141

def g (k : Nat) : Int := (-1 : Int)^k * (unitProd 3 k : Int)

def f (k : Nat) : Int := -3 - 9*(k : Int) - 9*(k : Int)^2

def d (n : Nat) (k : Nat) : Int :=
  match n with
  | 0 => g k
  | n+1 => d n (k+1) - d n k

theorem g_step (k : Nat) : g (k+1) = (f k+1)*g k := by
  unfold g f
  rw [Int.pow_succ, unitProd]
  change (-1 : Int)^k * (-1) * (↑(unitProd 3 k * intervalProd (3*k) 2)) = _
  rw [intervalProd, intervalProd, intervalProd]
  push_cast
  grind

theorem d_one (k : Nat) : d 1 k = f k * d 0 k := by
  change g (k+1)-g k = f k * g k
  rw [g_step]
  grind

theorem f_diff (k : Nat) : f (k+1)-f k = -18*((k : Int)+1) := by
  unfold f
  push_cast
  grind

theorem d_succ (n k : Nat) : d (n+1) k = d n (k+1) - d n k := rfl

-- Algebraic product difference, separated from recursive rewriting.
theorem product_diff (u v a b : Int) : (u+v)*b-u*a = u*(b-a)+v*b := by grind

theorem d_two (k : Nat) : d 2 k = f k*d 1 k -18*((k : Int)+1)*d 0 (k+1) := by
  calc
    d 2 k = f (k+1)*d 0 (k+1) - f k*d 0 k := by rw [d_succ 1, d_one (k+1), d_one k]
    _ = f k*(d 0 (k+1)-d 0 k)+(f (k+1)-f k)*d 0 (k+1) := by grind
    _ = _ := by rw [← d_succ 0 k, f_diff]; grind

theorem d_recur (m k : Nat) :
    d (m+3) k = f k*d (m+2) k -18*((m : Int)+2)*((k : Int)+1)*d (m+1) (k+1)
      -9*((m : Int)+2)*((m : Int)+1)*d m (k+2) := by
  induction m generalizing k with
  | zero =>
    simp only [Nat.zero_add, Int.natCast_zero]
    calc
      d 3 k = d 2 (k+1)-d 2 k := rfl
      _ = (f (k+1)*d 1 (k+1)-18*(↑(k+1)+1)*d 0 (k+2)) -
          (f k*d 1 k-18*(↑k+1)*d 0 (k+1)) := by rw [d_two (k+1), d_two k]
      _ = _ := by
        have h1 : d 2 k = d 1 (k+1)-d 1 k := rfl
        have h2 : d 1 (k+1) = d 0 (k+2)-d 0 (k+1) := rfl
        have hf := f_diff k
        push_cast at *
        grind
  | succ m ih =>
    calc
      d (m.succ+3) k = d (m+3) (k+1)-d (m+3) k := rfl
      _ = (f (k+1)*d (m+2) (k+1) -18*((m : Int)+2)*(↑(k+1)+1)*d (m+1) (k+1+1)
           -9*((m : Int)+2)*((m : Int)+1)*d m (k+1+2)) -
          (f k*d (m+2) k -18*((m : Int)+2)*(↑k+1)*d (m+1) (k+1)
           -9*((m : Int)+2)*((m : Int)+1)*d m (k+2)) := by rw [ih (k+1), ih k]
      _ = _ := by
        clear ih
        have h1 : d (m.succ+2) k = d (m+2) (k+1)-d (m+2) k := rfl
        have h2 : d (m.succ+1) (k+1) = d (m+1) (k+2)-d (m+1) (k+1) := rfl
        have h3 : d m.succ (k+2) = d m (k+3)-d m (k+2) := rfl
        have h4 : d (m+2) (k+1) = d (m+1) (k+2)-d (m+1) (k+1) := rfl
        have h5 : d (m+1) (k+2) = d m (k+3)-d m (k+2) := rfl
        have hf := f_diff k
        push_cast at *
        grind

def exp (n : Nat) : Nat := (2*n+2)/3

theorem pow_dvd_product (i j k : Nat) (a b : Int) (ha : (3:Int)^i ∣ a)
    (hb : (3:Int)^j ∣ b) (hk : k ≤ i+j) : (3:Int)^k ∣ a*b := by
  obtain ⟨x, hx⟩ := ha
  obtain ⟨y, hy⟩ := hb
  obtain ⟨t, ht⟩ : ∃ t : Nat, i+j=k+t := ⟨i+j-k, by omega⟩
  refine ⟨(3:Int)^t*x*y, ?_⟩
  rw [hx, hy]
  have he : (3:Int)^i * 3^j = 3^k * 3^t := by rw [← Int.pow_add, ht, Int.pow_add]
  grind

theorem f_dvd (k : Nat) : (3:Int)^1 ∣ f k := by
  refine ⟨-1-3*(k:Int)-3*(k:Int)^2, ?_⟩
  unfold f
  grind

theorem eighteen_dvd (a b : Int) : (3:Int)^2 ∣ 18*a*b := by
  refine ⟨2*a*b, ?_⟩
  grind

theorem nine_dvd (a b : Int) : (3:Int)^2 ∣ 9*a*b := by
  refine ⟨a*b, ?_⟩
  grind

theorem smooth_difference_divisibility (n : Nat) : ∀ k : Nat, (3:Int)^exp n ∣ d n k := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro k
    rcases n with _ | n
    · simp [exp]
    rcases n with _ | n
    · rw [d_one]
      apply pow_dvd_product 1 0
      · exact f_dvd k
      · simp
      · decide
    rcases n with _ | n
    · rw [d_two]
      have ha := pow_dvd_product 1 1 2 (f k) (d 1 k) (f_dvd k) (ih 1 (by decide) k) (by decide)
      have hb := pow_dvd_product 2 0 2 (18*((k:Int)+1)) (d 0 (k+1)) (by simpa using eighteen_dvd ((k:Int)+1) 1) (by simp) (by decide)
      exact Int.dvd_sub ha hb
    · change (3:Int)^exp (n+3) ∣ d (n+3) k
      rw [d_recur]
      have h0 := ih n (by omega) (k+2)
      have h1 := ih (n+1) (by omega) (k+1)
      have h2 := ih (n+2) (by omega) k
      have he0 : exp (n+3) ≤ 2+exp n := by unfold exp; omega
      have he1 : exp (n+3) ≤ 2+exp (n+1) := by unfold exp; omega
      have he2 : exp (n+3) ≤ 1+exp (n+2) := by unfold exp; omega
      have ha := pow_dvd_product 1 (exp (n+2)) (exp (n+3)) _ _ (f_dvd k) h2 he2
      have hb := pow_dvd_product 2 (exp (n+1)) (exp (n+3)) _ _ (eighteen_dvd (↑n+2) (↑k+1)) h1 he1
      have hc := pow_dvd_product 2 (exp n) (exp (n+3)) _ _ (nine_dvd (↑n+2) (↑n+1)) h0 he0
      exact Int.dvd_sub (Int.dvd_sub ha hb) hc

#print axioms g_step
#print axioms d_one
#print axioms d_two
#print axioms d_recur
#print axioms smooth_difference_divisibility
end MahlerThreeDiff141
