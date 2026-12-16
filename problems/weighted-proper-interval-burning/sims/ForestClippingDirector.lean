import Std

namespace ForestClippingDirector

variable {V : Type} (adj : V → V → Prop) (side : V → V → Bool)
  (heavy root : V → Prop) (p : V → V) (w t a : V → Nat) (W T q : Nat)

/-- The two sides of each vertex induce cliques. Only this local property is needed. -/
def TwoSides : Prop := ∀ v u x, adj v u → adj v x →
  side v u = side v x → u = x ∨ adj u x

def LightAt (v x : V) : Prop := adj v x ∧ ¬ heavy x

def Timely (v : V) : Prop := t v + W ≤ T

/-- All arrivals from genuinely light vertices obey the original departure cost. -/
def Propagate : Prop := ∀ u v, adj u v → ¬ heavy u → a v ≤ a u + w u

/-- A representative of the same side reaches every light vertex there in at most W. -/
theorem side_reach
    (hc : TwoSides adj side) (hp : Propagate adj heavy w a)
    (hw : ∀ x, ¬ heavy x → w x ≤ W)
    {v c x : V} (hcv : adj v c) (hcx : ¬ heavy c) (hx : adj v x)
    (hs : side v c = side v x) {b : Nat} (ha : a c ≤ b) :
    a x ≤ b + W := by
  rcases hc v c x hcv hx hs with rfl | he
  · omega
  · have hh := hp c x he hcx
    have hww := hw c hcx
    omega

/-- An active heavy root can move its old source to one light side and add a source
    for the other. The hypotheses here describe the resulting actual arrival bounds
    for those selected representatives, not the desired final cover. -/
