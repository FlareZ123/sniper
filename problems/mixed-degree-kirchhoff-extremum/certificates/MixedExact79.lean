import Std
namespace MixedExact79

def cost (X Y : Int) : Int := 18*(2*X+Y+6)^2+(6*Y+11)^2

def Xstar (r : Nat) : Int := if r%2=0 then 0 else -3

def Ystar (r : Nat) : Int :=
  if r=0 then -6 else if r=3 then 0 else if r%3=1 then -2 else -4

theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by omega
    have h := Int.mul_nonneg hn hn
    grind

theorem abs_bound_square (x k : Int) (hk : 0 ≤ k)
    (h : x*x < (k+1)*(k+1)) : -k ≤ x ∧ x ≤ k := by
  constructor
  · by_cases hm : -k ≤ x
    · exact hm
    · have h1 := Int.mul_nonneg (show 0 ≤ -x-(k+1) by omega) (show 0 ≤ -x+(k+1) by omega)
      grind
  · by_cases hp : x ≤ k
    · exact hp
    · have h1 := Int.mul_nonneg (show 0 ≤ x-(k+1) by omega) (show 0 ≤ x+(k+1) by omega)
      grind

theorem bounded (X Y : Int) (h : cost X Y ≤ 625) :
    -6 ≤ X ∧ X ≤ 2 ∧ -6 ≤ Y ∧ Y ≤ 2 := by
  unfold cost at h
  have h1 := square_nonneg (2*X+Y+6)
  have h2 := square_nonneg (6*Y+11)
  have hp : (2*X+Y+6)*(2*X+Y+6) < (5+1)*(5+1) := by grind
  have hq : (6*Y+11)*(6*Y+11) < (25+1)*(25+1) := by grind
  obtain ⟨hl,hu⟩ := abs_bound_square _ 5 (by decide) hp
  obtain ⟨gl,gu⟩ := abs_bound_square _ 25 (by decide) hq
  omega

theorem candidate_cost : ∀ r : Fin 6, cost (Xstar r) (Ystar r) ≤ 625 := by decide

theorem finite_unique : ∀ (r : Fin 6) (i j : Fin 9),
    let X : Int := (i.val : Int)-6
    let Y : Int := (j.val : Int)-6
    (X+3*(r.val : Int))%6=0 → (Y+2*(r.val : Int))%6=0 →
    cost X Y ≤ cost (Xstar r) (Ystar r) →
    X=Xstar r ∧ Y=Ystar r := by decide

theorem global_unique (r : Fin 6) (X Y : Int)
    (hx : (X+3*(r.val : Int))%6=0) (hy : (Y+2*(r.val : Int))%6=0)
    (hc : cost X Y ≤ cost (Xstar r) (Ystar r)) :
    X=Xstar r ∧ Y=Ystar r := by
  have hh := Int.le_trans hc (candidate_cost r)
  obtain ⟨xlo,xhi,ylo,yhi⟩ := bounded X Y hh
  let i : Fin 9 := ⟨Int.toNat (X+6), by omega⟩
  let j : Fin 9 := ⟨Int.toNat (Y+6), by omega⟩
  have hi : (i.val : Int)-6=X := by dsimp [i]; omega
  have hj : (j.val : Int)-6=Y := by dsimp [j]; omega
  have h := finite_unique r i j
  simp only [hi,hj] at h
  exact h hx hy hc

theorem square_cost_identity (X Y : Rat) :
    18*(2*X+Y+6)^2+(6*Y+11)^2 =
    72*((X/6)^2*36+36*(X/6)*(Y/6)+36*(X/6)+27*(Y/6)^2+29*(Y/6)-166)+12721 := by grind

theorem balanced_defect (n h b : Rat) :
    n^4/48 - h^2*(b*(n-h)-3*b^2/4) =
    (h-n/2)^2*(n^2/2-(h-n/2)^2)/3 +
    (3/4)*h^2*(b-2*(n-h)/3)^2 := by grind

-- The exact homogeneous degree four and degree three expansion.
def F (a b c : Rat) := a^2*(b^2/4+b*c)
def H (a b c : Rat) := -a^2*b/4-a*b^2/4+a^2*c-a*b*c+b^3/3+3*c*b^2/2

theorem homogeneous_expansion (n x y : Rat) :
    let a := n/2+x
    let b := n/3+y
    let c := n-a-b
    F a b c + H a b c =
      n^4/48+25*n^3/1296
      -n^2*(36*x^2+36*x*y+36*x+27*y^2+29*y)/144
      -n*(8*x^3+24*x^2*y+14*x^2+18*x*y^2+42*x*y+y^2)/24
      -(12*x^3*y+12*x^3+9*x^2*y^2+3*x^2*y+9*x*y^2+14*y^3)/12 := by
  dsimp [F,H]; grind

theorem family_degree_two (n : Rat) :
    let a := n/2
    let b := n/3
    let c := n/6
    c ≠ 0 →
    5*a*b/4+b^2/2+a*c+4*b*c+a^2*b/c+3*c^2=83*n^2/72 := by
  dsimp; intro hc; grind

#print axioms global_unique
#print axioms finite_unique
#print axioms square_cost_identity
#print axioms balanced_defect
#print axioms homogeneous_expansion
#print axioms family_degree_two
end MixedExact79
