import Std

namespace Agent25

/-- A graph equipped with BFS heights and a chosen parent for each vertex.
    Adjacent vertices have heights differing by at most one. -/
structure LayeredGraph (V : Type) where
  height : V → Nat
  adj : V → V → Prop
  parent : V → V
  adj_symm : ∀ {u v}, adj u v → adj v u
  adjacent_height : ∀ {u v}, adj u v → height u ≤ height v + 1 ∧ height v ≤ height u + 1

/-- A pure vertex has exactly one lower neighbor (its chosen parent) and
    has no horizontal neighbor. -/
def Pure (G : LayeredGraph V) (v : V) : Prop :=
  2 ≤ G.height v ∧
  (∀ u, G.adj u v → G.height u + 1 = G.height v → u = G.parent v) ∧
  (∀ u, G.adj u v → G.height u ≠ G.height v)

def TreeEdge (G : LayeredGraph V) (u v : V) : Prop :=
  G.parent u = v ∨ G.parent v = u

def CotreeEdge (G : LayeredGraph V) (u v : V) : Prop :=
  G.adj u v ∧ ¬ TreeEdge G u v

/-- Every cotree edge incident to a pure vertex goes strictly upward and
    ends at a non-pure vertex. In particular, pure vertices have no cotree
    edges to other pure vertices. -/
theorem cotree_from_pure_goes_to_nonpure_upper
    {V : Type} (G : LayeredGraph V) {u v : V}
    (hu : Pure G u) (he : CotreeEdge G u v) :
    G.height u + 1 = G.height v ∧ ¬ Pure G v := by
  rcases he with ⟨hadj, hnotTree⟩
  have hbound := G.adjacent_height hadj
  have hcases : G.height v + 1 = G.height u ∨
      G.height u = G.height v ∨ G.height u + 1 = G.height v := by omega
  rcases hcases with hdown | hsame | hup
  · have hparent : v = G.parent u := hu.2.1 v (G.adj_symm hadj) hdown
    exact False.elim (hnotTree (Or.inl hparent.symm))
  · exact False.elim (hu.2.2 v (G.adj_symm hadj) hsame.symm)
  · refine ⟨hup, ?_⟩
    intro hv
    have hparent : u = G.parent v := hv.2.1 u hadj hup
    exact hnotTree (Or.inr hparent.symm)

/-- A distance-code collision at one landmark costs two units of height slack
    whenever the first vertex is strictly higher. -/
theorem collision_forces_two_slack
    (hx hy dx dy hs : Nat)
    (hxy : hy < hx)
    (htriangle : hs <= hy + dy)
    (hcode : (Int.ofNat dx) - Int.ofNat hx = (Int.ofNat dy) - Int.ofNat hy) :
    hs + 2 <= hx + dx := by
  have htri0 : Int.ofNat hs <= Int.ofNat (hy + dy) := Int.ofNat_le.mpr htriangle
  have htri : Int.ofNat hs <= Int.ofNat hy + Int.ofNat dy := by
    simpa [Int.natCast_add] using htri0
  have hgap0 : Int.ofNat (hy + 1) <= Int.ofNat hx :=
    Int.ofNat_le.mpr (Nat.succ_le_of_lt hxy)
  have hgap : Int.ofNat hy + 1 <= Int.ofNat hx := by
    simpa [Int.natCast_succ] using hgap0
  have hsum : Int.ofNat hs + 2 <= Int.ofNat hx + Int.ofNat dx := by omega
  have hsum0 : Int.ofNat (hs + 2) <= Int.ofNat (hx + dx) := by
    simpa [Int.natCast_add] using hsum
  exact Int.ofNat_le.mp hsum0

/-- A slack-one support mark excludes collisions between different heights. -/
theorem support_height_collision_impossible
    (hx hy dx dy hs : Nat)
    (hxy : hy < hx)
    (htriangle : hs <= hy + dy)
    (hsupport : hx + dx <= hs + 1)
    (hcode : (Int.ofNat dx) - Int.ofNat hx = (Int.ofNat dy) - Int.ofNat hy) : False := by
  have h := collision_forces_two_slack hx hy dx dy hs hxy htriangle hcode
  omega

/-- A walk whose length exceeds its net height gain by at most one has
    no descending step and at most one horizontal step. -/
theorem path_slack_one_no_descent
    (up down horizontal delta : Nat)
    (hnet : up = delta + down)
    (hlen : up + down + horizontal <= delta + 1) :
    down = 0 ∧ horizontal <= 1 := by
  omega

/-- A walk whose length equals its net height gain consists only of rises. -/
theorem path_exact_height_gain_is_rising
    (up down horizontal delta : Nat)
    (hnet : up = delta + down)
    (hlen : up + down + horizontal = delta) :
    down = 0 ∧ horizontal = 0 := by
  omega

end Agent25
