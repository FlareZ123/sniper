import Std

namespace SquareColength20

-- Monomials in the image of multiplication by X^a Y^b in
-- F[X,Y]/(X^p,Y^p). This list describes actual surviving basis terms.
def imageMons (p a b : Nat) : List (Nat × Nat) :=
  (List.range' a (p-a)).flatMap fun i =>
    (List.range' b (p-b)).map fun j => (i,j)

theorem mem_imageMons (p a b i j : Nat) :
    (i,j) ∈ imageMons p a b ↔ a ≤ i ∧ i < p ∧ b ≤ j ∧ j < p := by
  simp only [imageMons, List.mem_flatMap, List.mem_map, List.mem_range', Nat.one_mul, Prod.mk.injEq]
  constructor
  · rintro ⟨i', ⟨u, hu, hi'⟩, j', ⟨v,hv,hj'⟩, hi,hj⟩
    omega
  · rintro ⟨hai,hip,hbj,hjp⟩
    exact ⟨i, ⟨i-a, by omega, by omega⟩,
      j, ⟨j-b, by omega, by omega⟩, rfl,rfl⟩

theorem nodup_imageMons (p a b : Nat) : (imageMons p a b).Nodup := by
  unfold imageMons
  rw [List.Nodup, List.pairwise_flatMap]
  constructor
  · intro i hi
    rw [List.pairwise_map]
    exact (List.nodup_range' (s := b) (n := p-b)).imp (by
      intro j k hne he
      exact hne (congrArg Prod.snd he))
  · apply (List.nodup_range' (s := a) (n := p-a)).imp
    intro i j hne x hx y hy he
    obtain ⟨u,hu,hu'⟩ := List.mem_map.mp hx
    obtain ⟨v,hv,hv'⟩ := List.mem_map.mp hy
    apply hne
    exact congrArg Prod.fst (hu'.trans (he.trans hv'.symm))

private theorem sum_const (n c : Nat) : (List.replicate n c).sum = n*c := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, List.sum_cons, ih, Nat.succ_mul, Nat.add_comm]

theorem length_imageMons (p a b : Nat) :
    (imageMons p a b).length = (p-a)*(p-b) := by
  rw [imageMons, List.length_flatMap]
  simp only [List.length_map, List.length_range', List.map_const', List.length_range', sum_const]

-- The standard monomials after the two-column division of orders (1,2)
-- are e0, e1, X*e1 with arbitrary powers of Y below p.
def normal12 (p row x y : Nat) : Prop :=
  (row=0 ∧ x=0 ∨ row=1 ∧ x<2) ∧ y<p

-- The only monomial of degree at least p in this normal basis.
theorem normal12_high (p row x y : Nat) (h : normal12 p row x y)
    (hdeg : p ≤ x+y) : row=1 ∧ x=1 ∧ y=p-1 := by
  rcases h with ⟨hshape,hy⟩
  rcases hshape with ⟨hr,hx⟩ | ⟨hr,hx⟩ <;> omega

theorem normal12_above (p row x y : Nat) (h : normal12 p row x y) :
    x+y ≤ p := by
  rcases h with ⟨hshape,hy⟩
  rcases hshape with ⟨hr,hx⟩ | ⟨hr,hx⟩ <;> omega

-- When every column has order one, all normal monomials have X-degree zero.
theorem normal_order_one_no_high (p x y : Nat) (hx : x<1) (hy : y<p) :
    x+y<p := by omega

-- Exact normalized singular-pencil test over F5; the constant rank-one
-- matrix is diag(1,0). This is a finite-field algebra check, not an
-- assumption of the shared row or column kernel.
abbrev F5 := Fin 5
def det2 (a b c d : F5) : F5 := a*d-b*c

theorem singular_pencil5 :
    ∀ a b c d : F5, det2 a b c d=0 → det2 (a+1) b c d=0 →
      d=0 ∧ (b=0 ∨ c=0) := by decide

-- Filtration dimensions for the homogeneous degrees near p-1.
def layer (p d : Nat) : Nat := min (d+1) (2*p-1-d)

theorem layer_center (p : Nat) (hp : 3≤p) :
    layer p (p-2)=p-1 ∧ layer p (p-1)=p ∧
    layer p p=p-1 ∧ layer p (p+1)=p-2 := by
  unfold layer
  omega

theorem degree_three_cut (p : Nat) (hp : 3≤p) :
    layer p (p-2)+layer p (p-1)+layer p p=3*p-2 := by
  obtain ⟨h0,h1,h2,h3⟩ := layer_center p hp
  omega

theorem degree_four_cut (p : Nat) (hp : 3≤p) :
    layer p (p-2)+layer p (p-1)+layer p p+layer p (p+1)=4*p-4 := by
  obtain ⟨h0,h1,h2,h3⟩ := layer_center p hp
  omega

-- The ordinary two-column filtration and the extra homogeneous syzygy
-- when the leading degree-three determinant vanishes.
theorem two_column_cut (p : Nat) (hp : 3≤p) :
    (2*p+(p-1))+(p-3)=4*p-4 := by omega

-- Consequence of the analytic presentation classification. The bounds
-- on actual matrices are established in the manuscript, not assumed
-- to be kernel proofs of linear algebra by this arithmetic implication.
theorem low_spectrum (p b s : Nat) (hp : 3≤p) (hb : b<4*p-4)
    (hs : 1≤s) (hfil : p*s≤b)
    (h1 : s=1 → b=p ∨ b=2*p-1 ∨ b=2*p ∨ (3*p-2≤b ∧ b≤3*p) ∨ 4*p-4≤b)
    (h2 : s=2 → b=2*p ∨ b=3*p-1 ∨ b=3*p ∨ 4*p-4≤b)
    (h3 : s=3 → b=3*p ∨ 4*p-3≤b) :
    b=p ∨ b=2*p-1 ∨ b=2*p ∨ b=3*p-2 ∨ b=3*p-1 ∨ b=3*p := by
  have hsle : s≤3 := by
    by_cases h : s≤3
    · exact h
    · have hh : 4≤s := by omega
      have hmul := Nat.mul_le_mul_left p hh
      omega
  by_cases hs1 : s=1
  · have hh := h1 hs1
    omega
  by_cases hs2 : s=2
  · have hh := h2 hs2
    omega
  have hs3 : s=3 := by omega
  have hh := h3 hs3
  omega

theorem gap_5 (b : Nat) (hb : b=6 ∨ b=7 ∨ b=8 ∨ b=11 ∨ b=12)
    (h : b=5 ∨ b=9 ∨ b=10 ∨ b=13 ∨ b=14 ∨ b=15) : False := by omega

#print axioms mem_imageMons
#print axioms nodup_imageMons
#print axioms length_imageMons
#print axioms normal12_high
#print axioms normal12_above
#print axioms normal_order_one_no_high
#print axioms singular_pencil5
#print axioms layer_center
#print axioms degree_three_cut
#print axioms degree_four_cut
#print axioms two_column_cut
#print axioms low_spectrum
#print axioms gap_5
end SquareColength20
