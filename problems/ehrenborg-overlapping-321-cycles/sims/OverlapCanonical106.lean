import Std

set_option warningAsError true
namespace OverlapCanonical106

def maxOver : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n+1, f => max (maxOver n f) (f n)

theorem maxOver_le {n : Nat} {f : Nat → Nat} {k : Nat}
    (h : ∀ i, i < n → f i ≤ k) : maxOver n f ≤ k := by
  induction n with
  | zero => simp [maxOver]
  | succ n ih =>
    rw [maxOver, Nat.max_le]
    exact ⟨ih (fun i hi => h i (by omega)), h n (by omega)⟩

theorem le_maxOver {n : Nat} {f : Nat → Nat} {i : Nat} (hi : i < n) :
    f i ≤ maxOver n f := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [maxOver]
    by_cases h : i = n
    · subst i; exact Nat.le_max_right ..
    · exact Nat.le_trans (ih (by omega)) (Nat.le_max_left ..)

theorem maxOver_mono {n m : Nat} {f : Nat → Nat} (h : n ≤ m) :
    maxOver n f ≤ maxOver m f :=
  maxOver_le (fun _ hi => le_maxOver (by omega))

theorem maxOver_attained {n : Nat} {f : Nat → Nat} (h : 0 < maxOver n f) :
    ∃ i, i < n ∧ maxOver n f = f i := by
  induction n with
  | zero => simp [maxOver] at h
  | succ n ih =>
    rw [maxOver] at h ⊢
    by_cases hc : maxOver n f ≤ f n
    · exact ⟨n, by omega, Nat.max_eq_right hc⟩
    · have hleft : f n ≤ maxOver n f := by omega
      rw [Nat.max_eq_left hleft] at h ⊢
      obtain ⟨i, hi, he⟩ := ih h
      exact ⟨i, by omega, he⟩

-- tau maps a rank to its position; s is an old rank, r a new rank.
-- z r is the number of old ranks strictly below new rank r.
def observed (tau : Nat → Nat) (r s : Nat) : Prop := tau r ≤ tau s

def row (d : Nat) (tau z : Nat → Nat) (r : Nat) : Nat :=
  maxOver d (fun s => if tau r ≤ tau s ∧ s < z r then s+1 else 0)

def canonical (d : Nat) (tau z : Nat → Nat) (r : Nat) : Nat :=
  maxOver (r+1) (row d tau z)

def Valid (d : Nat) (z : Nat → Nat) : Prop :=
  (∀ r, r < d → z r ≤ d) ∧ (∀ r q, r ≤ q → q < d → z r ≤ z q)

def SameBoard (d : Nat) (tau z w : Nat → Nat) : Prop :=
  ∀ r s, r < d → s < d → observed tau r s → (s < z r ↔ s < w r)

theorem canonical_le {d : Nat} {tau z : Nat → Nat} (hz : Valid d z)
    {r : Nat} (hr : r < d) : canonical d tau z r ≤ z r := by
  apply maxOver_le
  intro q hq
  apply maxOver_le
  intro s hs
  split
  · rename_i h
    have hq' := hz.2 q r (by omega) hr
    omega
  · omega

theorem canonical_valid {d : Nat} {tau z : Nat → Nat} (hz : Valid d z) :
    Valid d (canonical d tau z) := by
  constructor
  · intro r hr
    exact Nat.le_trans (canonical_le hz hr) (hz.1 r hr)
  · intro r q hr _
    exact maxOver_mono (by omega)

theorem canonical_sameBoard {d : Nat} {tau z : Nat → Nat} (hz : Valid d z) :
    SameBoard d tau z (canonical d tau z) := by
  intro r s hr hs hobs
  constructor
  · intro hpos
    have hrow : s+1 ≤ row d tau z r := by
      have h := le_maxOver (f := fun s => if tau r ≤ tau s ∧ s < z r then s+1 else 0) hs
      have ho : tau r ≤ tau s := hobs
      simpa [row, ho, hpos] using h
    have hcan : row d tau z r ≤ canonical d tau z r := le_maxOver (by omega)
    omega
  · intro h
    have hle := canonical_le (tau := tau) hz hr
    omega

