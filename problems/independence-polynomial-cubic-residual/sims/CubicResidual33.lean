import Std

-- The graph count identity is analytic; the following is its scalar algebra.
set_option maxHeartbeats 3000000

theorem factor_constant (r : Int) :
  4*r + (r-1)^4 - 1 + (4*r^3-r^4) = 6*r^2 := by grind

theorem cubic_factor (r x : Int) :
  (1+r*x)^4+(r-1)^4*x =
  (1+x)*(1+(4*r+(r-1)^4-1)*x+(4*r^3-r^4)*x^2+r^4*x^3) := by grind

theorem residual_at_minus_one (r : Int) :
  1-(4*r+(r-1)^4-1)+(4*r^3-r^4)-r^4 = -(r-1)^3*(3*r+1) := by grind

theorem nonunimodal_r4 : (1:Nat) < 97 ∧ 96 < 97 ∧ 96 < 256 := by decide

theorem negative_r5 : (1:Nat) < 276 ∧ 150 < 276 ∧ 150 < 500 ∧ (4*5^3-5^4:Int) = -125 := by decide

theorem strict110 : (1:Nat) < 110 ∧ 106 < 110 ∧ 106 < 289 ∧ (289:Nat) < 292 ∧ (1-110+106-289+292:Int) = 0 := by decide

theorem order_lower (e c t n : Nat) (he : 96 ≤ e) (hct : t ≤ c) (h : n + t = 1+e+c) : 97 ≤ n := by omega

theorem order_equality (e c t n : Nat) (he : 96 ≤ e) (hct : t ≤ c) (h : n+t=1+e+c) (hn : n=97) : e=96 ∧ c=t := by omega

theorem order_strict (e c t n : Nat) (he : 106 ≤ e) (hct : t < c) (h : n+t=1+e+c) : 108 ≤ n := by omega

#print axioms factor_constant
#print axioms cubic_factor
#print axioms residual_at_minus_one
#print axioms nonunimodal_r4
#print axioms negative_r5
#print axioms strict110
#print axioms order_lower
#print axioms order_equality
#print axioms order_strict

-- T_r(n,k): number of k-cliques in the balanced complete r-partite graph.
def turan (n r k : Nat) : Nat :=
  let a := (List.range r).foldl (fun a i =>
    let s := n/r + (if i < n%r then 1 else 0)
    (List.range (k+1)).map fun j => a[j]! + (if j=0 then 0 else s*a[j-1]!))
    (1 :: List.replicate k 0)
  a[k]!

def largestN (m r k : Nat) : Nat :=
  ((List.range 33).filter fun n => k ≤ n && turan n r k ≤ m).getLastD k

-- General fold over the at most 4 source sizes, bounded here at n=32.
def shadowUp (m r k j : Nat) : Nat :=
  let (_,_,_,_,a) := (List.range k).foldl (fun (m,r,k,j,a) _ =>
    if m=0 then (m,r,k,j,a) else
      let n := largestN m r k
      (m-turan n r k,r-1,k-1,j-1,a+turan n r j)) (m,r,k,j,0)
  a

def validGreedy (m r k : Nat) : Bool :=
  let (m,_,_,ok) := (List.range k).foldl (fun (m,r,k,ok) _ =>
    if m=0 then (m,r,k,ok) else
      let n := largestN m r k
      (m-turan n r k,r-1,k-1,ok && turan n r k ≤ m && m < turan (n+1) r k)) (m,r,k,true)
  m=0 && ok

theorem edge_shadow : shadowUp 105 4 2 3 = 283 ∧ validGreedy 105 4 2 = true := by decide

theorem triangle_shadows :
  ((List.range 28).all fun j =>
    let t := 256+j
    validGreedy t 4 3 && shadowUp t 4 3 4 ≤ t) = true := by decide

#print axioms edge_shadow
#print axioms triangle_shadows
