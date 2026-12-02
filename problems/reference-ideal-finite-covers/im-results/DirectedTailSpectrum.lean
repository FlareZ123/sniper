import Std

namespace DirectedTailSpectrum

universe u
variable {α : Type u}

-- ClosedArc includes reflexive arcs, supplied by the within-chain relation.
def ClosedArc (R : (α × Int) → (α × Int) → Prop) (i j : α) : Prop :=
  ∃ a b : Int, R (j,b) (i,a)

def PosAllowed (E : α → α → Prop) (i j : α) : Prop :=
  ∀ k, E j k → E i k

def NegAllowed (E : α → α → Prop) (i j : α) : Prop :=
  ∀ k, E k i → E k j

def PosCofinal (R : (α × Int) → (α × Int) → Prop) (i j : α) : Prop :=
  ∀ t : Int, ∃ a b : Int, t ≤ b ∧ R (j,b) (i,a)

def NegCofinal (R : (α × Int) → (α × Int) → Prop) (i j : α) : Prop :=
  ∀ t : Int, ∃ a b : Int, a ≤ t ∧ R (j,b) (i,a)

variable {R : (α × Int) → (α × Int) → Prop}
variable (hTrans : ∀ a b c, R a b → R b c → R a c)
variable (hChain : ∀ (i : α) (a b : Int), a ≤ b → R (i,a) (i,b))

include hChain

theorem graph_refl (i : α) : ClosedArc R i i :=
  ⟨0, 0, hChain i 0 0 (Int.le_refl 0)⟩

include hTrans

-- A positive unbounded threshold forces inclusion of closed out-neighborhoods.
theorem positive_cofinal_allowed {i j : α} (h : PosCofinal R i j) :
    PosAllowed (ClosedArc R) i j := by
  intro k hk
  obtain ⟨a,b,hab⟩ := hk
  obtain ⟨c,d,had,hcd⟩ := h a
  exact ⟨c,b,hTrans _ _ _ (hTrans _ _ _ hab (hChain j a d had)) hcd⟩

-- Arbitrarily low upper indices force inclusion of closed in-neighborhoods.
theorem negative_cofinal_allowed {i j : α} (h : NegCofinal R i j) :
    NegAllowed (ClosedArc R) i j := by
  intro k hk
  obtain ⟨a,b,hab⟩ := hk
  obtain ⟨c,d,hcb,hcd⟩ := h b
  exact ⟨a,d,hTrans _ _ _ (hTrans _ _ _ hcd (hChain i c b hcb)) hab⟩

-- Direct bounded-threshold witnesses; these avoid any excluded-middle argument.
theorem positive_bound {i j k : α} {a b : Int}
    (edge : R (k,b) (j,a)) (missing : ¬ ClosedArc R i k)
    {c d : Int} (cross : R (j,d) (i,c)) : d < a := by
  apply Int.lt_of_not_ge
  intro h
  exact missing ⟨c,b,hTrans _ _ _ (hTrans _ _ _ edge (hChain j a d h)) cross⟩

theorem negative_bound {i j k : α} {a b : Int}
    (edge : R (i,b) (k,a)) (missing : ¬ ClosedArc R k j)
    {c d : Int} (cross : R (j,d) (i,c)) : b < c := by
  apply Int.lt_of_not_ge
  intro h
  exact missing ⟨a,d,hTrans _ _ _ (hTrans _ _ _ cross (hChain i c b h)) edge⟩

omit hTrans hChain

variable {E : α → α → Prop}

theorem pos_refl (i : α) : PosAllowed E i i := fun _ h => h

theorem neg_refl (i : α) : NegAllowed E i i := fun _ h => h

theorem pos_trans {i j k : α} (h : PosAllowed E i j) (g : PosAllowed E j k) :
    PosAllowed E i k := fun l hl => h l (g l hl)

theorem neg_trans {i j k : α} (h : NegAllowed E i j) (g : NegAllowed E j k) :
    NegAllowed E i k := fun l hl => g l (h l hl)

theorem pos_implies_arc (hrefl : ∀ x, E x x) {i j : α}
    (h : PosAllowed E i j) : E i j := h j (hrefl j)

theorem neg_implies_arc (hrefl : ∀ x, E x x) {i j : α}
    (h : NegAllowed E i j) : E i j := h i (hrefl i)

-- Any tail path collapses to a neighborhood inclusion; the construction can
-- traverse a base edge at most once, after positive and before negative paths.
inductive Path (A : α → α → Prop) : α → α → Prop where
  | nil (a : α) : Path A a a
  | cons {a b c : α} : A a b → Path A b c → Path A a c

theorem pos_path {i j : α} (p : Path (PosAllowed E) i j) : PosAllowed E i j := by
  induction p with
  | nil a => exact pos_refl a
  | cons h _ ih => exact pos_trans h ih

theorem neg_path {i j : α} (p : Path (NegAllowed E) i j) : NegAllowed E i j := by
  induction p with
  | nil a => exact neg_refl a
  | cons h _ ih => exact neg_trans h ih

theorem mixed_path_arc {i j k l : α}
    (p : Path (PosAllowed E) i j) (edge : E j k)
    (q : Path (NegAllowed E) k l) : E i l :=
  neg_path q i (pos_path p k edge)

#print axioms positive_cofinal_allowed
#print axioms negative_cofinal_allowed
#print axioms positive_bound
#print axioms negative_bound
#print axioms mixed_path_arc

end DirectedTailSpectrum
