import ParkingPointer67

namespace Parking67

set_option maxHeartbeats 3000000

structure Row where
  label : Nat
  req : Nat
  pos : Nat
  deriving DecidableEq, Repr

/-- The actual history is stored latest car first. Its source condition allows
    a block request, a blocked-root request, or an earlier same-label outcome.
    We use the weaker upper endpoint condition for the forward cut lemma. -/
inductive History (u : Nat → Nat) : List Row → Prop where
  | nil : History u []
  | cons {r : Row} {rs : List Row} :
      History u rs → 1 ≤ r.label → 1 ≤ r.req → 2 ≤ r.pos → r.req ≤ r.pos →
      r.pos ∉ rs.map Row.pos →
      (∀ h, r.req ≤ h → h < r.pos → h = 1 ∨ h ∈ rs.map Row.pos) →
      (r.req ≤ u r.label ∨ ∃ a ∈ rs, a.label = r.label ∧ a.pos = r.req) →
      History u (r::rs)

def Grows (u : Nat → Nat) : Prop := u 0 = 0 ∧ ∀ i, u i + 1 ≤ u (i+1)

theorem grows_gap {u : Nat → Nat} (hu : Grows u) {a b : Nat} (hab : a ≤ b) :
    u a + (b-a) ≤ u b := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    simp [ha]
  | succ b ih =>
    by_cases h : a ≤ b
    · have h₁ := ih h
      have h₂ := hu.2 b
      omega
    · have ha : a = b+1 := by omega
      simp [ha]

theorem grows_mono {u : Nat → Nat} (hu : Grows u) {a b : Nat} (h : a ≤ b) : u a ≤ u b := by
  have := grows_gap hu h
  omega

theorem grows_lower {u : Nat → Nat} (hu : Grows u) (k : Nat) : k ≤ u k := by
  have h := grows_gap hu (a := 0) (b := k) (by omega)
  rw [hu.1] at h
  omega

theorem exists_block {u : Nat → Nat} (hu : Grows u) {h k : Nat} (hh : 1 ≤ h) (hk : h ≤ u k) :
    ∃ q, 1 ≤ q ∧ q ≤ k ∧ u (q-1) < h ∧ h ≤ u q := by
  induction k with
  | zero => rw [hu.1] at hk; omega
  | succ k ih =>
    by_cases h' : h ≤ u k
    · obtain ⟨q,hq₁,hq₂,hq₃,hq₄⟩ := ih h'
      exact ⟨q,hq₁,by omega,hq₃,hq₄⟩
    · exact ⟨k+1,by omega,by omega,by simpa using Nat.lt_of_not_ge h',hk⟩

theorem history_row_bounds {u : Nat → Nat} {rs : List Row} (H : History u rs) :
    ∀ r ∈ rs, 1 ≤ r.label ∧ 1 ≤ r.req ∧ 2 ≤ r.pos ∧ r.req ≤ r.pos := by
  induction H with
  | nil => simp
  | @cons r rs H hl hq ho hqo hd hg hs ih =>
    intro a ha
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ha
    · exact ⟨hl,hq,ho,hqo⟩
    · exact ih a ha

theorem history_nodup {u : Nat → Nat} {rs : List Row} (H : History u rs) : (rs.map Row.pos).Nodup := by
  induction H with
  | nil => simp
  | @cons r rs H hl hq ho hqo hd hg hs ih => simp [hd,ih]

/-- Tracing a same-label pointer chain backwards gives a crossing request. -/
theorem crossing {u : Nat → Nat} (hu : Grows u) {rs : List Row} (H : History u rs) (k : Nat)
    (hc : ∃ r ∈ rs, r.label ≤ k ∧ u k < r.pos) :
    ∃ a ∈ rs, a.req ≤ u k ∧ u k < a.pos := by
  induction H with
  | nil => simp at hc
  | @cons r rs H hl hq ho hqo hd hg hs ih =>
    obtain ⟨a,ha,hal,hao⟩ := hc
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ha
    · by_cases hr : a.req ≤ u k
      · exact ⟨a,by simp,hr,hao⟩
      · rcases hs with hs | ⟨b,hb,hbl,hbo⟩
        · have hm := grows_mono hu hal
          omega
        · have h' : ∃ b ∈ rs, b.label ≤ k ∧ u k < b.pos := ⟨b,hb,by omega,by omega⟩
          obtain ⟨c,hc,hcr,hco⟩ := ih h'
          exact ⟨c,by simp [hc],hcr,hco⟩
    · obtain ⟨b,hb,hbr,hbo⟩ := ih ⟨a,ha,hal,hao⟩
      exact ⟨b,by simp [hb],hbr,hbo⟩

/-- A permanently free physical slot cannot be crossed by any pointer chain
    whose original block ends strictly before that slot. -/
