import CubicTriangle19

namespace CubicTriangle19

variable {V : Type} (G : Geo V)

structure AdjPair (G : Geo V) where
  a : V
  b : V
  c : V
  u : V
  v : V
  w : V
  ab : G.adj a b
  ac : G.adj a c
  bc : G.adj b c
  uv : G.adj u v
  uw : G.adj u w
  vw : G.adj v w
  au : G.adj a u
  ub : u ≠ b
  uc : u ≠ c
  av : a ≠ v
  aw : a ≠ w

namespace AdjPair

variable {G : Geo V} (P : AdjPair G)

def swap : AdjPair G where
  a := P.u; b := P.v; c := P.w
  u := P.a; v := P.b; w := P.c
  ab := P.uv; ac := P.uw; bc := P.vw
  uv := P.ab; uw := P.ac; vw := P.bc
  au := G.adjSym P.au
  ub := P.av; uc := P.aw; av := P.ub; aw := P.uc

theorem edgeNe {x y : V} (h : G.adj x y) : x ≠ y := by
  intro hxy
  have hd := G.edge h
  have hz := (G.zero x y).2 hxy
  omega

-- Sector/E paths to the bridge port enter it via the opposite bridge port.
theorem gate (x : V) (hne : x ≠ P.a)
    (hx : E G P.a P.b P.c x ∨ S G P.a P.b P.c x) :
    G.d x P.a = G.d x P.u + 1 := by
  have hpos : 0 < G.d P.a x := by
    by_cases hz : G.d P.a x = 0
    · exact False.elim (hne ((G.zero P.a x).1 hz).symm)
    · omega
  obtain ⟨p,hp,hpd⟩ := G.pred P.a x hpos
  have hc := G.degree P.ab P.ac P.au hp (edgeNe P.bc) (Ne.symm P.ub) (Ne.symm P.uc)
  have hs0 := G.sym P.a x
  have hs1 := G.sym P.b x
  have hs2 := G.sym P.c x
  have hs3 := G.sym P.u x
  rcases hc with h|h|h
  · subst p; rcases hx with h|h <;> simp only [E, S] at h <;> omega
  · subst p; rcases hx with h|h <;> simp only [E, S] at h <;> omega
  · subst p; omega

-- Points lying on the two non-bridge sectors have equal depths.
theorem equalDepth {x : V} (hx : S G P.b P.a P.c x)
    (hy : S G P.v P.u P.w x) : G.d x P.b = G.d x P.v := by
  have hl := edgeLipTarget G P.au x
  have hr := edgeLipTarget G (G.adjSym P.au) x
  have ha := G.sym P.a x
  have hb := G.sym P.b x
  have hu := G.sym P.u x
  have hv := G.sym P.v x
  unfold S at hx hy
  by_cases hn : G.d x P.b = G.d x P.v
  · exact hn
  exfalso
  rcases Nat.lt_or_gt_of_ne hn with h|h
  · have h1 : G.d P.a x + 1 = G.d P.u x := by omega
    have h2 : G.d P.v x + 1 = G.d P.u x := by omega
    have he := G.unique (G.adjSym P.au) P.uv h1 h2
    exact P.av he
  · have h1 : G.d P.u x + 1 = G.d P.a x := by omega
    have h2 : G.d P.b x + 1 = G.d P.a x := by omega
    have he := G.unique P.au P.ab h1 h2
    exact P.ub he

def swapLeft : AdjPair G where
  a := P.a; b := P.c; c := P.b
  u := P.u; v := P.v; w := P.w
  ab := P.ac; ac := P.ab; bc := G.adjSym P.bc
  uv := P.uv; uw := P.uw; vw := P.vw
  au := P.au; ub := P.uc; uc := P.ub; av := P.av; aw := P.aw

def swapRight : AdjPair G where
  a := P.a; b := P.b; c := P.c
  u := P.u; v := P.w; w := P.v
  ab := P.ab; ac := P.ac; bc := P.bc
  uv := P.uw; uw := P.uv; vw := G.adjSym P.vw
  au := P.au; ub := P.ub; uc := P.uc; av := P.aw; aw := P.av

-- Junction sets of adjacent triangles are disjoint.
theorem disjointJunction {x : V} (hx : E G P.a P.b P.c x)
    (hy : E G P.u P.v P.w x) : False := by
  have hneA : x ≠ P.a := by
    intro h; have hp := Epos G P.ab hx
    have hz := (G.zero x P.a).2 h; omega
  have hneU : x ≠ P.u := by
    intro h; have hp := Epos G P.uv hy
    have hz := (G.zero x P.u).2 h; omega
  have h1 := P.gate x hneA (Or.inl hx)
  have h2 := P.swap.gate x hneU (Or.inl hy)
  dsimp [swap] at h2
  omega

