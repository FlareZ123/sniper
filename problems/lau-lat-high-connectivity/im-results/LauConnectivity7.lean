import Std
namespace LauConnectivity7

universe u v
variable {H : Type u} {P : Type v}

def Adj (inc : H → P → Prop) : Sum H P → Sum H P → Prop
  | .inl h, .inr p => inc h p
  | .inr p, .inl h => inc h p
  | _, _ => False

def Edge (inc : H → P → Prop) (alive : Sum H P → Prop) (a b : Sum H P) : Prop :=
  alive a ∧ alive b ∧ Adj inc a b

inductive Walk (E : Sum H P → Sum H P → Prop) : Sum H P → Sum H P → Nat → Prop
  | nil (a) : Walk E a a 0
  | cons {a b c n} : E a b → Walk E b c n → Walk E a c (n+1)

theorem adj_symm (inc : H → P → Prop) (a b : Sum H P) : Adj inc a b → Adj inc b a := by
  cases a <;> cases b <;> simp [Adj]

theorem edge_symm (inc : H → P → Prop) (alive : Sum H P → Prop) {a b} :
    Edge inc alive a b → Edge inc alive b a := by
  rintro ⟨ha,hb,hab⟩
  exact ⟨hb,ha,adj_symm inc a b hab⟩

theorem append {E : Sum H P → Sum H P → Prop} {a b c n m}
    (w : Walk E a b n) (z : Walk E b c m) : Walk E a c (m+n) := by
  induction w with
  | nil => simpa using z
  | cons he _ ih => exact Walk.cons he (ih z)

theorem reverse {E : Sum H P → Sum H P → Prop}
    (sym : ∀ a b, E a b → E b a) {a b n} (w : Walk E a b n) : Walk E b a n := by
  induction w with
  | nil a => exact .nil a
  | cons he _ ih =>
    have z := append ih (Walk.cons (sym _ _ he) (Walk.nil _))
    simpa [Nat.add_comm] using z

-- A surviving peripheral joins a surviving hub, and any pair of distinct surviving
-- hubs shares a surviving peripheral. The graph remaining after deletion has diameter <=4.
theorem diameter_four (inc : H → P → Prop) (alive : Sum H P → Prop)
    (pair : ∀ h j, h ≠ j → alive (.inl h) → alive (.inl j) →
       ∃ p, alive (.inr p) ∧ inc h p ∧ inc j p)
    (nbr : ∀ p, alive (.inr p) → ∃ h, alive (.inl h) ∧ inc h p)
    (a b : Sum H P) (ha : alive a) (hb : alive b) :
    ∃ n ≤ 4, Walk (Edge inc alive) a b n := by
  classical
  have hubs : ∀ h j, alive (.inl h) → alive (.inl j) →
      ∃ n ≤ 2, Walk (Edge inc alive) (.inl h) (.inl j) n := by
    intro h j hh hj
    by_cases eq : h = j
    · subst j; exact ⟨0, by decide, .nil _⟩
    · obtain ⟨p,hp,ih,ij⟩ := pair h j eq hh hj
      exact ⟨2, by decide, .cons ⟨hh,hp,ih⟩ (.cons ⟨hp,hj,ij⟩ (.nil _))⟩
  have attach : ∀ a, alive a → ∃ h, alive (.inl h) ∧
      ∃ n ≤ 1, Walk (Edge inc alive) a (.inl h) n := by
    intro a h
    cases a with
    | inl j => exact ⟨j,h,0,by decide,.nil _⟩
    | inr p =>
      obtain ⟨j,hj,hjp⟩ := nbr p h
      exact ⟨j,hj,1,by decide,.cons ⟨h,hj,hjp⟩ (.nil _)⟩
  obtain ⟨h,hh,n,hn,w⟩ := attach a ha
  obtain ⟨j,hj,m,hm,z⟩ := attach b hb
  obtain ⟨k,hk,y⟩ := hubs h j hh hj
  have rz := reverse (fun _ _ => edge_symm inc alive) z
  exact ⟨m+(k+n),by omega,append (append w y) rz⟩

-- If fewer than r vertices are deleted, a list of r distinct witnesses
-- cannot be deleted in its entirety.
theorem survivor {V : Type u} [DecidableEq V] (w deleted : List V)
    (nd : w.Nodup) (lt : deleted.length < w.length) :
    ∃ x ∈ w, x ∉ deleted := by
  classical
  by_cases h : ∃ x ∈ w, x ∉ deleted
  · exact h
  · have sub : w ⊆ deleted := by
      intro x hx
      by_cases hd : x ∈ deleted
      · exact hd
      · exact False.elim (h ⟨x,hx,hd⟩)
    have le := List.Nodup.length_le_of_subset nd sub
    omega

-- Vertex-deletion certificate from explicit incidence witnesses.
theorem robust_connected [DecidableEq H] [DecidableEq P]
    (inc : H → P → Prop) (r : Nat) (deleted : List (Sum H P))
    (small : deleted.length < r)
    (pair : ∀ h j : H, h ≠ j → ∃ w : List (Sum H P),
      w.Nodup ∧ r ≤ w.length ∧ ∀ x ∈ w, ∃ p, x = .inr p ∧ inc h p ∧ inc j p)
    (nbr : ∀ p : P, ∃ w : List (Sum H P),
      w.Nodup ∧ r ≤ w.length ∧ ∀ x ∈ w, ∃ h, x = .inl h ∧ inc h p)
    (a b : Sum H P) (ha : a ∉ deleted) (hb : b ∉ deleted) :
    ∃ n ≤ 4, Walk (Edge inc (fun x => x ∉ deleted)) a b n := by
  apply diameter_four inc (fun x => x ∉ deleted) _ _ a b ha hb
  · intro h j neq _ _
    obtain ⟨w,nd,sz,prop⟩ := pair h j neq
    obtain ⟨x,hx,alive⟩ := survivor w deleted nd (by omega)
    obtain ⟨p,hp,ih,ij⟩ := prop x hx
    exact ⟨p, hp ▸ alive, ih, ij⟩
  · intro p _
    obtain ⟨w,nd,sz,prop⟩ := nbr p
    obtain ⟨x,hx,alive⟩ := survivor w deleted nd (by omega)
    obtain ⟨h,hh,ih⟩ := prop x hx
    exact ⟨h, hh ▸ alive, ih⟩

#print axioms robust_connected
#print axioms diameter_four
#print axioms survivor
end LauConnectivity7
