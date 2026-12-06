import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace IndependentDegreeFourPalette34

-- All inequalities are exact. These lemmas certify the arithmetic used
-- by the analytic incidence/matroid proof; not the matroid theorem itself.
theorem density (h l e : Nat) (hs : 2*e <= 4*h+3*l)
    (hl : e <= 3*l) : 7*e <= 12*(h+l) := by omega

theorem proper_zero_small (q h l e b : Nat)
    (hq : q=h+l) (hn : 2<=q) (hb : 1<=b)
    (he : e+2=2*q) (hd : 2*e+b<=4*h+3*l)
    (hl : e<=3*l) (hc2 : q=2 -> e<=1)
    (hc3 : q=3 -> e<=3)
    (hc53 : q=5 -> h=2 -> l=3 -> 2*e<=15) : q=4 := by
  have hdens : 7*e <= 12*(h+l) := density h l e (by omega) hl
  have hsmall : q<=7 := by omega
  by_cases h2 : q=2
  · have := hc2 h2; omega
  by_cases h3 : q=3
  · have := hc3 h3; omega
  by_cases h5 : q=5
  · have hh : h=2 := by omega
    have hh' : l=3 := by omega
    have := hc53 h5 hh hh'; omega
  omega

theorem proper_deficiency (d w b miss : Int)
    (hd : 1<=d) (hb : 1<=b) (hm : 0<=miss)
    (hid : 2*d=w-4+b+2*miss) (hdef : 4*d<w) :
    d=1 ∧ w=5 ∧ b=1 ∧ miss=0 := by omega

theorem pendant_k4 (degSum b w : Nat)
    (hs : degSum=12+b) (hb : 1<=b) (hd : degSum<=13)
    (hw : w+degSum=16) : b=1 ∧ w=3 := by omega

-- Work in quarter units: active split weight 4, dummy weight 0,
-- original private leaf weight 3, each removed leaf contributes +1 slack.
theorem split_branch_slack (s : Int) (a l : Nat) :
    s + 4*(Int.ofNat a + Int.ofNat l) - (4*Int.ofNat a + 3*Int.ofNat l)
      = s + Int.ofNat l := by omega

theorem credit_isolated_private_leaf : (8 : Int) - 3 - 3 = 2 := by decide

theorem paid_singleton_core (w k present missing : Int)
    (hw : w<=2) (_hk : k=present+missing) (hp : 0<=present) (hm : 1<=missing) :
    w - present - 2*missing <= 0 := by omega

theorem unpaid_singleton_core (w k present : Nat)
    (hw : w<=2) (hk : 1<=k) (hp : present=k)
    (hdef : present<w) : w=2 ∧ k=1 := by omega

theorem unpaid_nontrivial_core (present : Int) (hp : 1<=present) :
    (1 : Int) - present <= 0 := by omega

theorem residual_active_singleton (t : Int) (ht : 1<=t) (ht' : t<=2) :
    4-2*t = (if t=1 then 2 else 0) := by omega

theorem center_credit (s w b missing : Int)
    (h : s+8=w+2*b+4*missing) (hm : 0<=missing)
    (_hcharge : 0<=w+2*b) : w+2*b<=s+8 := by omega

-- Literal finite local translation. Exclusive incidence counts are each
-- at most three, and totals are not both three (high vertices independent).
def gap (x y : Nat) : Nat := if x>=y then x-y else y-x

def good (a b c d e f : Fin 4) : Prop :=
  let x := gap a.val d.val
  let y := gap b.val e.val
  let z := gap c.val f.val
  Nat.gcd (Nat.gcd x y) z = 1

instance (a b c d e f : Fin 4) : Decidable (good a b c d e f) := by
  unfold good; infer_instance

def allowed (a b c d e f : Fin 4) : Prop :=
  let u := a.val+b.val+c.val
  let v := d.val+e.val+f.val
  u<=3 ∧ v<=3 ∧ ¬(u=3 ∧ v=3) ∧
  (gap a.val d.val % 2 = 1 ∨ gap b.val e.val % 2 = 1 ∨ gap c.val f.val % 2 = 1) ∧
  (u=3 ∧ v=0 -> a.val<3 ∧ b.val<3 ∧ c.val<3) ∧
  (v=3 ∧ u=0 -> d.val<3 ∧ e.val<3 ∧ f.val<3)

instance (a b c d e f : Fin 4) : Decidable (allowed a b c d e f) := by
  unfold allowed; infer_instance

theorem local_primitive : ∀ a b c d e f : Fin 4,
    allowed a b c d e f -> good a b c d e f := by decide

-- If the retained nonleaf edge has color a, two new leaves with common
-- color c!=a never leave a monochromatic triple after any leaf deletion.
theorem padding_triples : ∀ a b c : Fin 3, c≠a ->
    ¬(a=c ∧ c=c) ∧ ¬(a=b ∧ b=c) := by decide

#print axioms density
#print axioms proper_zero_small
#print axioms proper_deficiency
#print axioms pendant_k4
#print axioms split_branch_slack
#print axioms credit_isolated_private_leaf
#print axioms paid_singleton_core
#print axioms unpaid_singleton_core
#print axioms unpaid_nontrivial_core
#print axioms residual_active_singleton
#print axioms center_credit
#print axioms local_primitive
#print axioms padding_triples

end IndependentDegreeFourPalette34