theorem free_cut {u : Nat → Nat} {rs : List Row} (H : History u rs) (h : Nat)
    (hh : 2 ≤ h) (hf : h ∉ rs.map Row.pos) :
    ∀ r ∈ rs, u r.label < h → r.pos < h := by
  induction H with
  | nil => simp
  | @cons r rs H hl hq ho hqo hd hg hs ih =>
    have hfr : h ≠ r.pos ∧ h ∉ rs.map Row.pos := by simpa using hf
    intro a ha hal
    simp only [List.mem_cons] at ha
    rcases ha with rfl | ha
    · have hr : a.req < h := by
        rcases hs with hs | ⟨b,hb,hbl,hbo⟩
        · omega
        · have hbl' : u b.label < h := by simpa [hbl] using hal
          have hbpos := ih hfr.2 b hb hbl'
          omega
      by_cases hn : a.pos < h
      · exact hn
      · have hlt : h < a.pos := by omega
        rcases hg h (by omega) hlt with he | hm
        · omega
        · exact (hfr.2 hm).elim
    · exact ih hfr.2 a ha hal

/-- Either all real slots up to U are occupied, or there is a largest free one. -/
theorem largest_free (occ : List Nat) (U : Nat) :
    (∀ h, 2 ≤ h → h ≤ U → h ∈ occ) ∨
    ∃ h, 2 ≤ h ∧ h ≤ U ∧ h ∉ occ ∧ ∀ t, h < t → t ≤ U → t ∈ occ := by
  induction U with
  | zero => left; intro h hh hu; omega
  | succ U ih =>
    by_cases hu : 2 ≤ U+1
    · by_cases hm : U+1 ∈ occ
      · rcases ih with H | ⟨h,hh,hU,hf,ha⟩
        · left
          intro t ht htU
          by_cases he : t = U+1
          · simpa [he] using hm
          · exact H t ht (by omega)
        · right
          refine ⟨h,hh,by omega,hf,?_⟩
          intro t ht htU
          by_cases he : t = U+1
          · simpa [he] using hm
          · exact ha t ht (by omega)
      · right
        exact ⟨U+1,hu,by omega,hm,by intro t ht htU; omega⟩
    · left; intro t ht htU; omega

def lc (k : Nat) (rs : List Row) := rs.countP (fun r => decide (r.label ≤ k))
def rc (U : Nat) (rs : List Row) := rs.countP (fun r => decide (r.req ≤ U))
def pc (U : Nat) (rs : List Row) := rs.countP (fun r => decide (r.pos ≤ U))
def below (h : Nat) (rs : List Row) := rs.countP (fun r => decide (r.pos < h))
def band (h U : Nat) (rs : List Row) := rs.countP (fun r => decide (h < r.pos ∧ r.pos ≤ U))
def crossCount (U : Nat) (rs : List Row) := rs.countP (fun r => decide (r.req ≤ U ∧ U < r.pos))

theorem count3_le {α : Type} (rs : List α) (P Q R S : α → Bool)
    (h : ∀ a ∈ rs, (if P a then 1 else 0) + (if Q a then 1 else 0) + (if R a then 1 else 0) ≤ (if S a then 1 else 0)) :
    rs.countP P + rs.countP Q + rs.countP R ≤ rs.countP S := by
  induction rs with
  | nil => simp
  | cons a rs ih =>
    have ha := h a (by simp)
    have hs := ih (fun b hb => h b (by simp [hb]))
    simp only [List.countP_cons]
    omega

theorem below_band_cross_le {u : Nat → Nat} {rs : List Row} (H : History u rs) {h U : Nat} (hU : h ≤ U) :
    below h rs + band h U rs + crossCount U rs ≤ rc U rs := by
  unfold below band crossCount rc
  apply count3_le
  intro a ha
  have hb := (history_row_bounds H a ha).2.2.2
  simp only [decide_eq_true_eq]
  split <;> split <;> split <;> split <;> omega

theorem pos_cross_le {u : Nat → Nat} {rs : List Row} (H : History u rs) (U : Nat) :
    pc U rs + crossCount U rs ≤ rc U rs := by
  have hh := count3_le rs (fun r => decide (r.pos ≤ U)) (fun r => decide (r.req ≤ U ∧ U < r.pos)) (fun _ => false) (fun r => decide (r.req ≤ U)) (by
    intro a ha
    have hb := (history_row_bounds H a ha).2.2.2
    simp only [decide_eq_true_eq, Bool.false_eq_true, if_false, Nat.add_zero]
    split <;> split <;> split <;> omega)
  simpa [pc,crossCount,rc] using hh

