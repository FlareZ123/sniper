import Std

namespace PairErasure81

/-- A perfect matching, represented by its fixed-point-free involution. -/
structure Matching (α : Type) where
  mate : α → α
  invol : ∀ a, mate (mate a) = a
  neq : ∀ a, mate a ≠ a

instance : CoeFun (Matching α) (fun _ => α → α) := ⟨Matching.mate⟩

@[ext] theorem Matching.ext' {α : Type} {M N : Matching α}
    (h : ∀ a, M a = N a) : M = N := by
  cases M with
  | mk m hi hn =>
    cases N with
    | mk n gi gn =>
      have e : m = n := funext h
      cases e
      rfl

/-- Erase two distinguished stubs. If a surviving stub is matched to an
    erased stub, its new partner is the partner of the other erased stub.
    The impossible branch is assigned a dummy value, never attained. -/
def eraseMate (M : Matching (α ⊕ Bool)) (x : α) : α :=
  match M (.inl x) with
  | .inl y => y
  | .inr b =>
    match M (.inr (!b)) with
    | .inl y => y
    | .inr _ => x

theorem other_is_surviving (M : Matching (α ⊕ Bool)) (x : α) (b : Bool)
    (h : M (.inl x) = .inr b) : ∃ y, M (.inr (!b)) = .inl y := by
  have hback : M (.inr b) = .inl x := by rw [← h, M.invol]
  cases e : M (.inr (!b)) with
  | inl y => exact ⟨y, rfl⟩
  | inr c =>
    have hb : c ≠ !b := by
      intro eq
      have hn := M.neq (.inr (!b))
      exact hn (e.trans (congrArg Sum.inr eq))
    have hc : c = b := by cases b <;> cases c <;> simp_all
    have hin := M.invol (.inr (!b))
    rw [e, hc, hback] at hin
    contradiction

theorem eraseMate_invol (M : Matching (α ⊕ Bool)) (x : α) :
    eraseMate M (eraseMate M x) = x := by
  cases e : M (.inl x) with
  | inl y =>
    have ey : M (.inl y) = .inl x := by rw [← e, M.invol]
    simp [eraseMate, e, ey]
  | inr b =>
    obtain ⟨y, hy⟩ := other_is_surviving M x b e
    have hback : M (.inr b) = .inl x := by rw [← e, M.invol]
    have hyback : M (.inl y) = .inr (!b) := by rw [← hy, M.invol]
    simp [eraseMate, e, hy, hyback, hback]

theorem eraseMate_neq (M : Matching (α ⊕ Bool)) (x : α) : eraseMate M x ≠ x := by
  cases e : M (.inl x) with
  | inl y =>
    intro h
    have hxy : y = x := by simpa [eraseMate, e] using h
    exact M.neq (.inl x) (e.trans (congrArg Sum.inl hxy))
  | inr b =>
    obtain ⟨y, hy⟩ := other_is_surviving M x b e
    intro h
    have hxy : y = x := by simpa [eraseMate, e, hy] using h
    have hyback : M (.inl y) = .inr (!b) := by rw [← hy, M.invol]
    rw [hxy, e] at hyback
    have hbn : b = !b := Sum.inr.inj hyback
    cases b <;> contradiction

def erase (M : Matching (α ⊕ Bool)) : Matching α :=
  ⟨eraseMate M, eraseMate_invol M, eraseMate_neq M⟩

/-- The extra datum needed to reconstruct the original matching: either the
    deleted stubs were paired to each other, or false was paired to x. -/
def choice (M : Matching (α ⊕ Bool)) : Option α :=
  match M (.inr false) with
  | .inl x => some x
  | .inr _ => none

/-- Reconstruction for any surviving matching and choice. -/
def insertMate [DecidableEq α] (N : Matching α) (ch : Option α) : (α ⊕ Bool) → (α ⊕ Bool) :=
  match ch with
  | none => fun s => match s with
    | .inl z => .inl (N z)
    | .inr b => .inr (!b)
  | some x => fun s => match s with
    | .inr false => .inl x
    | .inr true => .inl (N x)
    | .inl z => if z = x then .inr false else if z = N x then .inr true else .inl (N z)

theorem insertMate_invol [DecidableEq α] (N : Matching α) (ch : Option α) (s : α ⊕ Bool) :
    insertMate N ch (insertMate N ch s) = s := by
  cases ch with
  | none => cases s <;> simp [insertMate, N.invol]
  | some x =>
    have hnx := N.neq x
    cases s with
    | inr b => cases b <;> simp [insertMate, hnx]
    | inl z =>
      by_cases h : z = x
      · subst z; simp [insertMate]
      · by_cases g : z = N x
        · subst z; simp [insertMate, hnx]
        · have hz1 : N z ≠ x := by
            intro hz
            have := congrArg N.mate hz
            rw [N.invol] at this
            exact g this
          have hz2 : N z ≠ N x := by
            intro hz
            have := congrArg N.mate hz
            rw [N.invol, N.invol] at this
            exact h this
          simp [insertMate, h, g, hz1, hz2, N.invol]

