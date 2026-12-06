import Std

namespace CubicTriangle19

-- A graph-distance interface: in an undirected connected geodetic graph,
-- the predecessor conditions are exactly the existence and uniqueness of
-- the first edge of the shortest path to the target.
structure Geo (V : Type) where
  adj : V → V → Prop
  d : V → V → Nat
  sym : ∀ x y, d x y = d y x
  zero : ∀ x y, d x y = 0 ↔ x = y
  adjSym : ∀ {x y}, adj x y → adj y x
  edge : ∀ {x y}, adj x y → d x y = 1
  lip : ∀ {x y}, adj x y → ∀ z, d x z ≤ d y z + 1
  pred : ∀ x y, 0 < d x y → ∃ p, adj x p ∧ d p y + 1 = d x y
  unique : ∀ {x p q y}, adj x p → adj x q →
    d p y + 1 = d x y → d q y + 1 = d x y → p = q
  degree : ∀ {x p q r y}, adj x p → adj x q → adj x r → adj x y →
    p ≠ q → p ≠ r → q ≠ r → y = p ∨ y = q ∨ y = r

variable {V : Type} (G : Geo V)

def E (a b c x : V) : Prop := G.d x a = G.d x b ∧ G.d x a = G.d x c

def S (a b c x : V) : Prop := G.d x b = G.d x a + 1 ∧ G.d x c = G.d x a + 1

theorem edgeLipTarget {a b : V} (hab : G.adj a b) (x : V) :
    G.d x a ≤ G.d x b + 1 := by
  rw [G.sym x a, G.sym x b]
  exact G.lip hab x

theorem noTwoMin {a b c x : V} (hab : G.adj a b)
    (hac : G.adj a c) (hbc : G.adj b c) :
    ¬ (G.d x a = G.d x b ∧ G.d x c = G.d x a + 1) := by
  intro h
  have hca : G.adj c a := G.adjSym hac
  have hcb : G.adj c b := G.adjSym hbc
  have ha : G.d a x + 1 = G.d c x := by rw [G.sym a x, G.sym c x]; omega
  have hb : G.d b x + 1 = G.d c x := by rw [G.sym b x, G.sym c x]; omega
  have heq : a = b := G.unique hca hcb ha hb
  have hn := G.edge hab
  have hz : G.d a b = 0 := (G.zero a b).2 heq
  omega

theorem profile {a b c : V} (hab : G.adj a b)
    (hac : G.adj a c) (hbc : G.adj b c) (x : V) :
    E G a b c x ∨ S G a b c x ∨ S G b a c x ∨ S G c a b x := by
  have h01 := edgeLipTarget G hab x
  have h10 := edgeLipTarget G (G.adjSym hab) x
  have h02 := edgeLipTarget G hac x
  have h20 := edgeLipTarget G (G.adjSym hac) x
  have h12 := edgeLipTarget G hbc x
  have h21 := edgeLipTarget G (G.adjSym hbc) x
  have n01 := noTwoMin G hab hac hbc (x := x)
  have n02 := noTwoMin G hac hab (G.adjSym hbc) (x := x)
  have n12 := noTwoMin G hbc (G.adjSym hab) (G.adjSym hac) (x := x)
  unfold E S
  omega

theorem Epos {a b c x : V} (hab : G.adj a b) (he : E G a b c x) :
    0 < G.d x a := by
  unfold E at he
  by_cases hz : G.d x a = 0
  · have hxb := (G.zero x a).1 hz
    subst x
    have hn := G.edge hab
    omega
  · omega

theorem predecessorSector {a b c x p : V} (hab : G.adj a b)
    (hac : G.adj a c) (hbc : G.adj b c) (he : E G a b c x)
    (hp : G.adj x p) (hpa : G.d p a + 1 = G.d x a)
    (hne : ¬ E G a b c p) : S G a b c p := by
  have hpb := G.lip hp b
  have hpc := G.lip hp c
  rcases profile G hab hac hbc p with h|h|h|h
  · exact False.elim (hne h)
  · exact h
  · unfold E at he
    unfold S at h
    omega
  · unfold E at he
    unfold S at h
    omega

