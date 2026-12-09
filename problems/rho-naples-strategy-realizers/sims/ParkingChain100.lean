import Std

namespace ParkingChain100

abbrev Config := Nat → Int

def Increasing (a : Config) : Prop := ∀ i j : Nat, i < j → a i < a j

def Edge (a b : Config) (k : Nat) : Prop :=
  b k < a k ∧ ∀ i : Nat, i ≠ k → a i = b i

def RightAt (a : Config) (p : Int) (d : Nat) : Prop :=
  p ≤ a d ∧ ∀ i : Nat, i < d → a i < p

def LeftAt (a : Config) (p : Int) (d : Nat) : Prop :=
  a d ≤ p ∧ ∀ i : Nat, d < i → p < a i

def erase (a : Config) (d : Nat) : Config := fun i => a (if i < d then i else i + 1)

def edgeRank (r : Option Nat) (d : Nat) : Option Nat :=
  match r with
  | none => none
  | some k => if d = k then none else if d < k then some (k - 1) else some k

def EdgeAt (a b : Config) (r : Option Nat) : Prop :=
  match r with
  | none => a = b
  | some k => Edge a b k

theorem edge_le {a b : Config} {k : Nat} (h : Edge a b k) : ∀ i, b i ≤ a i := by
  intro i
  by_cases hi : i = k
  · subst i; exact Int.le_of_lt h.1
  · rw [h.2 i hi]; exact Int.le_refl _

theorem right_mono {a b : Config} {p : Int} {d e : Nat}
    (h : ∀ i, b i ≤ a i) (ha : RightAt a p d) (hb : RightAt b p e) : d ≤ e := by
  by_cases hn : d ≤ e
  · exact hn
  · have he : e < d := by omega
    have h1 := ha.2 e he
    have h2 := hb.1
    have h3 := h e
    omega

theorem left_mono {a b : Config} {p : Int} {d e : Nat}
    (h : ∀ i, b i ≤ a i) (ha : LeftAt a p d) (hb : LeftAt b p e) : d ≤ e := by
  by_cases hn : d ≤ e
  · exact hn
  · have he : e < d := by omega
    have h1 := hb.2 d he
    have h2 := ha.1
    have h3 := h d
    omega

theorem right_unique {a : Config} {p : Int} {d e : Nat}
    (ha : RightAt a p d) (hb : RightAt a p e) : d = e := by
  have h1 := right_mono (fun i => Int.le_refl (a i)) ha hb
  have h2 := right_mono (fun i => Int.le_refl (a i)) hb ha
  omega

theorem left_unique {a : Config} {p : Int} {d e : Nat}
    (ha : LeftAt a p d) (hb : LeftAt a p e) : d = e := by
  have h1 := left_mono (fun i => Int.le_refl (a i)) ha hb
  have h2 := left_mono (fun i => Int.le_refl (a i)) hb ha
  omega

theorem erase_increasing {a : Config} (ha : Increasing a) (d : Nat) : Increasing (erase a d) := by
  intro i j hij
  unfold erase
  apply ha
  split <;> split <;> omega

theorem erase_same_rank {a b : Config} {k d : Nat} (h : Edge a b k) :
    EdgeAt (erase a d) (erase b d) (edgeRank (some k) d) := by
  by_cases he : d = k
  · subst d
    simp [edgeRank, EdgeAt]
    funext i
    unfold erase
    apply h.2
    split <;> omega
  · by_cases hl : d < k
    · simp [edgeRank, EdgeAt, he, hl, Edge]
      constructor
      · have hk : ¬ k - 1 < d := by omega
        have hs : k - 1 + 1 = k := by omega
        simpa [erase, hk, hs] using h.1
      · intro i hi
        unfold erase
        apply h.2
        split <;> omega
    · simp [edgeRank, EdgeAt, he, hl, Edge]
      constructor
      · have hk : k < d := by omega
        simpa [erase, hk] using h.1
      · intro i hi
        unfold erase
        apply h.2
        split <;> omega

theorem right_split {a b : Config} {p : Int} {d e k : Nat}
    (ha : Increasing a) (h : Edge a b k) (hr : RightAt a p d) (hs : RightAt b p e)
    (hlt : d < e) : d = k ∧ e = k + 1 := by
  have hb := hs.2 d hlt
  by_cases hd : d = k
  · subst d
    have hke : k + 1 ≤ e := by omega
    by_cases hn : e = k+1
    · exact ⟨rfl,hn⟩
    · have h1 : k + 1 < e := by omega
      have h2 := hs.2 (k+1) h1
      have h3 := ha k (k+1) (by omega)
      have h4 := h.2 (k+1) (by omega)
      have h5 := hr.1
      omega
  · have hh := h.2 d hd
    have h1 := hr.1
    omega

