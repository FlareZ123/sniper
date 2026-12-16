import Std

namespace SubdivisionFort18

universe u
variable {V : Type u}
abbrev P (V : Type u) := V → Prop
abbrev Adj (V : Type u) := V → V → Prop

def FortAt (adj : Adj V) (F : P V) (x : V) : Prop :=
  ¬ F x → ∀ y, adj x y → F y → ∃ z, z ≠ y ∧ adj x z ∧ F z

def Fort (adj : Adj V) (F : P V) : Prop :=
  (∃ x, F x) ∧ ∀ x, FortAt adj F x

def Avoids (B F : P V) : Prop := ∀ x, B x → ¬ F x

def CanForce (adj : Adj V) (B : P V) (x y : V) : Prop :=
  B x ∧ adj x y ∧ ¬ B y ∧ ∀ z, adj x z → z ≠ y → B z

def Insert (B : P V) (y : V) : P V := fun x => B x ∨ x = y

theorem step_avoids (adj : Adj V) (F B : P V) (x y : V)
    (hfort : FortAt adj F x) (hstep : CanForce adj B x y)
    (havoid : Avoids B F) : Avoids (Insert B y) F := by
  have hy : ¬ F y := by
    intro hFy
    obtain ⟨z, hzy, hxz, hFz⟩ := hfort (havoid x hstep.1) y hstep.2.1 hFy
    exact havoid z (hstep.2.2.2 z hxz hzy) hFz
  intro z hz
  rcases hz with hz | rfl
  · exact havoid z hz
  · exact hy

-- A lAdj chronology that never uses the attachment root as forcing vertex.
inductive RootForces (adj : Adj V) (root : V) : P V → P V → Prop where
  | refl (B : P V) : RootForces adj root B B
  | step {B C : P V} {x y : V} : RootForces adj root B C →
      x ≠ root → CanForce adj C x y → RootForces adj root B (Insert C y)

theorem root_forces_avoids (adj : Adj V) (root : V) (F B C : P V)
    (hfort : ∀ x, x ≠ root → FortAt adj F x)
    (havoid : Avoids B F) (h : RootForces adj root B C) : Avoids C F := by
  induction h with
  | refl => exact havoid
  | step _ hx hs ih => exact step_avoids adj F _ _ _ (hfort _ hx) hs ih

-- If the lAdj adjacency includes every global edge at non-root vertices
-- that can force locally, a global fort cannot enter the rooted branch.
theorem local_step_avoids (global lAdj : Adj V) (root : V) (F B : P V)
    (x y : V) (hx : x ≠ root) (hf : Fort global F)
    (hs : CanForce lAdj B x y)
    (hsub : ∀ a b, lAdj a b → global a b)
    (hcover : ∀ a b, B a → a ≠ root → global a b → lAdj a b)
    (ha : Avoids B F) : Avoids (Insert B y) F := by
  apply step_avoids global F B x y (hf.2 x) _ ha
  exact ⟨hs.1, hsub x y hs.2.1, hs.2.2.1,
    fun z hz hzy => hs.2.2.2 z (hcover x z hs.1 hx hz) hzy⟩

-- A variant with branch vertex set W.  All non-root vertices of W have
-- no external neighbors, and all lAdj chronologies stay in W.
theorem local_root_forces_avoids (global lAdj : Adj V) (root : V)
    (F B C W : P V) (hf : Fort global F)
    (hsub : ∀ a b, lAdj a b → global a b)
    (hcover : ∀ a b, W a → a ≠ root → global a b → lAdj a b)
    (hlocal : ∀ a b, lAdj a b → W b)
    (hB : ∀ a, B a → W a) (ha : Avoids B F)
    (h : RootForces lAdj root B C) : Avoids C F := by
  have both : (∀ a, C a → W a) ∧ Avoids C F := by
    induction h with
    | refl => exact ⟨hB,ha⟩
    | step _ hx hs ih =>
      constructor
      · intro a hA
        rcases hA with hA | rfl
        · exact ih.1 a hA
        · exact hlocal _ _ hs.2.1
      · exact local_step_avoids global lAdj root F _ _ _ hx hf hs hsub
          (fun a b ha0 hne hab => hcover a b (ih.1 a ha0) hne hab) ih.2
  exact both.2

-- Local seed compression.  A fort avoiding the other seeds and the
-- attached branches, and with one selected seeded neighbor b of u,
-- must contain the sole other possible neighbor w.
theorem compression_forces_w (adj : Adj V) (F : P V) (u b w : V)
    (hf : Fort adj F) (hu : ¬ F u) (hb : F b) (hab : adj u b)
    (honly : ∀ z, adj u z → F z → z = b ∨ z = w) : F w := by
  obtain ⟨z, hzb, huz, hFz⟩ := hf.2 u hu b hab hb
  rcases honly z huz hFz with h | h
  · exact False.elim (hzb h)
  · rwa [← h]

-- Twice the proposed fractional cover weight.  hsingle is the exact
-- graph-theoretic implication proved by the compression lemma above.
theorem scaled_cover (other aCount white : Nat)
    (hwhite : white ≤ 1) (hhit : 1 ≤ other + aCount)
    (hsingle : other = 0 → aCount = 1 → white = 1) :
    2 ≤ 2*other + aCount + white := by
  by_cases ho : other = 0
  · by_cases hc : aCount = 1
    · have hw := hsingle ho hc
      omega
    · omega
  · omega

theorem scaled_total (k d : Nat) (hd : 2 ≤ d) (hk : d - 1 ≤ k) :
    2*(k-(d-1))+(d-1)+1 = 2*k-(d-2) := by omega

theorem strict_deficit (k d : Nat) (hd : 3 ≤ d) (hk : d - 1 ≤ k) :
    2*(k-(d-1))+(d-1)+1 < 2*k := by omega

-- Add one initial seed for every ear beyond the base cycle; assemble
-- rooted blocks by dropping one shared root seed per non-root block.
theorem ear_rank_step (n m internal : Nat) (h : n ≤ m) :
    (m + internal + 1) - (n + internal) + 2 = m - n + 3 := by omega

end SubdivisionFort18

#print axioms SubdivisionFort18.step_avoids
#print axioms SubdivisionFort18.root_forces_avoids
#print axioms SubdivisionFort18.local_step_avoids
#print axioms SubdivisionFort18.local_root_forces_avoids
#print axioms SubdivisionFort18.compression_forces_w
#print axioms SubdivisionFort18.scaled_cover
#print axioms SubdivisionFort18.scaled_total
#print axioms SubdivisionFort18.strict_deficit
#print axioms SubdivisionFort18.ear_rank_step
