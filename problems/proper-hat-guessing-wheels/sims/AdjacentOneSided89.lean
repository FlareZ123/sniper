import Std.Tactic

set_option warningAsError true

theorem four_sets_cannot_be_hit (db df : Nat)
    (hb : db = 1) (hf : df <= 2) (cover : 4 <= db + df) : False := by omega

theorem external_capacity (r triples ext : Nat)
    (hr : 1 <= r) (ht : 1 <= triples)
    (need : r + 2 <= ext) (cap : ext + triples <= 4) :
    r = 1 /\ triples = 1 /\ ext = 3 := by omega

theorem odd_incidence (n0 n1 n2 total : Nat)
    (hcount : n0 + n1 + n2 = 8) (h0 : n0 <= 2)
    (h2 : n0 = 2 -> 18 <= total)
    (h1 : n0 = 1 -> n1 <= 1)
    (h3 : n0 = 0 -> n1 <= 3)
    (hbound : n1 + 2 * n2 <= total) : 13 <= total := by omega

theorem even_incidence (n0 n1 n2 total : Nat)
    (hcount : n0 + n1 + n2 = 8) (h0 : n0 <= 1)
    (h1 : n0 = 1 -> n1 = 0) (h2 : n1 <= 2)
    (hbound : n1 + 2 * n2 <= total) : 14 <= total := by omega

theorem subgroup_bound (t available : Nat)
    (h : t + available <= 7) (distinct : t <= available) : t <= 3 := by omega

#print axioms four_sets_cannot_be_hit
#print axioms external_capacity
#print axioms odd_incidence
#print axioms even_incidence
#print axioms subgroup_bound
