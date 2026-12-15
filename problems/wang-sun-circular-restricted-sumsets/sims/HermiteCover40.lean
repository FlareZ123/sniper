import Std

namespace HermiteCover40

-- Literal coefficient arrays: multiplication by (1 + sign*z).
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
theorem low_degree_certificate : ∀ c s k : Fin 10,
    c.val + s.val ≤ 9 →
    coeff c.val s.val k.val = 0 ∨
    2520 % (coeff c.val s.val k.val).natAbs = 0 := by
  decide

theorem disjoint_exception (D d M N a b a' b' e e' : Nat)
    (hdeg : d ≤ 2*D+2) (hsize : M+N=d+3)
    (ha : a+a'≤M) (hb : b+b'≤N)
    (he : e+2=a+b) (he' : e'+2=a'+b')
    (hD : D<e) (hD' : D<e') : False := by omega

theorem shared_row_boundary (D d e e' : Nat)
    (hdeg : d≤2*D+2) (hs : e+e'≤d) (hD : D<e) (hD' : D<e') :
    d=2*D+2 ∧ e=D+1 ∧ e'=D+1 := by omega

theorem boundary_extra (d M N a b b' e e' extra : Nat)
    (hsize : M+N=d+3) (hd : d=e+e') (hee : e=e')
    (he : e+2=a+b) (he' : e'+2=a+b')
    (hM : M=a+extra) (hN : N=b+b') : b=b' ∧ extra+1=a := by omega

theorem both_extra_rows (a b u v c0 c1 s0 s1 d : Nat)
    (hb : 2≤b) (hextra : u+v+1=a)
    (hd : d+4=2*(a+b)) (hsum : c0+c1+s0+s1=d)
    (hc0 : v+b≤c0+1) (hc1 : u+b≤c1+1)
    (hs0 : u+b≤s0+1) (hs1 : v+b≤s1+1) : False := by omega

theorem one_extra_row (a b u c0 c1 s0 s1 d : Nat)
    (hu : u+1=a) (hd : d+4=2*(a+b))
    (hsum : c0+c1+s0+s1=d) (hpos0 : 0<c0) (hpos1 : 0<s1)
    (hc1 : u+b≤c1+1) (hs0 : u+b≤s0+1) : False := by omega

#print axioms low_degree_certificate
#print axioms disjoint_exception
#print axioms shared_row_boundary
#print axioms boundary_extra
#print axioms both_extra_rows
#print axioms one_extra_row

end HermiteCover40