theorem canonical_le_any {d : Nat} {tau z w : Nat → Nat}
    (hw : Valid d w) (hb : SameBoard d tau z w) {r : Nat} (hr : r < d) :
    canonical d tau z r ≤ w r := by
  apply maxOver_le
  intro q hq
  apply maxOver_le
  intro s hs
  split
  · rename_i h
    have hpos := (hb q s (by omega) hs h.1).mp h.2
    have hmon := hw.2 q r (by omega) hr
    omega
  · omega

theorem canonical_unique {d : Nat} {tau z w : Nat → Nat}
    (hz : Valid d z) (hw : Valid d w) (hb : SameBoard d tau z w)
    {r : Nat} (hr : r < d) : canonical d tau z r = canonical d tau w r := by
  have hwc := canonical_valid (tau := tau) hw
  have hzc := canonical_valid (tau := tau) hz
  have hwb := canonical_sameBoard (tau := tau) hw
  have hzb := canonical_sameBoard (tau := tau) hz
  have h1 : SameBoard d tau z (canonical d tau w) := by
    intro q s hq hs ho
    exact (hb q s hq hs ho).trans (hwb q s hq hs ho)
  have h2 : SameBoard d tau w (canonical d tau z) := by
    intro q s hq hs ho
    exact (hb q s hq hs ho).symm.trans (hzb q s hq hs ho)
  exact Nat.le_antisymm (canonical_le_any hwc h1 hr) (canonical_le_any hzc h2 hr)

-- A strict jump is witnessed by an observed positive in that very row.
def Witnessed (d : Nat) (tau z : Nat → Nat) : Prop :=
  ∀ r, r < d → (if r = 0 then 0 else z (r-1)) < z r →
    ∃ s, s < d ∧ observed tau r s ∧ s+1 = z r

theorem canonical_witnessed {d : Nat} {tau z : Nat → Nat} (_hz : Valid d z) :
    Witnessed d tau (canonical d tau z) := by
  intro r hr hjump
  have hc : canonical d tau z r = max (maxOver r (row d tau z)) (row d tau z r) := rfl
  have hprev : (if r = 0 then 0 else canonical d tau z (r-1)) = maxOver r (row d tau z) := by
    split
    · rename_i h; subst r; rfl
    · rename_i h; unfold canonical; congr 1; omega
  rw [hprev, hc] at hjump
  have hpos : 0 < row d tau z r := by omega
  have heq : canonical d tau z r = row d tau z r := by
    rw [hc, Nat.max_eq_right (by omega)]
  obtain ⟨s, hs, hval⟩ := maxOver_attained hpos
  change row d tau z r = _ at hval
  rw [heq, hval]
  split
  · rename_i h
    exact ⟨s, hs, h.1, rfl⟩
  · rename_i h
    simp [h] at hval
    omega

theorem witnessed_canonical {d : Nat} {tau z : Nat → Nat} (hz : Valid d z)
    (hw : Witnessed d tau z) {r : Nat} (hr : r < d) : canonical d tau z r = z r := by
  induction r with
  | zero =>
    by_cases h : z 0 = 0
    · have hle := canonical_le (tau := tau) hz hr; omega
    · obtain ⟨s, hs, ho, he⟩ := hw 0 hr (by simp; omega)
      have hb := canonical_sameBoard (tau := tau) hz 0 s hr hs ho
      have hpos := hb.mp (by omega)
      have hle := canonical_le (tau := tau) hz hr
      omega
  | succ r ih =>
    by_cases h : z r < z (r+1)
    · obtain ⟨s, hs, ho, he⟩ := hw (r+1) hr (by simpa using h)
      have hpos := (canonical_sameBoard (tau := tau) hz (r+1) s hr hs ho).mp (by omega)
      have hle := canonical_le (tau := tau) hz hr
      omega
    · have hm := hz.2 r (r+1) (by omega) hr
      have hi := ih (by omega)
      have hmon := (canonical_valid (tau := tau) hz).2 r (r+1) (by omega) hr
      have hle := canonical_le (tau := tau) hz hr
      omega

