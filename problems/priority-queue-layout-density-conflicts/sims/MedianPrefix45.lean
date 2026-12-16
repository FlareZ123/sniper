import Std

/-! Universal local lemmas for the median-component theorem.
Not an end-to-end formalization of the graph or automaton algorithm. -/
namespace MedianPrefix45

theorem canonical_color {Color : Type} (a : Color)
    (H : Color → Nat) (S : Color → Prop) (lo hp : Nat)
    (other : ∀ c, c ≠ a → H c ≤ lo)
    (record : ∀ c, S c → hp ≤ H c)
    (touch : lo < hp) : ∀ c, S c → c = a := by
  intro c hc
  apply Classical.byContradiction
  intro hne
  have ho := other c hne
  have hr := record c hc
  omega

theorem canonical_nonempty {Color : Type} (a : Color)
    (H : Color → Nat) (S : Color → Prop) (lo hp : Nat)
    (other : ∀ c, c ≠ a → H c ≤ lo)
    (record : ∀ c, S c → hp ≤ H c)
    (touch : lo < hp) (nonempty : ∃ c, S c) : S a := by
  obtain ⟨c, hc⟩ := nonempty
  have eq := canonical_color a H S lo hp other record touch c hc
  simpa only [eq] using hc

theorem historical_band_unique {I : Type} (lo hi : I → Nat)
    (separated : ∀ i j, i ≠ j → hi i ≤ lo j ∨ hi j ≤ lo i)
    (mu : Nat) (i j : I)
    (ai : lo i < mu) (bi : mu ≤ hi i)
    (aj : lo j < mu) (bj : mu ≤ hi j) : i = j := by
  apply Classical.byContradiction
  intro hne
  rcases separated i j hne with h | h <;> omega

theorem third_color_unique (a b x y : Nat)
    (ha : a < 3) (hb : b < 3) (hx : x < 3) (hy : y < 3)
    (hab : a ≠ b) (hxa : x ≠ a) (hxb : x ≠ b)
    (hya : y ≠ a) (hyb : y ≠ b) : x = y := by
  omega

theorem current_active_was_active (r past current : Nat)
    (earlier : past ≤ current) (active : current ≤ r) : past ≤ r := by
  omega

theorem lower_records_ban (ha hb hvertex mu : Nat)
    (ha_top : mu ≤ ha) (hb_second : mu ≤ hb)
    (lower : hvertex < mu) : hvertex < ha ∧ hvertex < hb := by
  omega

theorem omitted_minimum_has_no_ban {Color : Type}
    (H : Color → Nat) (d : Color) (height : Nat)
    (minimum : ∀ c, H d ≤ H c)
    (feasible : ∃ c, H c ≤ height) : H d ≤ height := by
  obtain ⟨c, hc⟩ := feasible
  exact Nat.le_trans (minimum c) hc

theorem top_two_omission_below (hb hd fresh : Nat)
    (order : hd ≤ hb) (fresh_below : fresh ≤ hb) : max hd fresh ≤ hb := by
  omega

theorem top_two_omission_enters (hb hd fresh : Nat)
    (order : hd ≤ hb) (enters : hb ≤ fresh) : max hd fresh = fresh := by
  omega

theorem critical_cannot_return_above (lo oldMedian newMedian : Nat)
    (critical : lo < oldMedian) (monotone : oldMedian ≤ newMedian) :
    lo < newMedian := by
  omega

theorem frozen_cannot_return (hi oldMedian newMedian : Nat)
    (frozen : hi < oldMedian) (monotone : oldMedian ≤ newMedian) :
    hi < newMedian := by
  omega

theorem chain_maximum_union {A I : Type} (sets : I → A → Prop)
    (selected : I → Prop) (maximum : I)
    (maximum_selected : selected maximum)
    (dominates : ∀ i, selected i → ∀ x, sets i x → sets maximum x) :
    ∀ x, (∃ i, selected i ∧ sets i x) ↔ sets maximum x := by
  intro x
  constructor
  · intro hx
    obtain ⟨i, hi, hix⟩ := hx
    exact dominates i hi x hix
  · intro hx
    exact ⟨maximum, maximum_selected, hx⟩

#print axioms canonical_color
#print axioms canonical_nonempty
#print axioms historical_band_unique
#print axioms third_color_unique
#print axioms current_active_was_active
#print axioms lower_records_ban
#print axioms omitted_minimum_has_no_ban
#print axioms top_two_omission_below
#print axioms top_two_omission_enters
#print axioms critical_cannot_return_above
#print axioms frozen_cannot_return
#print axioms chain_maximum_union
end MedianPrefix45

