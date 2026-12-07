import Std
set_option linter.unusedSectionVars false

namespace FlipThreshold18

-- All numbers are naturals. The abstract core has M active rows,
-- exterior m, h = alpha-r, q nonsingleton blocks, d peeled columns.
theorem core_budget (h m q d M : Nat)
    (hh : 1 ≤ h) (hb : m + q + h ≤ 13) (hd : M + d ≤ m) :
    (11 ≤ M → 3 + q + d ≤ h + 3) ∧
    (12 ≤ M → M = 12 ∧ m = 12 ∧ q = 0 ∧ d = 0 ∧ h = 1) := by
  omega

theorem union_shapes (a b L M : Nat)
    (hM : 11 ≤ M ∧ M ≤ 12) (hL : 8 ≤ L ∧ L + 3 ≤ M)
    (ha : a + 3 ≤ L) (hb : b + 4 ≤ L) (hab : L ≤ a + b) :
    (L = 8 ∧ ((a = 5 ∧ (b = 3 ∨ b = 4)) ∨ (a = 4 ∧ b = 4))) ∨
    (M = 12 ∧ L = 9 ∧
      ((a = 6 ∧ (b = 3 ∨ b = 4 ∨ b = 5)) ∨
       (a = 5 ∧ (b = 4 ∨ b = 5)) ∨ (a = 4 ∧ b = 5))) := by
  omega

-- Set notation is extensional even though finite sets are represented by
-- duplicate-free lists. No native reflection or external solver is used.
variable {α β : Type} [DecidableEq α]

def EqSet (a b : List α) : Prop := ∀ x, x ∈ a ↔ x ∈ b

def Subset (a b : List α) : Prop := ∀ x, x ∈ a → x ∈ b

theorem card_mono {a b : List α} (ha : a.Nodup) (hs : Subset a b) :
    a.length ≤ b.length := by
  exact List.Nodup.length_le_of_subset ha (fun _ hx => hs _ hx)

theorem three_in_two {a b c : α} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (s : List α) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) : 3 ≤ s.length := by
  have hn : [a,b,c].Nodup := by simp [hab,hac,hbc]
  have hs : Subset [a,b,c] s := by
    intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl <;> assumption
  exact card_mono hn hs

theorem four_in_three {a b c d : α}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (s : List α) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (hd : d ∈ s) :
    4 ≤ s.length := by
  have hn : [a,b,c,d].Nodup := by simp [hab,hac,had,hbc,hbd,hcd]
  have hs : Subset [a,b,c,d] s := by
    intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl <;> assumption
  exact card_mono hn hs

-- All row-incidences in each exact triple agree, and the triple is exactly
-- the common complement of a specified pair of columns. Overlap therefore
-- forces equality, not merely an overlapping equivalence class.
def Uniform (inc : α → β → Prop) (w : List α) : Prop :=
  ∀ x ∈ w, ∀ y ∈ w, ∀ z, inc x z ↔ inc y z

def ExactComplement (inc : α → β → Prop) (w : List α) (a b : β) : Prop :=
  ∀ x, x ∈ w ↔ ¬inc x a ∧ ¬inc x b

theorem exact_twins_equal_or_disjoint (inc : α → β → Prop) (w v : List α)
    (a b c d : β) (hw : Uniform inc w) (hv : Uniform inc v)
    (he : ExactComplement inc w a b) (hf : ExactComplement inc v c d) :
    EqSet w v ∨ ∀ x ∈ w, x ∉ v := by
  classical
  by_cases h : ∃ t, t ∈ w ∧ t ∈ v
  · obtain ⟨t, htw, htv⟩ := h
    left
    intro x
    constructor
    · intro hx
      have ht := (hf t).mp htv
      exact (hf x).mpr ⟨fun hxc => ht.1 ((hw x hx t htw c).mp hxc),
                         fun hxd => ht.2 ((hw x hx t htw d).mp hxd)⟩
    · intro hx
      have ht := (he t).mp htw
      exact (he x).mpr ⟨fun hxa => ht.1 ((hv x hx t htv a).mp hxa),
                         fun hxb => ht.2 ((hv x hx t htv b).mp hxb)⟩
  · right
    intro x hx hxv
    exact h ⟨x,hx,hxv⟩

