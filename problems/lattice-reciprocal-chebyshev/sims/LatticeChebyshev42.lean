import Std

set_option warningAsError true
namespace LatticeChebyshev42

/-- Coefficients in ascending order. Trailing zeroes are permitted. -/
def eval : List Int → Int → Int
  | [], _ => 0
  | c :: cs, x => c + x * eval cs x

def add : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a+b) :: add p q

def scale (a : Int) : List Int → List Int
  | [] => []
  | b :: p => (a*b) :: scale a p

def sub (p q : List Int) : List Int := add p (scale (-1) q)
def shift (p : List Int) : List Int := 0 :: p

def mul : List Int → List Int → List Int
  | [], _ => []
  | c :: p, q => add (scale c q) (shift (mul p q))

theorem eval_add (p q : List Int) (x : Int) :
    eval (add p q) x = eval p x + eval q x := by
  induction p generalizing q with
  | nil => simp [add, eval]
  | cons a p ih =>
    cases q with
    | nil => simp [add, eval]
    | cons b q => simp [add, eval, ih]; grind

theorem eval_scale (a : Int) (p : List Int) (x : Int) :
    eval (scale a p) x = a * eval p x := by
  induction p with
  | nil => simp [scale, eval]
  | cons b p ih => simp [scale, eval, ih]; grind

theorem eval_sub (p q : List Int) (x : Int) :
    eval (sub p q) x = eval p x - eval q x := by
  simp [sub, eval_add, eval_scale]; grind

theorem eval_shift (p : List Int) (x : Int) :
    eval (shift p) x = x * eval p x := by simp [shift, eval]

theorem eval_mul (p q : List Int) (x : Int) :
    eval (mul p q) x = eval p x * eval q x := by
  induction p with
  | nil => simp [mul, eval]
  | cons a p ih => simp [mul, eval_add, eval_scale, eval_shift, eval, ih]; grind

/-- Integer-coefficient Chebyshev polynomial T_n. -/
def cheb : Nat → List Int
  | 0 => [1]
  | 1 => [0,1]
  | n+2 => sub (scale 2 (shift (cheb (n+1)))) (cheb n)

def value : Nat → Int → Int
  | 0, _ => 1
  | 1, x => x
  | n+2, x => 2*x*value (n+1) x - value n x

theorem eval_cheb : (n : Nat) → (x : Int) → eval (cheb n) x = value n x
  | 0, x => by simp [cheb, eval, value]
  | 1, x => by simp [cheb, eval, value]
  | n+2, x => by
    simp [cheb, value, eval_sub, eval_scale, eval_shift, eval_cheb n x, eval_cheb (n+1) x]
    grind

def product (p : List (List Int)) : List Int := p.foldr mul [1]
def sum (p : List (List Int)) : List Int := p.foldr add []

def poly (d : Nat) (H : List (List Nat)) : List Int :=
  sum (H.map (fun r => product (r.map (fun (j : Nat) => cheb (Int.natAbs (Int.ofNat d - 2*Int.ofNat j))))))

-- Four examples in the original question.
theorem example2a : poly 2 [[0,0],[1,1]] = [2,0,-4,0,4] := by decide
theorem example2b : poly 2 [[0,0],[1,0]] = [0,0,-2,0,4] := by decide
theorem example3 : poly 3 [[0,0],[1,2],[2,1]] = [0,0,11,0,-24,0,16] := by decide
theorem example4 : poly 4 [[0,0],[1,1],[2,2],[3,3]] = [4,0,-24,0,88,0,-128,0,64] := by decide

#print axioms eval_add
#print axioms eval_scale
#print axioms eval_sub
#print axioms eval_shift
#print axioms eval_mul
#print axioms eval_cheb
#print axioms example2a
#print axioms example2b
#print axioms example3
#print axioms example4
end LatticeChebyshev42
