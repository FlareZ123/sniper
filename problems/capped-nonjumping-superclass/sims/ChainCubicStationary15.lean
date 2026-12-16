import Std

namespace ChainCubicStationary15

-- Terminal truncation and the averaged min inequality, all at common scale.
theorem min_add_cap (a b c : Nat) : min (a+c) b <= min a b+c := by
  rcases Nat.le_total a b with h | h
  · rw [Nat.min_eq_left h]
    exact Nat.min_le_left _ _
  · rw [Nat.min_eq_right h]
    have hb := Nat.min_le_right (a+c) b
    omega

theorem truncate_min (a b c : Nat) : min a b <= min (a-c) b+c := by
  have ha : a <= (a-c)+c := by omega
  have hm : min a b <= min ((a-c)+c) b := Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left a b) ha, Nat.min_le_right a b⟩
  exact Nat.le_trans hm (min_add_cap (a-c) b c)

def leftTotal : List (Nat × Nat) -> Nat
  | [] => 0
  | (a,_)::xs => a+leftTotal xs

def rightTotal : List (Nat × Nat) -> Nat
  | [] => 0
  | (_,b)::xs => b+rightTotal xs

def minTotal : List (Nat × Nat) -> Nat
  | [] => 0
  | (a,b)::xs => min a b+minTotal xs

theorem min_total_le (xs : List (Nat × Nat)) :
    minTotal xs <= min (leftTotal xs) (rightTotal xs) := by
  induction xs with
  | nil => simp [minTotal,leftTotal,rightTotal]
  | cons p xs ih =>
    obtain ⟨a,b⟩ := p
    have hl := Nat.le_trans ih (Nat.min_le_left _ _)
    have hr := Nat.le_trans ih (Nat.min_le_right _ _)
    have h1 := Nat.min_le_left a b
    have h2 := Nat.min_le_right a b
    simp only [minTotal,leftTotal,rightTotal]
    exact Nat.le_min.mpr ⟨by omega,by omega⟩

-- Exact loss-to-energy scalar inequality.
theorem square_amgm (a b : Nat) : 2*a*b <= a*a+b*b := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨c,rfl⟩ := Nat.exists_eq_add_of_le h
    grind
  · obtain ⟨c,rfl⟩ := Nat.exists_eq_add_of_le h
    grind

theorem completion (s y mu : Nat) :
    2*mu*y <= y*y + (mu-s)*(mu-s) + 2*s*y := by
  have h := square_amgm y (mu-s)
  rcases Nat.le_total s mu with hs | hs
  · obtain ⟨z,rfl⟩ := Nat.exists_eq_add_of_le hs
    have hz : s+z-s=z := by omega
    rw [hz] at h ⊢
    grind
  · have h0 : mu-s=0 := by omega
    have hm := Nat.mul_le_mul_right y (Nat.mul_le_mul_left 2 hs)
    omega

-- Integrated squared ramp bound at integer cutoff.
def rampSquares : Nat -> Nat
  | 0 => 0
  | n+1 => rampSquares n + n*n

theorem ramp_square_cube (n : Nat) : 3*rampSquares n <= n*n*n := by
  induction n with
  | zero => simp [rampSquares]
  | succ n ih =>
    simp only [rampSquares]
    grind

-- Cubic capacity error: 3 a W^2+(W-a)^3 <= W^3+3 W a^2.
theorem cubic_capacity (a b : Nat) :
    3*a*(a+b)*(a+b) + b*b*b <= (a+b)*(a+b)*(a+b)+3*(a+b)*a*a := by
  grind

-- Exact nonnegative polynomial identity behind the cubic AM-GM minimizer.
theorem cubic_amgm (x y : Nat) : 27*x*x*y <= 4*(x+y)*(x+y)*(x+y) := by
  rcases Nat.le_total (2*y) x with h | h
  · obtain ⟨z,rfl⟩ := Nat.exists_eq_add_of_le h
    grind
  · obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le h
    have h2 : (2*y)*(2*y)= (x+z)*(x+z) := congrArg (fun t : Nat => t*t) hz
    have h3 : (2*y)*(2*y)*(2*y)= (x+z)*(x+z)*(x+z) := congrArg (fun t : Nat => t*t*t) hz
    have hx : (2*y)*x*x=(x+z)*x*x := congrArg (fun t : Nat => t*x*x) hz
    have hy : (2*y)*(2*y)*x=(x+z)*(x+z)*x := congrArg (fun t : Nat => t*t*x) hz
    grind

#print axioms min_add_cap
#print axioms truncate_min
#print axioms min_total_le
#print axioms square_amgm
#print axioms completion
#print axioms ramp_square_cube
#print axioms cubic_capacity
#print axioms cubic_amgm

end ChainCubicStationary15
