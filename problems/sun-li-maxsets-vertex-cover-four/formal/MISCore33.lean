import Std

set_option linter.unusedSimpArgs false

namespace MISCore33

abbrev BSet (n : Nat) := Fin n → Bool
abbrev Graph (n : Nat) := Fin n → Fin n → Bool

def union (s t : BSet n) : BSet n := fun i => s i || t i
def inter (s t : BSet n) : BSet n := fun i => s i && t i
def diff (s t : BSet n) : BSet n := fun i => s i && !t i
def cardOn {α : Type} (l : List α) (s : α → Bool) : Nat := (l.filter s).length
def card (s : BSet n) : Nat := cardOn (List.finRange n) s

def subset (s t : BSet n) : Prop := ∀ i, s i = true → t i = true

def independent (G : Graph n) (s : BSet n) : Prop :=
  ∀ i j, s i = true → s j = true → G i j = false

def cross (G : Graph n) (s t : BSet n) : Prop :=
  ∀ i j, s i = true → t j = true → G i j = false

def maxIndependent (G : Graph n) (r : Nat) (s : BSet n) : Prop :=
  independent G s ∧ card s = r ∧ ∀ t, independent G t → card t ≤ r

-- All finite-cardinality arguments use a finite list of positions.
theorem union_inter_cardOn {α : Type} (l : List α) (s t : α → Bool) :
    cardOn l (fun i => s i || t i) + cardOn l (fun i => s i && t i) =
      cardOn l s + cardOn l t := by
  induction l with
  | nil => simp [cardOn]
  | cons a l ih =>
    simp only [cardOn, List.filter_cons] at *
    cases hs : s a <;> cases ht : t a <;> simp [hs, ht] <;> omega

theorem union_inter_card (s t : BSet n) :
    card (union s t) + card (inter s t) = card s + card t :=
  union_inter_cardOn _ s t

theorem diff_inter_cardOn {α : Type} (l : List α) (s t : α → Bool) :
    cardOn l (fun i => s i && !t i) + cardOn l (fun i => s i && t i) = cardOn l s := by
  induction l with
  | nil => simp [cardOn]
  | cons a l ih =>
    simp only [cardOn, List.filter_cons] at *
    cases hs : s a <;> cases ht : t a <;> simp [hs, ht] <;> omega

theorem diff_inter_card (s t : BSet n) : card (diff s t) + card (inter s t) = card s :=
  diff_inter_cardOn _ s t

theorem disjoint_cardOn {α : Type} (l : List α) (s t : α → Bool)
    (h : ∀ i, ¬ (s i = true ∧ t i = true)) :
    cardOn l (fun i => s i || t i) = cardOn l s + cardOn l t := by
  induction l with
  | nil => simp [cardOn]
  | cons a l ih =>
    simp only [cardOn, List.filter_cons] at *
    cases hs : s a <;> cases ht : t a <;> simp [hs, ht] <;> try omega
    exact False.elim (h a ⟨hs, ht⟩)

theorem disjoint_card (s t : BSet n) (h : ∀ i, ¬ (s i = true ∧ t i = true)) :
    card (union s t) = card s + card t := disjoint_cardOn _ _ _ h

theorem card_monoOn {α : Type} (l : List α) (s t : α → Bool)
    (h : ∀ i, s i = true → t i = true) : cardOn l s ≤ cardOn l t := by
  induction l with
  | nil => simp [cardOn]
  | cons a l ih =>
    simp only [cardOn, List.filter_cons] at *
    cases hs : s a <;> cases ht : t a <;> simp [hs, ht] <;> try omega
    exact False.elim (by have q := h a hs; rw [ht] at q; contradiction)

theorem card_mono (s t : BSet n) (h : subset s t) : card s ≤ card t :=
  card_monoOn _ _ _ h

theorem independent_subset (G : Graph n) (s t : BSet n)
    (hs : subset s t) (ht : independent G t) : independent G s := by
  intro i j hi hj
  exact ht i j (hs i hi) (hs j hj)

theorem independent_union (G : Graph n) (s t : BSet n)
    (sym : ∀ i j, G i j = G j i) (hs : independent G s) (ht : independent G t)
    (hc : cross G s t) : independent G (union s t) := by
  intro i j hi hj
  simp [union] at hi hj
  rcases hi with hi | hi <;> rcases hj with hj | hj
  · exact hs i j hi hj
  · exact hc i j hi hj
  · rw [sym i j]; exact hc j i hj hi
  · exact ht i j hi hj

