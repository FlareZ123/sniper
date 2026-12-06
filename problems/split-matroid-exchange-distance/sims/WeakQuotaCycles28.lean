import Std

/-! Literal finite-row model and arithmetic for the weak-quota cycle proof.
Rows are distinct actual labels, not copies. The graph extraction and recursive
path construction are proved in the accompanying manuscript. -/
namespace WeakQuotaCycles28

abbrev Colour := Nat → Nat
abbrev Quota := Nat → Nat
abbrev Row := List Nat

def count (C : Colour) (B : Row) (c : Nat) : Nat := B.countP (fun a => C a == c)
def ind (C : Colour) (a c : Nat) : Nat := if C a = c then 1 else 0

def feasible (r : Nat) (U : Quota) (C : Colour) (B : Row) : Prop :=
  B.Nodup ∧ B.length = r ∧ ∀ c, count C B c ≤ U c

def replace (B : Row) (a b : Nat) : Row := b :: B.erase a

@[simp] theorem count_cons (C : Colour) (B : Row) (a c : Nat) :
    count C (a::B) c = count C B c + ind C a c := by
  simp [count, ind, List.countP_cons]

/-- Erasing a present actual label removes precisely its colour indicator. -/
theorem erase_count (C : Colour) (B : Row) (a c : Nat) (ha : a ∈ B) :
    count C (B.erase a) c + ind C a c = count C B c := by
  induction B with
  | nil => simp at ha
  | cons x xs ih =>
    by_cases h : x = a
    · subst x
      simp
    · have htail : a ∈ xs := by simpa [Ne.symm h] using ha
      rw [List.erase_cons_tail (by simpa using h)]
      simp only [count_cons]
      have hi := ih htail
      omega

theorem replace_count (C : Colour) (B : Row) (a b c : Nat) (ha : a ∈ B) :
    count C (replace B a b) c + ind C a c = count C B c + ind C b c := by
  have h := erase_count C B a c ha
  simp only [replace, count_cons]
  omega

/-- Presence and absence guarantee a literal replacement is still a set
of the same cardinality. -/
theorem replace_shape (B : Row) (a b : Nat) (hB : B.Nodup)
    (ha : a ∈ B) (hb : b ∉ B) :
    (replace B a b).Nodup ∧ (replace B a b).length = B.length := by
  have hb' : b ∉ B.erase a := fun h => hb ((hB.mem_erase_iff.mp h).2)
  constructor
  · exact List.nodup_cons.mpr ⟨hb', hB.erase a⟩
  · simp [replace, List.length_erase_of_mem ha]
    have hp : 0 < B.length := List.length_pos_of_mem ha
    omega

/-- Exact quota feasibility for an actual, exclusive-label replacement.
Only the incoming colour can become overfull. No claim is made for
replacing an already present label. -/
theorem replace_feasible_iff (r : Nat) (U : Quota) (C : Colour) (B : Row)
    (a b : Nat) (hB : feasible r U C B) (ha : a ∈ B) (hb : b ∉ B) :
    feasible r U C (replace B a b) ↔
      count C B (C b) < U (C b) ∨ C a = C b := by
  obtain ⟨hn,hl,hq⟩ := hB
  obtain ⟨hn',hl'⟩ := replace_shape B a b hn ha hb
  constructor
  · intro h
    by_cases he : C a = C b
    · exact Or.inr he
    · left
      have hc := replace_count C B a b (C b) ha
      have hh := h.2.2 (C b)
      simp [ind,he] at hc
      omega
  · intro h
    refine ⟨hn',hl'.trans hl,?_⟩
    intro c
    have hc := replace_count C B a b c ha
    have hq' := hq c
    by_cases hcB : C b = c
    · subst c
      rcases h with h | h
      · unfold ind at hc
        split at hc <;> simp_all <;> omega
      · simp [ind,h] at hc
        omega
    · simp [ind,hcB] at hc
      omega

/-- Literal symmetric exchanges of two actual distinct rows. -/
def swapLegal (r : Nat) (U : Quota) (C : Colour) (A B : Row) (a b : Nat) : Prop :=
  a ∈ A ∧ a ∉ B ∧ b ∈ B ∧ b ∉ A ∧
  feasible r U C (replace A a b) ∧ feasible r U C (replace B b a)

theorem swap_iff (r : Nat) (U : Quota) (C : Colour) (A B : Row) (a b : Nat)
    (hA : feasible r U C A) (hB : feasible r U C B)
    (haA : a ∈ A) (haB : a ∉ B) (hbB : b ∈ B) (hbA : b ∉ A) :
    swapLegal r U C A B a b ↔
    (count C A (C b) < U (C b) ∨ C a = C b) ∧
    (count C B (C a) < U (C a) ∨ C b = C a) := by
  simp [swapLegal, haA, haB, hbB, hbA,
    replace_feasible_iff r U C A a b hA haA hbA,
    replace_feasible_iff r U C B b a hB hbB haB]

/-- A same-colour replacement does not change ANY colour count. -/
theorem same_colour (C : Colour) (B : Row) (a b : Nat) (ha : a ∈ B)
    (h : C a = C b) : ∀ c, count C (replace B a b) c = count C B c := by
  intro c
  have hc := replace_count C B a b c ha
  simp [ind,h] at hc
  omega

