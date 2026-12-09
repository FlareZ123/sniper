import Std

namespace MetricLaminar

/-- The properties of graph distance used below. `step` is the existence
    of the first edge of a shortest path; `parity` holds in bipartite graphs.
    We model edges by distance one. -/
structure GraphDist (V : Type) where
  d : V → V → Nat
  symm : ∀ a b, d a b = d b a
  zero : ∀ a b, d a b = 0 ↔ a = b
  tri : ∀ a b c, d a c ≤ d a b + d b c
  step : ∀ a b, a ≠ b → ∃ u, d a u = 1 ∧ d u b + 1 = d a b
  parity : ∀ x y v, d x y = 2 → d v x % 2 = d v y % 2

namespace GraphDist

variable {V : Type} (G : GraphDist V)

def Line (x y v : V) : Prop :=
  G.d x y = G.d x v + G.d v y ∨
  G.d x v = G.d x y + G.d y v ∨
  G.d y v = G.d x y + G.d x v

def Near (x y v : V) : Prop := G.d v x + 2 = G.d v y

def Mid (x y v : V) : Prop := G.d v x = 1 ∧ G.d v y = 1

def SameLine (x y z w : V) : Prop := ∀ v, G.Line x y v ↔ G.Line z w v

/-- A walk along distance-one edges that avoids a deleted vertex. -/
inductive Avoid (cut : V) : V → V → Prop where
  | here (a : V) (ha : a ≠ cut) : Avoid cut a a
  | next {a b c : V} (ha : a ≠ cut) (hab : G.d a b = 1)
      (rest : Avoid cut b c) : Avoid cut a c

def IsCut (x : V) : Prop := ∃ a b, a ≠ x ∧ b ≠ x ∧ ¬ G.Avoid x a b

def Contained (x y : V) : Prop := ∀ v, G.d x v = 1 → G.d y v = 1

theorem self_zero (a : V) : G.d a a = 0 := (G.zero a a).2 rfl

theorem line_partition {x y v : V} (h : G.d x y = 2) :
    G.Line x y v ↔ G.Near x y v ∨ G.Near y x v ∨ G.Mid x y v := by
  have p := G.symm x v
  have q := G.symm y v
  unfold Line Near Mid
  omega

theorem near_line {x y v : V} (h : G.d x y = 2) (hv : G.Near x y v) :
    G.Line x y v := (G.line_partition h).2 (Or.inl hv)

theorem outside_equal {x y v : V} (h : G.d x y = 2) (hv : ¬ G.Line x y v) :
    G.d v x = G.d v y := by
  have h₁ := G.tri v x y
  have h₂ := G.tri v y x
  have hs := G.symm x y
  have hp := G.parity x y v h
  have hn := mt (G.line_partition h).2 hv
  unfold Near Mid at hn
  omega

theorem adjacent_change {a b x : V} (h : G.d a b = 1) :
    G.d a x ≤ G.d b x + 1 ∧ G.d b x ≤ G.d a x + 1 := by
  have h₁ := G.tri a b x
  have h₂ := G.tri b a x
  have hs := G.symm b a
  omega

theorem near_step {x y v u : V} (h : G.d x y = 2)
    (hv : G.Near x y v) (he : G.d v u = 1)
    (hs : G.d u x + 1 = G.d v x) : G.Near x y u := by
  have h₁ := G.tri v u y
  have h₂ := G.tri u x y
  unfold Near at *
  omega

theorem no_opposite_edge {x y v u : V} (hv : G.Near x y v)
    (hu : G.Near y x u) (he : G.d v u = 1) : False := by
  have h₁ := G.adjacent_change (x := x) he
  have h₂ := G.adjacent_change (x := y) he
  unfold Near at *
  omega

theorem mid_edge_endpoint {x y v m : V} (_h : G.d x y = 2)
    (hv : G.Near x y v) (hm : G.Mid x y m) (he : G.d v m = 1) : v = x := by
  have h₁ := G.tri v m x
  have h₂ := G.tri v m y
  unfold Near at hv
  unfold Mid at hm
  apply (G.zero v x).1
  omega

theorem dist_to_mid {x y v m : V} (hv : G.Near x y v) (hm : G.Mid x y m) :
    G.d v m = G.d v x + 1 := by
  have h₁ := G.tri v m y
  have h₂ := G.tri v x m
  have hs := G.symm x m
  unfold Near at hv
  unfold Mid at hm
  omega

