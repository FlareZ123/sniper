import Std
namespace AngleLiteral44
set_option maxHeartbeats 1500000

def den5 (u : Rat) : Rat := (u+2)*(u+3)*(u+4)*(u+5)
def d5 (u : Rat) : Nat → Rat
  | 0 => den5 u
  | 1 => -5*(u+1)*(u+2)*(u+3)*(u+4)
  | 2 => 10*u*(u+1)*(u+2)*(u+3)
  | 3 => -10*u*(u-1)*(u+1)*(u+2)
  | 4 => 5*u*(u-2)*(u-1)*(u+1)
  | 5 => -u*(u-3)*(u-2)*(u-1)
  | _ => 0

def den3 (u : Rat) : Rat := (u+2)*(u+3)
def d3 (u : Rat) : Nat → Rat
  | 0 => den3 u
  | 1 => -3*(u+1)*(u+2)
  | 2 => 3*u*(u+1)
  | 3 => -u*(u-1)
  | _ => 0

-- Literal terminating 2F1 consecutive-coefficient recurrence after clearing
-- the Pochhammer denominator.  n and j are Nat, cast explicitly to Rat.
def recurrence (n : Nat) (u : Rat) (c : Nat → Rat) : Prop :=
  ∀ j : Nat, j < n → (↑j+1)*(↑n+u-↑j)*c (j+1) = (↑j-u-1)*(↑n-↑j)*c j

theorem d5_recurrence (u : Rat) : recurrence 5 u (d5 u) := by
  intro j hj
  have h : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl <;> simp [d5, den5] <;> grind

theorem d3_recurrence (u : Rat) : recurrence 3 u (d3 u) := by
  intro j hj
  have h : j=0 ∨ j=1 ∨ j=2 := by omega
  rcases h with rfl | rfl | rfl <;> simp [d3, den3] <;> grind

theorem recurrence_unique_scaled (n : Nat) (u D : Rat) (c d : Nat → Rat)
    (hu : 0 <= u) (hc0 : c 0 = 1) (hd0 : d 0 = D)
    (hc : recurrence n u c) (hd : recurrence n u d) :
    ∀ j : Nat, j <= n → d j = D*c j := by
  intro j; induction j with
  | zero => intro _; rw [hc0, hd0]; simp
  | succ j ih =>
    intro hj
    have hj' : j < n := by omega
    have he := ih (by omega)
    have h1 := hc j hj'
    have h2 := hd j hj'
    rw [he] at h2
    have hcast : (j:Rat) < (n:Rat) := by exact_mod_cast hj'
    have hp : 0 < (↑j+1)*(↑n+u-↑j) := Rat.mul_pos (by grind) (by grind)
    have hz : ((j:Rat)+1)*(↑n+u-↑j)*d (j+1) = ((j:Rat)+1)*(↑n+u-↑j)*(D*c (j+1)) := by
      calc _ = ((j:Rat)-u-1)*(↑n-↑j)*(D*c j) := h2
           _ = D*(((j:Rat)-u-1)*(↑n-↑j)*c j) := by grind
           _ = D*(((j:Rat)+1)*(↑n+u-↑j)*c (j+1)) := by rw [h1]
           _ = _ := by grind
    have hle := Rat.le_of_mul_le_mul_left (show ((j:Rat)+1)*(↑n+u-↑j)*d (j+1) <= ((j:Rat)+1)*(↑n+u-↑j)*(D*c (j+1)) by rw [hz]; exact Rat.le_refl) hp
    have hge := Rat.le_of_mul_le_mul_left (show ((j:Rat)+1)*(↑n+u-↑j)*(D*c (j+1)) <= ((j:Rat)+1)*(↑n+u-↑j)*d (j+1) by rw [hz]; exact Rat.le_refl) hp
    grind

def qa (u : Rat) : Rat := 160*(3-u)*(2-u)*(u+1)*(u+3)*(u+4)
def qb (u : Rat) : Rat := 20*(2-u)*(u+1)*(29*u^2+65*u-36)*(u+3)
def qc (u : Rat) : Rat := 20*(u+1)*(47*u^4+194*u^3+245*u^2+74*u+168)
def qden (u : Rat) : Rat := (u+2)*(u+3)^2*(u+4)^2*(u+5)^2

def w2 (c : Nat → Rat) : Rat := -2*(c 1*c 3+c 2*c 4+c 3*c 5)
def w3 (c : Nat → Rat) : Rat := -3*(c 1*c 4+c 2*c 5)
def w4 (c : Nat → Rat) : Rat := -4*c 1*c 5

theorem source_quotient5 (w2 w3 w4 x : Rat) :
    w2*(2*x+2)+w3*(4*x^2-4)+w4*(8*x^3-4*x+4) =
      (x+1)*(2*w2+4*w3*(x-1)+w4*(8*x^2-8*x+4)) := by grind

theorem scaled_source5 (u x : Rat) :
    2*w2 (d5 u)+4*w3 (d5 u)*(x-1)+w4 (d5 u)*(8*x^2-8*x+4) =
       u*(1-u)*(u+2)*(qa u*x^2+qb u*x+qc u) := by
  unfold w2 w3 w4 qa qb qc; simp [d5]; grind

theorem scaled_source3 (u : Rat) :
    -4*d3 u 1*d3 u 3 = u*(1-u)*(u+2)*12*(u+1) := by
  simp [d3]; grind

theorem den5_square (u : Rat) : den5 u^2=(u+2)*qden u := by unfold den5 qden; grind

#print axioms d5_recurrence
#print axioms d3_recurrence
#print axioms recurrence_unique_scaled
#print axioms source_quotient5
#print axioms scaled_source5
#print axioms scaled_source3
#print axioms den5_square
end AngleLiteral44
