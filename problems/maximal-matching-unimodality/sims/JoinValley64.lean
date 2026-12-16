import Std

namespace JoinValley64

/-- Edge-set representation as a symmetric binary relation on vertices. -/
def IsMatching {V : Type} (G M : V → V → Prop) : Prop :=
  (∀ x y, M x y → G x y) ∧
  (∀ x y, M x y → M y x) ∧
  (∀ x y z, M x y → M x z → y = z)

def Covered {V : Type} (M : V → V → Prop) (x : V) : Prop := ∃ y, M x y

def Maximal {V : Type} (G M : V → V → Prop) : Prop :=
  IsMatching G M ∧ ∀ N : V → V → Prop, IsMatching G N →
    (∀ x y, M x y → N x y) → ∀ x y, N x y → M x y

/-- The literal edge-inclusion definition agrees with the uncovered-set condition. -/
theorem maximal_iff_uncovered {V : Type} {G M : V → V → Prop}
    (gs : ∀ x y, G x y → G y x) (gn : ∀ x, ¬ G x x)
    (hm : IsMatching G M) :
    Maximal G M ↔ ∀ x y, G x y → Covered M x ∨ Covered M y := by
  constructor
  · intro h x y edge
    apply Classical.byContradiction
    intro hn
    have hx : ¬ Covered M x := fun q => hn (Or.inl q)
    have hy : ¬ Covered M y := fun q => hn (Or.inr q)
    have hxy : x ≠ y := by intro e; subst y; exact gn x edge
    let N : V → V → Prop := fun u v => M u v ∨ (u = x ∧ v = y) ∨ (u = y ∧ v = x)
    have hn' : IsMatching G N := by
      refine ⟨?_, ?_, ?_⟩
      · intro u v huv
        rcases huv with huv | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
        · exact hm.1 u v huv
        · exact edge
        · exact gs _ _ edge
      · intro u v huv
        rcases huv with huv | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
        · exact Or.inl (hm.2.1 u v huv)
        · exact Or.inr (Or.inr ⟨rfl,rfl⟩)
        · exact Or.inr (Or.inl ⟨rfl,rfl⟩)
      · intro u v w huv huw
        rcases huv with huv | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;>
          rcases huw with huw | ⟨he,hf⟩ | ⟨he,hf⟩
        · exact hm.2.2 u v w huv huw
        · subst u; exact False.elim (hx ⟨v,huv⟩)
        · subst u; exact False.elim (hy ⟨v,huv⟩)
        · exact False.elim (hx ⟨w,huw⟩)
        · exact hf.symm
        · exact False.elim (hxy he)
        · exact False.elim (hy ⟨w,huw⟩)
        · exact False.elim (hxy he.symm)
        · exact hf.symm
    exact hx ⟨y,h.2 N hn' (fun _ _ q => Or.inl q) x y (Or.inr (Or.inl ⟨rfl,rfl⟩))⟩
  · intro h
    refine ⟨hm,?_⟩
    intro N hn sub x y edge
    rcases h x y (hn.1 x y edge) with ⟨z,hz⟩ | ⟨z,hz⟩
    · have eq := hn.2.2 x y z edge (sub x z hz)
      simpa [eq] using hz
    · have eq := hn.2.2 y x z (hn.2.1 x y edge) (sub y z hz)
      rw [eq]
      exact hm.2.1 y z hz

/-- Literal graph with a independent vertices and b disjoint cliques of size r. -/
abbrev Vertex (a b r : Nat) := Sum (Fin a) (Fin b × Fin r)

def adj {a b r : Nat} : Vertex a b r → Vertex a b r → Prop
  | .inl _, .inl _ => False
  | .inl _, .inr _ => True
  | .inr _, .inl _ => True
  | .inr x, .inr y => x.1 = y.1 ∧ x.2 ≠ y.2

theorem adj_symm {a b r : Nat} (x y : Vertex a b r) : adj x y → adj y x := by
  cases x <;> cases y <;> simp [adj, eq_comm]

theorem adj_irrefl {a b r : Nat} (x : Vertex a b r) : ¬ adj x x := by
  cases x <;> simp [adj]