-- Universal junction theorem for any triangle of a subcubic geodetic graph.
-- All three predecessors exist, lie in different sectors, and exhaust neighbors.
theorem junction {a b c : V} (hab : G.adj a b) (hac : G.adj a c)
    (hbc : G.adj b c) (x : V) (he : E G a b c x) :
    ∃ p q r, G.adj x p ∧ G.adj x q ∧ G.adj x r ∧
      S G a b c p ∧ S G b a c q ∧ S G c a b r ∧
      G.d p a + 1 = G.d x a ∧ G.d q b + 1 = G.d x b ∧
      G.d r c + 1 = G.d x c ∧
      (∀ y, G.adj x y → y = p ∨ y = q ∨ y = r) := by
  generalize hn : G.d x a = n
  induction n using Nat.strongRecOn generalizing x with
  | ind n ih =>
    have heq := he
    unfold E at heq
    have hpos := Epos G hab he
    obtain ⟨p,hp,hpa⟩ := G.pred x a hpos
    obtain ⟨q,hq,hqb⟩ := G.pred x b (by omega)
    obtain ⟨r,hr,hrc⟩ := G.pred x c (by omega)
    -- An equidistant predecessor would, by induction, have only sector neighbors.
    have notEPred : ∀ z, G.adj x z → G.d z a < n → ¬ E G a b c z := by
      intro z hxz hza hz
      obtain ⟨u,v,w,_,_,_,hu,hv,hw,_,_,_,hcover⟩ := ih (G.d z a) hza z hz rfl
      rcases hcover x (G.adjSym hxz) with h|h|h
      · subst u; unfold S at hu; omega
      · subst v; unfold S at hv; omega
      · subst w; unfold S at hw; omega
    have hnp := notEPred p hp (by omega)
    have hnq : ¬ E G a b c q := by
      intro heq'
      have hn' := heq'
      unfold E at hn'
      exact notEPred q hq (by omega) heq'
    have hnr : ¬ E G a b c r := by
      intro her
      have hn' := her
      unfold E at hn'
      exact notEPred r hr (by omega) her
    have hsp := predecessorSector G hab hac hbc he hp hpa hnp
    have hsq : S G b a c q := predecessorSector G (G.adjSym hab) hbc hac
      (by unfold E; omega) hq hqb (by intro h; unfold E at h; exact hnq (by unfold E; omega))
    have hsr : S G c a b r := predecessorSector G (G.adjSym hac) (G.adjSym hbc) hab
      (by unfold E; omega) hr hrc (by intro h; unfold E at h; exact hnr (by unfold E; omega))
    have hpq : p ≠ q := by intro h; subst q; unfold S at hsp hsq; omega
    have hpr : p ≠ r := by intro h; subst r; unfold S at hsp hsr; omega
    have hqr : q ≠ r := by intro h; subst r; unfold S at hsq hsr; omega
    exact ⟨p,q,r,hp,hq,hr,hsp,hsq,hsr,(by omega),hqb,hrc,
      fun y hy => G.degree hp hq hr hy hpq hpr hqr⟩

theorem independentE {a b c x y : V} (hab : G.adj a b) (hac : G.adj a c)
    (hbc : G.adj b c) (hx : E G a b c x) (hy : E G a b c y) :
    ¬ G.adj x y := by
  intro hxy
  obtain ⟨p,q,r,_,_,_,hp,hq,hr,_,_,_,hc⟩ := junction G hab hac hbc x hx
  rcases hc y hxy with h|h|h
  · subst p; unfold E at hy; unfold S at hp; omega
  · subst q; unfold E at hy; unfold S at hq; omega
  · subst r; unfold E at hy; unfold S at hr; omega

