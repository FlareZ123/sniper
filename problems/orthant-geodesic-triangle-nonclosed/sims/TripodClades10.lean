import Std

namespace TripodClades10

-- Clades as predicates on leaf labels. The actual ambient finite set is
-- {1,...,2*d+1}; the predicates below already enforce the lower bound.
def Sub (A B : Nat → Prop) : Prop := ∀ x, A x → B x
def Disj (A B : Nat → Prop) : Prop := ∀ x, A x → ¬ B x
def Compatible (A B : Nat → Prop) : Prop := Sub A B ∨ Sub B A ∨ Disj A B

def C (i : Nat) (k : Fin 3) (x : Nat) : Prop :=
  if k.val = 0 then (1 ≤ x ∧ x ≤ 2*i+1) ∨ x = 2*i+2
  else if k.val = 1 then (1 ≤ x ∧ x ≤ 2*i+1) ∨ x = 2*i+3
  else x = 2*i+2 ∨ x = 2*i+3

theorem bound (i : Nat) (k : Fin 3) (x : Nat) (hx : C i k x) :
    1 ≤ x ∧ x ≤ 2*i+3 := by
  unfold C at hx
  split at hx
  · rcases hx with hx | hx <;> omega
  · split at hx <;> rcases hx with hx | hx <;> omega

theorem cross_layer (i j : Nat) (h : i < j) (k l : Fin 3) :
    Compatible (C i k) (C j l) := by
  have hl : l.val < 3 := l.isLt
  by_cases h0 : l.val = 0
  · left
    intro x hx
    have hb := bound i k x hx
    simp [C,h0]
    omega
  · by_cases h1 : l.val = 1
    · left
      intro x hx
      have hb := bound i k x hx
      simp [C,h0,h1]
      omega
    · right; right
      intro x hx
      have hb := bound i k x hx
      simp [C,h0,h1]
      omega

theorem incompatible_witness {A B : Nat → Prop} (x y z : Nat)
    (hx : A x ∧ B x) (hy : A y ∧ ¬ B y) (hz : B z ∧ ¬ A z) :
    ¬ Compatible A B := by
  intro h
  rcases h with h | h | h
  · exact hy.2 (h y hy.1)
  · exact hz.2 (h z hz.1)
  · exact h x hx.1 hx.2

theorem within_layer (i : Nat) (k l : Fin 3) (h : k ≠ l) :
    ¬ Compatible (C i k) (C i l) := by
  have hk : k.val < 3 := k.isLt
  have hl : l.val < 3 := l.isLt
  have hne : k.val ≠ l.val := by
    intro he
    exact h (Fin.ext he)
  have kc : k.val = 0 ∨ k.val = 1 ∨ k.val = 2 := by omega
  have lc : l.val = 0 ∨ l.val = 1 ∨ l.val = 2 := by omega
  rcases kc with hk0 | hk1 | hk2 <;> rcases lc with hl0 | hl1 | hl2
  · omega
  · apply incompatible_witness 1 (2*i+2) (2*i+3) <;> simp [C,hk0,hl1] <;> omega
  · apply incompatible_witness (2*i+2) 1 (2*i+3) <;> simp [C,hk0,hl2] <;> omega
  · apply incompatible_witness 1 (2*i+3) (2*i+2) <;> simp [C,hk1,hl0] <;> omega
  · omega
  · apply incompatible_witness (2*i+3) 1 (2*i+2) <;> simp [C,hk1,hl2] <;> omega
  · apply incompatible_witness (2*i+2) (2*i+3) 1 <;> simp [C,hk2,hl0] <;> omega
  · apply incompatible_witness (2*i+3) (2*i+2) 1 <;> simp [C,hk2,hl1] <;> omega
  · omega

theorem compatible_symm {A B : Nat → Prop} (h : Compatible A B) : Compatible B A := by
  rcases h with h | h | h
  · exact Or.inr (Or.inl h)
  · exact Or.inl h
  · right; right
    intro x hx hy
    exact h x hy hx

theorem exact_compatibility (i j : Nat) (k l : Fin 3) :
    Compatible (C i k) (C j l) ↔ i ≠ j ∨ k = l := by
  constructor
  · intro h
    by_cases hij : i = j
    · subst j
      right
      by_cases hkl : k = l
      · exact hkl
      · exact False.elim (within_layer i k l hkl h)
    · exact Or.inl hij
  · intro h
    rcases h with hij | hkl
    · have hlt : i < j ∨ j < i := by omega
      rcases hlt with ht | ht
      · exact cross_layer i j ht k l
      · exact compatible_symm (cross_layer j i ht l k)
    · subst l
      by_cases hij : i = j
      · subst j
        exact Or.inl (fun _ hx => hx)
      · have hlt : i < j ∨ j < i := by omega
        rcases hlt with ht | ht
        · exact cross_layer i j ht k k
        · exact compatible_symm (cross_layer j i ht k k)

-- All clades are proper and nontrivial in the ambient set of 2*d+1 leaves.
theorem proper_clade (d i : Nat) (hi : i < d) (k : Fin 3) :
    (∀ x, C i k x → 1 ≤ x ∧ x ≤ 2*d+1) ∧
    (∃ x y, x ≠ y ∧ C i k x ∧ C i k y) ∧
    (∃ x, 1 ≤ x ∧ x ≤ 2*d+1 ∧ ¬ C i k x) := by
  constructor
  · intro x hx
    have hb := bound i k x hx
    omega
  have hk : k.val < 3 := k.isLt
  have hc : k.val = 0 ∨ k.val = 1 ∨ k.val = 2 := by omega
  rcases hc with h0 | h1 | h2
  · constructor
    · exact ⟨1,2*i+2,by omega,by simp [C,h0],by simp [C,h0]⟩
    · exact ⟨2*i+3,by omega,by omega,by simp [C,h0] <;> omega⟩
  · constructor
    · exact ⟨1,2*i+3,by omega,by simp [C,h1],by simp [C,h1]⟩
    · exact ⟨2*i+2,by omega,by omega,by simp [C,h1] <;> omega⟩
  · constructor
    · exact ⟨2*i+2,2*i+3,by omega,by simp [C,h2],by simp [C,h2]⟩
    · exact ⟨1,by omega,by omega,by simp [C,h2] <;> omega⟩

-- Counting lemma underlying the sharp leaf lower bound: in a rooted tree
-- with at least d internal nodes of arity >= 3, the sum of arity excesses
-- is at least 2*d. The usual finite tree edge-count identity equates this
-- sum to leaves-1; the laminar-family argument is in the manuscript.
def excess : List Nat → Nat
  | [] => 0
  | a::as => (a-1) + excess as

def ternaryNodes : List Nat → Nat
  | [] => 0
  | a::as => (if 3 ≤ a then 1 else 0) + ternaryNodes as

theorem excess_lower (as : List Nat) : 2*ternaryNodes as ≤ excess as := by
  induction as with
  | nil => simp [ternaryNodes,excess]
  | cons a as ih =>
    by_cases h : 3 ≤ a <;> simp [ternaryNodes,excess,h] <;> omega

theorem leaves_lower (as : List Nat) (n d : Nat) (hcount : d ≤ ternaryNodes as)
    (htree : n = 1 + excess as) : 2*d+1 ≤ n := by
  have he := excess_lower as
  omega

#print axioms bound
#print axioms cross_layer
#print axioms incompatible_witness
#print axioms within_layer
#print axioms compatible_symm
#print axioms exact_compatibility
#print axioms proper_clade
#print axioms excess_lower
#print axioms leaves_lower

end TripodClades10