/-- Occupancy lower bound for a complete interval of real slots. -/
theorem interval_count {rs : List Row} (s d : Nat) (P : Row → Bool)
    (h : ∀ t, s ≤ t → t < s+d → ∃ r ∈ rs, r.pos = t ∧ P r) :
    d ≤ rs.countP P := by
  have hs : List.range' s d ⊆ (rs.filter P).map Row.pos := by
    intro t ht
    obtain ⟨i,hi,he⟩ := List.mem_range'.mp ht
    simp at he
    obtain ⟨r,hr,hpos,hP⟩ := h t (by omega) (by omega)
    exact List.mem_map.mpr ⟨r,List.mem_filter.mpr ⟨hr,hP⟩,hpos⟩
  have he := (List.nodup_range' (s := s) (n := d) 1).length_le_of_subset hs
  simpa [List.countP_eq_length_filter] using he

/-- Key membership theorem for the AFM pointer encoding, all positive block sizes.
    The hypothesis is the classical PF prefix count of the pointer labels. -/
theorem afm_cut {u : Nat → Nat} (hu : Grows u) {rs : List Row} (H : History u rs)
    {n : Nat} (hp : PF n (rs.map Row.label)) {k : Nat} (hk : 1 ≤ k) (hkn : k ≤ n) :
    k ≤ rc (u k) rs := by
  have hl : k ≤ lc k rs := by
    have h := hp.2.2 k hk hkn
    simpa [low,lc,List.countP_map,Function.comp_def] using h
  by_cases hc : ∃ r ∈ rs, r.label ≤ k ∧ u k < r.pos
  · obtain ⟨a,ha,har,hao⟩ := crossing hu H k hc
    have hcross : 1 ≤ crossCount (u k) rs := by
      unfold crossCount
      exact List.countP_pos_iff.mpr ⟨a,ha,by simp [har,hao]⟩
    rcases largest_free (rs.map Row.pos) (u k) with hf | ⟨h,hh,hU,hfree,hocc⟩
    · have hpc : u k - 1 ≤ pc (u k) rs := by
        unfold pc
        apply interval_count 2 (u k-1)
        intro t ht htU
        have hu₀ := grows_lower hu k
        obtain ⟨r,hr,hpos⟩ := List.mem_map.mp (hf t ht (by omega))
        exact ⟨r,hr,hpos,by simp; omega⟩
      have hg := pos_cross_le H (u k)
      have hu₀ := grows_lower hu k
      omega
    · obtain ⟨q,hq,hqk,hqlo,hqhi⟩ := exists_block hu (h := h) (k := k) (by omega) hU
      have hlabel : q-1 ≤ lc (q-1) rs := by
        by_cases hq₀ : q-1 = 0
        · simp [hq₀]
        · have h := hp.2.2 (q-1) (by omega) (by omega)
          simpa [low,lc,List.countP_map,Function.comp_def] using h
      have hbelow : lc (q-1) rs ≤ below h rs := by
        unfold lc below
        apply List.countP_mono_left
        intro r hr hrle
        simp only [decide_eq_true_eq] at hrle ⊢
        have hg := grows_mono hu hrle
        exact free_cut H h hh hfree r hr (by omega)
      have hband : u k - u q ≤ band h (u k) rs := by
        unfold band
        apply interval_count (u q+1) (u k-u q)
        intro t ht htU
        have hg := grows_mono hu hqk
        obtain ⟨r,hr,hpos⟩ := List.mem_map.mp (hocc t (by omega) (by omega))
        exact ⟨r,hr,hpos,by simp; omega⟩
      have hsum := below_band_cross_le H hU
      have hgap := grows_gap hu hqk
      omega
  · have hm : lc k rs ≤ rc (u k) rs := by
      unfold lc rc
      apply List.countP_mono_left
      intro r hr hrl
      simp only [decide_eq_true_eq] at hrl ⊢
      have hb := (history_row_bounds H r hr).2.2.2
      have hpos : r.pos ≤ u k := by
        by_cases hn : r.pos ≤ u k
        · exact hn
        · exact (hc ⟨r,hr,hrl,by omega⟩).elim
      omega
    omega

/-- Prefix-count definition of the literal y-parking-function domain. -/
def YPF (u : Nat → Nat) (n : Nat) (ps : List Nat) : Prop :=
  ps.length = n ∧ (∀ p ∈ ps, 1 ≤ p) ∧ (∀ k, 1 ≤ k → k ≤ n → k ≤ low (u k) ps)

theorem afm_requests_yPF {u : Nat → Nat} (hu : Grows u) {rs : List Row} (H : History u rs)
    {n : Nat} (hp : PF n (rs.map Row.label)) : YPF u n (rs.map Row.req) := by
  refine ⟨by simpa using hp.1,?_,?_⟩
  · intro p hm
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hm
    exact (history_row_bounds H r hr).2.1
  · intro k hk hkn
    have h := afm_cut hu H hp hk hkn
    simpa [low,rc,List.countP_map,Function.comp_def] using h

#print axioms afm_requests_yPF
end Parking67