theorem left_split {a b : Config} {p : Int} {d e k : Nat}
    (hb : Increasing b) (h : Edge a b k) (hr : LeftAt a p d) (hs : LeftAt b p e)
    (hlt : d < e) : e = k ∧ d + 1 = k := by
  have ha := hr.2 e hlt
  by_cases he : e = k
  · subst e
    by_cases hn : d+1 = k
    · exact ⟨rfl,hn⟩
    · have h1 : d < k - 1 := by omega
      have h2 : k - 1 < k := by omega
      have h3 := hr.2 (k-1) h1
      have h4 := hb (k-1) k h2
      have h5 := h.2 (k-1) (by omega)
      have h6 := hs.1
      omega
  · have hh := h.2 e he
    have h1 := hs.1
    omega

theorem right_edge {a b : Config} {p : Int} {d e k : Nat}
    (ha : Increasing a) (h : Edge a b k) (hr : RightAt a p d) (hs : RightAt b p e) :
    EdgeAt (erase a d) (erase b e) (edgeRank (some k) e) := by
  have hde := right_mono (edge_le h) hr hs
  by_cases he : d = e
  · subst e; exact erase_same_rank h
  · obtain ⟨hd,hk⟩ := right_split ha h hr hs (by omega)
    subst d; subst e
    have hn : ¬ k+1 < k := by omega
    simp [edgeRank, EdgeAt, Edge, hn]
    constructor
    · have h1 := ha k (k+1) (by omega)
      have h2 := h.1
      simpa [erase] using Int.lt_trans h2 h1
    · intro i hi
      by_cases hil : i < k
      · have hie : i < k + 1 := by omega
        simp [erase, hil, hie, h.2 i hi]
      · have hie : ¬ i < k + 1 := by omega
        have hh : i+1 ≠ k := by omega
        simp [erase, hil, hie, h.2 (i+1) hh]

theorem left_edge {a b : Config} {p : Int} {d e k : Nat}
    (hb : Increasing b) (h : Edge a b k) (hr : LeftAt a p d) (hs : LeftAt b p e) :
    EdgeAt (erase a d) (erase b e) (edgeRank (some k) d) := by
  have hde := left_mono (edge_le h) hr hs
  by_cases he : d = e
  · subst e; exact erase_same_rank h
  · obtain ⟨he,hk⟩ := left_split hb h hr hs (by omega)
    subst e; subst k
    simp [edgeRank, EdgeAt, Edge]
    constructor
    · have h1 := hb d (d+1) (by omega)
      have h2 := h.1
      simpa [erase] using Int.lt_trans h1 h2
    · intro i hi
      by_cases hil : i < d
      · have hie : i < d+1 := by omega
        have hh : i ≠ d+1 := by omega
        simp [erase, hil, hie, h.2 i hh]
      · have hie : ¬ i < d+1 := by omega
        have hh : i+1 ≠ d+1 := by omega
        simp [erase, hil, hie, h.2 (i+1) hh]

def Chain (a : Nat → Config) (h : Nat) (rk : Nat → Option Nat) : Prop :=
  (∀ i, i ≤ h → Increasing (a i)) ∧
  (∀ i, i < h → EdgeAt (a i) (a (i+1)) (rk i)) ∧
  (∀ i j k l, i < j → j < h → rk i = some k → rk j = some l → k < l)

theorem chain_adj_le {a : Nat → Config} {h : Nat} {rk : Nat → Option Nat}
    (hc : Chain a h rk) {i : Nat} (hi : i < h) : ∀ x, a (i+1) x ≤ a i x := by
  have he := hc.2.1 i hi
  cases hr : rk i with
  | none => simp [hr, EdgeAt] at he; rw [he]; intro x; exact Int.le_refl _
  | some k => simp [hr, EdgeAt] at he; exact edge_le he

theorem chain_mono {a : Nat → Config} {h : Nat} {rk : Nat → Option Nat}
    (hc : Chain a h rk) {i j : Nat} (hij : i ≤ j) (hj : j ≤ h) : ∀ x, a j x ≤ a i x := by
  intro x
  induction j with
  | zero =>
    have hi : i = 0 := by omega
    subst i
    exact Int.le_refl _
  | succ j ih =>
    by_cases he : i = j+1
    · subst i; exact Int.le_refl _
    · have h1 := ih (by omega) (by omega)
      have h2 := chain_adj_le hc (show j < h by omega) x
      exact Int.le_trans h2 h1

