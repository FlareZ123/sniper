import Std
namespace PairedTriangle112

private theorem sq_nonneg (x : Int) : 0 <= x*x := by
  by_cases hx : 0 <= x
  · exact Int.mul_nonneg hx hx
  · have h : 0 <= -x := by omega
    have hp := Int.mul_nonneg h h
    grind

/-- Even cardinality: the ideal ball weight is strictly insufficient. -/
theorem even_ball (r : Int) (hr : 2 <= r) :
    let s := 2*r
    let b := r*(2*r+1)
    let t := 2*b-2
    let w := (s+1)*r*(r+1)-2
    (s-1)*r < b ∧ (s-1)*w < b*(t-b+1) := by
  dsimp
  have he : r*(2*r+1)-(2*r-1)*r = 2*r := by grind
  have hw : r*(2*r+1)*(2*(r*(2*r+1))-2-r*(2*r+1)+1)
      -(2*r-1)*((2*r+1)*r*(r+1)-2) = 2*(2*r-1) := by grind
  omega

/-- Odd cardinality: stop at a partial final ball, 3r+1 slots. -/
theorem odd_ball (r : Int) (hr : 2 <= r) :
    let s := 2*r+1
    let b := (2*r+1)*(r+1)
    let t := 4*r*r+7*r-1
    let w := (s+1)*r*(r+1)-2+(3*r+1)*(r+1)
    (s-1)*(r+1) < b ∧ (s-1)*w < b*(t-b+1) := by
  dsimp
  have he : (2*r+1)*(r+1)-(2*r+1-1)*(r+1) = r+1 := by grind
  have hw : (2*r+1)*(r+1)*(4*r*r+7*r-1-(2*r+1)*(r+1)+1)
      -(2*r+1-1)*((2*r+1+1)*r*(r+1)-2+(3*r+1)*(r+1)) = 3*r-1 := by grind
  omega

/-- Index at least three, with no terminal even-order loss. -/
theorem order_odd (s h : Int) (hh : 9*(s*s+s)+6 <= 8*h) :
    2*(s*s)+3*s-5 <= 2*h := by
  have hs := sq_nonneg (2*s-3)
  have he : (2*s-3)*(2*s-3)=4*(s*s)-12*s+9 := by grind
  omega

/-- Even group, index at least four: pay up to s terminal slots. -/
theorem order_even (s h : Int) (hh : 6*(s*s+s)+4 <= 5*h) :
    2*(s*s)+5*s-5 <= 2*h := by
  have hs := sq_nonneg (4*s-13)
  have he : (4*s-13)*(4*s-13)=16*(s*s)-104*s+169 := by grind
  omega

/-- Elementary ternary group size, for s >= 4. -/
theorem ternary_power (d : Nat) (hd : 4 <= d) :
    (d:Int)*(d:Int)+2*(d:Int) <= (3:Int)^d := by
  induction d with
  | zero => omega
  | succ n ih =>
    by_cases hn : 4 <= n
    · have h := ih hn
      have hs := sq_nonneg (n:Int)
      have hn0 : 0 <= (n:Int) := by omega
      have he : ((n:Int)+1)*((n:Int)+1)+2*((n:Int)+1) = (n:Int)*(n:Int)+4*(n:Int)+3 := by grind
      rw [Int.pow_succ]
      have hc : ((n+1:Nat):Int) = (n:Int)+1 := by omega
      rw [hc,he]
      omega
    · have he : n=3 := by omega
      subst n
      decide

/-- Index-two elementary ternary case: uniform exponential beats needed polynomial. -/
theorem twice_ternary_power (d : Nat) (hd : 4 <= d) :
    4*((d:Int)*(d:Int))+9*(d:Int)+1 <= 2*(3:Int)^d := by
  induction d with
  | zero => omega
  | succ n ih =>
    by_cases hn : 4 <= n
    · have h := ih hn
      have hs := sq_nonneg (n:Int)
      have hn0 : 0 <= (n:Int) := by omega
      rw [Int.pow_succ]
      have hc : ((n+1:Nat):Int) = (n:Int)+1 := by omega
      rw [hc]
      have he2 : ((n:Int)+1)*((n:Int)+1) = (n:Int)*(n:Int)+2*(n:Int)+1 := by grind
      rw [he2]
      omega
    · have he : n=3 := by omega
      subst n
      decide

theorem twice_ternary_monotone (d s : Int) (_hd : 0 <= d) (hs : 4 <= s)
    (hcap : s <= 2*d+1) : 2*(s*s)+5*s-5 <= 2*(4*(d*d)+9*d+1) := by
  have hp := Int.mul_nonneg (show 0 <= 2*d+1-s by omega) (show 0 <= 4*d+2*s+7 by omega)
  have he : (2*d+1-s)*(4*d+2*s+7)=8*(d*d)+18*d+7-2*(s*s)-5*s := by grind
  omega

/-- The gate follows from the stronger triangular estimate. -/
theorem triangle_gate (u B : Int) (hu : 1 <= u) (hB : u*(u+1)+2 <= 2*B) :
    u*u/2+2 <= B := by
  have he : u*(u+1)=u*u+u := by grind
  omega

/-- For m >= 512, the repeated-layer extraction cost satisfies 40(u+2)<=11m. -/
theorem extraction_budget (m u v : Int) (hm : 512 <= m) (_hv : 0 <= v)
    (hv2 : v*v <= 2*m-7) (hu : 4*u <= m+v) : 40*(u+2) <= 11*m := by
  have hvm : 16*v <= m := by
    by_cases hn : 16*v <= m
    · exact hn
    · exfalso
      have hp := Int.mul_pos (show 0 < 16*v-m by omega) (show 0 < 16*v+m by omega)
      have he : (16*v-m)*(16*v+m)=256*(v*v)-m*m := by grind
      have hq := Int.mul_nonneg (show 0 <= m-512 by omega) (show 0 <= m by omega)
      have heq : (m-512)*m=m*m-512*m := by grind
      omega
  omega

#print axioms even_ball
#print axioms odd_ball
#print axioms order_odd
#print axioms order_even
#print axioms ternary_power
#print axioms twice_ternary_power
#print axioms twice_ternary_monotone
#print axioms triangle_gate
#print axioms extraction_budget
end PairedTriangle112