/-- For serially oriented equal distance-two lines, the near side of the
first pair is contained in the near side of the second. -/
theorem nested_near {x y z w : V} {a : Nat}
    (hxy : G.d x y = 2) (hzw : G.d z w = 2)
    (hxz : G.d x z = a+2) (hxw : G.d x w = a+4)
    (hyz : G.d y z = a) (hyw : G.d y w = a+2)
    (hl : G.SameLine x y z w) :
    ∀ v, G.Near x y v → G.Near z w v := by
  intro v
  -- induction on distance to x, following a shortest path
  have aux : ∀ n : Nat, ∀ v : V, G.d v x = n → G.Near x y v → G.Near z w v := by
    intro n
    induction n with
    | zero =>
      intro v hd hv
      have eq := (G.zero v x).1 hd
      subst v
      unfold Near
      omega
    | succ n ih =>
      intro v hd hv
      have hne : v ≠ x := by
        intro eq
        subst v
        have hz := G.self_zero x
        omega
      obtain ⟨u, heu, hdu⟩ := G.step v x hne
      have hu := G.near_step hxy hv heu hdu
      have hc := ih u (by omega) hu
      have vl : G.Line z w v := (hl v).1 (G.near_line hxy hv)
      rcases (G.line_partition hzw).1 vl with hcv | hdv | hmv
      · exact hcv
      · have her := G.symm u v
        exact False.elim (G.no_opposite_edge hc hdv (by omega))
      · -- Any midpoint of z,w is on the far side of x,y, impossible.
        have h₁ := G.tri x v w
        have h₂ := G.tri y z v
        have h₃ := G.symm x v
        have h₄ := G.symm y v
        have h₅ := G.symm z v
        unfold Near at hv
        unfold Mid at hmv
        omega
  exact aux (G.d v x) v rfl

/-- A shortest path to the near endpoint z stays in the common line.
Its first departure from A crosses a midpoint of x,y. -/
theorem serial_dist {x y z w : V} {a : Nat}
    (hxy : G.d x y = 2) (hzw : G.d z w = 2)
    (hxz : G.d x z = a+2) (hxw : G.d x w = a+4)
    (hyz : G.d y z = a) (hyw : G.d y w = a+2)
    (hl : G.SameLine x y z w) :
    ∀ v, G.Near x y v → G.d v z = G.d v x+a+2 := by
  intro v
  have aux : ∀ n : Nat, ∀ v : V, G.d v z = n → G.Near x y v → G.d v z = G.d v x+a+2 := by
    intro n
    induction n with
    | zero =>
      intro v hd hv
      have eq := (G.zero v z).1 hd
      subst v
      have hs := G.symm z x
      have ht := G.symm z y
      unfold Near at hv
      omega
    | succ n ih =>
      intro v hd hv
      have hne : v ≠ z := by
        intro eq
        subst v
        have hz := G.self_zero z
        omega
      obtain ⟨u, he, hu⟩ := G.step v z hne
      have hc := G.nested_near hxy hzw hxz hxw hyz hyw hl v hv
      have hcu := G.near_step hzw hc he hu
      have ul := (hl u).2 (G.near_line hzw hcu)
      rcases (G.line_partition hxy).1 ul with hau | hbu | hmu
      · have hih := ih u (by omega) hau
        have h₁ := G.tri v u x
        have h₂ := G.tri v x z
        omega
      · exact False.elim (G.no_opposite_edge hv hbu he)
      · have h₁ := G.dist_to_mid hv hmu
        have h₂ := G.tri x u z
        have h₃ := G.tri u y z
        have hs := G.symm x u
        unfold Mid at hmu
        omega
  exact aux (G.d v z) v rfl

theorem no_outside_edge {x y z w v u : V} {a : Nat}
    (hxy : G.d x y = 2) (hzw : G.d z w = 2)
    (hxz : G.d x z = a+2) (hxw : G.d x w = a+4)
    (hyz : G.d y z = a) (hyw : G.d y w = a+2)
    (hl : G.SameLine x y z w) (hv : G.Near x y v)
    (he : G.d v u = 1) (hout : ¬ G.Line x y u) : False := by
  have hC := G.nested_near hxy hzw hxz hxw hyz hyw hl v hv
  have hdist := G.serial_dist hxy hzw hxz hxw hyz hyw hl v hv
  have eq1 := G.outside_equal hxy hout
  have eq2 := G.outside_equal hzw (mt (hl u).2 hout)
  have t1 := G.adjacent_change (x := x) he
  have t2 := G.adjacent_change (x := y) he
  have t3 := G.adjacent_change (x := z) he
  have t4 := G.adjacent_change (x := w) he
  have t5 := G.tri u y z
  unfold Near at hv hC
  omega

