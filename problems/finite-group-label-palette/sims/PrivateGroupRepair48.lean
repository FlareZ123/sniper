import Std
namespace PrivateGroupRepair48

def I (D t : Nat) : Nat := (2*D+t)%4
def O (D t : Nat) : Nat := (2*(1-D)+1-t)%4

def CapSafe (D t r : Nat) : Prop := Ne r (I D t) /\ Ne r (O D t)

theorem odd_sum_has_ge_three : forall xs : List Nat,
    xs.sum % 2 = 1 ->
    (forall x : Nat, x in xs -> 2 <= x) ->
    Exists (fun x : Nat => x in xs /\ 3 <= x) := by
  intro xs
  induction xs with
  | nil => simp
  | cons a xs ih =>
      intro hsum hmin
      by_cases hlarge : 3 <= a
      · exact Exists.intro a (by simp [hlarge])
      · have ha : a = 2 := by omega
        have htail : xs.sum % 2 = 1 := by
          simp [List.sum_cons, ha] at hsum
          omega
        have hminTail : forall x : Nat, x in xs -> 2 <= x := by
          intro x hx
          exact hmin x (by simp [hx])
        obtain Exists.intro x hx from ih htail hminTail
        exact Exists.intro x (by simp [hx])

theorem two_flexible_counts (b q : Nat) (hb : 3 <= b) (hq : q <= 1) :
    q <= b /\ q+2 <= b /\ q%2 = (q+2)%2 := by omega

theorem high_toggle_preserves_middle (r : Nat) (hr : r < 4) :
    ((r+2)%4)%2 = r%2 := by omega

theorem one_high_avoids_genuine (r x : Nat) (hr : r < 4) (hx : x < 4) :
    Ne r x \/ Ne ((r+2)%4) x := by omega

theorem cap_references_opposite_parity (D t : Nat) (hD : D <= 1) (ht : t <= 1) :
    (I D t)%2 = t /\ (O D t)%2 = 1-t := by
  unfold I O
  omega

theorem one_high_avoids_cap (D t r : Nat) (hD : D <= 1) (ht : t <= 1)
    (hr : r < 4) :
    (CapSafe D t r) \/ (CapSafe D t ((r+2)%4)) := by
  unfold CapSafe I O
  omega

theorem preserve_first_middle_and_repair_second_cap
    (D t r x : Nat) (hD : D <= 1) (ht : t <= 1) (hr : r < 4) (hx : x < 4)
    (hfirst : Ne (r%2) (x%2)) :
    (Ne r x /\ CapSafe D t r) \/
    (Ne ((r+2)%4) x /\ CapSafe D t ((r+2)%4)) := by
  have hmid : ((r+2)%4)%2 = r%2 := high_toggle_preserves_middle r hr
  have hsafe : CapSafe D t r \/ CapSafe D t ((r+2)%4) := one_high_avoids_cap D t r hD ht hr
  rcases hsafe with h | h
  · exact Or.inl (And.intro (by omega) h)
  · exact Or.inr (And.intro (by omega) h)

theorem private_terminal_residue (l t k : Nat) (ht : t <= 1) (hk : k <= 2) :
    ((3+2*l)/2 + (l+k+t))%4 = (1+2*l+t+k)%4 := by omega

theorem private_terminal_opposite_reference (l t k : Nat) (ht : t <= 1) (hk : k <= 2) :
    Ne ((1+2*l+t+k)%4) (I (1-((1+l)%2)) t) := by
  unfold I
  omega

theorem private_terminal_matching_type (l t k D : Nat) (ht : t <= 1)
    (hk : k <= 2) (hD : D <= 1)
    (h : (1+2*l+t+k)%4 = I D t) : (1+l)%2 = D := by
  unfold I at h
  omega

#print axioms odd_sum_has_ge_three
#print axioms two_flexible_counts
#print axioms high_toggle_preserves_middle
#print axioms one_high_avoids_genuine
#print axioms cap_references_opposite_parity
#print axioms one_high_avoids_cap
#print axioms preserve_first_middle_and_repair_second_cap
#print axioms private_terminal_residue
#print axioms private_terminal_opposite_reference
#print axioms private_terminal_matching_type
end PrivateGroupRepair48
