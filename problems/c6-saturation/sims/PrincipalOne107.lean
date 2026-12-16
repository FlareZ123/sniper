import Std

namespace PrincipalOne107

-- lcat: 0 means one Y leaf of the anchor, 1 means two, 2 means at least three.
-- sx/sy: connector-charged X/Y anchor leaves in J+.
-- zx/zy: the subset charged at single-port Bs in J+.
def admissible (lcat : Fin 3) (r : Fin 2) (sx sy zx zy : Fin 3) : Prop :=
  zx.val <= sx.val /\ zy.val <= sy.val /\
  (lcat.val = 0 -> sy.val <= 1) /\
  (lcat.val = 2 -> sy.val <= 1) /\
  (r.val = 0 /\ lcat.val != 0 -> zy.val = 0) /\
  (r.val = 0 /\ lcat.val = 2 -> sy.val = 0)

instance (lcat : Fin 3) (r : Fin 2) (sx sy zx zy : Fin 3) :
    Decidable (admissible lcat r sx sy zx zy) := by
  unfold admissible
  infer_instance

def positiveBound (r : Fin 2) (sx sy zx zy : Fin 3) : Int :=
  let s : Int := Int.ofNat (sx.val + sy.val)
  let z : Int := Int.ofNat (zx.val + zy.val)
  if r.val = 1 then
    if s = 0 then 1 else 2 + 2*z - s
  else if zx.val > 0 then
    3 + 2*z - s - (if zx.val = 2 || zy.val > 0 then 1 else 0)
  else if zy.val > 0 then
    6 - s
  else if s = 0 then 3 else 5 - s

def zeroBound (lcat : Fin 3) (sx sy : Fin 3) : Int :=
  (if sx.val = 0 then 1 else 0) +
  (if sy.val = 0 && lcat.val != 2 then 2 else 0)

-- The two units added here pay for all nonspecial charge-free far links.
theorem table_all :
    forall (lcat : Fin 3) (r : Fin 2) (sx sy zx zy : Fin 3),
      admissible lcat r sx sy zx zy ->
      positiveBound r sx sy zx zy + zeroBound lcat sx sy + 2 <= 8 := by
  decide +kernel

theorem table_large_tree :
    forall (sx sy zx zy : Fin 3), admissible 2 0 sx sy zx zy ->
      positiveBound 0 sx sy zx zy + zeroBound 2 sx sy + 2 <= 6 := by
  decide +kernel

theorem table_large_cycle :
    forall (sx sy zx zy : Fin 3), admissible 2 1 sx sy zx zy ->
      positiveBound 1 sx sy zx zy + zeroBound 2 sx sy + 2 <= 7 := by
  decide +kernel

theorem single_port_budget (b r s t p : Int)
    (h : 2*t + 2*r + b = p + 3) (hp : p <= 2*t+s) : b+2*r <= 3+s := by
  omega

theorem improved_far_budget (b r z f loss : Int)
    (hb : b+2*r <= 3+z) (hf : f <= 2*b+2*r-2-loss) :
    f <= 4+2*z-2*r-loss := by omega

theorem marked_budget (Q f rho : Int) (bad : Q-3 <= f-rho)
    (net : f-rho <= 8) : Q <= 11 := by omega

theorem mark_count (A Q QA : Int) (h : A <= QA+1+3*(Q-QA)+9)
    (ha : QA >= 5) : A <= 3*Q := by omega

theorem seed_bound (n core A Q active far0 spec rho leaves : Int)
    (hq : Q <= 11) (ha : A <= 3*Q)
    (hactive : active <= 21) (hf0 : far0 <= 3) (hs : spec <= Q-1)
    (hr : rho <= 19) (hc : core <= 5*A+active+3*far0+3*spec+2*rho-2)
    (hl : leaves <= A+14) (hn : n <= core+leaves+8) : n <= 316 := by omega

#print axioms table_all
#print axioms table_large_tree
#print axioms table_large_cycle
#print axioms single_port_budget
#print axioms improved_far_budget
#print axioms marked_budget
#print axioms mark_count
#print axioms seed_bound

end PrincipalOne107
