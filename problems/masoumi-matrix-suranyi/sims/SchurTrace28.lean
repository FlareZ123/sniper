import Std

namespace SchurTrace28

abbrev Word := List Nat
abbrev Poly := List (Word × Int)

def encode (w : Word) : Nat := w.foldl (fun n a => 3*n+a) 0
def rotate (w : Word) (i : Nat) : Word := w.drop i ++ w.take i
def key (w : Word) : Nat :=
  ((List.range w.length).flatMap fun i => [encode (rotate w i), encode (rotate w.reverse i)]).foldl min 81

def mul (p q : Poly) : Poly := p.flatMap fun (u,x) => q.map fun (v,y) => (u++v,x*y)
def star (p : Poly) : Poly := p.map fun (u,x) => (u.reverse,x)
def sq (p : Poly) := mul (star p) p

def f (a b c : Nat) : Poly := [([a,a],2),([b,b],-2),([a,c],-1),([c,a],-1),([b,c],1),([c,b],1)]
def comm (a b : Nat) : Poly := [([a,b],1),([b,a],-1)]
def s2 (a b c : Nat) : Poly := [([a,a,a,a],1),([a,a,a,b],-1),([a,a,a,c],-1),([a,a,b,c],1)]
def lhs : Poly := (s2 0 1 2 ++ s2 1 2 0 ++ s2 2 0 1).map fun (w,n) => (w,8*n)
def rhs : Poly := sq (f 0 1 2) ++ sq (f 1 2 0) ++ sq (f 2 0 1) ++
  sq (comm 0 1) ++ sq (comm 1 2) ++ sq (comm 2 0) ++ sq (comm 0 1 ++ comm 1 2 ++ comm 2 0)
def coeff (p : Poly) (k : Nat) : Int := (p.filterMap fun (w,c) => if key w == k then some c else none).sum

theorem exact_cyclic_identity : (List.range 81).map (coeff lhs) = (List.range 81).map (coeff rhs) := by decide

def reflectedSchur (k : Nat) (a b u v w : Int) : Int :=
  a^k*((a-u)^2-w^2) + b^k*((b-v)^2-w^2) + 4*(u+v)^(k-1)*w^2*(2*(u+v)-a-b)
theorem fifth_order_counterexample :
  reflectedSchur 5 64 57 36 25 30 = -99208916 ∧
  36*25 = (30:Int)^2 := by decide

theorem higher_order_sign (k : Int) (hk : 5 ≤ k) : 8*(k+1) < (k+2)*(k+2) := by
  have h : 0 ≤ (k-5)*(k-5) := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms exact_cyclic_identity
#print axioms fifth_order_counterexample
#print axioms higher_order_sign
end SchurTrace28