theorem near_closed_away {x y z w v u : V} {a : Nat}
    (hxy : G.d x y = 2) (hzw : G.d z w = 2)
    (hxz : G.d x z = a+2) (hxw : G.d x w = a+4)
    (hyz : G.d y z = a) (hyw : G.d y w = a+2)
    (hl : G.SameLine x y z w) (hv : G.Near x y v)
    (hne : v ≠ x) (he : G.d v u = 1) : G.Near x y u := by
  by_cases hul : G.Line x y u
  · rcases (G.line_partition hxy).1 hul with h | h | h
    · exact h
    · exact False.elim (G.no_opposite_edge hv h he)
    · exact False.elim (hne (G.mid_edge_endpoint hxy hv h he))
  · exact False.elim (G.no_outside_edge hxy hzw hxz hxw hyz hyw hl hv he hul)

/-- The oriented core of the collision-separator lemma. -/
theorem serial_separator {x y z w : V} {a : Nat}
    (hxy : G.d x y = 2) (hzw : G.d z w = 2)
    (hxz : G.d x z = a+2) (hxw : G.d x w = a+4)
    (hyz : G.d y z = a) (hyw : G.d y w = a+2)
    (hl : G.SameLine x y z w) : G.IsCut x ∨ G.Contained x y := by
  classical
  by_cases hex : ∃ v, G.Near x y v ∧ v ≠ x
  · obtain ⟨v,hv,hne⟩ := hex
    left
    have hy : y ≠ x := by
      intro eq
      subst y
      have hz := G.self_zero x
      omega
    refine ⟨v,y,hne,hy,?_⟩
    intro walk
    have closed : ∀ {b c : V}, G.Avoid x b c → G.Near x y b → G.Near x y c := by
      intro b c walk
      induction walk with
      | here a ha => exact id
      | next ha hab rest ih =>
        intro hb
        exact ih (G.near_closed_away hxy hzw hxz hxw hyz hyw hl hb ha hab)
    have bad := closed walk hv
    have zy := G.self_zero y
    unfold Near at bad
    omega
  · right
    intro v hv
    have hne : v ≠ x := by
      intro eq
      subst v
      have hz := G.self_zero x
      omega
    have hvs := G.symm v x
    have hdy := G.tri v x y
    have hp := G.parity x y v hxy
    have hnv : ¬ G.Near x y v := by
      intro hn
      exact hex ⟨v,hn,hne⟩
    unfold Near at hnv
    have hys := G.symm y v
    omega

theorem line_swap {x y v : V} : G.Line x y v ↔ G.Line y x v := by
  have p := G.symm x y
  have q := G.symm x v
  have r := G.symm y v
  unfold Line
  omega

theorem endpoint_left (x y : V) : G.Line x y x := by
  have h := G.self_zero x
  unfold Line
  omega

theorem endpoint_right (x y : V) : G.Line x y y := by
  have h := G.self_zero y
  unfold Line
  omega

theorem swap_first {x y z w : V} (h : G.SameLine x y z w) : G.SameLine y x z w := by
  intro v
  exact G.line_swap.trans (h v)

theorem swap_second {x y z w : V} (h : G.SameLine x y z w) : G.SameLine x y w z := by
  intro v
  exact (h v).trans G.line_swap

theorem cross_diff {x y v : V} (hxy : G.d x y = 2) (hl : G.Line x y v)
    (hn : G.d v x ≠ 1) : G.d v x+2 = G.d v y ∨ G.d v y+2 = G.d v x := by
  have hp := (G.line_partition hxy).1 hl
  unfold Near Mid at hp
  omega

/-- The arithmetic classification of the cross-distance matrix. -/
theorem matrix_shapes (a b c d : Nat)
    (h1 : a+2=b ∨ b+2=a) (h2 : c+2=d ∨ d+2=c)
    (h3 : a+2=c ∨ c+2=a) (h4 : b+2=d ∨ d+2=b)
    (hn : ¬(a=d ∧ b=c)) :
    (a=c+2 ∧ b=c+4 ∧ d=c+2) ∨
    (c=a+2 ∧ d=a+4 ∧ b=a+2) ∨
    (b=d+2 ∧ a=d+4 ∧ c=d+2) ∨
    (d=b+2 ∧ c=b+4 ∧ a=b+2) := by omega

