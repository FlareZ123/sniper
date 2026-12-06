import Std

/-! Finite incidence and parity certificates for the direct degree-19 construction.
The punctured-sphere topology and the global signed-digit gluing are analytic. -/
namespace SparseDirect19

abbrev Quad := List Nat

def p : Quad := [3,5,7,9]
def q : Quad := [3,5,7,11]
def r : Quad := [9,11,11,11]
def u : Quad := [1,1,1,1]

def valid (a : Quad) : Bool :=
  a.length == 4 && a.all (fun n => n < 4) && a.eraseDups.length == 4

def odd (a : Quad) : Bool :=
  ([(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)].filter
    (fun ij => a[ij.1]! > a[ij.2]!)).length % 2 == 1

def loads (profiles ranks : List Quad) (j : Nat) : Nat :=
  ((profiles.zip ranks).map (fun (v,a) => v[a[j]!]!)).sum

def cert (profiles ranks : List Quad) (signs : List Bool) : Bool :=
  profiles.length == ranks.length && ranks.all valid &&
  ranks.map odd == signs && [0,1,2,3].all (fun j => loads profiles ranks j <= 19)

def ppp : Bool → Bool → Bool → List Quad
  | false, false, false => [[0,1,2,3],[1,3,2,0],[3,1,0,2]]
  | false, false, true  => [[0,1,2,3],[0,2,3,1],[3,2,0,1]]
  | false, true, false  => [[0,1,2,3],[1,2,3,0],[3,1,0,2]]
  | false, true, true   => [[0,1,2,3],[1,2,3,0],[3,2,0,1]]
  | true, false, false  => [[0,1,3,2],[1,2,0,3],[3,2,1,0]]
  | true, false, true   => [[0,1,3,2],[1,2,0,3],[3,1,2,0]]
  | true, true, false   => [[0,1,3,2],[0,2,1,3],[3,2,1,0]]
  | true, true, true    => [[0,1,3,2],[1,3,0,2],[3,1,2,0]]

def qpp : Bool → Bool → Bool → List Quad
  | false, false, false => [[0,1,2,3],[2,1,3,0],[2,3,0,1]]
  | false, false, true  => [[0,1,2,3],[2,1,3,0],[3,2,0,1]]
  | false, true, false  => [[0,1,2,3],[2,3,1,0],[3,0,2,1]]
  | false, true, true   => [[0,1,2,3],[1,2,3,0],[3,2,0,1]]
  | true, false, false  => [[0,1,3,2],[1,2,0,3],[3,2,1,0]]
  | true, false, true   => [[0,1,3,2],[2,3,0,1],[3,0,1,2]]
  | true, true, false   => [[0,1,3,2],[2,1,0,3],[3,2,1,0]]
  | true, true, true    => [[0,1,3,2],[2,1,0,3],[2,3,1,0]]

def pair : Bool → Bool → List Quad
  | false, false => [[0,1,2,3],[3,2,1,0]]
  | false, true  => [[0,1,2,3],[3,2,0,1]]
  | true, false  => [[1,0,2,3],[2,3,0,1]]
  | true, true   => [[1,0,2,3],[2,3,1,0]]

theorem ppp_all_signs (a b c : Bool) : cert [p,p,p] (ppp a b c) [a,b,c] = true := by
  cases a <;> cases b <;> cases c <;> decide

theorem qpp_all_signs (a b c : Bool) : cert [q,p,p] (qpp a b c) [a,b,c] = true := by
  cases a <;> cases b <;> cases c <;> decide

theorem rp_all_signs (a b : Bool) : cert [r,p] (pair a b) [a,b] = true := by
  cases a <;> cases b <;> decide

theorem qp_all_signs (a b : Bool) : cert [q,p] (pair a b) [a,b] = true := by
  cases a <;> cases b <;> decide

theorem pp_all_signs (a b : Bool) : cert [p,p] (pair a b) [a,b] = true := by
  cases a <;> cases b <;> decide

theorem pu_all_signs (a b : Bool) : cert [p,u] (pair a b) [a,b] = true := by
  cases a <;> cases b <;> decide

theorem reversal_even : odd [3,2,1,0] = false := by decide

-- The literal signed relations force the intended prefix update.
theorem double_step (x a b w : Int) (ha : a = x) (hb : b = x)
    (hw : w = a+b) : w = 2*x := by omega

theorem signed_step (x y a b w z d : Int) (ha : a = y) (hb : b = y)
    (hw : w = a+b) (hz : z = w+d*x) : z = 2*y+d*x := by omega

theorem counts (k b : Nat) :
    4*(3*k+2*b+1) + (12*(2*k+b)+23*(k+b)+1) = 59*k+43*b+5 := by omega

theorem edge_count (k b : Nat) :
    4*(12*(2*k+b)+23*(k+b)+1) = 188*k+140*b+4 := by omega

theorem vertex_bound (k b K : Nat) (hk : k <= K+1) (hb : 2*b <= k) :
    59*k+43*b+5 <= 81*(K+1)+5 := by omega

theorem edge_bound (k b K : Nat) (hk : k <= K+1) (hb : 2*b <= k) :
    188*k+140*b+4 <= 258*(K+1)+4 := by omega

#print axioms ppp_all_signs
#print axioms qpp_all_signs
#print axioms rp_all_signs
#print axioms qp_all_signs
#print axioms pp_all_signs
#print axioms pu_all_signs
#print axioms reversal_even
#print axioms double_step
#print axioms signed_step
#print axioms counts
#print axioms edge_count
#print axioms vertex_bound
#print axioms edge_bound
end SparseDirect19
