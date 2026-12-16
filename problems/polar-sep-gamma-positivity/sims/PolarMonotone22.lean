import Std

namespace PolarMonotone22

abbrev Edge (V : Type) := V → V → Prop

def HeightOK {V : Type} (E : Edge V) (r : V) (h : V → Int) : Prop :=
  h r = 0 ∧ (∀ u v, E u v → -1 ≤ h u - h v ∧ h u - h v ≤ 1) ∧
  (∀ v, E r v → h v = -1 ∨ h v = 0)

def RunOK {V : Type} (E : Edge V) (r : V) (h : V → Int) (pos : V → Nat) : Prop :=
  ∀ u v, u ≠ r → v ≠ r → E u v → h u = h v + 1 → pos u < pos v

def flip {V : Type} [DecidableEq V] (r : V) (h : V → Int) (v : V) : Int :=
  if v = r then 0 else -1 - h v

def spike {V : Type} [DecidableEq V] (s : V) (v : V) : Int :=
  if v = s then 1 else 0

def spikeOrder {V : Type} [DecidableEq V] (s : V) (v : V) : Nat :=
  if v = s then 0 else 1

theorem height_mono {V : Type} {E F : Edge V} {r : V} {h : V → Int}
    (sub : ∀ u v, F u v → E u v) (ok : HeightOK E r h) : HeightOK F r h := by
  exact ⟨ok.1, fun u v huv => ok.2.1 u v (sub u v huv),
    fun v hv => ok.2.2 v (sub r v hv)⟩

theorem run_mono {V : Type} {E F : Edge V} {r : V} {h : V → Int} {pos : V → Nat}
    (sub : ∀ u v, F u v → E u v) (ok : RunOK E r h pos) : RunOK F r h pos := by
  intro u v hur hvr huv hh
  exact ok u v hur hvr (sub u v huv) hh

theorem flip_involution {V : Type} [DecidableEq V] (r : V) (h : V → Int)
    (hr : h r = 0) : flip r (flip r h) = h := by
  funext v
  by_cases hv : v = r
  · subst v; simp [flip, hr]
  · simp [flip, hv]; omega

theorem flip_height {V : Type} [DecidableEq V] {E : Edge V} {r : V} {h : V → Int}
    (sym : ∀ u v, E u v → E v u) (ok : HeightOK E r h) : HeightOK E r (flip r h) := by
  refine ⟨by simp [flip], ?_, ?_⟩
  · intro u v huv
    by_cases hu : u = r
    · subst u
      have hb := ok.2.2 v huv
      by_cases hv : v = r
      · simp [flip, hv]
      · simp [flip, hv]; omega
    · by_cases hv : v = r
      · subst v
        have hb := ok.2.2 u (sym u r huv)
        simp [flip, hu]; omega
      · have hb := ok.2.1 u v huv
        simp [flip, hu, hv]; omega
  · intro v hv
    have hb := ok.2.2 v hv
    by_cases hvr : v = r
    · simp [flip, hvr]
    · simp [flip, hvr]; omega

theorem spike_height {V : Type} [DecidableEq V] {E : Edge V} {r s : V}
    (hrs : r ≠ s) (no : ¬ E r s) : HeightOK E r (spike s) := by
  refine ⟨by simp [spike, hrs], ?_, ?_⟩
  · intro u v huv
    by_cases hu : u = s <;> by_cases hv : v = s <;> simp [spike, hu, hv]
  · intro v hv
    have hvs : v ≠ s := fun eq => no (eq ▸ hv)
    simp [spike, hvs]

theorem spike_new {V : Type} [DecidableEq V] {E : Edge V} {r s : V}
    (yes : E r s) : ¬ HeightOK E r (spike s) := by
  intro ok
  have hh := ok.2.2 s yes
  simp [spike] at hh

theorem spike_run {V : Type} [DecidableEq V] {E : Edge V} {r s : V} :
    RunOK E r (spike s) (spikeOrder s) := by
  intro u v hur hvr huv hh
  by_cases hu : u = s <;> by_cases hv : v = s <;> simp [spike, spikeOrder, hu, hv] at *

theorem flip_run_reverse {V : Type} [DecidableEq V] {E : Edge V} {r : V}
    {h : V → Int} {pos : V → Nat} {last : Nat}
    (sym : ∀ u v, E u v → E v u) (ok : RunOK E r h pos)
    (bound : ∀ v, pos v ≤ last) :
    RunOK E r (flip r h) (fun v => last - pos v) := by
  intro u v hur hvr huv hh
  simp [flip, hur, hvr] at hh
  have hv := ok v u hvr hur (sym u v huv) (by omega)
  have bu := bound u
  have bv := bound v
  change last - pos u < last - pos v
  omega

