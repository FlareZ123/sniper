import Std

set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

namespace PrincipalTwo114

-- l=1,2,3 represents the number of Y leaves on the marked star;
-- 3 represents any number >=3. All caps are integers to avoid truncation.
def localOK (l r x y zx zy : Nat) : Prop :=
  1 <= l ∧ l <= 3 ∧ r <= 1 ∧ x <= 2 ∧ y <= 2 ∧ zx <= x ∧ zy <= y ∧
  (l ≠ 2 → y <= 1) ∧ (r = 0 ∧ 2 <= l → zy = 0) ∧
  (r = 0 ∧ l = 3 → y = 0)

-- Local bound derived from the internal B-B-B loss and anchor rank payment.
def net (r x y zx zy : Nat) : Int :=
  let s : Int := x + y
  let z : Int := zx + zy
  if r = 1 then (if s = 0 then 1 else 2 + 2*z - s)
  else if zx > 0 then 3 + 2*z - s
  else if zy > 0 then 7 - s
  else if s = 0 then 4 else 5 - s

-- Maximizing over the local rank and single-port counts yields these tables.
def cap (l x y : Nat) : Int :=
  if l = 1 then
    if y = 0 then (if x = 2 then 5 else 4)
    else if x = 1 then 5 else 6
  else if l = 2 then
    if x = 0 then 4 else if x = 1 then (if y = 2 then 5 else 4)
    else if y = 2 then 6 else 5
  else
    if x = 0 then (if y = 0 then 4 else 3)
    else if x = 1 then 4 else 5

def zeroBonus (l x y : Nat) : Int :=
  (if x <= 1 then 1 else 0) + (if l <= 2 ∧ y = 0 then 2 else 0)

-- Explicit list enumeration, followed by a membership-to-universal bridge.
instance (l r x y zx zy : Nat) : Decidable (localOK l r x y zx zy) := by
  unfold localOK
  infer_instance

def localCheck (ll : Fin 3) (rr : Fin 2) (xx yy zzx zzy : Fin 3) : Bool :=
  decide (localOK (ll.val+1) rr.val xx.val yy.val zzx.val zzy.val →
    net rr.val xx.val yy.val zzx.val zzy.val <= cap (ll.val+1) xx.val yy.val)

def localCert : Bool := (List.finRange 3).all fun l => (List.finRange 2).all fun r =>
  (List.finRange 3).all fun x => (List.finRange 3).all fun y =>
  (List.finRange 3).all fun zx => (List.finRange 3).all fun zy => localCheck l r x y zx zy

theorem local_cert : localCert = true := by decide

theorem local_table (ll : Fin 3) (rr : Fin 2) (xx yy zzx zzy : Fin 3)
    (ok : localOK (ll.val+1) rr.val xx.val yy.val zzx.val zzy.val) :
    net rr.val xx.val yy.val zzx.val zzy.val <= cap (ll.val+1) xx.val yy.val := by
  have h := local_cert
  unfold localCert at h
  have h := List.all_eq_true.mp h ll (List.mem_finRange ll)
  have h := List.all_eq_true.mp h rr (List.mem_finRange rr)
  have h := List.all_eq_true.mp h xx (List.mem_finRange xx)
  have h := List.all_eq_true.mp h yy (List.mem_finRange yy)
  have h := List.all_eq_true.mp h zzx (List.mem_finRange zzx)
  have h := List.all_eq_true.mp h zzy (List.mem_finRange zzy)
  unfold localCheck at h
  exact (of_decide_eq_true h) ok

def splitCheck (ll xx1 yy1 xx2 yy2 : Fin 3) : Bool :=
  let l := ll.val+1
  let x1 := xx1.val
  let y1 := yy1.val
  let x2 := xx2.val
  let y2 := yy2.val
  decide (x1+x2 <= 3 → y1+y2 <= l → (l ≠ 2 → y1 <= 1 ∧ y2 <= 1) →
    cap l x1 y1 + cap l x2 y2 + zeroBonus l (x1+x2) (y1+y2) + 4 <=
      (if l = 3 then 13 else 15))

def splitCert : Bool := (List.finRange 3).all fun l => (List.finRange 3).all fun x1 =>
  (List.finRange 3).all fun y1 => (List.finRange 3).all fun x2 =>
  (List.finRange 3).all fun y2 => splitCheck l x1 y1 x2 y2

theorem split_cert : splitCert = true := by decide

