import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace BalancedDomination

def Ternary (x : Int) : Prop := -1 ≤ x ∧ x ≤ 1

theorem six_edge_path_contract
    (x0 x1 x2 x3 x4 x5 x6 L R : Int)
    (h1 : x0 + x1 + x2 = 0) (h2 : x1 + x2 + x3 = 0)
    (h3 : x2 + x3 + x4 = 0) (h4 : x3 + x4 + x5 = 0)
    (h5 : x4 + x5 + x6 = 0)
    (hl : x0 + x1 + L = 0) (hr : x6 + x5 + R = 0) :
    x3 = x0 ∧ x6 = x0 ∧ x4 = x1 ∧ x5 = x2 ∧
    x1 = R ∧ x2 = L ∧ x0 + L + R = 0 ∧
    x0 + x1 + x2 + x3 + x4 + x5 + x6 = x0 := by
  omega

theorem six_edge_path_extend
    (x L R : Int) (hx : Ternary x) (hL : Ternary L)
    (hR : Ternary R) (h : x + L + R = 0) :
    x + R + L = 0 ∧ R + L + x = 0 ∧ L + x + R = 0 ∧
    x + R + L + x + R + L + x = x ∧
    Ternary x ∧ Ternary R ∧ Ternary L := by
  unfold Ternary at *
  omega

def ternaryValues : List Int := [-1, 0, 1]

def portCheck (a b c d e f g h : Int) : Bool :=
  decide ((-491*a + 613*b - 103*c - 135*d - 299*e +
    221*f - 11*g + 205*h) % 976 = 0 →
    a = b ∧ a = c ∧ a = d ∧ a = e ∧ a = f ∧ a = g ∧ a = h)

def allPortChecks : Bool :=
  ternaryValues.all fun a =>
  ternaryValues.all fun b =>
  ternaryValues.all fun c =>
  ternaryValues.all fun d =>
  ternaryValues.all fun e =>
  ternaryValues.all fun f =>
  ternaryValues.all fun g =>
  ternaryValues.all fun h => portCheck a b c d e f g h

theorem cubic_port_finite_certificate : allPortChecks = true := by
  decide

theorem ternary_mem (x : Int) (hx : Ternary x) : x ∈ ternaryValues := by
  simp only [ternaryValues, List.mem_cons, List.mem_singleton]
  unfold Ternary at hx
  omega

theorem cubic_port_congruence
    (a b c d e f g h : Int)
    (ha : Ternary a) (hb : Ternary b) (hc : Ternary c)
    (hd : Ternary d) (he : Ternary e) (hf : Ternary f)
    (hg : Ternary g) (hh : Ternary h)
    (hz : (-491*a + 613*b - 103*c - 135*d - 299*e +
      221*f - 11*g + 205*h) % 976 = 0) :
    a = b ∧ a = c ∧ a = d ∧ a = e ∧ a = f ∧ a = g ∧ a = h := by
  have h0 := cubic_port_finite_certificate
  unfold allPortChecks at h0
  have h1 := List.all_eq_true.mp h0 a (ternary_mem a ha)
  have h2 := List.all_eq_true.mp h1 b (ternary_mem b hb)
  have h3 := List.all_eq_true.mp h2 c (ternary_mem c hc)
  have h4 := List.all_eq_true.mp h3 d (ternary_mem d hd)
  have h5 := List.all_eq_true.mp h4 e (ternary_mem e he)
  have h6 := List.all_eq_true.mp h5 f (ternary_mem f hf)
  have h7 := List.all_eq_true.mp h6 g (ternary_mem g hg)
  have h8 := List.all_eq_true.mp h7 h (ternary_mem h hh)
  exact (of_decide_eq_true h8) hz

#print axioms six_edge_path_contract
#print axioms six_edge_path_extend
#print axioms cubic_port_finite_certificate
#print axioms cubic_port_congruence

end BalancedDomination
