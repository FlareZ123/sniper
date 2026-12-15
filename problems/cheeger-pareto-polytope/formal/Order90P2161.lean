import Std

/-! Arithmetic core of the analytic P21/(2+4,2+4,2+4) classification.
    The graph-to-cut and support/topology arguments are in the manuscript.
    All variables in the statements below are exact natural-number counts. -/
set_option linter.unusedVariables false
set_option maxHeartbeats 5000000

namespace CheegerP21Agent61

structure Row where
  eps : Nat
  a : Nat
  b : Nat
  c : Nat
  q : Nat
  d : Nat

-- Removing one P vertex and adding two size-two Q components:
-- boundary = 17 + eps - 2*q + 2*(a+b), before the factor two.
theorem complement_bound (eps q a b : Nat) (he : eps ≤ 1)
    (hcut : 33 + 4*q ≤ 34 + 2*eps + 4*(a+b)) :
    q ≤ a+b := by omega

theorem sum_map_add {α : Type} (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    omega

theorem sum_map_le {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, f y ≤ g y := by
      intro y hy
      exact h y (by simp [hy])
    have hs := ih ht
    simp only [List.map_cons, List.sum_cons]
    omega

theorem pointwise_eq_of_sum_eq {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x)
    (hs : (xs.map f).sum = (xs.map g).sum) :
    ∀ x ∈ xs, f x = g x := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ y ∈ xs, f y ≤ g y := by
      intro y hy
      exact h y (by simp [hy])
    have hle := sum_map_le xs f g ht
    simp only [List.map_cons, List.sum_cons] at hs
    have hae : f a = g a := by omega
    have hse : (xs.map f).sum = (xs.map g).sum := by omega
    intro x hx
    rcases List.mem_cons.mp hx with he | hm
    · subst x
      exact hae
    · exact ih ht hse x hm

-- The three small components each have 3 ports in total.
-- The corresponding large components each have 6 ports.
-- Each row's common large-component count is q.
theorem saturated_rows (xs : List Row)
    (ha : (xs.map Row.a).sum = 3)
    (hb : (xs.map Row.b).sum = 3)
    (hc : (xs.map Row.c).sum = 3)
    (hq : (xs.map Row.q).sum = 6)
    (h : ∀ x ∈ xs,
      x.eps ≤ 1 ∧
      33 + 4*x.q ≤ 34 + 2*x.eps + 4*(x.a+x.b) ∧
      33 + 4*x.q ≤ 34 + 2*x.eps + 4*(x.a+x.c) ∧
      33 + 4*x.q ≤ 34 + 2*x.eps + 4*(x.b+x.c)) :
    ∀ x ∈ xs, x.a = x.b ∧ x.b = x.c ∧ x.q = 2*x.a := by
  have hab : (xs.map (fun x => x.a+x.b)).sum = 6 := by
    rw [sum_map_add xs Row.a Row.b, ha, hb]
  have hac : (xs.map (fun x => x.a+x.c)).sum = 6 := by
    rw [sum_map_add xs Row.a Row.c, ha, hc]
  have hbc : (xs.map (fun x => x.b+x.c)).sum = 6 := by
    rw [sum_map_add xs Row.b Row.c, hb, hc]
  have h1 := pointwise_eq_of_sum_eq xs Row.q (fun x => x.a+x.b)
    (fun x hx => complement_bound x.eps x.q x.a x.b (h x hx).1 (h x hx).2.1)
    (hq.trans hab.symm)
  have h2 := pointwise_eq_of_sum_eq xs Row.q (fun x => x.a+x.c)
    (fun x hx => complement_bound x.eps x.q x.a x.c (h x hx).1 (h x hx).2.2.1)
    (hq.trans hac.symm)
  have h3 := pointwise_eq_of_sum_eq xs Row.q (fun x => x.b+x.c)
    (fun x hx => complement_bound x.eps x.q x.b x.c (h x hx).1 (h x hx).2.2.2)
    (hq.trans hbc.symm)
  intro x hx
  have e1 := h1 x hx
  have e2 := h2 x hx
  have e3 := h3 x hx
  omega

theorem saturated_degree_binary (eps t d : Nat)
    (hd : d = 2 + eps + 5*t) (hmax : d ≤ 11) : t ≤ 1 := by omega

-- x = number of active odd vertices; 6+x zeros, x high vertices,
-- and 6-2*x low positives with at most one zero neighbour each.
theorem active_overlap (x : Nat) (hx : x ≤ 3)
    (h : 2*(6+x) ≤ x*(6+x)+(6-2*x)) : 2 ≤ x := by
  have cases : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by omega
  rcases cases with h0 | h1 | h2 | h3 <;> subst x <;> omega

-- Literal final 7-vertex cut, plus 8 Q vertices.
theorem saturated_cut_contradiction
    (h : 3*7 ≤ 2*(8+9-2*4 : Nat)) : False := by omega

-- Fixed three-vertex support; the unique odd vertex has degree 3
-- and two edges to the high roots. With 9 zero vertices:
-- number z of degree-3 zeros plus the core edge count = 3.
theorem triangle_core_cases (z e : Nat) (he : 2 ≤ e)
    (hsum : z + e = 3) : (z = 0 ∧ e = 3) ∨ (z = 1 ∧ e = 2) := by omega

-- If all ports of a degree-10 root are 4 per Q, two small components
-- capturing 2 violate the size-11 complement cut; two capturing 1
-- violate its size-7 cut with the two large components.
theorem triangle_root_impossible
    (p0 p1 p2 : Nat)
    (h0 : 1 ≤ p0 ∧ p0 ≤ 2)
    (h1 : 1 ≤ p1 ∧ p1 ≤ 2)
    (h2 : 1 ≤ p2 ∧ p2 ≤ 2)
    (small01 : 33+4*(p0+p1) ≤ 46)
    (small02 : 33+4*(p0+p2) ≤ 46)
    (small12 : 33+4*(p1+p2) ≤ 46)
    (large01 : 21+4*(8-p0-p1) ≤ 44)
    (large02 : 21+4*(8-p0-p2) ≤ 44)
    (large12 : 21+4*(8-p1-p2) ≤ 44) : False := by omega

-- One zero has degree 3 and a large-component port into each Q.
-- Each size-2 component sends its 3 ports to the two degree-10 roots.
-- For each root at most one of its small components may have count 1.
theorem shared_small_impossible (a0 a1 a2 b0 b1 b2 : Nat)
    (ha0 : 1 ≤ a0 ∧ a0 ≤ 2) (ha1 : 1 ≤ a1 ∧ a1 ≤ 2)
    (ha2 : 1 ≤ a2 ∧ a2 ≤ 2) (hb0 : 1 ≤ b0 ∧ b0 ≤ 2)
    (hb1 : 1 ≤ b1 ∧ b1 ≤ 2) (hb2 : 1 ≤ b2 ∧ b2 ≤ 2)
    (hs0 : a0+b0=3) (hs1 : a1+b1=3) (hs2 : a2+b2=3)
    (hA01 : 21+4*(8-a0-a1) ≤ 44)
    (hA02 : 21+4*(8-a0-a2) ≤ 44)
    (hA12 : 21+4*(8-a1-a2) ≤ 44)
    (hB01 : 21+4*(8-b0-b1) ≤ 44)
    (hB02 : 21+4*(8-b0-b2) ≤ 44)
    (hB12 : 21+4*(8-b1-b2) ≤ 44) : False := by omega

private theorem total_cases (a b c R : Nat)
    (ha : 3≤a) (hb : 3≤b) (hc : 3≤c)
    (hs : R=a+b+c) (hm : R≤13) :
    R=9 ∨ R=10 ∨ R=11 ∨ R=12 ∨ R=13 := by omega

private theorem no9 (a b : Nat) (ha : 1≤a) (hb : 1≤b)
    (h : 33+4*(a+b)≤22+2*9) : False := by omega

private theorem no10 (a b c : Nat) (hs : 10=a+b+c)
    (ha : 2*a+3≤10) (hb : 2*b+3≤10) (hc : 2*c+3≤10) :
    False := by omega

private theorem small11 (a b : Nat) (ha : 1≤a) (hb : 1≤b)
    (h : 33+4*(a+b)≤22+2*11) : a=1 ∧ b=1 := by omega

private theorem large11 (r p q : Nat) (hp : p=1) (hs : p+q=r)
    (h : 33+4*q≤22+2*11) : r≤3 := by omega

private theorem roots12 (a b c : Nat) (hs : 12=a+b+c)
    (ha : 2*a+3≤12) (hb : 2*b+3≤12) (hc : 2*c+3≤12) :
    a=4 ∧ b=4 ∧ c=4 := by omega

private theorem small12 (p_i p_j q_j r_j : Nat)
    (hi : 1≤p_i) (hj : 1≤p_j) (hr : r_j=4)
    (hs : p_j+q_j=r_j)
    (hsmall : 33+4*(p_i+p_j)≤22+2*12)
    (hmixed : 27+4*(p_i+q_j)≤22+2*12) : p_i=1 := by omega

private theorem root13_range (r : Nat) (h1 : 2*r+3≤13)
    (h2 : 13≤2*r+6) : 4≤r ∧ r≤5 := by omega

private theorem port13_five (p q : Nat) (hp : p≤2)
    (hs : p+q=5) (hl : 33+4*q≤22+2*13) :
    p=2 ∧ q=3 := by omega

private theorem port13_four (p pother q : Nat) (hpo : pother=2)
    (hp : 1≤p) (hs : p+q=4)
    (hsmall : 33+4*(p+pother)≤22+2*13) :
    p=1 ∧ q=3 := by omega

-- The two-root graph K_(2,10) plus its root edge.
-- r_i=p_i+q_i is the root's port count, small p_i and large q_i.
-- R<=13 chooses the root of smaller total port degree.
-- The high-value condition on BOTH roots gives 3<=R-2*r_i<=6,
-- expressed without truncated subtraction. B cuts use size 11 for
-- total Q order 4 and size 9 for total Q order 6.
theorem two_root_port_classification
    (r0 r1 r2 p0 p1 p2 q0 q1 q2 R : Nat)
    (hR : R = r0+r1+r2) (hRmax : R ≤ 13)
    (hr0 : 3 ≤ r0 ∧ r0 ≤ 6) (hr1 : 3 ≤ r1 ∧ r1 ≤ 6)
    (hr2 : 3 ≤ r2 ∧ r2 ≤ 6)
    (hp0 : 1 ≤ p0 ∧ p0 ≤ 2) (hp1 : 1 ≤ p1 ∧ p1 ≤ 2)
    (hp2 : 1 ≤ p2 ∧ p2 ≤ 2)
    (hq0 : p0+q0=r0) (hq1 : p1+q1=r1) (hq2 : p2+q2=r2)
    (hg0 : 2*r0+3 ≤ R ∧ R ≤ 2*r0+6)
    (hg1 : 2*r1+3 ≤ R ∧ R ≤ 2*r1+6)
    (hg2 : 2*r2+3 ≤ R ∧ R ≤ 2*r2+6)
    (s01 : 33+4*(p0+p1) ≤ 22+2*R)
    (s02 : 33+4*(p0+p2) ≤ 22+2*R)
    (s12 : 33+4*(p1+p2) ≤ 22+2*R)
    (l0 : 33+4*q0 ≤ 22+2*R)
    (l1 : 33+4*q1 ≤ 22+2*R)
    (l2 : 33+4*q2 ≤ 22+2*R)
    (m01 : 27+4*(p0+q1) ≤ 22+2*R)
    (m02 : 27+4*(p0+q2) ≤ 22+2*R)
    (m10 : 27+4*(p1+q0) ≤ 22+2*R)
    (m12 : 27+4*(p1+q2) ≤ 22+2*R)
    (m20 : 27+4*(p2+q0) ≤ 22+2*R)
    (m21 : 27+4*(p2+q1) ≤ 22+2*R) :
    q0=3 ∧ q1=3 ∧ q2=3 ∧
    ((r0=4 ∧ p0=1) ∨ (r0=5 ∧ p0=2)) ∧
    ((r1=4 ∧ p1=1) ∨ (r1=5 ∧ p1=2)) ∧
    ((r2=4 ∧ p2=1) ∨ (r2=5 ∧ p2=2)) := by
  rcases total_cases r0 r1 r2 R hr0.1 hr1.1 hr2.1 hR hRmax with h9|h10|h11|h12|h13
  · rw [h9] at hR hg0 hg1 hg2 s01 s02 s12 l0 l1 l2 m01 m02 m10 m12 m20 m21
    exact False.elim (no9 p0 p1 hp0.1 hp1.1 s01)
  · rw [h10] at hR hg0 hg1 hg2 s01 s02 s12 l0 l1 l2 m01 m02 m10 m12 m20 m21
    exact False.elim (no10 r0 r1 r2 hR hg0.1 hg1.1 hg2.1)
  · rw [h11] at hR hg0 hg1 hg2 s01 s02 s12 l0 l1 l2 m01 m02 m10 m12 m20 m21
    have hp01 := small11 p0 p1 hp0.1 hp1.1 s01
    have hp02 := small11 p0 p2 hp0.1 hp2.1 s02
    have r0le := large11 r0 p0 q0 hp01.1 hq0 l0
    have r1le := large11 r1 p1 q1 hp01.2 hq1 l1
    have r2le := large11 r2 p2 q2 hp02.2 hq2 l2
    exact False.elim (by omega)
  · rw [h12] at hR hg0 hg1 hg2 s01 s02 s12 l0 l1 l2 m01 m02 m10 m12 m20 m21
    obtain ⟨e0,e1,e2⟩ := roots12 r0 r1 r2 hR hg0.1 hg1.1 hg2.1
    have a0 := small12 p0 p1 q1 r1 hp0.1 hp1.1 e1 hq1 s01 m01
    have a1 := small12 p1 p0 q0 r0 hp1.1 hp0.1 e0 hq0
      (by simpa [Nat.add_comm] using s01) m10
    have a2 := small12 p2 p0 q0 r0 hp2.1 hp0.1 e0 hq0
      (by simpa [Nat.add_comm] using s02) m20
    have b0 : q0=3 := by omega
    have b1 : q1=3 := by omega
    have b2 : q2=3 := by omega
    exact ⟨b0,b1,b2,Or.inl ⟨e0,a0⟩,Or.inl ⟨e1,a1⟩,Or.inl ⟨e2,a2⟩⟩
  · rw [h13] at hR hg0 hg1 hg2 s01 s02 s12 l0 l1 l2 m01 m02 m10 m12 m20 m21
    have h0 := root13_range r0 hg0.1 hg0.2
    have h1 := root13_range r1 hg1.1 hg1.2
    have h2 := root13_range r2 hg2.1 hg2.2
    have cases : (r0=5 ∧ r1=4 ∧ r2=4) ∨
        (r0=4 ∧ r1=5 ∧ r2=4) ∨ (r0=4 ∧ r1=4 ∧ r2=5) := by
      omega
    rcases cases with ⟨e0,e1,e2⟩|⟨e0,e1,e2⟩|⟨e0,e1,e2⟩
    · have a0 := port13_five p0 q0 hp0.2 (hq0.trans e0) l0
      have a1 := port13_four p1 p0 q1 a0.1 hp1.1 (hq1.trans e1)
        (by simpa [Nat.add_comm] using s01)
      have a2 := port13_four p2 p0 q2 a0.1 hp2.1 (hq2.trans e2)
        (by simpa [Nat.add_comm] using s02)
      exact ⟨a0.2,a1.2,a2.2,Or.inr ⟨e0,a0.1⟩,Or.inl ⟨e1,a1.1⟩,Or.inl ⟨e2,a2.1⟩⟩
    · have a1 := port13_five p1 q1 hp1.2 (hq1.trans e1) l1
      have a0 := port13_four p0 p1 q0 a1.1 hp0.1 (hq0.trans e0) s01
      have a2 := port13_four p2 p1 q2 a1.1 hp2.1 (hq2.trans e2)
        (by simpa [Nat.add_comm] using s12)
      exact ⟨a0.2,a1.2,a2.2,Or.inl ⟨e0,a0.1⟩,Or.inr ⟨e1,a1.1⟩,Or.inl ⟨e2,a2.1⟩⟩
    · have a2 := port13_five p2 q2 hp2.2 (hq2.trans e2) l2
      have a0 := port13_four p0 p2 q0 a2.1 hp0.1 (hq0.trans e0) s02
      have a1 := port13_four p1 p2 q1 a2.1 hp1.1 (hq1.trans e1) s12
      exact ⟨a0.2,a1.2,a2.2,Or.inl ⟨e0,a0.1⟩,Or.inl ⟨e1,a1.1⟩,Or.inr ⟨e2,a2.1⟩⟩

#print axioms complement_bound
#print axioms saturated_rows
#print axioms saturated_degree_binary
#print axioms active_overlap
#print axioms saturated_cut_contradiction
#print axioms triangle_core_cases
#print axioms triangle_root_impossible
#print axioms shared_small_impossible
#print axioms two_root_port_classification

end CheegerP21Agent61
