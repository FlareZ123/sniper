import Std

namespace NaplesSeparated12

def erase (H : Nat → Prop) (p : Nat) : Nat → Prop := fun z => H z ∧ z ≠ p

def swapHole (H : Nat → Prop) (x y : Nat) : Nat → Prop :=
  fun z => (H z ∧ z ≠ x) ∨ z = y

def Pred (H : Nat → Prop) (a p : Nat) : Prop :=
  H p ∧ p ≤ a ∧ ∀ z, H z → z ≤ a → z ≤ p

def MinHole (H : Nat → Prop) (p : Nat) : Prop :=
  H p ∧ ∀ z, H z → p ≤ z

def Forward (H : Nat → Prop) (a p : Nat) : Prop :=
  H p ∧ a ≤ p ∧ ∀ z, H z → a ≤ z → p ≤ z

def FullChoice (H : Nat → Prop) (a p : Nat) : Prop :=
  Pred H a p ∨ ((∀ z, H z → a < z) ∧ MinHole H p)

/-- The extra right hole and missing left hole are consecutive in the union. -/
def Adj (H : Nat → Prop) (x y : Nat) : Prop :=
  x < y ∧ H x ∧ ¬ H y ∧ ∀ z, x < z → z < y → ¬ H z

/-- Full-budget choices move weakly right when the preference increases. -/
theorem full_preference_mono {H : Nat → Prop} {a b p q : Nat}
    (hab : a ≤ b) (hp : FullChoice H a p) (hq : FullChoice H b q) : p ≤ q := by
  rcases hp with hp | hp <;> rcases hq with hq | hq
  · have hpa := hp.2.1
    exact hq.2.2 p hp.1 (by omega)
  · have h := hq.1 p hp.1
    have hpa := hp.2.1
    omega
  · exact hp.2.2 q hq.1
  · exact hp.2.2 q hq.2.1

/-- A common forward choice remains the choice after replacing its preference
by the chosen position. This is the luckiness normalization used for minima. -/
theorem forward_lucky_normalization {H : Nat → Prop} {a p : Nat}
    (hp : Forward H a p) : Forward H p p := by
  exact ⟨hp.1, Nat.le_refl _, fun z _ hz => hz⟩

/-- When the ordinary run's maximum is h and the rescued run has a forward
choice strictly above h, adjacency forces the rescued left endpoint to be h. -/
theorem final_left_endpoint {H : Nat → Prop} {x y h a z : Nat}
    (adj : Adj H x y) (hh : H h) (bound : ∀ w, H w → w ≤ h)
    (ha : h < a) (hz : Forward (swapHole H x y) a z) :
    x = h ∧ z = y := by
  have hy : z = y := by
    rcases hz.1 with hcommon | hzy
    · have hzle := bound z hcommon.1
      have haz := hz.2.1
      omega
    · exact hzy
  have hxy := adj.1
  have hxh := bound x adj.2.1
  have haz := hz.2.1
  have hhy : h < y := by omega
  by_cases hx : x = h
  · exact ⟨hx, hy⟩
  · have hhgap := adj.2.2.2 h (by omega) hhy
    exact False.elim (hhgap hh)

/-- Consuming the rescued right endpoint gives exactly the ordinary holes
with the left endpoint deleted. -/
theorem confluence_after_final {H : Nat → Prop} {x y : Nat}
    (hy : ¬ H y) (_hxy : x ≠ y) :
    ∀ z, erase (swapHole H x y) y z ↔ erase H x z := by
  intro z
  simp only [erase, swapHole]
  constructor
  · rintro ⟨hc | hz, hn⟩
    · exact hc
    · exact False.elim (hn hz)
  · intro hc
    refine ⟨Or.inl hc, ?_⟩
    intro hz; exact hy (hz ▸ hc.1)

/-- No unmarked forward step can use a restored right hole when a high free
predecessor exists in the ordinary run. -/
theorem no_high_relay {H : Nat → Prop} {h y a q p : Nat}
    (adj : Adj H h y) (hq : H q) (hhq : h < q) (hqa : q ≤ a)
    (hp : Forward H a p) : Forward (swapHole H h y) a p := by
  have hyq : y < q := by
    by_cases hn : y < q
    · exact hn
    · exfalso
      have hqy : q ≤ y := by omega
      by_cases he : q = y
      · exact adj.2.2.1 (he ▸ hq)
      · exact adj.2.2.2 q hhq (by omega) hq
  have hya : y < a := by omega
  have hpa := hp.2.1
  have hhy := adj.1
  refine ⟨Or.inl ⟨hp.1, by omega⟩,hpa,?_⟩
  intro z hz hza
  rcases hz with hc | he
  · exact hp.2.2 z hc.1 hza
  · omega