theorem split_table (ll xx1 yy1 xx2 yy2 : Fin 3)
    (hx : xx1.val+xx2.val <= 3) (hy : yy1.val+yy2.val <= ll.val+1)
    (hs : ll.val+1 ≠ 2 → yy1.val <= 1 ∧ yy2.val <= 1) :
    cap (ll.val+1) xx1.val yy1.val + cap (ll.val+1) xx2.val yy2.val +
      zeroBonus (ll.val+1) (xx1.val+xx2.val) (yy1.val+yy2.val) + 4 <=
      (if ll.val+1 = 3 then 13 else 15) := by
  have h := split_cert
  unfold splitCert at h
  have h := List.all_eq_true.mp h ll (List.mem_finRange ll)
  have h := List.all_eq_true.mp h xx1 (List.mem_finRange xx1)
  have h := List.all_eq_true.mp h yy1 (List.mem_finRange yy1)
  have h := List.all_eq_true.mp h xx2 (List.mem_finRange xx2)
  have h := List.all_eq_true.mp h yy2 (List.mem_finRange yy2)
  unfold splitCheck at h
  exact (of_decide_eq_true h) hx hy hs

-- The rank/depth bound uses the integer rather than a truncated subtraction.
theorem local_rank_payment (e b r z s f paid : Int)
    (hb : b + 2*r <= e+2+z)
    (hf : f <= 2*b+2*r-2)
    (hp : paid >= r) (ha : paid >= r+s-1) :
    f-paid <= 2*e+2+2*z-3*r ∧ f-paid <= 2*e+3+2*z-3*r-s := by omega

theorem bare_budget (bareX bareY nonbare R h S : Int)
    (hx : bareX <= 2) (hy : bareY <= R) (hn : nonbare <= h)
    (hs : S = bareX+bareY+nonbare) : S <= 2+R+h := by omega

theorem single_no_exception_small (s z r bonus Q : Int)
    (hQ : Q <= 11+2*z-s-3*r+bonus)
    (hz : z <= s) (hb : s+bonus <= 5) : Q <= 16-3*r := by omega

theorem single_no_exception_large (s z r bonus Q : Int)
    (hQ : Q <= 11+2*z-s-3*r+bonus)
    (hz : z <= s) (hb : s+bonus <= 4+r) : Q <= 15-2*r := by omega

theorem single_exception_small (s z r bonus Q : Int)
    (hQ : Q <= 13+2*z-s-3*r+bonus)
    (hz : z <= s) (hb : s+bonus <= 4) : Q <= 17-3*r := by omega

-- In the exceptional concentrated tree all positive special charges are
-- bare. A clean X square then forbids any positive X charge; two bare X
-- charges in the tree cannot have a singly ported charge.
theorem single_exception_small_tree (x y zx zy bx yb Q : Int)
    (hx : 0 <= x ∧ x <= 2) (_hy : 0 <= y)
    (hzx : 0 <= zx ∧ zx <= x) (hzy : 0 <= zy ∧ zy <= y)
    (hb : 0 <= bx ∧ bx <= 1 ∧ y+yb <= 2)
    (hxbonus : x > 0 → bx = 0) (hpair : x = 2 → zx = 0)
    (hQ : Q <= 13+2*(zx+zy)-(x+y)+bx+yb) : Q <= 16 := by
  by_cases hx0 : x = 0
  · omega
  by_cases hx2 : x = 2
  · have := hpair hx2
    have := hxbonus (by omega)
    omega
  · have := hxbonus (by omega)
    omega

theorem single_exception_large (s z r bonus Q : Int)
    (hQ : Q <= 13+2*z-s-3*r+bonus)
    (hz : z <= s) (hb : s+bonus <= 2+r) : Q <= 15-2*r := by omega

theorem split_seed_order (Q A active far rho core ell seed : Int)
    (hq : Q <= 15) (ha : A <= 3*Q+8) (hb : active <= 34)
    (hf : far <= 22) (hr : rho <= 27)
    (hc : core <= 5*A+active+3*Q+9+2*rho-2)
    (hl : ell <= A+far) (hs : seed = core+ell+8) : seed <= 488 := by omega

theorem single_seed_order (Q A active far rho core ell seed : Int)
    (hq : Q <= 16) (ha : A <= 3*Q+7) (hb : active <= 35)
    (hf : far <= 23) (hr : rho <= 28)
    (hc : core <= 5*A+active+3*Q+9+2*rho-2)
    (hl : ell <= A+far) (hs : seed = core+ell+8) : seed <= 507 := by omega

#print axioms local_table
#print axioms split_table
#print axioms local_rank_payment
#print axioms bare_budget
#print axioms single_no_exception_small
#print axioms single_no_exception_large
#print axioms single_exception_small
#print axioms single_exception_small_tree
#print axioms single_exception_large
#print axioms split_seed_order
#print axioms single_seed_order

end PrincipalTwo114