-- The two-new-height equality when both endpoints were universal.
theorem universal_exception {V : Type} {E : Edge V} {r s : V} {h : V → Int}
    (ok : HeightOK E r h) (rootAll : ∀ x, x ≠ r → x ≠ s → E r x)
    (otherAll : ∀ x, x ≠ r → x ≠ s → E s x)
    (witness : ∃ x, x ≠ r ∧ x ≠ s)
    (outside : h s ≠ -1 ∧ h s ≠ 0) :
    (h s = 1 ∧ ∀ x, x ≠ r → x ≠ s → h x = 0) ∨
    (h s = -2 ∧ ∀ x, x ≠ r → x ≠ s → h x = -1) := by
  obtain ⟨x, hxr, hxs⟩ := witness
  have hb := ok.2.2 x (rootAll x hxr hxs)
  have hc := ok.2.1 s x (otherAll x hxr hxs)
  have hs : h s = 1 ∨ h s = -2 := by omega
  rcases hs with hs | hs
  · left; refine ⟨hs, ?_⟩
    intro y hyr hys
    have hb := ok.2.2 y (rootAll y hyr hys)
    have hc := ok.2.1 s y (otherAll y hyr hys)
    omega
  · right; refine ⟨hs, ?_⟩
    intro y hyr hys
    have hb := ok.2.2 y (rootAll y hyr hys)
    have hc := ok.2.1 s y (otherAll y hyr hys)
    omega

-- A second new height using a non-neighbor of the deleted endpoint.
def doubleSpike {V : Type} [DecidableEq V] (s x : V) (v : V) : Int :=
  if v = s then 1 else if v = x then -1 else 0

def doubleOrder {V : Type} [DecidableEq V] (s x : V) (v : V) : Nat :=
  if v = s then 0 else if v = x then 2 else 1

theorem double_spike_height {V : Type} [DecidableEq V] {E : Edge V} {r s x : V}
    (hrs : r ≠ s) (hrx : r ≠ x) (hsx : s ≠ x) (no : ¬ E r s)
    (nsx : ¬ E s x) (nxs : ¬ E x s) : HeightOK E r (doubleSpike s x) := by
  refine ⟨by simp [doubleSpike, hrs, hrx], ?_, ?_⟩
  · intro u v huv
    by_cases hu : u = s
    · subst u
      by_cases hv : v = s
      · subst v; simp [doubleSpike]
      · by_cases hvx : v = x
        · subst v; exact False.elim (nsx huv)
        · simp [doubleSpike, hv, hvx]
    · by_cases hv : v = s
      · subst v
        by_cases hux : u = x
        · subst u; exact False.elim (nxs huv)
        · simp [doubleSpike, hu, hux]
      · by_cases hux : u = x <;> by_cases hvx : v = x <;>
          simp [doubleSpike, hu, hv, hux, hvx, hsx, Ne.symm hsx]
  · intro v hv
    have hvs : v ≠ s := fun eq => no (eq ▸ hv)
    by_cases hvx : v = x <;> simp [doubleSpike, hvs, hvx, hsx, Ne.symm hsx]

theorem double_spike_run {V : Type} [DecidableEq V] {E : Edge V} {r s x : V} (hsx : s ≠ x) :
    RunOK E r (doubleSpike s x) (doubleOrder s x) := by
  intro u v hur hvr huv hh
  by_cases hu : u = s <;> by_cases hv : v = s <;>
    by_cases hux : u = x <;> by_cases hvx : v = x <;>
    simp [doubleSpike, doubleOrder, hu, hv, hux, hvx, hsx, Ne.symm hsx] at *

-- Contraction lift: a root-neighbor at height 0 is placed first; at -1 last.
theorem contraction_new_edge_height (h : Int) (hh : h = -1 ∨ h = 0) :
    (-1 ≤ 0-h ∧ 0-h ≤ 1) ∧ (-1 ≤ -1-h ∧ -1-h ≤ 1) := by omega

theorem contraction_first_odd (h : Int) (hh : h = -1 ∨ h = 0) :
    h ≠ 0 + 1 ∧ (0 = h+1 → h = -1) := by omega

theorem contraction_last_even (h : Int) (hh : h = -1 ∨ h = 0) :
    -1 ≠ h+1 ∧ (h = -1+1 → h = 0) := by omega

#print axioms height_mono
#print axioms run_mono
#print axioms flip_involution
#print axioms flip_height
#print axioms spike_height
#print axioms spike_new
#print axioms spike_run
#print axioms flip_run_reverse
#print axioms universal_exception
#print axioms double_spike_height
#print axioms double_spike_run
#print axioms contraction_new_edge_height
#print axioms contraction_first_odd
#print axioms contraction_last_even
end PolarMonotone22
