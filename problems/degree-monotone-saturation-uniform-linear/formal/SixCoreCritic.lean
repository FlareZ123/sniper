import Std
import Lean

set_option warningAsError true

namespace SixCoreCritic

-- All charges are doubled: Q = 2q, A counts singleton incidences.
theorem attachment_budget (s D beta Aa Ac eA k c R : Int)
    (hR : R = beta + s - 1 - eA)
    (hk : k = 3*s + D - 2*eA - Aa)
    (hc : 2*c <= Ac + 2*R)
    (hk' : k <= c + R) :
    2*s + 2*D + 4 <= 4*beta + 2*Aa + Ac := by omega

theorem anomaly_charge_floor (s D beta A Q : Int)
    (hs : 1 <= s) (hD : s <= D) (hb : 0 <= beta)
    (hA : 0 <= A) (hQ : Q = 2*D + 4*beta - 4 + A)
    (ha : s + D + 2 <= 2*beta + A) :
    2 <= Q ∧ (Q = 2 → s = 1 ∧ D = 1 ∧ beta = 0 ∧ A = 4) := by omega

theorem pure_anomaly_bound (s D beta Q C : Int)
    (hs : 1 <= s) (hD : s <= D) (hb : 0 <= beta)
    (hQ : 3 <= Q) (hattach : s + 3*D + 2*beta <= Q+2)
    (hC : 2*C <= 3*Q + 6*s - 4*D - 8*beta + 8) :
    C <= 3*Q ∧ 2*D <= Q := by omega

theorem no_bad_singletons_bound (s D beta Q C : Int)
    (_hs : 1 <= s) (hD : s <= D) (hb : 0 <= beta)
    (_hQ : 0 <= Q) (hDq : 2*D + 4*beta <= Q+4)
    (hC : 2*C <= 3*Q + 6*s - 4*D - 8*beta + 8) :
    (Q = 0 → C <= 6) ∧ (Q > 0 → C <= 7*Q) := by omega

theorem bad_singletons_bound (s D beta Q C t S Dnon : Int)
    (_hs : 1 <= s) (hD : s <= D-1) (hb : 0 <= beta)
    (ht : 1 <= t) (hts : t <= s-1)
    (hDn : Dnon <= D-s+t-1) (hS : S <= 2*t+Dnon)
    (hQ : 0 <= Q) (hDq : 2*D + 4*beta <= Q+4)
    (hC : 2*C <= 3*Q + 6*s - 4*D - 8*beta + 8 + 2*S) :
    Q >= 2 ∧ C <= 5*Q := by omega

theorem isolated_bounds (D Q C : Int)
    (_hD : 0 <= D) (hC : C = D+1) (hQ : Q >= 2*D-2) :
    (Q <= 0 → C <= 2) ∧ (Q > 0 → C <= 7*Q) := by omega

theorem pure_isolated_bounds (D Q C : Int)
    (hD : 0 <= D) (hC : C = D+1) (hQ : Q = 1+3*D) :
    Q > 0 ∧ C <= 3*Q ∧ 2*D <= Q := by omega

theorem exceptional_global (p H0 Ctree Cother Qother D : Int)
    (_hp : 0 <= p) (h0 : 0 <= H0) (h1 : H0 <= 1)
    (_ht : 0 <= Ctree) (ht' : Ctree <= 6*(1-H0))
    (hQ : Qother <= 2*(p+H0))
    (hC : Cother <= 3*Qother) (hD : 2*D <= Qother) :
    Ctree + Cother <= 6*p+6 ∧ D <= p+1 := by omega

theorem no_pure_triangle_order (P p C Qpos : Int)
    (hp : -2 <= p) (_hP : p <= P) (hq : Qpos <= 2*(P+2))
    (hC : C <= 7*Qpos+6) : 2*C-p <= 28*P+70 := by omega

theorem leaf_order (P p H D s Hc : Int)
    (_hs : 0 <= s) (hsD : s <= D) (hH : H = s+Hc)
    (hHc : Hc <= 3*s+D) (hD : D <= p+4) (hp : p <= P) :
    2*(H+D-1)-p <= 11*P+46 := by omega

theorem compressed_order (p H D A C B t nE : Int)
    (_hp : 0 <= p) (hA : 0 <= A) (hC : C = H+D)
    (hc : C <= 6*p+6) (hd : D <= p+1)
    (hB : 2*B <= 2*H+4*D-2*p-A)
    (ht : 3*t <= B+8) (hnE : nE = 2*C-p) :
    nE+6*t <= 23*p+42 := by omega

theorem cutoff_dominates (P : Int) (hp : 0 <= P) :
    28*P+70 < 28*P+71 ∧ 11*P+46 < 28*P+71 ∧ 23*P+42 <= 28*P+71 := by omega

theorem cutoff_table : ([0,15,10,13,4,15,14,17,8,7,10,9] : List Nat).map (fun P => 28*P+71)
    = [71,491,351,435,183,491,463,547,295,267,351,323] := by decide

#print axioms attachment_budget
#print axioms anomaly_charge_floor
#print axioms pure_anomaly_bound
#print axioms no_bad_singletons_bound
#print axioms bad_singletons_bound
#print axioms isolated_bounds
#print axioms pure_isolated_bounds
#print axioms exceptional_global
#print axioms no_pure_triangle_order
#print axioms leaf_order
#print axioms compressed_order
#print axioms cutoff_dominates
#print axioms cutoff_table

end SixCoreCritic