-- An edge between two different nearest sectors is necessarily the edge
-- between the respective triangle roots.
theorem sectorCross {a b c x y : V} (hab : G.adj a b)
    (hx : S G a b c x) (hy : S G b a c y) (hxy : G.adj x y) :
    x = a ∧ y = b := by
  have h1 := G.lip hxy a
  have h2 := G.lip hxy b
  have h3 := G.lip (G.adjSym hxy) a
  have h4 := G.lip (G.adjSym hxy) b
  unfold S at hx hy
  have hsame : G.d x a = G.d y b := by omega
  -- A predecessor from x to b is x->y, and one from b to x is b->a.
  -- If x!=a, the path from x to a then to b is different from x->y.
  by_cases hxa : x = a
  · subst x
    have hzero := (G.zero a a).2 rfl
    exact ⟨rfl,(G.zero y b).1 (by omega)⟩
  · have hpos : 0 < G.d x a := by
      by_cases hz : G.d x a = 0
      · exact False.elim (hxa ((G.zero x a).1 hz))
      · omega
    obtain ⟨p,hp,hpa⟩ := G.pred x a hpos
    have hpblo := G.lip hxy b
    have hpbup := edgeLipTarget G (G.adjSym hab) p
    have hpbd : G.d p b + 1 = G.d x b := by
      have h := G.lip hp b
      omega
    have hyd : G.d y b + 1 = G.d x b := by omega
    have hpyeq := G.unique hp hxy hpbd hyd
    subst p
    omega

-- A vertex equidistant from a triangle can itself lie on a triangle only
-- at depth one, in which case all four vertices form K4.
theorem equiTriangleDepthOne {a b c x y z : V} (hab : G.adj a b)
    (hac : G.adj a c) (hbc : G.adj b c) (he : E G a b c x)
    (hxy : G.adj x y) (hxz : G.adj x z) (hyz : G.adj y z) : G.d x a = 1 := by
  obtain ⟨p,q,r,hp,hq,hr,hsp,hsq,hsr,_,_,_,hc⟩ := junction G hab hac hbc x he
  have hpq : G.adj p q → G.d x a = 1 := by
    intro h
    have hpa := (sectorCross G hab hsp hsq h).1
    rw [← hpa]
    exact G.edge hp
  have hpr : G.adj p r → G.d x a = 1 := by
    intro h
    have hsp' : S G a c b p := ⟨hsp.2,hsp.1⟩
    have hpa := (sectorCross G hac hsp' hsr h).1
    rw [← hpa]
    exact G.edge hp
  have hqr : G.adj q r → G.d x a = 1 := by
    intro h
    have hsq' : S G b c a q := ⟨hsq.2,hsq.1⟩
    have hsr' : S G c b a r := ⟨hsr.2,hsr.1⟩
    have hqb := (sectorCross G hbc hsq' hsr' h).1
    have hd := G.edge hq
    unfold E at he
    rw [hqb] at hd
    omega
  have hloop : ∀ t, ¬ G.adj t t := by
    intro t ht
    have h1 := G.edge ht
    have h0 := (G.zero t t).2 rfl
    omega
  rcases hc y hxy with hy|hy|hy <;> rcases hc z hxz with hz|hz|hz <;> subst y <;> subst z
  · exact False.elim (hloop p hyz)
  · exact hpq hyz
  · exact hpr hyz
  · exact hpq (G.adjSym hyz)
  · exact False.elim (hloop q hyz)
  · exact hqr hyz
  · exact hpr (G.adjSym hyz)
  · exact hqr (G.adjSym hyz)
  · exact False.elim (hloop r hyz)

theorem distOneAdj {x y : V} (h : G.d x y = 1) : G.adj x y := by
  obtain ⟨p,hp,hd⟩ := G.pred x y (by omega)
  have heq : p = y := (G.zero p y).1 (by omega)
  simpa [heq] using hp

theorem trianglePairMatrix {a b c u v w : V}
    (hu : S G a b c u) (hv : S G a b c v) (hw : S G a b c w)
    (ha : S G u v w a) (hb : S G u v w b) (hc : S G u v w c) :
    G.d a v = G.d a u + 1 ∧ G.d a w = G.d a u + 1 ∧
    G.d b u = G.d a u + 1 ∧ G.d c u = G.d a u + 1 ∧
    G.d b v = G.d a u + 2 ∧ G.d b w = G.d a u + 2 ∧
    G.d c v = G.d a u + 2 ∧ G.d c w = G.d a u + 2 := by
  have h1 := G.sym u a
  have h2 := G.sym u b
  have h3 := G.sym u c
  unfold S at hu hv hw ha hb hc
  omega

#print axioms profile
#print axioms junction
#print axioms independentE
#print axioms sectorCross
#print axioms equiTriangleDepthOne
#print axioms distOneAdj
#print axioms trianglePairMatrix
end CubicTriangle19
