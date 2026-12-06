import Std

/-! Literal separated-position support for vincular occurrences. Positions are
zero-based; only the first D odd positions can be deleted. This file checks
actual adjacency-gap conditions, not just an assumed abstract cube bound. -/
namespace MahonianLiteral5

def opt (D i : Nat) : Prop := i % 2 = 1 ∧ i < 2*D
instance (D i : Nat) : Decidable (opt D i) := inferInstanceAs (Decidable (_ ∧ _))

def keep (D : Nat) (s : Nat → Bool) (i : Nat) : Bool :=
  if opt D i then s i else true

def gap (D : Nat) (s : Nat → Bool) (i j : Nat) : Prop :=
  ∀ p : Nat, i < p → p < j → keep D s p = false

/-- A required adjacency gap in the retained word has exactly two possible
viable forms in original coordinates. -/
theorem literal_gap (D : Nat) (s : Nat → Bool) (i j : Nat) (h : i < j) :
    gap D s i j ↔ j=i+1 ∨ (j=i+2 ∧ opt D (i+1) ∧ s (i+1)=false) := by
  constructor
  · intro hg
    by_cases h1 : j=i+1
    · exact Or.inl h1
    · have hmid := hg (i+1) (by omega) (by omega)
      have ho : opt D (i+1) := by
        by_cases hh : opt D (i+1)
        · exact hh
        · simp [keep, hh] at hmid
      have hs : s (i+1)=false := by simpa [keep,ho] using hmid
      have hj : j=i+2 := by
        by_cases hh : j=i+2
        · exact hh
        · have hmid2 := hg (i+2) (by omega) (by omega)
          have hno : ¬ opt D (i+2) := by
            unfold opt at ho ⊢
            omega
          simp [keep,hno] at hmid2
      exact Or.inr ⟨hj,ho,hs⟩
  · intro hg p hp hq
    rcases hg with h1 | ⟨h2,ho,hs⟩
    · omega
    · have hp' : p=i+1 := by omega
      subst p
      simp [keep,ho,hs]

def sel (D : Nat) (xs : List Nat) : List Nat := xs.filter (fun i => decide (opt D i))
def fixed (D : Nat) (xs : List Nat) : Nat := (xs.filter (fun i => decide (¬ opt D i))).length

def skipped (D : Nat) : List Nat → List Bool → List Nat
  | i::j::xs, r::rs =>
    (if r = true ∧ j=i+2 ∧ opt D (i+1) then [i+1] else []) ++ skipped D (j::xs) rs
  | _, _ => []

def viable (D : Nat) : List Nat → List Bool → Prop
  | i::j::xs, r::rs => (r=false ∨ j=i+1 ∨ (j=i+2 ∧ opt D (i+1))) ∧ viable D (j::xs) rs
  | _, _ => True

def gaps (D : Nat) (s : Nat → Bool) : List Nat → List Bool → Prop
  | i::j::xs, r::rs => (r=false ∨ gap D s i j) ∧ gaps D s (j::xs) rs
  | _, _ => True

theorem literal_gaps (D : Nat) (s : Nat → Bool) (xs : List Nat) (rs : List Bool)
    (h : xs.Pairwise (· < ·)) :
    gaps D s xs rs ↔ viable D xs rs ∧ ∀ x ∈ skipped D xs rs, s x = false := by
  induction xs generalizing rs with
  | nil => simp [gaps,viable,skipped]
  | cons i xs ih =>
    cases xs with
    | nil => simp [gaps,viable,skipped]
    | cons j xs =>
      cases rs with
      | nil => simp [gaps,viable,skipped]
      | cons r rs =>
        have hij : i < j := (List.pairwise_cons.mp h).1 j (by simp)
        have ht : (j::xs).Pairwise (· < ·) := (List.pairwise_cons.mp h).2
        simp only [gaps,viable,skipped,ih rs ht,literal_gap D s i j hij]
        cases r with
        | false => simp
        | true =>
          simp only [Bool.true_eq_false, false_or, true_and]
          by_cases h2 : j=i+2 ∧ opt D (i+1)
          · have hn : j ≠ i+1 := by omega
            simp [h2,hn, and_assoc, and_left_comm, and_comm]
          · by_cases h1 : j=i+1
            · simp [h2,h1]
            · have hh : ¬ (j=i+2 ∧ opt D (i+1) ∧ s (i+1)=false) := by
                intro ⟨a,b,_⟩; exact h2 ⟨a,b⟩
              simp [h1,h2,hh]

