import Std

namespace DenseDigits93

def stir : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 0
  | n + 1, k + 1 => stir n k + (k+1)*stir n (k+1)

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def c (a b : Nat) : Int := (List.range a).foldl (fun s i =>
  s + (-1 : Int)^i * (fact i : Int) * (stir a (i+1) : Int) * (-((i+1 : Nat) : Int))^b) 0

def c3 (a b : Nat) : Int :=
  if a%2=0 ∧ b%2=0 then 0 else if a%2=1 ∧ b%2=1 then -1 else 1

theorem c3_table : ∀ a b : Fin 2,
    c (a.val+1) (b.val+1) % 3 = c3 (a.val+1) (b.val+1) % 3 := by decide

theorem c9_table : ∀ a : Fin 7,
    c (a.val+1) (a.val+4) % 9 = (3*((a.val+1 : Nat) : Int)-2)%9 := by decide

theorem mod9_product (x y : Int) :
    (3*x-2)*(3*y-2)-(4+3*(x+y))=9*(x*y-x-y) := by grind

theorem pair4 (v a b : Int) :
    2*v*(2*a+1)*(2*b+1)-2*v = 4*v*(a+b+2*a*b) := by grind
theorem pair8 (v a b : Int) :
    2*(2*v)*(2*a+1)*(2*b+1)-4*v = 8*v*(a+b+2*a*b) := by grind
theorem square4 (v a : Int) :
    v^2*(2*a+1)^2-v^2 = 4*v^2*(a+a^2) := by grind

end DenseDigits93

#print axioms DenseDigits93.c3_table
#print axioms DenseDigits93.c9_table
#print axioms DenseDigits93.mod9_product
#print axioms DenseDigits93.pair4
#print axioms DenseDigits93.pair8
#print axioms DenseDigits93.square4
