import Std

namespace VertexBounds104

/-- An abstract facet system: any unwanted vertex different from the chosen
vertex can be excluded by moving to a facet through the chosen vertex. -/
theorem avoid_vertices {Face Vertex : Type} (dim : Face → Nat)
    (inFace : Face → Vertex → Prop)
    (step : ∀ (f : Face) (v w : Vertex), v ≠ w → inFace f v → inFace f w →
      ∃ g : Face, dim g + 1 = dim f ∧ inFace g v ∧ ¬ inFace g w ∧
        (∀ x, inFace g x → inFace f x)) :
    ∀ (L : List Vertex) (f : Face) (v : Vertex), v ∉ L → inFace f v →
      ∃ g : Face, inFace g v ∧ (∀ x, inFace g x → inFace f x) ∧
        (∀ w, w ∈ L → ¬ inFace g w) ∧ dim f ≤ dim g + L.length := by
  classical
  intro L
  induction L with
  | nil =>
    intro f v _ hv
    exact ⟨f, hv, fun _ h => h, by simp, by simp⟩
  | cons w L ih =>
    intro f v hvl hv
    have hvw : v ≠ w := fun he => hvl (by simp [he])
    have hvL : v ∉ L := fun he => hvl (List.mem_cons_of_mem _ he)
    by_cases hw : inFace f w
    · obtain ⟨f', hd, hv', hnw, hsub⟩ := step f v w hvw hv hw
      obtain ⟨g, hgv, hgf, hno, hdim⟩ := ih f' v hvL hv'
      refine ⟨g, hgv, fun x hx => hsub x (hgf x hx), ?_, ?_⟩
      · intro x hx hg
        rcases List.mem_cons.mp hx with h | h
        · subst x
          exact hnw (hgf w hg)
        · exact hno x h hg
      · simp only [List.length_cons]
        omega
    · obtain ⟨g, hgv, hgf, hno, hdim⟩ := ih f v hvL hv
      refine ⟨g, hgv, hgf, ?_, ?_⟩
      · intro x hx hg
        rcases List.mem_cons.mp hx with h | h
        · subst x
          exact hw (hgf w hg)
        · exact hno x h hg
      · simp only [List.length_cons]
        omega

/-- If no sufficiently high-dimensional face can contain just one vertex
outside the designated facet, that facet misses at least r-k+2 vertices.
L enumerates the other outside vertices. -/
theorem outside_bound {Face Vertex : Type} (dim : Face → Nat)
    (inFace : Face → Vertex → Prop)
    (step : ∀ (f : Face) (v w : Vertex), v ≠ w → inFace f v → inFace f w →
      ∃ g : Face, dim g + 1 = dim f ∧ inFace g v ∧ ¬ inFace g w ∧
        (∀ x, inFace g x → inFace f x))
    (f F : Face) (v : Vertex) (L : List Vertex) (k : Nat)
    (hv : inFace f v) (_hout : ¬ inFace F v) (hvL : v ∉ L)
    (covers : ∀ w, inFace f w → ¬ inFace F w → w ≠ v → w ∈ L)
    (noSingleton : ∀ g, inFace g v → (∀ x, inFace g x → inFace f x) →
      k ≤ dim g → ∃ w, inFace g w ∧ ¬ inFace F w ∧ w ≠ v) :
    dim f + 2 ≤ k + (L.length+1) := by
  obtain ⟨g, hgv, hsub, hno, hd⟩ := avoid_vertices dim inFace step L f v hvL hv
  have hsmall : dim g < k := by
    by_cases hk : k ≤ dim g
    · obtain ⟨w, hwg, hwo, hneq⟩ := noSingleton g hgv hsub hk
      exact False.elim (hno w (covers w (hsub w hwg) hwo hneq) hwg)
    · omega
  omega

/-- Sum of minimum facet-complement increments. Offset m=d-k. -/
def lower (k : Nat) : Nat → Nat
  | 0 => 2*k
  | m+1 => lower k m + m+3

theorem lower_closed (k m : Nat) : 2*lower k m = 4*k + m*(m+5) := by
  induction m with
  | zero => simp [lower]; omega
  | succ m ih =>
    simp only [lower, Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul] at *
    omega

theorem chain_bound (a : Nat → Nat) (k m : Nat)
    (base : 2*k ≤ a 0) (step : ∀ i, i < m → a i + i + 3 ≤ a (i+1)) :
    lower k m ≤ a m := by
  induction m with
  | zero => simpa [lower] using base
  | succ m ih =>
    have h := ih (fun i hi => step i (by omega))
    have hs := step m (by omega)
    simp only [lower]
    omega

/-- Size of intersection of two triples drawn from a four-element set. -/
def tripleInter (i j : Fin 4) : Nat := if i=j then 3 else 2

theorem same_omission (i j : Fin 4) (h : 3 + tripleInter i j ≠ 5) : i=j := by
  by_cases he : i=j
  · exact he
  · simp [tripleInter, he] at h

theorem different_omission (i j : Fin 4) (h : 4 + tripleInter i j ≠ 7) : i≠j := by
  intro h'
  simp [tripleInter, h'] at h

/-- The row/column prism argument in the thirteen-vertex five-dimensional
case, after the product-of-triangles face structure is established.
A row ridge's six old vertices must reach all three outside vertices, but
intersections with column ridges force all their neighbours into two. -/
theorem grid_obstruction (row col : Fin 3 → Fin 4)
    (_sameRow : ∀ i j, i ≠ j → 3 + tripleInter (row i) (row j) ≠ 5)
    (sameCol : ∀ i j, i ≠ j → 3 + tripleInter (col i) (col j) ≠ 5)
    (cross : ∀ i j, 4 + tripleInter (row i) (col j) ≠ 7)
    (neighbor : Fin 6 → Fin 4)
    (surj : ∀ x, x ≠ row 0 → ∃ y, neighbor y = x)
    (covered : ∀ y, ∃ j, neighbor y ≠ col j) : False := by
  have hc : ∀ j, col j = col 0 := by
    intro j
    by_cases h : j=0
    · simp [h]
    · exact same_omission _ _ (sameCol j 0 h)
  have hd : col 0 ≠ row 0 := (different_omission _ _ (cross 0 0)).symm
  obtain ⟨y, hy⟩ := surj (col 0) hd
  obtain ⟨j, hj⟩ := covered y
  exact hj (hy.trans (hc j).symm)

/-- If all facets are 6-vertex prisms and there are at most four outside
vertices, an adjacent side prism must use two vertices of each opposite
triangle. Different outside triples would force the same pair for every
side; the bijection of a prism then makes this impossible. -/
theorem prism_outside_pair (s a b : Nat)
    (hs : s ≤ 4) (ha : a ≤ 2) (hb : b ≤ 2)
    (ha' : s ≤ 3+a) (hb' : s ≤ 3+b)
    (slarge : 4 ≤ s) (hnoa : a≠1) (hnob : b≠1) : a=2 ∧ b=2 := by
  omega

#print axioms avoid_vertices
#print axioms outside_bound
#print axioms lower_closed
#print axioms chain_bound
#print axioms same_omission
#print axioms different_omission
#print axioms grid_obstruction
#print axioms prism_outside_pair
end VertexBounds104