-- Requirements from two-old/one-new and one-old/two-new triples.
def needA (d : Nat) (tau : Nat → Nat) (r u : Nat) : Prop :=
  ∃ s : Fin d, u < s.val ∧ tau r ≤ tau s.val ∧ tau s.val < tau u

def needB (d : Nat) (tau : Nat → Nat) (r s : Nat) : Prop :=
  ∃ v : Fin d, v.val < r ∧ tau r < tau v.val ∧ tau v.val ≤ tau s

noncomputable def lower (d : Nat) (tau : Nat → Nat) (r : Nat) : Nat := by
  classical
  exact maxOver d (fun s => if needA d tau r s ∨ needB d tau r s then s+1 else 0)

-- The old copies are ordered by rank, likewise the new copies.
-- At the mixed triple boundary, O_s < N_r iff s < z r.
def CrossTripleFree (d : Nat) (tau z : Nat → Nat) : Prop :=
  (∀ r u s, r < d → u < d → s < d → u < s →
    tau r ≤ tau s → tau s < tau u → u < z r) ∧
  (∀ r s v, r < d → s < d → v < d → v < r →
    tau r < tau v → tau v ≤ tau s → s < z r)

theorem crossTripleFree_iff_bound {d : Nat} {tau z : Nat → Nat} :
    CrossTripleFree d tau z ↔ ∀ r, r < d → lower d tau r ≤ z r := by
  classical
  constructor
  · intro h r hr
    unfold lower
    apply maxOver_le
    intro s hs
    split
    · rename_i hneed
      rcases hneed with ha | hb
      · obtain ⟨q, hsq, h1, h2⟩ := ha
        exact h.1 r s q.val hr hs q.isLt hsq h1 h2
      · obtain ⟨q, hqr, h1, h2⟩ := hb
        exact h.2 r s q.val hr hs q.isLt hqr h1 h2
    · omega
  · intro h
    constructor
    · intro r u s hr hu hs hus h1 h2
      have hn : needA d tau r u := ⟨⟨s,hs⟩,hus,h1,h2⟩
      have hf := le_maxOver (f := fun q => if needA d tau r q ∨ needB d tau r q then q+1 else 0) hu
      have hl : u+1 ≤ lower d tau r := by simpa [lower,hn] using hf
      exact Nat.le_trans hl (h r hr)
    · intro r s v hr hs hv hvr h1 h2
      have hn : needB d tau r s := ⟨⟨v,hv⟩,hvr,h1,h2⟩
      have hf := le_maxOver (f := fun q => if needA d tau r q ∨ needB d tau r q then q+1 else 0) hs
      have hl : s+1 ≤ lower d tau r := by simpa [lower,hn] using hf
      exact Nat.le_trans hl (h r hr)

theorem canonical_crossTripleFree {d : Nat} {tau z : Nat → Nat} (hz : Valid d z) :
    CrossTripleFree d tau z ↔ CrossTripleFree d tau (canonical d tau z) := by
  have hb := canonical_sameBoard (tau := tau) hz
  constructor <;> intro h <;> constructor
  · intro r u s hr hu hs hlt h1 h2
    exact (hb r u hr hu (Nat.le_trans h1 (Nat.le_of_lt h2))).mp (h.1 r u s hr hu hs hlt h1 h2)
  · intro r s v hr hs hv hlt h1 h2
    exact (hb r s hr hs (Nat.le_trans (Nat.le_of_lt h1) h2)).mp (h.2 r s v hr hs hv hlt h1 h2)
  · intro r u s hr hu hs hlt h1 h2
    exact (hb r u hr hu (Nat.le_trans h1 (Nat.le_of_lt h2))).mpr (h.1 r u s hr hu hs hlt h1 h2)
  · intro r s v hr hs hv hlt h1 h2
    exact (hb r s hr hs (Nat.le_trans (Nat.le_of_lt h1) h2)).mpr (h.2 r s v hr hs hv hlt h1 h2)

#print axioms maxOver_le
#print axioms canonical_valid
#print axioms canonical_sameBoard
#print axioms canonical_le_any
#print axioms canonical_unique
#print axioms canonical_witnessed
#print axioms witnessed_canonical
#print axioms crossTripleFree_iff_bound
#print axioms canonical_crossTripleFree
end OverlapCanonical106