-- Hajnal's key step. Every vertex of the common intersection is
-- nonadjacent to every vertex in the accumulated union.
theorem hajnal_step (G : Graph n) (r : Nat) (I U S : BSet n)
    (sym : ∀ i j, G i j = G j i) (hI : independent G I)
    (hc : cross G I U) (hS : maxIndependent G r S)
    (hprev : 2*r ≤ card I + card U) :
    2*r ≤ card (inter I S) + card (union U S) := by
  have h1 : independent G (diff I S) :=
    independent_subset G _ I (by intro i hi; simp [diff] at hi; exact hi.1) hI
  have h2 : independent G (inter S U) :=
    independent_subset G _ S (by intro i hi; simp [inter] at hi; exact hi.1) hS.1
  have h3 : cross G (diff I S) (inter S U) := by
    intro i j hi hj
    simp [diff] at hi
    simp [inter] at hj
    exact hc i j hi.1 hj.2
  have hmax := hS.2.2 _ (independent_union G _ _ sym h1 h2 h3)
  have heq : card (union (diff I S) (inter S U)) =
      card (diff I S) + card (inter S U) := by
    apply disjoint_card
    intro i hi
    simp [diff, inter] at hi
    grind
  rw [heq] at hmax
  have hIeq := diff_inter_card I S
  have hUeq := union_inter_card U S
  have hcomm : inter S U = inter U S := by funext i; exact Bool.and_comm _ _
  rw [hcomm] at hmax
  have hr := hS.2.1
  omega

def unionFamily (s : BSet n) (ss : List (BSet n)) : BSet n :=
  ss.foldl union s

def interFamily (s : BSet n) (ss : List (BSet n)) : BSet n :=
  ss.foldl inter s

theorem cross_step (G : Graph n) (I U S : BSet n)
    (hc : cross G I U) (hS : independent G S) :
    cross G (inter I S) (union U S) := by
  intro i j hi hj
  simp [inter] at hi
  simp [union] at hj
  rcases hj with hj | hj
  · exact hc i j hi.1 hj
  · exact hS i j hi.2 hj

theorem hajnal_acc (G : Graph n) (r : Nat) (I U : BSet n)
    (ss : List (BSet n)) (sym : ∀ i j, G i j = G j i)
    (hI : independent G I) (hc : cross G I U)
    (hprev : 2*r ≤ card I + card U)
    (hs : ∀ S ∈ ss, maxIndependent G r S) :
    2*r ≤ card (interFamily I ss) + card (unionFamily U ss) := by
  induction ss generalizing I U with
  | nil => exact hprev
  | cons S ss ih =>
    have hS : maxIndependent G r S := hs S (by simp)
    simp only [interFamily, unionFamily, List.foldl_cons]
    apply ih (inter I S) (union U S)
    · exact independent_subset G _ I (by intro i hi; simp [inter] at hi; exact hi.1) hI
    · exact cross_step G I U S hc hS.1
    · exact hajnal_step G r I U S sym hI hc hS hprev
    · intro T hT; exact hs T (by simp [hT])

theorem hajnal (G : Graph n) (r : Nat) (S : BSet n) (ss : List (BSet n))
    (sym : ∀ i j, G i j = G j i) (hS : maxIndependent G r S)
    (hs : ∀ T ∈ ss, maxIndependent G r T) :
    2*r ≤ card (interFamily S ss) + card (unionFamily S ss) := by
  apply hajnal_acc G r S S ss sym hS.1 hS.1
  · have := hS.2.1; omega
  · exact hs

-- Arithmetic at the end of the canonical kernel decomposition.
-- n = always + optional + never; alpha = always + b;
-- optional = a+b and cover size = a+never.
theorem kernel_size (a b c : Nat) (haj : 2*(c+b) ≤ c+(c+a+b)) : b ≤ a := by omega

theorem kernel_at_most_twice_cover (a b m : Nat) (hb : b ≤ a) (ha : a ≤ m) :
    a+b ≤ 2*m := by omega

theorem extension_threshold (u h b c d : Nat) (hd : d ≤ c) :
    u+h+(c-d) < b+c ↔ u+h < b+d := by omega

end MISCore33

#print axioms MISCore33.union_inter_card
#print axioms MISCore33.diff_inter_card
#print axioms MISCore33.disjoint_card
#print axioms MISCore33.card_mono
#print axioms MISCore33.independent_union
#print axioms MISCore33.hajnal_step
#print axioms MISCore33.hajnal_acc
#print axioms MISCore33.hajnal
#print axioms MISCore33.kernel_size
#print axioms MISCore33.kernel_at_most_twice_cover
#print axioms MISCore33.extension_threshold
