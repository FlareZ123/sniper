import Std

/- Arithmetic cores of the threshold-five witness compression proof.
   Graph-theoretic cut, flow and minor arguments are in the manuscript. -/

theorem four_port_cut_classification
    (a b p q i z : Nat)
    (ha : a + p >= 4) (ha' : a + 4 >= 4 + p)
    (hb : b + q >= 4) (hb' : b + 4 >= 4 + q)
    (hp : p <= 4) (hq : q <= 4)
    (hz : z + 2*i = p + q) (hi : i <= p) (hi' : i <= q)
    (h : a+b+z = 5) :
    ((a = 2 ∧ b = 3) ∨ (a = 3 ∧ b = 2)) ∧ p = 2 ∧ q = 2 ∧ z = 0 := by
  omega

theorem distinct_port_splits_impossible (a b c d : Nat)
    (ha : a <= 2) (hb : b <= 3) (hc : 3 <= c) (hd : 3 <= d)
    (hsub : c+d <= a+b) : False := by omega

theorem seven_eggs_common_label (a b c d e : Nat)
    (h : 21 <= a+b+c+d+e) :
    5 <= a ∨ 5 <= b ∨ 5 <= c ∨ 5 <= d ∨ 5 <= e := by omega

theorem broken_path_cut_opposite (a b c d e : Nat)
    (ha : 1 <= a) (hb : 1 <= b) (hc : 1 <= c)
    (hd : 1 <= d) (he : 1 <= e) : 5 <= a+b+c+d+e := by omega

theorem broken_path_cut_same (a b c : Nat)
    (ha : 1 <= a) (hb : 2 <= b) (hc : 2 <= c) : 5 <= a+b+c := by omega

theorem protected_terminal_bound (t p n : Nat)
    (ht : t <= 6) (hp : p <= 4)
    (hn : n <= t+p*(11*t+394)) : n <= 1846 := by
  have h1 : 11*t+394 <= 460 := by omega
  have h2 := Nat.mul_le_mul hp h1
  omega

theorem two_terminal_bound (t n : Nat) (ht : t <= 16)
    (hn : n <= t+11*t+394) : n <= 586 := by omega

theorem five_terminal_bound (p n : Nat) (hp : p <= 7)
    (hn : n <= p*394) : n <= 2758 := by omega

#print axioms four_port_cut_classification
#print axioms distinct_port_splits_impossible
#print axioms seven_eggs_common_label
#print axioms broken_path_cut_opposite
#print axioms broken_path_cut_same
#print axioms protected_terminal_bound
#print axioms two_terminal_bound
#print axioms five_terminal_bound