/-- The full collision lemma: no orientation or distinctness of all four
vertices is assumed; the two unordered generator pairs must differ. -/
theorem collision_separator {x y z w : V}
    (hxy : G.d x y = 2) (hzw : G.d z w = 2)
    (hl : G.SameLine x y z w)
    (ind1 : G.d x z ≠ 1) (ind2 : G.d x w ≠ 1)
    (ind3 : G.d y z ≠ 1) (ind4 : G.d y w ≠ 1)
    (diff1 : ¬(x=z ∧ y=w)) (diff2 : ¬(x=w ∧ y=z)) :
    G.IsCut x ∨ G.Contained x y ∨ G.IsCut y ∨ G.Contained y x := by
  have hzx := G.symm z x
  have hzy := G.symm z y
  have hwx := G.symm w x
  have hwy := G.symm w y
  have hrow1 := G.cross_diff hzw ((hl x).1 (G.endpoint_left x y)) ind1
  have hrow2 := G.cross_diff hzw ((hl y).1 (G.endpoint_right x y)) ind3
  have hcol1 : G.d x z+2=G.d y z ∨ G.d y z+2=G.d x z := by
    have h := G.cross_diff hxy ((hl z).2 (G.endpoint_left z w)) (by omega)
    omega
  have hcol2 : G.d x w+2=G.d y w ∨ G.d y w+2=G.d x w := by
    have h := G.cross_diff hxy ((hl w).2 (G.endpoint_right z w)) (by omega)
    omega
  have nonparallel : ¬ (G.d x z=G.d y w ∧ G.d x w=G.d y z) := by
    intro hp
    have ha : G.d x z ≥ 2 := by
      by_cases hz : G.d x z=0
      · have hw : G.d y w=0 := by omega
        exact False.elim (diff1 ⟨(G.zero x z).1 hz,(G.zero y w).1 hw⟩)
      · omega
    have hb : G.d x w ≥ 2 := by
      by_cases hz : G.d x w=0
      · have hw : G.d y z=0 := by omega
        exact False.elim (diff2 ⟨(G.zero x w).1 hz,(G.zero y z).1 hw⟩)
      · omega
    have hne : x ≠ y := by
      intro eq
      subst y
      have hz := G.self_zero x
      omega
    obtain ⟨m,hmx,hmy⟩ := G.step x y hne
    have hmx' := G.symm m x
    have hm : G.Mid x y m := by unfold Mid; omega
    have hml := (hl m).1 ((G.line_partition hxy).2 (Or.inr (Or.inr hm)))
    have t1 := G.adjacent_change (x := z) hmx
    have t2 := G.adjacent_change (x := w) hmx
    have t3 := G.adjacent_change (x := z) (show G.d m y=1 by omega)
    have t4 := G.adjacent_change (x := w) (show G.d m y=1 by omega)
    have h := (G.line_partition hzw).1 hml
    unfold Near Mid at h
    omega
  have h := matrix_shapes (G.d x z) (G.d x w) (G.d y z) (G.d y w)
    hrow1 hrow2 hcol1 hcol2 nonparallel
  rcases h with ⟨h1,h2,h3⟩ | ⟨h1,h2,h3⟩ | ⟨h1,h2,h3⟩ | ⟨h1,h2,h3⟩
  · rcases G.serial_separator hxy hzw h1 h2 rfl h3 hl with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · rcases G.serial_separator (show G.d y x=2 by rw [G.symm y x]; exact hxy)
        hzw h1 h2 rfl h3 (G.swap_first hl) with h | h
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr h))
  · rcases G.serial_separator hxy (show G.d w z=2 by rw [G.symm w z]; exact hzw)
        h1 h2 rfl h3 (G.swap_second hl) with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · rcases G.serial_separator (show G.d y x=2 by rw [G.symm y x]; exact hxy)
        (show G.d w z=2 by rw [G.symm w z]; exact hzw)
        h1 h2 rfl h3 (G.swap_second (G.swap_first hl)) with h | h
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr h))

#print axioms collision_separator
end GraphDist
end MetricLaminar
