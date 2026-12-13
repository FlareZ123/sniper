import Std.Tactic

theorem shortcut_cover_inside
    (s delta L t i : Nat)
    (hd : delta <= s) (h : delta = L + 2*t+1)
    (hi : i <= delta) (his : i < s) :
    s - delta + 2 * min i (delta-i) + L <= s-1 ↔
    i <= t ∨ delta-t <= i := by
  by_cases hmin : i <= delta-i
  · rw [Nat.min_eq_left hmin]
    omega
  · have hh : delta-i <= i := by omega
    rw [Nat.min_eq_right hh]
    omega

theorem shortcut_cover_outside
    (s delta L t i : Nat)
    (hd : delta <= s) (h : delta = L + 2*t+1)
    (hi : delta <= i) (his : i < s) :
    s-delta+L <= s-1 ∧ delta-t <= i := by omega

theorem shortcut_cover_cardinality
    (s delta L t : Nat)
    (hd : delta <= s) (h : delta = L + 2*t+1) :
    (t+1) + (s-(delta-t)) = s-L := by omega

theorem two_shortcuts_impossible
    (s L M : Nat) (hL : L < s) (hM : M < s)
    (hdisj : (s-L)+(s-M) <= s) : s <= L+M := by omega

theorem unicycle_residue_short
    (s g L M c : Nat)
    (hsg : s <= g) (hL : L < s) (hM : M < s)
    (hc : g <= c) : L+M-c < s := by omega

#print axioms shortcut_cover_inside
#print axioms shortcut_cover_outside
#print axioms shortcut_cover_cardinality
#print axioms two_shortcuts_impossible
#print axioms unicycle_residue_short