theorem insertMate_neq [DecidableEq α] (N : Matching α) (ch : Option α) (s : α ⊕ Bool) :
    insertMate N ch s ≠ s := by
  cases ch with
  | none =>
    cases s with
    | inl z => simpa [insertMate] using N.neq z
    | inr b => cases b <;> simp [insertMate]
  | some x =>
    cases s with
    | inr b => cases b <;> simp [insertMate]
    | inl z =>
      by_cases h : z = x
      · simp [insertMate, h]
      · by_cases g : z = N x
        · simp [insertMate, g, N.neq x]
        · simpa [insertMate, h, g] using N.neq z

def insert [DecidableEq α] (N : Matching α) (ch : Option α) : Matching (α ⊕ Bool) :=
  ⟨insertMate N ch, insertMate_invol N ch, insertMate_neq N ch⟩

theorem erase_insert [DecidableEq α] (N : Matching α) (ch : Option α) :
    erase (insert N ch) = N := by
  apply Matching.ext'
  intro z
  change eraseMate (insert N ch) z = N z
  cases ch with
  | none => simp [eraseMate, insert, insertMate]
  | some x =>
    by_cases h : z = x
    · subst z; simp [eraseMate, insert, insertMate]
    · by_cases g : z = N x
      · subst z; simp [eraseMate, insert, insertMate, h, N.invol]
      · simp [eraseMate, insert, insertMate, h, g]

theorem choice_insert [DecidableEq α] (N : Matching α) (ch : Option α) :
    choice (insert N ch) = ch := by
  cases ch <;> rfl

-- The hard direction: each original matching is recovered from its erased
-- matching and the partner of false, including the case false--true.
theorem insert_erase_choice [DecidableEq α] (M : Matching (α ⊕ Bool)) :
    insert (erase M) (choice M) = M := by
  apply Matching.ext'
  intro z
  change insertMate (erase M) (choice M) z = M z
  cases h : M (.inr false) with
  | inr b =>
    have hb : b = true := by
      cases b
      · exact False.elim (M.neq (.inr false) h)
      · rfl
    subst b
    have ht : M (.inr true) = .inr false := by rw [← h, M.invol]
    cases z with
    | inr b => cases b <;> simp [choice, h, ht, insertMate]
    | inl x =>
      cases e : M (.inl x) with
      | inl y => simp [choice, h, insertMate, erase, eraseMate, e]
      | inr b =>
        have eb : M (.inr b) = .inl x := by rw [← e, M.invol]
        cases b <;> simp_all
  | inl x =>
    have hx : M (.inl x) = .inr false := by rw [← h, M.invol]
    obtain ⟨y, hy0⟩ := other_is_surviving M x false hx
    have hy : M (.inr true) = .inl y := hy0
    have hyt : M (.inl y) = .inr true := by rw [← hy, M.invol]
    have he : (erase M) x = y := by simp [erase, eraseMate, hx, hy]
    have hxy : y ≠ x := by
      intro eq
      rw [eq, hx] at hyt
      cases hyt
    cases z with
    | inr b => cases b <;> simp [choice, h, insertMate, he, hy]
    | inl w =>
      by_cases hw : w = x
      · subst w; simp [choice, h, insertMate, hx]
      · by_cases gw : w = y
        · subst w; simp [choice, h, insertMate, he, hxy, hyt]
        · cases e : M (.inl w) with
          | inl q =>
            have hz : (erase M) w = q := by simp [erase, eraseMate, e]
            simp [choice, h, insertMate, he, hw, gw, hz]
          | inr b =>
            have eb : M (.inr b) = .inl w := by rw [← e, M.invol]
            cases b
            · rw [h] at eb; exact False.elim (hw (Sum.inl.inj eb).symm)
            · rw [hy] at eb; exact False.elim (gw (Sum.inl.inj eb).symm)

/-- Exact preimage bijection underlying uniformity of pairing suppression.
    Every output matching has precisely one preimage per choice in Option α. -/
structure Bijection (α β : Type) where
  forward : α → β
  backward : β → α
  left_inv : ∀ a, backward (forward a) = a
  right_inv : ∀ b, forward (backward b) = b

def erasure_bijection [DecidableEq α] : Bijection (Matching (α ⊕ Bool)) (Matching α × Option α) where
  forward M := (erase M, choice M)
  backward p := insert p.1 p.2
  left_inv := insert_erase_choice
  right_inv := by intro ⟨N,c⟩; simp [erase_insert, choice_insert]

/-- Degree-count identity for cubic forest complement.  n=4k+2 and
    j=k+1 force one tree and no J-J edge. -/
theorem even_betti_counts (n j c eJ k : Nat) (hn : n = 4*k+2)
    (hj : j = k+1) (hc : 1 ≤ c)
    (hdegree : 4*j = n+2*c+2*eJ) : c = 1 ∧ eJ = 0 := by omega

/-- If n=4k, applying the even-Betti bound to n-6 and then adding two
    endpoints produces the exact minimum decycling-set size k+1. -/
theorem lift_counts (n m j k : Nat) (hn : n=4*k) (hm : n=m+6)
    (hj : 4*j=m+2) : j+2=k+1 := by omega

end PairErasure81

#print axioms PairErasure81.erasure_bijection
#print axioms PairErasure81.even_betti_counts
#print axioms PairErasure81.lift_counts
