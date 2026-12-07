import Std

namespace NearBoundary9

-- h=2e-w, t=9e-4w, epsilon is 1 for full quotient, 0 otherwise.
theorem parameter_arithmetic (e w k h t u b a rho m n qA qR s eps : Int)
    (hh : h=2*e-w) (ht : t=9*e-4*w) (hu : u=e+k-w)
    (hb : 2*b=t-u) (ha : a=b-h) (hr : 2*rho=e+u)
    (hm : m=u-eps) (hn : n=e+eps) (hqa : qA=a+e-u)
    (hqr : qR=rho+e-u) (hs : s=b-m) :
    2*a=4*e-w-k ∧ 2*rho=2*e+k-w ∧
    2*qA=4*e+w-3*k ∧ 2*qR=2*e+w-k ∧
    qA+qR=3*e+w-2*k ∧ a-e=qR-w ∧
    2*s=6*e-w-3*k+2*eps ∧ k+n=m+w+2*eps := by omega

theorem b_gt_u_from_degree (e h b a : Int) (hh : h>e) (ha : a=b-h) : a+e<b := by omega

theorem high_branch (e w k qA qR a eps : Int)
    (he : e>11*w+14) (hw : 0≤w) (hε : 0≤eps ∧ eps≤1)
    (hA : 2*qA=4*e+w-3*k) (hR : 2*qR=2*e+w-k)
    (ha : a-e=qR-w) (hn : 0≤qA ∧ 0≤qR)
    (hk : 2*k>2*e+w) :
    qA+qR<e ∧ a-e>eps := by omega

theorem high_power_degrees (e w qA qR a j : Int)
    (hw : 0≤w) (hj : 0≤j) (hq : 5*j≤qA)
    (hs : qA+qR<e) (hr : 0≤qR) (ha : a-e=qR-w) :
    4*j<e ∧ 3*j+a-e<e-w := by omega

theorem full_diagonal_invertible (e w i p : Int)
    (he : e>11*w+14) (hw : 0≤w) (hp : p=9*e-4*w+1)
    (hi : 0≤i ∧ i<e) :
    0<5*(e+1)-4*i ∧ 5*(e+1)-4*i<p ∧
    0<6*(e+1)-4*i ∧ 6*(e+1)-4*i<p := by omega

theorem proper_diag_ranges (e w i t : Int)
    (he : e>11*w+14) (hw : 0≤w) (ht : t=9*e-4*w)
    (hi : 0≤i ∧ i<e) :
    4*t+4<40*e-20*w+4*i ∧ 40*e-20*w+4*i<5*t ∧
    5*t+5<48*e-24*w+4*i ∧ 48*e-24*w+4*i<6*t := by omega

theorem no_small_min (e w k eps D D0 : Int)
    (he : e>11*w+14) (hw : 0≤w) (hε : 0≤eps ∧ eps≤1)
    (hmin : 5*k≤4*e+w+4*eps) (hD : D=w+2*eps)
    (h0 : D0=max D (w+2)) (hk : e-w≤k+D0) : False := by omega

theorem actual_D_dominates (e w k D : Int)
    (he : e>11*w+14) (hw : 0≤w) (hD : 2*D=5*k-4*e+w)
    (hk : e-w≤k+max D (w+2)) : D>w+2 := by omega

theorem combined_degree_bounds (e w k D qA qR : Int)
    (hD : 2*D=5*k-4*e+w) (hA : 2*qA=4*e+w-3*k)
    (hR : 2*qR=2*e+w-k) (hk : k<e-2*w)
    (hw : 0≤w) (hd : 0≤D) (hn : 0≤qA ∧ 0≤qR) :
    qA+D=k+w ∧ qR+D=2*k-e+w ∧ qA+D<e-w ∧ qR+D<e-w := by omega

theorem low_k0_degrees (e w eps m rho j : Int)
    (he : e>11*w+14) (hw : 0≤w) (hε : 0≤eps ∧ eps≤1)
    (hm : m=e-w-eps) (hr : 2*rho=2*e-w) (hj : j=rho-m) :
    0<m ∧ 2*j=w+2*eps ∧ j<m := by omega

theorem low_power_degrees (e w k qA qR a j eps : Int)
    (he : e>11*w+14) (hw : 0≤w) (hε : 0≤eps ∧ eps≤1)
    (hA : 2*qA=4*e+w-3*k) (hR : 2*qR=2*e+w-k)
    (ha : a-e=qR-w) (hn : 0≤qA ∧ 0≤qR)
    (hk : 5*k>4*e+w+4*eps) (hj : 0≤j ∧ 6*j≤qR) :
    4*j<e ∧ 3*j+a-e<e-w ∧ a-e>eps := by omega

theorem root_order_incompatibility (a b : Nat) (ha : 1≤a) (hb : 1≤b) :
    (b<a → b-1<min b (a-1)) ∧ (a<b → a-1<b-1) := by omega

theorem residual_degrees (e w k D qA qR : Int)
    (hw : 0≤w) (hk : e-2*w≤k ∧ 2*k≤2*e+w)
    (hD : 2*D=5*k-4*e+w) (hA : 2*qA=4*e+w-3*k)
    (hR : 2*qR=2*e+w-k) :
    2*(qA+D-(e-w))≤5*w ∧ qR+D-(e-w)≤3*w ∧
    qA+qR-e≤5*w := by omega

theorem equality_rigidity (e k u b v : Int)
    (hk : e≤k ∧ 2*k≤2*e) (hu : u=e+k) (hb : 2*b=9*e-u)
    (hv : v=9*e-b) : k=e ∧ u=2*e ∧ 2*b=7*e ∧ 2*v=11*e := by omega

#print axioms parameter_arithmetic
#print axioms b_gt_u_from_degree
#print axioms high_branch
#print axioms high_power_degrees
#print axioms full_diagonal_invertible
#print axioms proper_diag_ranges
#print axioms no_small_min
#print axioms actual_D_dominates
#print axioms combined_degree_bounds
#print axioms low_k0_degrees
#print axioms low_power_degrees
#print axioms root_order_incompatibility
#print axioms residual_degrees
#print axioms equality_rigidity
end NearBoundary9