-- An X junction is in one of the two non-bridge sectors of Y.
theorem junctionOpposite {x : V} (hx : E G P.a P.b P.c x)
    (hneU : x ≠ P.u) :
    (S G P.v P.u P.w x ∨ S G P.w P.u P.v x) ∧ G.d x P.a = G.d x P.u + 1 := by
  have hneA : x ≠ P.a := by
    intro h; have hp := Epos G P.ab hx
    have hz := (G.zero x P.a).2 h; omega
  have h1 := P.gate x hneA (Or.inl hx)
  refine ⟨?_,h1⟩
  rcases profile G P.uv P.uw P.vw x with h|h|h|h
  · exact False.elim (P.disjointJunction hx h)
  · have h2 := P.swap.gate x hneU (Or.inr h)
    dsimp [swap] at h2
    omega
  · exact Or.inl h
  · exact Or.inr h

-- Predecessor of a vertex in a sector stays in that sector.
theorem sectorPredecessor {x p a b c : V} (hab : G.adj a b) (hac : G.adj a c)
    (hx : S G a b c x) (hp : G.adj x p) (hpa : G.d p a + 1 = G.d x a) :
    S G a b c p := by
  have h1 := G.lip hp b
  have h2 := G.lip hp c
  have h3 := edgeLipTarget G (G.adjSym hab) p
  have h4 := edgeLipTarget G (G.adjSym hac) p
  unfold S at hx ⊢
  omega

-- Every neighbour of an X-junction in a non-bridge X-sector is
-- in an equal-depth cell, with a unique predecessor in E_Y.
theorem pairedJunction {e r : V}
    (he : E G P.a P.b P.c e) (hey : S G P.v P.u P.w e)
    (hd : 3 ≤ G.d e P.a)
    (her : G.adj e r) (hr : S G P.b P.a P.c r)
    (hrd : G.d r P.b + 1 = G.d e P.a) :
    S G P.v P.u P.w r ∧ G.d r P.b = G.d r P.v ∧
    ∃ f, G.adj r f ∧ E G P.u P.v P.w f ∧ S G P.b P.a P.c f ∧
      G.d f P.u = G.d e P.a ∧ G.d f P.b + 1 = G.d r P.b := by
  have hneE : e ≠ P.a := by
    intro h; have hz := (G.zero e P.a).2 h; omega
  have hgate := P.gate e hneE (Or.inl he)
  have hneR : r ≠ P.u := by
    intro h; have hz := G.edge (G.adjSym P.au)
    rw [← h] at hz
    unfold S at hr
    omega
  have hry : S G P.v P.u P.w r := by
    rcases profile G P.uv P.uw P.vw r with h|h|h|h
    · have h2 := P.swap.gate r hneR (Or.inl h)
      dsimp [swap] at h2
      have hl := G.lip (G.adjSym her) P.u
      unfold S at hr
      omega
    · have h2 := P.swap.gate r hneR (Or.inr h)
      dsimp [swap] at h2
      have hl := G.lip (G.adjSym her) P.u
      unfold S at hr
      omega
    · exact h
    · have h' : S G P.v P.w P.u e := ⟨hey.2,hey.1⟩
      have h'' : S G P.w P.v P.u r := ⟨h.2,h.1⟩
      have hev := (sectorCross G P.vw h' h'' her).1
      have hz := (G.zero e P.v).2 hev
      unfold S at hey
      omega
  have heq := P.equalDepth hr hry
  refine ⟨hry,heq,?_⟩
  obtain ⟨f,hf,hfb⟩ := G.pred r P.b (by omega)
  have hfx := sectorPredecessor (G.adjSym P.ab) P.bc hr hf hfb
  have hneF : f ≠ P.u := by
    intro h; have hz := G.edge (G.adjSym P.au)
    rw [← h] at hz
    unfold S at hfx
    omega
  have hfy : E G P.u P.v P.w f := by
    rcases profile G P.uv P.uw P.vw f with h|h|h|h
    · exact h
    · have h' : S G P.v P.u P.w r := hry
      have he := (sectorCross G P.uv h h' (G.adjSym hf)).2
      have hz := (G.zero r P.v).2 he
      omega
    · have heqf := P.equalDepth hfx h
      have hpredE : G.d e P.v + 1 = G.d r P.v := by
        unfold S at hey
        omega
      have hpredF : G.d f P.v + 1 = G.d r P.v := by omega
      have hfe := G.unique hf (G.adjSym her) hpredF hpredE
      subst f
      unfold E at he
      omega
    · have h' : S G P.v P.w P.u r := ⟨hry.2,hry.1⟩
      have h'' : S G P.w P.v P.u f := ⟨h.2,h.1⟩
      have he := (sectorCross G P.vw h' h'' hf).1
      have hz := (G.zero r P.v).2 he
      omega
  have hg := P.swap.gate f hneF (Or.inl hfy)
  dsimp [swap] at hg
  unfold S at hfx
  exact ⟨f,hf,hfy,hfx,(by omega),hfb⟩

#print axioms gate
#print axioms equalDepth
#print axioms disjointJunction
#print axioms junctionOpposite
#print axioms sectorPredecessor
#print axioms pairedJunction

end AdjPair
end CubicTriangle19