theorem rank_some {r : Option Nat} {d s : Nat} (hs : edgeRank r d = some s) :
    ∃ k, r = some k ∧ ((s + 1 = k ∧ d < k) ∨ (s = k ∧ k < d)) := by
  cases hr : r with
  | none => simp [hr, edgeRank] at hs
  | some k =>
    refine ⟨k, rfl, ?_⟩
    by_cases he : d = k
    · simp [hr, edgeRank, he] at hs
    · by_cases hl : d < k
      · simp [hr, edgeRank, he, hl] at hs
        left; omega
      · simp [hr, edgeRank, he, hl] at hs
        right; omega

theorem rank_strict {k l d e r s : Nat} (hkl : k < l) (hde : d ≤ e)
    (hr : (r+1=k ∧ d<k) ∨ (r=k ∧ k<d))
    (hs : (s+1=l ∧ e<l) ∨ (s=l ∧ l<e)) : r < s := by
  rcases hr with hr|hr <;> rcases hs with hs|hs <;> omega

theorem right_chain {a : Nat → Config} {h : Nat} {rk : Nat → Option Nat}
    (hc : Chain a h rk) (p : Int) (d : Nat → Nat)
    (hd : ∀ i, i ≤ h → RightAt (a i) p (d i)) :
    Chain (fun i => erase (a i) (d i)) h (fun i => edgeRank (rk i) (d (i+1))) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i hi; exact erase_increasing (hc.1 i hi) _
  · intro i hi
    have he := hc.2.1 i hi
    cases hr : rk i with
    | none =>
      simp [hr, EdgeAt] at he
      have hd' := hd (i+1) (by omega)
      rw [← he] at hd'
      have hde := right_unique (hd i (by omega)) hd'
      change EdgeAt (erase (a i) (d i)) (erase (a (i+1)) (d (i+1))) _
      simp only [hr, edgeRank, EdgeAt]
      rw [he, hde]
    | some k =>
      simp [hr, EdgeAt] at he
      simpa only [hr] using right_edge (hc.1 i (by omega)) he (hd i (by omega)) (hd (i+1) (by omega))
  · intro i j r s hij hj hr hs
    obtain ⟨k,hk,hkr⟩ := rank_some hr
    obtain ⟨l,hl,hls⟩ := rank_some hs
    apply rank_strict (hc.2.2 i j k l hij hj hk hl) _ hkr hls
    exact right_mono (chain_mono hc (show i+1 ≤ j+1 by omega) (by omega))
      (hd (i+1) (by omega)) (hd (j+1) (by omega))