theorem sel_fixed (D : Nat) (xs : List Nat) : (sel D xs).length + fixed D xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    by_cases h : opt D i <;> simp [sel,fixed,h] at * <;> omega

/-- Both original neighbors of a deleted optional middle position are fixed. -/
theorem skipped_neighbors (D i j : Nat) (h : j=i+2 ∧ opt D (i+1)) : ¬ opt D i ∧ ¬ opt D j := by
  unfold opt at *
  omega

/-- Deleted optional positions are charged to edges of the fixed selected
subsequence, which has at most f-1 edges. This is proved on literal indices. -/
theorem fixed_cons (D i : Nat) (xs : List Nat) :
    fixed D (i::xs) = (if opt D i then 0 else 1) + fixed D xs := by
  by_cases h : opt D i <;> simp [fixed,h,Nat.add_comm]

theorem base_bound (n : Nat) : (if n=0 then 0 else 1) ≤ n := by
  split <;> omega

theorem skipped_bound (D : Nat) (xs : List Nat) (rs : List Bool) :
    (skipped D xs rs).length + (if fixed D xs=0 then 0 else 1) ≤ fixed D xs := by
  induction xs generalizing rs with
  | nil => simp [skipped,fixed]
  | cons i xs ih =>
    cases xs with
    | nil => simpa [skipped] using base_bound (fixed D [i])
    | cons j xs =>
      cases rs with
      | nil => simpa [skipped] using base_bound (fixed D (i::j::xs))
      | cons r rs =>
        have ht := ih rs
        simp only [skipped]
        by_cases h : r=true ∧ j=i+2 ∧ opt D (i+1)
        · rw [if_pos h]
          have hf := skipped_neighbors D i j h.2
          have hj : fixed D (j::xs) > 0 := by
            rw [fixed_cons,if_neg hf.2]; omega
          have hi : fixed D (i::j::xs)=1+fixed D (j::xs) := by rw [fixed_cons,if_neg hf.1]
          rw [hi]
          have hn : fixed D (j::xs) ≠ 0 := by omega
          have hn' : 1+fixed D (j::xs) ≠ 0 := by omega
          rw [if_neg hn] at ht
          rw [if_neg hn']
          simp only [List.length_append,List.length_cons,List.length_nil]
          omega
        · rw [if_neg h]
          simp only [List.nil_append]
          by_cases hi : opt D i
          · have he : fixed D (i::j::xs)=fixed D (j::xs) := by rw [fixed_cons,if_pos hi]; omega
            rw [he]; exact ht
          · have he : fixed D (i::j::xs)=1+fixed D (j::xs) := by rw [fixed_cons,if_neg hi]
            rw [he]
            have hn : 1+fixed D (j::xs) ≠ 0 := by omega
            rw [if_neg hn]
            split at ht <;> omega

def support (D : Nat) (xs : List Nat) (rs : List Bool) : List Nat := sel D xs ++ skipped D xs rs

theorem support_bound (D : Nat) (xs : List Nat) (rs : List Bool) (h : xs.length ≤ D) :
    (support D xs rs).length < D ∨
    (xs.length=D ∧ fixed D xs=0 ∧ skipped D xs rs=[]) := by
  have h1 := sel_fixed D xs
  have h2 := skipped_bound D xs rs
  simp only [support,List.length_append]
  by_cases hf : fixed D xs=0
  · rw [if_pos hf] at h2
    by_cases hk : xs.length = D
    · right; exact ⟨hk,hf,List.length_eq_zero_iff.mp (by omega)⟩
    · left; omega
  · rw [if_neg hf] at h2
    left; omega

def retained (D : Nat) (s : Nat → Bool) (xs : List Nat) : Prop := ∀ i ∈ xs, keep D s i = true

theorem retained_iff (D : Nat) (s : Nat → Bool) (xs : List Nat) :
    retained D s xs ↔ ∀ i ∈ sel D xs, s i=true := by
  constructor
  · intro h i hi
    have hh := List.mem_filter.mp hi
    have ho : opt D i := by simpa using hh.2
    simpa [keep,ho] using h i hh.1
  · intro h i hi
    by_cases ho : opt D i
    · have hm : i ∈ sel D xs := List.mem_filter.mpr ⟨hi,by simp [ho]⟩
      simpa [keep,ho] using h i hm
    · simp [keep,ho]

/-- A literal occurrence's order/endpoint condition is a constant under
separated deletions because the selected values and the word endpoints do not
change. `c` records this constant condition. Required adjacency is `gaps`. -/
def occurrence (D : Nat) (s : Nat → Bool) (xs : List Nat) (rs : List Bool) (c : Prop) : Prop :=
    c ∧ retained D s xs ∧ gaps D s xs rs

theorem literal_occurrence (D : Nat) (s : Nat → Bool) (xs : List Nat) (rs : List Bool) (c : Prop)
    (h : xs.Pairwise (· < ·)) : occurrence D s xs rs c ↔
    c ∧ viable D xs rs ∧ (∀ i ∈ sel D xs, s i=true) ∧ (∀ i ∈ skipped D xs rs, s i=false) := by
  rw [occurrence,retained_iff,literal_gaps D s xs rs h]
  constructor
  · intro ⟨hc,hs,hv,hd⟩; exact ⟨hc,hv,hs,hd⟩
  · intro ⟨hc,hv,hs,hd⟩; exact ⟨hc,hs,hv,hd⟩

theorem occurrence_depends (D : Nat) (s t : Nat → Bool) (xs : List Nat) (rs : List Bool) (c : Prop)
    (h : xs.Pairwise (· < ·)) (he : ∀ i ∈ support D xs rs, s i=t i) :
    occurrence D s xs rs c ↔ occurrence D t xs rs c := by
  rw [literal_occurrence D s xs rs c h,literal_occurrence D t xs rs c h]
  have hs : (∀ i ∈ sel D xs, s i=true) ↔ (∀ i ∈ sel D xs, t i=true) := by
    constructor <;> intro H i hi
    · rw [← he i (List.mem_append.mpr (Or.inl hi))]; exact H i hi
    · rw [he i (List.mem_append.mpr (Or.inl hi))]; exact H i hi
  have ht : (∀ i ∈ skipped D xs rs, s i=false) ↔ (∀ i ∈ skipped D xs rs, t i=false) := by
    constructor <;> intro H i hi
    · rw [← he i (List.mem_append.mpr (Or.inr hi))]; exact H i hi
    · rw [he i (List.mem_append.mpr (Or.inr hi))]; exact H i hi
  rw [hs,ht]

def bits (D : Nat) : List Nat := (List.range D).map (fun i => 2*i+1)

theorem bits_nodup (D : Nat) : (bits D).Nodup := by
  rw [bits,List.nodup_iff_pairwise_ne,List.pairwise_map]
  apply List.pairwise_lt_range.imp
  intro a b h; omega

theorem missing_optional (D : Nat) (xs : List Nat) (h : xs.length < D) : ∃ i ∈ bits D, i ∉ xs := by
  classical
  by_cases he : ∃ i ∈ bits D, i ∉ xs
  · exact he
  · have hs : bits D ⊆ xs := by
      intro i hi
      by_cases hm : i ∈ xs
      · exact hm
      · exact False.elim (he ⟨i,hi,hm⟩)
    have hh := (bits_nodup D).length_le_of_subset hs
    simp [bits] at hh
    omega

/-- Mixed deletion on an explicit list of original optional coordinates. -/
def assign (s : Nat → Bool) (i : Nat) (b : Bool) : Nat → Bool :=
  fun j => if j=i then b else s j

def delta : List Nat → ((Nat → Bool) → Int) → (Nat → Bool) → Int
  | [], f, s => f s
  | i::is, f, s => delta is f (assign s i true) - delta is f (assign s i false)

def ignores (f : (Nat → Bool) → Int) (i : Nat) : Prop :=
    ∀ s t, (∀ j, j ≠ i → s j = t j) → f s = f t

theorem delta_ignore (is : List Nat) (f : (Nat → Bool) → Int) (i : Nat)
    (hf : ignores f i) (s t : Nat → Bool) (h : ∀ j, j ≠ i → s j=t j) :
    delta is f s = delta is f t := by
  induction is generalizing s t with
  | nil => exact hf s t h
  | cons j js ih =>
    have he (b : Bool) : ∀ k, k ≠ i → assign s j b k = assign t j b k := by
      intro k hk
      by_cases hj : k=j
      · simp [assign,hj]
      · simpa [assign,hj] using h k hk
    simp only [delta]
    rw [ih _ _ (he true), ih _ _ (he false)]

theorem delta_cancel (is : List Nat) (f : (Nat → Bool) → Int) (i : Nat)
    (hf : ignores f i) (hi : i ∈ is) (s : Nat → Bool) : delta is f s = 0 := by
  induction is generalizing s with
  | nil => simp at hi
  | cons j js ih =>
    simp only [delta]
    rcases List.mem_cons.mp hi with h | h
    · subst j
      have he : ∀ k, k ≠ i → assign s i true k = assign s i false k := by
        intro k hk; simp [assign,hk]
      rw [delta_ignore js f i hf _ _ he]
      omega
    · rw [ih h,ih h]; omega

noncomputable def indicator (p : Prop) : Int := by
  classical
  exact if p then 1 else 0

theorem indicator_congr (p q : Prop) (h : p ↔ q) : indicator p = indicator q := by
  rw [propext h]

theorem occurrence_delta_small (D : Nat) (xs : List Nat) (rs : List Bool) (c : Prop)
    (h : xs.Pairwise (· < ·)) (hs : (support D xs rs).length < D) (s : Nat → Bool) :
    delta (bits D) (fun t => indicator (occurrence D t xs rs c)) s = 0 := by
  obtain ⟨i,hi,hn⟩ := missing_optional D (support D xs rs) hs
  apply delta_cancel (bits D) _ i _ hi
  intro a b hab
  apply indicator_congr
  apply occurrence_depends D a b xs rs c h
  intro j hj
  apply hab
  intro he
  subst j
  exact hn hj

theorem fixed_zero_opt (D : Nat) (xs : List Nat) (hf : fixed D xs = 0) :
    ∀ i ∈ xs, opt D i := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [fixed_cons] at hf
    by_cases h : opt D a
    · simp [h] at hf
      intro i hi
      rcases List.mem_cons.mp hi with e | e
      · simpa [e] using h
      · exact ih hf i e
    · simp [h] at hf

theorem gap_optional_impossible (D : Nat) (s : Nat → Bool) (i j : Nat)
    (hi : opt D i) (hj : opt D j) (hlt : i < j) : ¬ gap D s i j := by
  intro hg
  rcases (literal_gap D s i j hlt).mp hg with h | ⟨h,ho,_⟩
  · unfold opt at hi hj; omega
  · exact (skipped_neighbors D i j ⟨h,ho⟩).1 hi

theorem required_gap_impossible (D : Nat) (s : Nat → Bool) (xs : List Nat) (rs : List Bool)
    (h : xs.Pairwise (· < ·)) (ho : ∀ i ∈ xs, opt D i)
    (hlen : rs.length + 1 = xs.length) (hr : true ∈ rs) : ¬ gaps D s xs rs := by
  induction xs generalizing rs with
  | nil => simp at hlen
  | cons i xs ih =>
    cases xs with
    | nil =>
      have he : rs=[] := by simpa using hlen
      simp [he] at hr
    | cons j xs =>
      cases rs with
      | nil => simp at hr
      | cons r rs =>
        intro hg
        have hg' : (r=false ∨ gap D s i j) ∧ gaps D s (j::xs) rs := hg
        rcases List.mem_cons.mp hr with hr' | hr'
        · subst r
          have hj : i<j := (List.pairwise_cons.mp h).1 j (by simp)
          have hgi : gap D s i j := by simpa using hg'.1
          exact gap_optional_impossible D s i j (ho i (by simp)) (ho j (by simp)) hj hgi
        · apply ih rs (List.pairwise_cons.mp h).2 (fun p hp => ho p (by simp [hp])) _ hr' hg'.2
          simp at hlen ⊢; omega

theorem delta_zero (is : List Nat) (f : (Nat → Bool) → Int) (h : ∀ s, f s=0) (s : Nat → Bool) :
    delta is f s=0 := by
  induction is generalizing s with
  | nil => exact h s
  | cons i is ih => simp [delta,ih]

def endpointOK (n : Nat) (xs : List Nat) (l r : Bool) : Prop :=
    (l=false ∨ xs.head?=some 0) ∧ (r=false ∨ xs.getLast?=some (n-1))

theorem endpoint_optional_impossible (D n : Nat) (xs : List Nat) (l r : Bool)
    (hn : 2*D+1 ≤ n) (ho : ∀ i ∈ xs, opt D i) (hr : l=true ∨ r=true) :
    ¬ endpointOK n xs l r := by
  intro he
  rcases hr with hl | hr
  · have hh : xs.head?=some 0 := by simpa [hl] using he.1
    have hm : 0 ∈ xs := List.mem_of_head? hh
    have hh' := ho 0 hm
    simp [opt] at hh'
  · have hh : xs.getLast?=some (n-1) := by simpa [hr] using he.2
    have hm : n-1 ∈ xs := List.mem_of_getLast? hh
    have hh' := ho (n-1) hm
    unfold opt at hh'
    omega

/-- The actual literal per-tuple cancellation for the restricted vocabulary:
if k<D, or k=D and a required adjacency/anchor is present, its D-fold
separated deletion vanishes. No coefficient or histogram assumption. -/
theorem anchored_tuple_delta_zero (D n : Nat) (xs : List Nat) (rs : List Bool)
    (l r : Bool) (orderMatch : Prop) (h : xs.Pairwise (· < ·))
    (hlen : rs.length+1=xs.length) (hk : xs.length ≤ D) (hn : 2*D+1 ≤ n)
    (hproper : xs.length<D ∨ true ∈ rs ∨ l=true ∨ r=true) (s : Nat → Bool) :
    delta (bits D) (fun t => indicator (occurrence D t xs rs (orderMatch ∧ endpointOK n xs l r))) s = 0 := by
  rcases support_bound D xs rs hk with hs | ⟨he,hf,_⟩
  · exact occurrence_delta_small D xs rs _ h hs s
  · have ho := fixed_zero_opt D xs hf
    apply delta_zero
    intro t
    have hn' : ¬ occurrence D t xs rs (orderMatch ∧ endpointOK n xs l r) := by
      intro H
      rcases hproper with hsmall | hadj | hanchor
      · omega
      · exact required_gap_impossible D t xs rs h ho hlen hadj H.2.2
      · exact endpoint_optional_impossible D n xs l r hn ho hanchor H.1.2
    classical
    simp [indicator,hn']

#print axioms literal_gap
#print axioms literal_gaps
#print axioms skipped_bound
#print axioms support_bound
#print axioms literal_occurrence
#print axioms occurrence_depends
#print axioms missing_optional
#print axioms occurrence_delta_small
#print axioms anchored_tuple_delta_zero
end MahonianLiteral5