-- Given two distinct columns of the form {x,u},{x,v}, both disjoint from
-- y, a column {y,z} missing x cannot have union at most 3 with both.
theorem two_triple_cross_obstruction (x y u v z : α)
    (hxy : x ≠ y) (hxu : x ≠ u) (hxv : x ≠ v)
    (hyu : y ≠ u) (hyv : y ≠ v) (huv : u ≠ v)
    (hyz : y ≠ z) (hxz : x ≠ z)
    (p q : List α) (hp : p.length ≤ 3) (hq : q.length ≤ 3)
    (hpx : x ∈ p) (hpy : y ∈ p) (hpu : u ∈ p) (hpz : z ∈ p)
    (hqx : x ∈ q) (hqy : y ∈ q) (hqv : v ∈ q) (hqz : z ∈ q) : False := by
  have huz : u = z := by
    by_cases hn : u = z
    · exact hn
    · have := four_in_three hxy hxu hxz hyu hyz hn p hpx hpy hpu hpz
      omega
  have hvz : v = z := by
    by_cases hn : v = z
    · exact hn
    · have := four_in_three hxy hxv hxz hyv hyz hn q hqx hqy hqv hqz
      omega
  exact huv (huz.trans hvz.symm)

-- The three twin classes leave only x,y,z. At most two distinct sets can
-- contain z, miss x, and lie in {y,z}.
theorem two_possible_extras (x y z : α) (a b c : List α)
    (ha : z ∈ a) (hb : z ∈ b) (hc : z ∈ c)
    (hax : x ∉ a) (hbx : x ∉ b) (hcx : x ∉ c)
    (has : Subset a [x,y,z]) (hbs : Subset b [x,y,z]) (hcs : Subset c [x,y,z]) :
    EqSet a b ∨ EqSet a c ∨ EqSet b c := by
  have aux : ∀ s : List α, z ∈ s → x ∉ s → Subset s [x,y,z] →
      EqSet s [z] ∨ EqSet s [y,z] := by
    intro s hz hx hs
    by_cases hy : y ∈ s
    · right
      intro w
      constructor
      · intro hw
        have := hs w hw
        simp only [List.mem_cons, List.not_mem_nil, or_false] at this ⊢
        rcases this with rfl | rfl | rfl
        · exact False.elim (hx hw)
        · exact Or.inl rfl
        · exact Or.inr rfl
      · intro hw
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl <;> assumption
    · left
      intro w
      constructor
      · intro hw
        have := hs w hw
        simp only [List.mem_cons, List.not_mem_nil, or_false] at this ⊢
        rcases this with rfl | rfl | rfl
        · exact False.elim (hx hw)
        · exact False.elim (hy hw)
        · rfl
      · intro hw
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        subst w
        exact hz
  have tr : ∀ s t u : List α, EqSet s u → EqSet t u → EqSet s t := by
    intro s t u hsu htu w
    exact (hsu w).trans (htu w).symm
  rcases aux a ha hax has with ha' | ha' <;>
    rcases aux b hb hbx hbs with hb' | hb' <;>
    rcases aux c hc hcx hcs with hc' | hc'
  all_goals first | exact Or.inl (tr a b _ ha' hb') |
    exact Or.inr (Or.inl (tr a c _ ha' hc')) |
    exact Or.inr (Or.inr (tr b c _ hb' hc'))

#print axioms core_budget
#print axioms union_shapes
#print axioms card_mono
#print axioms three_in_two
#print axioms four_in_three
#print axioms exact_twins_equal_or_disjoint
#print axioms two_triple_cross_obstruction
#print axioms two_possible_extras

end FlipThreshold18
