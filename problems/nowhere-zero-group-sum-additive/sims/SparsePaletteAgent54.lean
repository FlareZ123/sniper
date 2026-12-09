import Std

namespace SparsePaletteAgent54

variable {V : Type}
abbrev Edge (V : Type) := V × V
abbrev Col := Fin 3

-- All six permutations of the three colors.
def perm (p : Fin 6) (a : Col) : Col :=
  match p.val with
  | 0 => a
  | 1 => if a = 0 then 1 else if a = 1 then 0 else 2
  | 2 => if a = 0 then 2 else if a = 2 then 0 else 1
  | 3 => if a = 1 then 2 else if a = 2 then 1 else 0
  | 4 => if a = 0 then 1 else if a = 1 then 2 else 0
  | _ => if a = 0 then 2 else if a = 1 then 0 else 1

theorem perm_injective : ∀ (p : Fin 6) (a b : Col), perm p a = perm p b → a = b := by decide

theorem two_forbidden_pairs : ∀ (x y z w : Col),
    ∃ p : Fin 6, perm p y ≠ x ∧ perm p w ≠ z := by decide

theorem two_constraints (L : List (Col × Col)) (h : L.length ≤ 2) :
    ∃ p : Fin 6, ∀ e ∈ L, perm p e.2 ≠ e.1 := by
  cases L with
  | nil => exact ⟨0, by simp⟩
  | cons e L =>
    cases L with
    | nil =>
      obtain ⟨p,hp,_⟩ := two_forbidden_pairs e.1 e.2 e.1 e.2
      exact ⟨p, by simpa using hp⟩
    | cons f L =>
      cases L with
      | nil =>
        obtain ⟨p,hp,hq⟩ := two_forbidden_pairs e.1 e.2 f.1 f.2
        refine ⟨p, ?_⟩
        intro a ha
        simp only [List.mem_cons, List.not_mem_nil, or_false] at ha
        rcases ha with rfl | rfl <;> assumption
      | cons g L => simp at h

def crossing (s : V → Bool) (e : Edge V) : Bool := s e.1 != s e.2

def cutCount (G : List (Edge V)) (s : V → Bool) : Nat :=
  (G.filter (crossing s)).length

def internal (G : List (Edge V)) (s : V → Bool) (b : Bool) : List (Edge V) :=
  G.filter (fun e => (s e.1 == b) && (s e.2 == b))

def proper (G : List (Edge V)) (c : V → Col) : Prop :=
  ∀ e ∈ G, c e.1 ≠ c e.2

def crossPair (s : V → Bool) (l r : V → Col) (e : Edge V) : Option (Col × Col) :=
  if s e.1 = s e.2 then none
  else if s e.1 then some (l e.2, r e.1) else some (l e.1, r e.2)

def crossPairs (G : List (Edge V)) (s : V → Bool) (l r : V → Col) :=
  G.filterMap (crossPair s l r)

theorem crossPairs_length (G : List (Edge V)) (s : V → Bool) (l r : V → Col) :
    (crossPairs G s l r).length = cutCount G s := by
  induction G with
  | nil => rfl
  | cons e G ih =>
    unfold crossPairs cutCount at *
    simp only [List.filterMap_cons, List.filter_cons, crossPair, crossing]
    by_cases h1 : s e.1 = true <;> by_cases h2 : s e.2 = true <;> simp_all

theorem combine_coloring (G : List (Edge V)) (s : V → Bool)
    (hc : cutCount G s ≤ 2) (l r : V → Col)
    (hl : proper (internal G s false) l) (hr : proper (internal G s true) r) :
    ∃ c : V → Col, proper G c := by
  obtain ⟨p,hp⟩ := two_constraints (crossPairs G s l r) (by rwa [crossPairs_length])
  refine ⟨fun v => if s v then perm p (r v) else l v, ?_⟩
  intro e he
  -- Four endpoint side cases: internal constraints or one cross-pair constraint.
  cases h1 : s e.1 <;> cases h2 : s e.2
  · have hm : e ∈ internal G s false := by simp [internal,he,h1,h2]
    simpa [h1,h2] using hl e hm
  · have hm : (l e.1,r e.2) ∈ crossPairs G s l r := by
      apply List.mem_filterMap.mpr
      exact ⟨e,he,by simp [crossPair,h1,h2]⟩
    simpa [h1,h2] using (Ne.symm (hp (l e.1,r e.2) hm))
  · have hm : (l e.2,r e.1) ∈ crossPairs G s l r := by
      apply List.mem_filterMap.mpr
      exact ⟨e,he,by simp [crossPair,h1,h2]⟩
    simpa [h1,h2] using hp (l e.2,r e.1) hm
  · have hm : e ∈ internal G s true := by simp [internal,he,h1,h2]
    simp [h1,h2]
    intro h
    exact hr e hm (perm_injective p _ _ h)

-- A finite recursive decomposition with at most two edges across each split.
-- Terminal parts can have any vertex count; their interpart edge lists are empty.
inductive SparseCut : List (Edge V) → Prop
  | empty : SparseCut []
  | split (G : List (Edge V)) (s : V → Bool) (h : cutCount G s ≤ 2)
      (left : SparseCut (internal G s false))
      (right : SparseCut (internal G s true)) : SparseCut G

theorem sparseCut_threeColorable (G : List (Edge V)) (h : SparseCut G) :
    ∃ c : V → Col, proper G c := by
  induction h with
  | empty => exact ⟨fun _ => 0, by simp [proper]⟩
  | split G s hc _ _ ihl ihr =>
    obtain ⟨l,hl⟩ := ihl
    obtain ⟨r,hr⟩ := ihr
    exact combine_coloring G s hc l r hl hr

#print axioms perm_injective
#print axioms two_forbidden_pairs
#print axioms combine_coloring
#print axioms sparseCut_threeColorable
end SparsePaletteAgent54
