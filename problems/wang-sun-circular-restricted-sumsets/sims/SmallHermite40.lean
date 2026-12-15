import Std
namespace SmallHermite40

def mulLinear (sign : Int) (xs : List Int) : List Int :=
  List.zipWith (· + ·) (xs ++ [0]) (0 :: xs.map (sign * ·))
def plusPower : Nat → List Int
  | 0 => [1]
  | n+1 => mulLinear 1 (plusPower n)
def minusPower (xs : List Int) : Nat → List Int
  | 0 => xs
  | n+1 => mulLinear (-1) (minusPower xs n)
def coeff (c s k : Nat) : Int := (minusPower (plusPower c) s)[k]?.getD 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem interior11 : ∀ c s k : Fin 12,
  c.val+s.val≤11 → 3≤k.val → k.val+3≤c.val+s.val →
  coeff c.val s.val k.val=0 ∨ 277200 % (coeff c.val s.val k.val).natAbs=0 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem interior12 : ∀ c s k : Fin 13,
  c.val+s.val≤12 → 3≤k.val → k.val+3≤c.val+s.val →
  coeff c.val s.val k.val=0 ∨ 14137200 % (coeff c.val s.val k.val).natAbs=0 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem interior13 : ∀ c s k : Fin 14,
  c.val+s.val≤13 → 3≤k.val → k.val+3≤c.val+s.val →
  coeff c.val s.val k.val=0 ∨ 5329724400 % (coeff c.val s.val k.val).natAbs=0 := by decide

def tri (q ell r : Nat) : List Nat :=
  (List.range (ell-1)).flatMap fun i =>
    (List.range (ell-i-1)).map fun j => ((i+1)*r + (j+1)*(r-1)) % q
def notFull (q ell r : Nat) : Bool :=
  (List.range q).any fun x => !(tri q ell r).contains x
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem triangle13 : ∀ r : Fin 13, 2≤r.val → notFull 13 6 r.val=true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem triangle19 : ∀ r : Fin 19, 2≤r.val → notFull 19 7 r.val=true := by decide

theorem density_forces_degree (ell c s k Q : Nat)
  (hc : c=s+ell) (hm : ell*ell=2*(k*Q+s)+ell)
  (hdens : ell*ell ≥ 2*(k*Q)+Q) : c+s≥Q := by omega

theorem singleton_support (m n d t : Nat) (hm : 2≤m) (ht : 1≤t)
    (hd : m+n=d+3) (hrow : n+t*(m-2)≤d) : False := by
  have h : m-2≤t*(m-2) := by
    exact Nat.le_mul_of_pos_left (m-2) ht
  omega

theorem two_by_two_aux (d W z : Nat) (hbudget : W+z≥4)
    (hlower : 2*d+z≤2*d+2-W) (hW : W≤d) : False := by omega

theorem support_two_bound (n r : Nat) (hn : 7≤n) (hr : 3≤r)
    (h : r*(n-4)≤2*(n-3)) : False := by
  have h' : 3*(n-4)≤r*(n-4) := Nat.mul_le_mul_right _ hr
  omega

theorem small_fiber_bound (m t a : Nat) (hm : m≤10) (ht : 3≤t)
    (ha : 4≤a) (hrow : t*(a-2)≤m-3) : a=4 ∧ t=3 ∧ 9≤m := by
  have h1 : 3*(a-2)≤t*(a-2) := Nat.mul_le_mul_right _ ht
  have h2 : t*2≤t*(a-2) := Nat.mul_le_mul_left _ (by omega)
  omega

theorem three_column_boundary (m n b0 b1 b2 u v e W : Nat)
    (hm : 9≤m) (hm' : m≤10) (hn : m≤n)
    (hB : b0+b1+b2=n) (hA : u+v+4=m)
    (hslack : e+W≤m-9)
    (hu : 2*u+b0+b2≤b1+6+e+W)
    (hv : 2*v+b0+b2≤b1+6+e+W)
    (hcol : 3*b1≤n+3) : False := by omega

#print axioms interior11
#print axioms interior12
#print axioms interior13
#print axioms triangle13
#print axioms triangle19
#print axioms density_forces_degree
#print axioms singleton_support
#print axioms two_by_two_aux
#print axioms support_two_bound
#print axioms small_fiber_bound
#print axioms three_column_boundary
end SmallHermite40