theorem uncovered_side {a b r : Nat} {M : Vertex a b r → Vertex a b r → Prop}
    (h : Maximal adj M) :
    (∀ x : Fin a, Covered M (.inl x)) ∨
    (∀ y : Fin b × Fin r, Covered M (.inr y)) := by
  classical
  by_cases ha : ∀ x : Fin a, Covered M (.inl x)
  · exact Or.inl ha
  · obtain ⟨x,hx⟩ := Classical.not_forall.mp ha
    right
    intro y
    rcases (maximal_iff_uncovered adj_symm adj_irrefl h.1).mp h (.inl x) (.inr y) trivial with h' | h'
    · exact False.elim (hx h')
    · exact h'

theorem right_uncovered_injective {a b r : Nat} {M : Vertex a b r → Vertex a b r → Prop}
    (h : Maximal adj M) {x y : Fin b × Fin r}
    (hx : ¬ Covered M (.inr x)) (hy : ¬ Covered M (.inr y))
    (he : x.1 = y.1) : x = y := by
  classical
  have h2 : x.2 = y.2 := by
    apply Classical.byContradiction
    intro hne
    rcases (maximal_iff_uncovered adj_symm adj_irrefl h.1).mp h (.inr x) (.inr y) ⟨he,hne⟩ with hc | hc
    · exact hx hc
    · exact hy hc
  exact Prod.ext he h2

/-- Four distinct uncovered right vertices cannot exist in the 3-clique join. -/
theorem three_clique_bound {a r : Nat} {M : Vertex a 3 r → Vertex a 3 r → Prop}
    (h : Maximal adj M) (x y z w : Fin 3 × Fin r)
    (hx : ¬ Covered M (.inr x)) (hy : ¬ Covered M (.inr y))
    (hz : ¬ Covered M (.inr z)) (hw : ¬ Covered M (.inr w))
    (hxy : x ≠ y) (hxz : x ≠ z) (hxw : x ≠ w)
    (hyz : y ≠ z) (hyw : y ≠ w) (hzw : z ≠ w) : False := by
  have e1 : x.1 ≠ y.1 := fun e => hxy (right_uncovered_injective h hx hy e)
  have e2 : x.1 ≠ z.1 := fun e => hxz (right_uncovered_injective h hx hz e)
  have e3 : x.1 ≠ w.1 := fun e => hxw (right_uncovered_injective h hx hw e)
  have e4 : y.1 ≠ z.1 := fun e => hyz (right_uncovered_injective h hy hz e)
  have e5 : y.1 ≠ w.1 := fun e => hyw (right_uncovered_injective h hy hw e)
  have e6 : z.1 ≠ w.1 := fun e => hzw (right_uncovered_injective h hz hw e)
  have a1 : x.1.val ≠ y.1.val := fun e => e1 (Fin.ext e)
  have a2 : x.1.val ≠ z.1.val := fun e => e2 (Fin.ext e)
  have a3 : x.1.val ≠ w.1.val := fun e => e3 (Fin.ext e)
  have a4 : y.1.val ≠ z.1.val := fun e => e4 (Fin.ext e)
  have a5 : y.1.val ≠ w.1.val := fun e => e5 (Fin.ext e)
  have a6 : z.1.val ≠ w.1.val := fun e => e6 (Fin.ext e)
  have b1 := x.1.isLt
  have b2 := y.1.isLt
  have b3 := z.1.isLt
  have b4 := w.1.isLt
  omega

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n k : Nat) : Nat := if k ≤ n then fact n / (fact k * fact (n-k)) else 0

def cliqueM (r j : Nat) : Nat :=
  if 2*j ≤ r then fact r / (fact (r-2*j)*2^j*fact j) else 0

def threeM (b c d j : Nat) : Nat :=
  ((List.range (j+1)).map fun i =>
    ((List.range (j-i+1)).map fun l => cliqueM b i * cliqueM c l * cliqueM d (j-i-l)).sum).sum

def scaled79 : Nat := threeM 33 33 33 20
def scaled80 : Nat := 30 * threeM 33 33 33 19
def scaled81 : Nat := 360 * threeM 33 33 33 18 + 720 * 3 * 33^2 * threeM 32 32 33 16

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_164 :
    scaled79 = 535515355988159239736855926725298512825000 ∧
    scaled80 = 534487968877468693530415613331019329000000 ∧
    scaled81 = 538368995419124664972220017280664207850000 := by decide

theorem valley_164 : scaled80 < scaled79 ∧ scaled80 < scaled81 := by
  rcases exact_164 with ⟨h1,h2,h3⟩
  rw [h1,h2,h3]; decide

/-- A strict valley contradicts the literal monotone-up/monotone-down definition. -/
def Unimodal (m : Nat → Nat) : Prop :=
  ∃ t, (∀ i j, i ≤ j → j ≤ t → m i ≤ m j) ∧
       (∀ i j, t ≤ i → i ≤ j → m j ≤ m i)

theorem valley_not_unimodal (m : Nat → Nat) (k : Nat)
    (hl : m (k+1) < m k) (hr : m (k+1) < m (k+2)) : ¬ Unimodal m := by
  intro ⟨t,up,down⟩
  by_cases h : k+1 ≤ t
  · have hh := up k (k+1) (by omega) h
    omega
  · have hh := down (k+1) (k+2) (by omega) (by omega)
    omega

-- Exact independent arithmetic check of A100's original witness.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem original_494 :
  choose 124 4 = 9381251 ∧ 30 * choose 124 3 = 9303720 ∧
  3240 * choose 124 2 = 24708240 := by decide

#print axioms maximal_iff_uncovered
#print axioms adj_symm
#print axioms adj_irrefl
#print axioms uncovered_side
#print axioms right_uncovered_injective
#print axioms three_clique_bound
#print axioms exact_164
#print axioms valley_164
#print axioms valley_not_unimodal
#print axioms original_494

end JoinValley64