/-- A minimum deletion followed by a valid predecessor deletion commutes:
its successor was not the minimum, and the same two holes are consumed. -/
theorem min_pred_commute {H : Nat → Prop} {p q a : Nat}
    (hp : MinHole H p) (hq : Pred (erase H p) a q) :
    Pred H a q ∧ MinHole (erase H q) p ∧
      (∀ z, erase (erase H p) q z ↔ erase (erase H q) p z) := by
  have hpq := hp.2 q hq.1.1
  have hneq := hq.1.2
  refine ⟨⟨hq.1.1,hq.2.1,?_⟩,⟨⟨hp.1, by omega⟩,?_⟩,?_⟩
  · intro z hz hza
    by_cases he : z = p
    · omega
    · exact hq.2.2 z ⟨hz,he⟩ hza
  · intro z hz
    exact hp.2 z hz.1
  · intro z
    simp only [erase]
    constructor
    · rintro ⟨⟨hz,hzp⟩,hzq⟩
      exact ⟨⟨hz,hzq⟩,hzp⟩
    · rintro ⟨⟨hz,hzq⟩,hzp⟩
      exact ⟨⟨hz,hzp⟩,hzq⟩

/-- Deleting other holes does not alter a selected predecessor if it survives. -/
theorem pred_restrict {H G : Nat → Prop} {a p : Nat}
    (sub : ∀ z, G z → H z) (hp : Pred H a p) (hgp : G p) : Pred G a p := by
  exact ⟨hgp,hp.2.1,fun z hz hza => hp.2.2 z (sub z hz) hza⟩

/-- Reinsert the low-budget marked step from a B-first matching, once all
smaller holes have been consumed. -/
theorem min_from_prefix {H G : Nat → Prop} {p : Nat}
    (sub : ∀ z, G z → H z) (hp : G p)
    (consumed : ∀ z, H z → z < p → ¬ G z) : MinHole G p := by
  refine ⟨hp,?_⟩
  intro z hz
  by_cases hn : p ≤ z
  · exact hn
  · exact False.elim (consumed z (sub z hz) (by omega) hz)

/-- A low marked allowance has cutoff h+1; the minimum high hole is a
valid forward choice when it exceeds the preference. -/
theorem low_marker_choice {H : Nat → Prop} {h a t p : Nat}
    (ht : 0 < t) (ha : a = h+t) (hpa : a < p) (_hp : H p)
    (hmin : ∀ z, H z → h < z → p ≤ z) :
    (∀ z, H z → z ≤ a → z+(t-1) < a) ∧
    (∀ z, H z → a < z → p ≤ z) := by
  constructor
  · intro z hz hza
    by_cases hh : z ≤ h
    · omega
    · have hh' := hmin z hz (by omega)
      omega
  · intro z hz haz
    exact hmin z hz (by omega)

/-- Minimal reserved positions are monotone in all lower bounds. -/
def nextReserve (prev t suffixMin : Nat) : Nat := max (prev+1) (max (t+1) suffixMin)

theorem nextReserve_le {prev prev' t suffixMin v : Nat}
    (hprev : prev ≤ prev') (hinc : prev' < v) (ht : t < v) (hs : suffixMin ≤ v) :
    nextReserve prev t suffixMin ≤ v := by
  unfold nextReserve
  omega

/-- Replacing a larger backlog by a smaller one weakens the deadline:
when marker indices grow by at least one, i_{m-d}+d is nonincreasing in d. -/
theorem deadline_mono {m d d' i i' : Nat}
    (hd : d ≤ d') (hm : d' < m) (hidx : i' + (m-d) ≤ i + (m-d')) :
    i' + d' ≤ i + d := by omega

/-- Hall-style capacity arithmetic used by the unmarked-slot schedule. -/
theorem marker_capacity {S M l i v : Nat}
    (hSM : M ≤ S) (hl : l ≤ v) (hi : M+l ≤ i) :
    S+v ≤ i ↔ (S-M)+(v-l) ≤ i-(M+l) := by omega

theorem tail_capacity {S M m l i d : Nat}
    (hSM : M+m ≤ S) (hi : M+l ≤ i) (hd : l+d=m) :
    S ≤ i+d ↔ S-(M+m) ≤ i-(M+l) := by omega

end NaplesSeparated12

#print axioms NaplesSeparated12.full_preference_mono
#print axioms NaplesSeparated12.forward_lucky_normalization
#print axioms NaplesSeparated12.final_left_endpoint
#print axioms NaplesSeparated12.confluence_after_final
#print axioms NaplesSeparated12.no_high_relay
#print axioms NaplesSeparated12.min_pred_commute
#print axioms NaplesSeparated12.pred_restrict
#print axioms NaplesSeparated12.min_from_prefix
#print axioms NaplesSeparated12.low_marker_choice
#print axioms NaplesSeparated12.nextReserve_le
#print axioms NaplesSeparated12.deadline_mono
#print axioms NaplesSeparated12.marker_capacity
#print axioms NaplesSeparated12.tail_capacity
