import Std
namespace ToggleRank62

/-- The two mask triangles, with independent union of their two bases. -/
def triangles : List (List Nat) := [[3,13,14],[7,11,12]]
def xorSpan : List Nat → List Nat
  | [] => [0]
  | a::as => let q := xorSpan as; q ++ q.map (fun x => a ^^^ x)
theorem triangle_mask_structure :
    triangles.flatten.Nodup ∧
    triangles.flatten.all (fun s => s != 0) = true ∧
    (3 ^^^ 13 : Nat) = 14 ∧ (7 ^^^ 11 : Nat) = 12 ∧
    (List.range 16).all ((xorSpan [3,13,7,11]).contains) = true := by decide

/-- Actual arbitrary-scalar evaluation of the two circuit relations.
    Here a0,b0 are the selected zero coordinates; b1 is their opposite
    nonzero coordinate. The coefficient of b1 cannot vanish. -/
theorem triangle_completion {F : Type} [Zero F] [Add F] [Mul F]
    (za : ∀ x : F, 0 + x = x) (mz : ∀ x : F, x * 0 = 0)
    (nd : ∀ x y : F, x*y=0 → x=0 ∨ y=0)
    (a0 b0 b1 c0 c1 p q u v : F)
    (ha : a0=0) (hb : b0=0) (hb' : b1≠0) (hv : v≠0)
    (h0 : c0=p*a0+q*b0) (h1 : c1=u*a0+v*b1) :
    c0=0 ∧ c1≠0 := by
  constructor
  · rw [h0,ha,hb,mz,mz,za]
  · rw [h1,ha,mz,za]
    intro h
    exact (nd _ _ h).elim hv hb'

/-- Count bad translates on any prescribed finite candidate cell, not
    just the whole cube. No assumption on the actual forbidden labels. -/
theorem xor_flat_length (bad stencil : List Nat) :
    (bad.flatMap (fun b => stencil.map (fun s => b ^^^ s))).length = bad.length * stencil.length := by
  induction bad with
  | nil => simp
  | cons b bs ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_map, List.length_cons]
    rw [ih, Nat.add_mul, Nat.one_mul, Nat.add_comm]

theorem exists_cell_translate (cell bad stencil : List Nat) (hn : cell.Nodup)
    (h : bad.length * stencil.length < cell.length) :
    ∃ x ∈ cell, ∀ s ∈ stencil, x ^^^ s ∉ bad := by
  classical
  apply Classical.byContradiction
  intro hno
  let forbidden := bad.flatMap (fun b => stencil.map (fun s => b ^^^ s))
  have hs : cell ⊆ forbidden := by
    intro x hx
    have he : ∃ s ∈ stencil, x ^^^ s ∈ bad := by
      apply Classical.byContradiction
      intro hno'
      apply hno
      exact ⟨x,hx,fun s hs hb => hno' ⟨s,hs,hb⟩⟩
    obtain ⟨s,hs,hb⟩ := he
    apply List.mem_flatMap.mpr
    refine ⟨x ^^^ s,hb,List.mem_map.mpr ⟨s,hs,?_⟩⟩
    rw [Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]
  have hcount := List.Nodup.length_le_of_subset hn hs
  change cell.length ≤ (bad.flatMap (fun b => stencil.map (fun s => b ^^^ s))).length at hcount
  rw [xor_flat_length] at hcount
  omega

/-- Two disjoint spanning sets avoiding two supported coordinates defeat
    an off-diagonal pair block with at most one radical direction. -/
theorem pair_radical_impossible (k ell p a b rad : Nat)
    (hproj : p+ell=k) (hr : rad≤1) (hiso : 2*p≤k+rad)
    (ha : ell≤a) (hb : ell≤b) (hdisj : a+b+2≤k) : False := by omega

/-- The corresponding zero-diagonal restriction has rank at least two
    when the projection onto the two selected coordinates is surjective. -/
theorem pair_projection_full (r r0 k p : Nat)
    (hr : r0=r) (hk : k=2) (hproj : p+r=k+r0) : p=2 := by omega

/-- Rank budget after splitting off k diagonal pivots and a cross block. -/
theorem no_diagonal_budget (r k a q : Nat)
    (ha : r≤a) (hlo : k+2*a≤q) (hhi : q≤2*r) : k=0 ∧ a=r := by omega

theorem zero_diagonal_gap (r a b q : Nat)
    (ha : r≤a) (hb : 2≤b) (h : 2*a+b≤q) : 2*r+2≤q := by omega

/-- All estimates required for t>=2. -/
theorem row_surplus (n : Nat) : 8*(4*(n+2)+1) < 2^(4*(n+2)) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have he : 4*(n+1+2)=4*(n+2)+4 := by omega
    change 8*(4*(n+1+2)+1) < 2^(4*(n+1+2))
    rw [he,Nat.pow_add]
    change 8*(4*(n+1+2)+1) < 2^(4*(n+2))*16
    omega

theorem enough_extra_triangles (t : Nat) (ht : 2≤t) : 2*t-2≥2 := by omega

#print axioms triangle_mask_structure
#print axioms triangle_completion
#print axioms xor_flat_length
#print axioms exists_cell_translate
#print axioms pair_radical_impossible
#print axioms pair_projection_full
#print axioms no_diagonal_budget
#print axioms zero_diagonal_gap
#print axioms row_surplus
#print axioms enough_extra_triangles
end ToggleRank62
