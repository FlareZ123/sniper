import Std

namespace RankTwo39

/- Pure 1 -> 2 -> 4 -> 1 triangle: exact scalar four-capacity
   identities for the two equal-target bundle exchanges and relay. -/
theorem cap_first (p q : Nat) (hp : 1 <= p) (hq : 8 <= q) :
    p / 4 + q / 4 = (p-1)/4 + (q-8)/4 + 2 + (if p%4 = 0 then 1 else 0) := by split <;> omega

theorem cap_second (p q : Nat) (hp : 2 <= p) (hq : 9 <= q)
    (he : p%2 = 0) (ho : q%2 = 1) :
    p/4 + q/4 = (p-2)/4 + (q-9)/4 + 2 + (if p%4 = 0 then 1 else 0) := by split <;> omega

theorem reserve_parity (p q : Nat) (hp : 1 <= p) (hq : 8 <= q)
    (badp : (p-1)%2=1) (badq : (q-8)%2=1) :
    2 <= p ∧ 9 <= q ∧ (p-2)%2=0 ∧ (q-9)%2=0 := by omega

theorem blocked_requires_donor (p q : Nat) (hq : 8 <= q)
    (hp : p%4=0) (hcap : p/4 + q/4 <= (p+7)/4 + (q-7)/4) :
    q%4=3 := by omega

theorem relay_gain (r q : Nat) (hq : 8<=q) (hr : r%4=3) (hd : q%4=3) :
    (r+7)/4 + (q-7)/4 = r/4 + q/4 + 1 := by omega

/- Sum of four-residues can lose at most three units at the tight
   visibility boundary. A residue-zero coordinate consumes all slack. -/
def deficit (xs : List Nat) : Nat := (xs.map (fun x => 3 - x%4)).sum

theorem zero_exhausts (xs : List Nat) (h : deficit (0::xs) <= 3) : deficit xs = 0 := by
  simp [deficit] at h ⊢
  omega

theorem zero_deficit_residues (xs : List Nat) (h : deficit xs = 0) :
    ∀ x ∈ xs, x%4=3 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp [deficit] at h
    have ha : a%4=3 := by omega
    have ht : deficit xs=0 := by simp [deficit]; omega
    intro x hx
    simp at hx
    rcases hx with rfl | hx
    · exact ha
    · exact ih ht x hx

/- Three-on-diagonal residue mixing: D = 7*l - sum of positive
   residue representatives; D is 4 modulo 7. A single low residue
   has deficit >=5, while two have deficit >=10. -/
theorem one_low_room (D : Nat) (hmod : D%7=4) (h : 5<=D) : 11<=D := by omega

theorem two_low_room_or_tight (D : Nat) (hmod : D%7=4) (h : 10<=D) :
    D=11 ∨ 18<=D := by omega

theorem tight_remaining (a b R : Nat) (ha : 1<=a ∧ a<=2) (hb : 1<=b ∧ b<=2)
    (h : (7-a)+(7-b)+R=11) : R<=1 := by omega

theorem residue_shift (r i j : Int) :
    (2*(r+5*(j-i))-3*j) % 7 = (2*r-3*i)%7 := by omega

/- The exact disjoint-swap minimal stock and singleton promotion
   leave the visibility inequalities on one fewer label. -/
theorem disjoint_promotion (k : Nat) (hk : 5<=k) :
    k-2 <= k-2 ∧ 2*(k-2) <= (k-2)+2*(k-3) ∧
    3*(k-2) <= (k-2)+2*(k-3)+3 := by omega

theorem minimal_profile_small (k : Nat) (hk : 3<=k) : 3*k+4 < 5*k := by omega

/- Every complete packing is a literal swap of bundles with equal
   target mass; these are all of the new bundles used in the proof. -/
def massL (xs : List (Nat × Nat)) : Nat := (xs.map Prod.fst).sum
def massR (xs : List (Nat × Nat)) : Nat := (xs.map Prod.snd).sum

theorem bundle_table :
    massL [(1,2)] = 1 ∧ massL [(4,1),(4,1)] = 8 ∧
    massR [(1,2)] = massR [(4,1),(4,1)] ∧
    massL [(2,4)] = 2 ∧ massL [(1,2),(4,1),(4,1)] = 9 ∧
    massR [(2,4)] = massR [(1,2),(4,1),(4,1)] ∧
    massL [(2,1),(2,1)] = 4 ∧ massR [(2,1),(2,1)] = massR [(1,2)] := by decide

#print axioms cap_first
#print axioms cap_second
#print axioms reserve_parity
#print axioms blocked_requires_donor
#print axioms relay_gain
#print axioms zero_exhausts
#print axioms zero_deficit_residues
#print axioms one_low_room
#print axioms two_low_room_or_tight
#print axioms tight_remaining
#print axioms residue_shift
#print axioms disjoint_promotion
#print axioms minimal_profile_small
#print axioms bundle_table

end RankTwo39