/-- Both indicated same-colour replacements can be performed at a row in
sequence; exclusivity is checked on actual lists. -/
theorem double_same_colour (r : Nat) (U : Quota) (C : Colour) (B : Row)
    (a b x y : Nat) (hB : feasible r U C B)
    (ha : a ∈ B) (hb : b ∈ B) (hx : x ∉ B) (hy : y ∉ B)
    (hab : a ≠ b) (hxy : x ≠ y) (hax : C a = C x) (hby : C b = C y) :
    feasible r U C (replace B a x) ∧
    feasible r U C (replace B b y) ∧
    feasible r U C (replace (replace B a x) b y) := by
  have h1 := (replace_feasible_iff r U C B a x hB ha hx).2 (Or.inr hax)
  have h2 := (replace_feasible_iff r U C B b y hB hb hy).2 (Or.inr hby)
  have hb' : b ∈ replace B a x := by
    simp only [replace,List.mem_cons]
    exact Or.inr ((hB.1.mem_erase_iff).2 ⟨hab.symm,hb⟩)
  have hy' : y ∉ replace B a x := by
    simp only [replace,List.mem_cons,not_or]
    exact ⟨hxy.symm,fun h => hy ((hB.1.mem_erase_iff).1 h).2⟩
  exact ⟨h1,h2,(replace_feasible_iff r U C (replace B a x) b y h1 hb' hy').2 (Or.inr hby)⟩

/-- Distinct colours occupy disjoint parts of the literal row. -/
theorem two_counts (C : Colour) (B : Row) (c d : Nat) (hcd : c ≠ d) :
    count C B c + count C B d ≤ B.length := by
  induction B with
  | nil => simp [count]
  | cons a xs ih =>
    simp only [count_cons,List.length_cons]
    by_cases hc : C a = c
    · simp [ind,hc,hcd]; omega
    · by_cases hd : C a = d
      · simp [ind,hd,Ne.symm hcd]; omega
      · simp [ind,hc,hd]; omega

theorem three_counts (C : Colour) (B : Row) (c d e : Nat)
    (hcd : c ≠ d) (hce : c ≠ e) (hde : d ≠ e) :
    count C B c + count C B d + count C B e ≤ B.length := by
  induction B with
  | nil => simp [count]
  | cons a xs ih =>
    simp only [count_cons,List.length_cons]
    by_cases hc : C a = c
    · simp [ind,hc,hcd,hce]; omega
    · by_cases hd : C a = d
      · simp [ind,hd,Ne.symm hcd,hde]; omega
      · by_cases he : C a = e
        · simp [ind,he,Ne.symm hce,Ne.symm hde]; omega
        · simp [ind,hc,hd,he]; omega

def weak (r : Nat) (U : Quota) : Prop :=
  (∀ c, 1 ≤ U c) ∧ ∀ c d, c ≠ d → r ≤ U c + U d

def tight (U : Quota) (C : Colour) (B : Row) (c : Nat) : Prop := count C B c = U c

/-- A double-tight row uses exactly its two tight colour quotas. -/
theorem two_tight (r : Nat) (U : Quota) (C : Colour) (B : Row)
    (hB : B.length = r) (hw : weak r U) (c d : Nat) (hcd : c ≠ d)
    (hc : tight U C B c) (hd : tight U C B d) :
    U c + U d = r ∧ ∀ e, e ≠ c → e ≠ d → count C B e = 0 := by
  have h2 := two_counts C B c d hcd
  have hw2 := hw.2 c d hcd
  unfold tight at hc hd
  constructor
  · omega
  · intro e hec hed
    have h3 := three_counts C B c d e hcd hec.symm hed.symm
    omega

theorem no_three_tight (r : Nat) (U : Quota) (C : Colour) (B : Row)
    (hB : B.length = r) (hw : weak r U) (c d e : Nat)
    (hcd : c ≠ d) (hce : c ≠ e) (hde : d ≠ e)
    (hc : tight U C B c) (hd : tight U C B d) (he : tight U C B e) : False := by
  have hz := (two_tight r U C B hB hw c d hcd hc hd).2 e hce.symm hde.symm
  have hp := hw.1 e
  unfold tight at he
  omega

/-- Replacing a tight colour by a third colour leaves the third colour
strictly slack in rank at least three. -/
theorem third_cap (r u v w : Nat) (hr : 3 ≤ r) (huv : u+v=r)
    (huw : r ≤ u+w) (hvw : r ≤ v+w) : 2 ≤ w := by omega

/-- A crossed-pair obstruction forces two distinct tight colours and both
original transitions preserve their respective colours. -/
def permits (T : Nat → Prop) (a b : Nat) : Prop := T b → a = b

theorem cross_bad (T : Nat → Prop) (a b x y : Nat)
    (hax : permits T a x) (hby : permits T b y)
    (hay : ¬ permits T a y) (hbx : ¬ permits T b x) :
    a=x ∧ b=y ∧ a≠b ∧ T a ∧ T b := by
  classical
  have hx : T x := by
    apply Classical.byContradiction
    intro hn
    exact hbx (fun h => False.elim (hn h))
  have hy : T y := by
    apply Classical.byContradiction
    intro hn
    exact hay (fun h => False.elim (hn h))
  have h1 := hax hx
  have h2 := hby hy
  have hne : a ≠ b := by
    intro h
    apply hay
    intro _
    exact h.trans h2
  exact ⟨h1,h2,hne,h1.symm ▸ hx,h2.symm ▸ hy⟩

/-- Local recursive cost for finishing a tail in t cheap swaps and the
remaining cycle in floor(3h/2) swaps. -/
theorem tail_cost (h t : Nat) : t + 3*h/2 ≤ 3*(h+t)/2 := by omega

theorem weak_cycle_count (d l q m : Nat) (hd : d ≤ 2*q-m) (hm : l ≤ m) (hmq : m ≤ q) :
    (d+l+1)/2 ≤ q := by omega

#print axioms replace_feasible_iff
#print axioms swap_iff
#print axioms same_colour
#print axioms double_same_colour
#print axioms two_tight
#print axioms no_three_tight
#print axioms third_cap
#print axioms cross_bad
#print axioms tail_cost
#print axioms weak_cycle_count
end WeakQuotaCycles28