theorem left_chain {a : Nat → Config} {h : Nat} {rk : Nat → Option Nat}
    (hc : Chain a h rk) (p : Int) (d : Nat → Nat)
    (hd : ∀ i, i ≤ h → LeftAt (a i) p (d i)) :
    Chain (fun i => erase (a i) (d i)) h (fun i => edgeRank (rk i) (d i)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i hi; exact erase_increasing (hc.1 i hi) _
  · intro i hi
    have he := hc.2.1 i hi
    cases hr : rk i with
    | none =>
      simp [hr, EdgeAt] at he
      have hd' := hd (i+1) (by omega)
      rw [← he] at hd'
      have hde := left_unique (hd i (by omega)) hd'
      change EdgeAt (erase (a i) (d i)) (erase (a (i+1)) (d (i+1))) _
      simp only [hr, edgeRank, EdgeAt]
      rw [he, hde]
    | some k =>
      simp [hr, EdgeAt] at he
      simpa only [hr] using left_edge (hc.1 (i+1) (by omega)) he (hd i (by omega)) (hd (i+1) (by omega))
  · intro i j r s hij hj hr hs
    obtain ⟨k,hk,hkr⟩ := rank_some hr
    obtain ⟨l,hl,hls⟩ := rank_some hs
    apply rank_strict (hc.2.2 i j k l hij hj hk hl) _ hkr hls
    exact left_mono (chain_mono hc (show i ≤ j by omega) (by omega))
      (hd i (by omega)) (hd j (by omega))

theorem stable_between {a : Nat → Config} {i j x : Nat} (hij : i ≤ j)
    (he : ∀ t, i ≤ t → t < j → a t x = a (t+1) x) : a i x = a j x := by
  induction j with
  | zero =>
    have hi : i = 0 := by omega
    subst i
    rfl
  | succ j ih =>
    by_cases hi : i = j+1
    · subst i; rfl
    · have h1 := ih (by omega) (fun t ht htj => he t ht (by omega))
      exact Eq.trans h1 (he j (by omega) (by omega))

theorem unchanged_coordinate {a : Nat → Config} {h : Nat} {rk : Nat → Option Nat}
    (hc : Chain a h rk) {i x : Nat} (hi : i < h) (hr : rk i ≠ some x) :
    a i x = a (i+1) x := by
  have he := hc.2.1 i hi
  cases hk : rk i with
  | none => simp [hk, EdgeAt] at he; rw [he]
  | some k =>
    simp [hk, EdgeAt] at he
    apply he.2
    intro hx; subst k; exact hr hk

theorem right_one_collapse {a : Nat → Config} {h : Nat} {rk : Nat → Option Nat}
    (hc : Chain a h rk) (p : Int) (d : Nat → Nat)
    (hd : ∀ i, i ≤ h → RightAt (a i) p (d i))
    {i j k l : Nat} (hij : i < j) (hj : j < h) (hk : rk i = some k) (hl : rk j = some l)
    (hki : d (i+1) = k) (hlj : d (j+1) = l) : False := by
  have hkl := hc.2.2 i j k l hij hj hk hl
  have hst : a (i+1) k = a (j+1) k := by
    apply stable_between (show i+1 ≤ j+1 by omega)
    intro t ht htj
    apply unchanged_coordinate hc (by omega)
    intro htk
    have hkk := hc.2.2 i t k k (by omega) (by omega) hk htk
    omega
  have h1 := (hd (i+1) (by omega)).1
  have h2 := (hd (j+1) (by omega)).2 k (by omega)
  rw [hki] at h1
  omega

theorem left_one_collapse {a : Nat → Config} {h : Nat} {rk : Nat → Option Nat}
    (hc : Chain a h rk) (p : Int) (d : Nat → Nat)
    (hd : ∀ i, i ≤ h → LeftAt (a i) p (d i))
    {i j k l : Nat} (hij : i < j) (hj : j < h) (hk : rk i = some k) (hl : rk j = some l)
    (hki : d i = k) (hlj : d j = l) : False := by
  have hkl := hc.2.2 i j k l hij hj hk hl
  have hst : a i l = a j l := by
    apply stable_between (show i ≤ j by omega)
    intro t ht htj
    apply unchanged_coordinate hc (by omega)
    intro htl
    have hll := hc.2.2 t j l l (by omega) (by omega) htl hl
    omega
  have h1 := (hd j (by omega)).1
  have h2 := (hd i (by omega)).2 l (by omega)
  rw [hlj] at h1
  omega

def Free (a : Config) (x : Int) : Prop := ∃ i : Nat, a i = x

theorem right_collapse_geometry {a b : Config} {k : Nat} {p : Int}
    (ha : Increasing a) (hb : Increasing b) (h : Edge a b k) (hr : RightAt b p k) :
    ¬ Free b (b k + 1) ∧ (p = b k ∨ (p < b k ∧ ¬ Free b (b k - 1))) := by
  constructor
  · intro ⟨i,hi⟩
    by_cases hil : i < k
    · have hh := hb i k hil; omega
    · by_cases he : i = k
      · subst i; omega
      · have hh := ha k i (by omega)
        have h1 := h.2 i he
        have h2 := h.1
        omega
  · by_cases he : p = b k
    · exact Or.inl he
    · have hl : p < b k := by have hh := hr.1; omega
      refine Or.inr ⟨hl, ?_⟩
      intro ⟨i,hi⟩
      by_cases hil : i < k
      · have hh := hr.2 i hil; omega
      · by_cases hie : i = k
        · subst i; omega
        · have hh := hb k i (by omega); omega

theorem left_collapse_geometry {a b : Config} {k : Nat} {p : Int}
    (ha : Increasing a) (hb : Increasing b) (h : Edge a b k) (hr : LeftAt a p k) :
    ¬ Free a (a k - 1) ∧ (p = a k ∨ (a k < p ∧ ¬ Free a (a k + 1))) := by
  constructor
  · intro ⟨i,hi⟩
    by_cases hil : k < i
    · have hh := ha k i hil; omega
    · by_cases he : i = k
      · subst i; omega
      · have hh := hb i k (by omega)
        have h1 := h.2 i he
        have h2 := h.1
        omega
  · by_cases he : p = a k
    · exact Or.inl he
    · have hl : a k < p := by have hh := hr.1; omega
      refine Or.inr ⟨hl, ?_⟩
      intro ⟨i,hi⟩
      by_cases hil : k < i
      · have hh := hr.2 i hil; omega
      · by_cases hie : i = k
        · subst i; omega
        · have hh := ha i k (by omega); omega

#print axioms right_edge
#print axioms left_edge
#print axioms right_chain
#print axioms left_chain
#print axioms right_one_collapse
#print axioms left_one_collapse
#print axioms right_collapse_geometry
#print axioms left_collapse_geometry

end ParkingChain100