theorem root_reach
    (hc : TwoSides adj side) (hp : Propagate adj heavy w a)
    (hsym : ∀ u v, adj u v → adj v u)
    (hw : ∀ x, ¬ heavy x → w x ≤ W)
    {v : V} (ht : t v ≤ T)
    (plan : (a v ≤ q + t v ∧
          (¬ Timely t W T v ∨ ∀ x, ¬ LightAt adj heavy v x)) ∨
        (Timely t W T v ∧ (∃ c, LightAt adj heavy v c ∧ a c ≤ q + t v) ∧
          ∀ x, LightAt adj heavy v x →
            ∃ c, LightAt adj heavy v c ∧ side v c = side v x ∧ a c ≤ q + t v)) :
    a v ≤ q + T ∧ (Timely t W T v → ∀ x, LightAt adj heavy v x →
      a x ≤ q + t v + W) := by
  rcases plan with ⟨ha, hi⟩ | ⟨htm, ⟨c, hc', hac⟩, hrep⟩
  · constructor
    · omega
    · intro htm x hx
      rcases hi with hf | hn
      · exact False.elim (hf htm)
      · exact False.elim (hn x hx)
  · have hh := hp c v (hsym v c hc'.1) hc'.2
    have hww := hw c hc'.2
    unfold Timely at htm
    constructor
    · omega
    · intro _ x hx
      obtain ⟨c', hcl, hside, hac'⟩ := hrep x hx
      exact side_reach adj side heavy w a W hc hp hw hcl.1 hcl.2 hx.1 hside hac'

/-- Earliest clipped arrivals form a forest with strictly decreasing predecessor
    times. The actual schedule, after source moves and prepended ignitions, has
    arrival function a. The assumptions on representatives are exactly the local
    source choices: each occupied opposite side has one early light ignition;
    when the parent is heavy, either v or a light neighbor is ignited early. -/
theorem arrival_transfer
    (hc : TwoSides adj side) (hp : Propagate adj heavy w a)
    (hsym : ∀ u v, adj u v → adj v u)
    (hw : ∀ x, ¬ heavy x → 0 < w x ∧ w x ≤ W)
    (hW : 0 < W) (ht : ∀ v, t v ≤ T)
    (hpred : ∀ v, ¬ root v → adj v (p v))
    (hlightTime : ∀ v, ¬ root v → ¬ heavy (p v) → t v = t (p v) + w (p v))
    (hheavyTime : ∀ v, ¬ root v → heavy (p v) → t v = t (p v) + W)
    (lightRoot : ∀ v, root v → ¬ heavy v → a v ≤ q + t v)
    (heavyRoot : ∀ v, root v → heavy v →
      (a v ≤ q + t v ∧
        (¬ Timely t W T v ∨ ∀ x, ¬ LightAt adj heavy v x)) ∨
      (Timely t W T v ∧ (∃ c, LightAt adj heavy v c ∧ a c ≤ q + t v) ∧
        ∀ x, LightAt adj heavy v x →
          ∃ c, LightAt adj heavy v c ∧ side v c = side v x ∧ a c ≤ q + t v))
    (heavyParentSeed : ∀ v, ¬ root v → heavy v → heavy (p v) →
      a v ≤ q ∨ ∃ c, LightAt adj heavy v c ∧ a c ≤ q)
    (oppositeSeed : ∀ v, ¬ root v → heavy v → Timely t W T v →
      ∀ x, LightAt adj heavy v x → side v (p v) ≠ side v x →
      ∃ c, LightAt adj heavy v c ∧ side v c = side v x ∧ a c ≤ q) :
    ∀ v, a v ≤ q + T := by
  classical
  let Good := fun v : V =>
    (¬ heavy v → a v ≤ q + t v) ∧
    (heavy v → a v ≤ q + T) ∧
    (heavy v → Timely t W T v → ∀ x, LightAt adj heavy v x → a x ≤ q + t v + W)
  have allgood : ∀ n : Nat, ∀ v, t v = n → Good v := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro v hn
      have hwl : ∀ x, ¬ heavy x → w x ≤ W := fun x hx => (hw x hx).2
      by_cases hr : root v
      · by_cases hv : heavy v
        · have h := root_reach adj side heavy w t a W T q hc hp hsym hwl (ht v) (heavyRoot v hr hv)
          exact ⟨fun hnv => False.elim (hnv hv), fun _ => h.1, fun _ => h.2⟩
        · exact ⟨fun _ => lightRoot v hr hv, fun hv' => False.elim (hv hv'),
                  fun hv' => False.elim (hv hv')⟩
      · have he := hpred v hr
        by_cases hu : heavy (p v)
        · have htime := hheavyTime v hr hu
          have hlt : t (p v) < n := by omega
          have prev := ih (t (p v)) hlt (p v) rfl
          have htim : Timely t W T (p v) := by
            unfold Timely
            rw [← htime]
            exact ht v
          have hsame : ∀ x, LightAt adj heavy v x → side v (p v) = side v x →
              a x ≤ q + t v := by
            intro x hx hs
            rcases hc v (p v) x he hx.1 hs with heq | hadj
            · exact False.elim (hx.2 (heq ▸ hu))
            · have hh := prev.2.2 hu htim x ⟨hadj, hx.2⟩
              omega
          constructor
          · intro hvl
            have hh := prev.2.2 hu htim v ⟨hsym v (p v) he, hvl⟩
            omega
          constructor
          · intro hv
            rcases heavyParentSeed v hr hv hu with ha | ⟨c, hc', hac⟩
            · have hvT := ht v
              omega
            · have hh := hp c v (hsym v c hc'.1) hc'.2
              have hww := hwl c hc'.2
              have hvT := ht v
              omega
          · intro hv htm x hx
            by_cases hs : side v (p v) = side v x
            · have hh := hsame x hx hs
              omega
            · obtain ⟨c,hc',hcs,hac⟩ := oppositeSeed v hr hv htm x hx hs
              have hh := side_reach adj side heavy w a W hc hp hwl hc'.1 hc'.2 hx.1 hcs hac
              omega
        · have htime := hlightTime v hr hu
          have hwpos := (hw (p v) hu).1
          have hlt : t (p v) < n := by omega
          have prev := ih (t (p v)) hlt (p v) rfl
          have hap := prev.1 hu
          have hav := hp (p v) v (hsym v (p v) he) hu
          have hvt : a v ≤ q + t v := by omega
          constructor
          · intro _; exact hvt
          constructor
          · intro _; have hvT := ht v; omega
          · intro hv htm x hx
            by_cases hs : side v (p v) = side v x
            · rcases hc v (p v) x he hx.1 hs with heq | hadj
              · rw [← heq]; omega
              · have hh := hp (p v) x hadj hu
                omega
            · obtain ⟨c,hc',hcs,hac⟩ := oppositeSeed v hr hv htm x hx hs
              have hh := side_reach adj side heavy w a W hc hp hwl hc'.1 hc'.2 hx.1 hcs hac
              omega
  intro v
  have hh := allgood (t v) v rfl
  by_cases hv : heavy v
  · exact hh.2.1 hv
  · have h := hh.1 hv
    have hvT := ht v
    omega

#print axioms side_reach
#print axioms root_reach
#print axioms arrival_transfer
end ForestClippingDirector
