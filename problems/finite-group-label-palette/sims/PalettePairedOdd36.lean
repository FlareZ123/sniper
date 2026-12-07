import Std.Tactic

namespace PalettePairedOdd36

def sp (b : Bool) : Int := if b then 1 else -1
def bw (b : Bool) : Int := if b then 4 else 0

theorem remove_four_cut (x y d : Nat) (h : x + y = 4)
    (hx : d + x >= 4) (hy : d + y >= 4) : d >= 2 := by omega

theorem separate_pins_cut (d : Nat) (h : d + 1 >= 4) : d >= 3 := by omega

theorem two_boundary_charge (d k : Nat) (hd : d = 2)
    (h : d + k >= 4) : k >= 2 := by omega

theorem one_zero_slack_component (x y : Nat) (hx : x >= 2)
    (hy : y >= 2) (h : x + y <= 2) : False := by omega

theorem odd_flip_even_pieces (n : Nat) (h : n % 2 = 0) : (1 + n) % 2 = 1 := by omega

theorem even_package_colors (p n : Nat) (h : n % 2 = 0) :
    (p + n) % 2 = p % 2 := by omega

theorem opposite_sign_parity (a b : Nat) (h : (a + b) % 2 = 0)
    (ha : a <= 1) (hb : b <= 1) : a = b := by omega

theorem zero_root_opposes_equal (B t : Bool) :
    (bw B + 4 * sp t) % 8 = (bw B + 4) % 8 := by
  cases B <;> cases t <;> decide

theorem zero_one_pin (B b t sign : Bool) :
    let x := sp t * sp sign
    let r := if B = b then -x else 3*x
    r.natAbs <= 3 /\ (bw b + x + r) % 8 = bw B % 8 := by
  cases B <;> cases b <;> cases t <;> cases sign <;> decide

theorem zero_two_pin (B b t s1 s2 : Bool) :
    let x := sp t * (sp s1 + sp s2)
    let r := if B = b then -x else if x = 0 then 4 else x
    r.natAbs <= 4 /\ (bw b + x + r) % 8 = bw B % 8 /\
      (r.natAbs > 3 <-> B != b /\ s1 != s2) := by
  cases B <;> cases b <;> cases t <;> cases s1 <;> cases s2 <;> decide

-- In the split sector, the requested sign at an o-neighbour is the
-- root majority sign for mixed B and its opposite for equal B.
def req (B b t m : Bool) : Int := if B = b then -(sp t * sp m) else sp t * sp m

theorem split_neighbour (B b t m : Bool) :
    (bw b + 2 * req B b t m) % 8 = (bw B + 2 * sp t * sp m + 4) % 8 := by
  cases B <;> cases b <;> cases t <;> cases m <;> decide

theorem split_mixed_budget (B b t m z1 z2 : Bool) :
    let a := req B b t m
    let d := req B (!b) t m
    let r1 := a - (if z1 then sp t else 0)
    let r2 := d - (if z2 then sp t else 0)
    a = -d /\ r1.natAbs + r2.natAbs <= 3 /\
      r1.natAbs <= (if z1 then 2 else 1) /\ r2.natAbs <= (if z2 then 2 else 1) := by
  cases B <;> cases b <;> cases t <;> cases m <;> cases z1 <;> cases z2 <;> decide

theorem split_positive_overlap (t z1 z2 : Bool) (h : z1 || z2 = true) :
    let x := sp t
    let a := if z1 then 3*x else x
    let b := if z1 then x else 3*x
    let r1 := a - (if z1 then x else 0)
    let r2 := b - (if z2 then x else 0)
    r1.natAbs + r2.natAbs <= 3 /\ r1.natAbs <= 3 /\ r2.natAbs <= 3 := by
  cases t <;> cases z1 <;> cases z2 <;> simp_all [sp]

theorem deficit_round (eta cost slack : Int) (hc : cost <= 4)
    (hs : slack >= 1) (hp : eta % 2 = 0) (h : 2*eta >= slack-cost) : eta >= 0 := by omega

theorem deficit_rigidity (eta cost slack : Int) (hc : cost <= 4)
    (hs : slack >= 0) (hp : eta % 2 = 0) (hn : eta < 0)
    (h : 2*eta >= slack-cost) : eta = -2 /\ cost = 4 /\ slack = 0 := by omega

#print axioms remove_four_cut
#print axioms separate_pins_cut
#print axioms two_boundary_charge
#print axioms one_zero_slack_component
#print axioms odd_flip_even_pieces
#print axioms even_package_colors
#print axioms opposite_sign_parity
#print axioms zero_root_opposes_equal
#print axioms zero_one_pin
#print axioms zero_two_pin
#print axioms split_neighbour
#print axioms split_mixed_budget
#print axioms split_positive_overlap
#print axioms deficit_round
#print axioms deficit_rigidity

end PalettePairedOdd36
