import Lean

namespace SlopeDeform24

def apery (r : Nat) : Nat := 40 * (r % 8) + 47 * (r / 8)
def good (n : Nat) : Bool := decide (apery (n % 39) ≤ n)
def allowed (j : Nat) : Bool := !good (389-j)
def supports (n : Nat) : List Nat := (List.range n).filter allowed

theorem support80 : supports 80 = [0,7,39,40,46,47,54,78,79] := by decide
theorem support120 : supports 120 = [0,7,39,40,46,47,54,78,79,80,85,86,87,93,94,101,117,118,119] := by decide
theorem forbidden102 : ∀ i : Fin 4, good (389-(102+i.val)) = true := by decide
theorem forbidden149 : ∀ i : Fin 4, good (389-(149+i.val)) = true := by decide
theorem supportBase : ∀ i : Fin 2, allowed ([7,39][i.val]!) = true := by decide
theorem supportTangent : ∀ i : Fin 3, allowed ([46,54,78][i.val]!) = true := by decide

def coeff (a : List Int) (n : Nat) : Int := a[n]?.getD 0

def conv (a b : List Int) (n : Nat) : Int :=
  ((List.range (n+1)).map (fun i => coeff a i * coeff b (n-i))).foldl (· + ·) 0

def q : List Int := [1,1,1,1,1]
def h : List Int := [1,1,1,1]
def k : List Int := [3,2,1]

theorem square_factor : ∀ n : Fin 5,
  conv [1,-2,1] k n.val = coeff [3,-4,0,0,1] n.val := by decide

theorem cube_factor : ∀ n : Fin 5,
  conv [-1,3,-3,1] [3,1] n.val = coeff [-3,8,-6,0,1] n.val := by decide

theorem h_times_y3 : ∀ n : Fin 5,
  conv h [3,1] n.val - coeff q n.val = coeff [2,3,3,3] n.val := by decide

theorem k_square : ∀ n : Fin 5,
  conv k k n.val - coeff q n.val = coeff [8,11,9,3] n.val := by decide

-- The coefficient groups of (1-B z)^8 modulo z^4-1.
def binom8 : List Int := [1,-8,28,-56,70,-56,28,-8,1]
def group (r : Nat) : List (Nat × Int) :=
  ((List.range 9).filter (fun j => j%4=r)).map (fun j => (j,coeff binom8 j))
theorem grouped : (List.range 4).map group =
  [[(0,1),(4,70),(8,1)],[(1,-8),(5,-56)],[(2,28),(6,28)],[(3,-56),(7,-8)]] := by decide

theorem second_order_integer (u v : Int) (h1 : 3*u=11*v) (h2 : 3*u=9*v) : 2*v=0 := by omega

#print axioms support80
#print axioms support120
#print axioms forbidden102
#print axioms forbidden149
#print axioms supportBase
#print axioms supportTangent
#print axioms square_factor
#print axioms cube_factor
#print axioms h_times_y3
#print axioms k_square
#print axioms grouped
#print axioms second_order_integer
end SlopeDeform24
