import Std

namespace Core38

-- Counts from the exceptional-slot argument. The local geometry is a separate
-- hypothesis: e counts internal exceptional edges, b distinct-blocker edges,
-- p parallel-donor witnesses, u unique witnesses, j exceptional unique slots.
-- h counts nonduplicate common rows, each using a residual slot.
theorem nonduplicate_bound
    (U u p j b e m h N : Nat)
    (hu : u <= j) (hj : j <= U) (he : b + 2*p <= e)
    (hm : m + 2*e + j <= 3*(u+p))
    (hh : h + j <= U + m + 2*b)
    (hN : N <= u+p+h) : N <= U+2*u ∧ N <= 3*U := by
  omega

-- At equality all consumed-slot inequalities are tight.
theorem extremal_core
    (U u p j b e m h N : Nat)
    (hu : u <= j) (_hj : j <= U) (he : b + 2*p <= e)
    (hm : m + 2*e + j <= 3*(u+p))
    (hh : h + j <= U + m + 2*b)
    (hN : N <= u+p+h) (hEq : N = U+2*u) :
    j = u ∧ e = b+2*p ∧ m+2*e+j = 3*(u+p) ∧
      h+j = U+m+2*b ∧ N = u+p+h := by
  omega

-- Distinct witness triangles use three nonduplicate rows each; additional
-- distinct-blocker parallel pairs use two. The two directional bounds imply
-- each parallel-witness count is at most U.
theorem witness_and_kernel_bound
    (U nx ny p q b c connector kernel : Nat)
    (hx : nx <= 3*U) (hy : ny <= 3*U)
    (hpx : 3*p+2*b <= nx) (hqy : 3*q+2*c <= ny)
    (hcp : connector <= p) (hcq : connector <= q)
    (hk : kernel <= nx+ny+connector) :
    p <= U ∧ q <= U ∧ connector <= U ∧ kernel <= 7*U := by
  omega

def holders {n : Nat} (X : Fin n → List Nat) (a : Nat) : List (Fin n) :=
  (List.finRange n).filter (fun i => (X i).contains a)

def MaxTwo {n : Nat} (X : Fin n → List Nat) : Prop :=
  ∀ a, (holders X a).length <= 2

theorem mem_holders {n : Nat} (X : Fin n → List Nat) (a : Nat) (i : Fin n) :
    i ∈ holders X a ↔ a ∈ X i := by
  simp [holders]

theorem three_holders_impossible {n : Nat} (X : Fin n → List Nat)
    (hm : MaxTwo X) (a : Nat) (i j d : Fin n)
    (hij : i ≠ j) (hid : i ≠ d) (hjd : j ≠ d)
    (hi : a ∈ X i) (hj : a ∈ X j) (hd : a ∈ X d) : False := by
  have hn : ([i,j,d] : List (Fin n)).Nodup := by simp [hij,hid,hjd]
  have hs : ([i,j,d] : List (Fin n)) ⊆ holders X a := by
    intro t ht
    simp at ht
    rcases ht with h | h | h
    · simpa [h] using (mem_holders X a i).2 hi
    · simpa [h] using (mem_holders X a j).2 hj
    · simpa [h] using (mem_holders X a d).2 hd
  have hlen := hn.length_le_of_subset hs
  have hb := hm a
  simp at hlen
  omega

-- Literal duplicate rows saturate every old label. No donor of a desired
-- label of a fully wrong row can meet that row, which excludes either kind
-- of noncommon singleton-union witness.
theorem duplicate_excludes_overlap {n : Nat} (X Y : Fin n → List Nat)
    (hm : MaxTwo X) (i j : Fin n) (hij : i ≠ j)
    (heq : ∀ a, a ∈ X i ↔ a ∈ X j)
    (hwrong : ∀ a, a ∈ Y i → a ∉ X i) :
    ¬ ∃ x d a, x ∈ Y i ∧ x ∈ X d ∧ a ∈ X i ∧ a ∈ X d := by
  intro h
  obtain ⟨x,d,a,hx,hd,ha,had⟩ := h
  have hid : i ≠ d := by
    intro eq
    subst d
    exact hwrong x hx hd
  have hjd : j ≠ d := by
    intro eq
    subst d
    exact hwrong x hx ((heq x).2 hd)
  exact three_holders_impossible X hm a i j d hij hid hjd ha ((heq a).1 ha) had

-- A repeated old blocker at a duplicate row has exactly one possible spare
-- holder, its duplicate partner. This is the same-blocker alignment bridge.
theorem duplicate_spare_unique {n : Nat} (X : Fin n → List Nat)
    (hm : MaxTwo X) (i j d : Fin n) (hij : i ≠ j) (hid : i ≠ d)
    (a : Nat) (hi : a ∈ X i) (hj : a ∈ X j) (hd : a ∈ X d) : d = j := by
  by_cases hn : d = j
  · exact hn
  · exact False.elim (three_holders_impossible X hm a i j d hij hid (Ne.symm hn) hi hj hd)

-- Exact list-injection argument for the exceptional connector rows. The
-- partner map is its own inverse on each connector and maps it into the
-- opposite endpoint's chosen parallel-witness rows.
theorem nodup_map_leftinverse_on {α β : Type} (f : α → β) (g : β → α)
    (l : List α) (hn : l.Nodup) (hinv : ∀ a ∈ l, g (f a) = a) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
      have ha' := hinv a (by simp)
      have hb' := hinv b (by simp [hb])
      have hab : b = a := by rw [← hb', he, ha']
      exact hn.1 (hab ▸ hb)
    · apply ih hn.2
      intro b hb
      exact hinv b (by simp [hb])

theorem connector_injection {α : Type} (conn parallel : List α)
    (partner : α → α) (hn : conn.Nodup)
    (hinv : ∀ a ∈ conn, partner (partner a) = a)
    (hmem : ∀ a ∈ conn, partner a ∈ parallel) : conn.length <= parallel.length := by
  have hnd := nodup_map_leftinverse_on partner partner conn hn hinv
  have hs : conn.map partner ⊆ parallel := by
    intro b hb
    obtain ⟨a,ha,he⟩ := List.mem_map.mp hb
    exact he ▸ hmem a ha
  simpa using hnd.length_le_of_subset hs

theorem kernel_cover {α : Type} (kernel nx ny conn : List α)
    (hn : kernel.Nodup)
    (hcover : ∀ a ∈ kernel, a ∈ nx ∨ a ∈ ny ∨ a ∈ conn) :
    kernel.length <= nx.length+ny.length+conn.length := by
  have hs : kernel ⊆ nx ++ ny ++ conn := by
    intro a ha
    rcases hcover a ha with h | h | h <;> simp [h]
  simpa [Nat.add_assoc] using hn.length_le_of_subset hs

-- Literal row-multiset semantics for the finite cut kernel.
def occ (a : Nat) (rs : List (List Nat)) : Nat := (rs.flatMap id).count a

def twice (rs : List (List Nat)) : List (List Nat) := rs.flatMap (fun r => [r,r])

theorem occ_append (a : Nat) (r s : List (List Nat)) :
    occ a (r ++ s) = occ a r + occ a s := by
  simp [occ, List.flatMap_append, List.count_append]

theorem occ_twice (a : Nat) (rs : List (List Nat)) : occ a (twice rs) = 2*occ a rs := by
  induction rs with
  | nil => simp [twice, occ]
  | cons r rs ih =>
    simp [twice, occ, List.count_append, List.flatMap_cons] at *
    omega

-- If full endpoint multiplicities agree, a selection of one copy per
-- peeled duplicate pair contributes exactly half its peeled occurrences.
-- This is an equality on actual labels, not just row totals.
theorem cut_label_identity (a : Nat) (cx cy sx sy px py : List (List Nat))
    (h : occ a (cx ++ twice px) = occ a (cy ++ twice py)) :
    2*((occ a (sx ++ px) : Int) - (occ a (sy ++ py) : Int)) =
      (2*(occ a sx : Int) - (occ a cx : Int)) -
      (2*(occ a sy : Int) - (occ a cy : Int)) := by
  simp only [occ_append, occ_twice, Int.natCast_add] at *
  omega

def defect (labels : List Nat) (x y : List (List Nat)) : Nat :=
  (labels.map (fun a => occ a x - occ a y)).sum

def kernelDefect (labels : List Nat) (cx cy sx sy : List (List Nat)) : Nat :=
  (labels.map (fun a => Int.toNat (((2*(occ a sx : Int) - (occ a cx : Int)) -
        (2*(occ a sy : Int) - (occ a cy : Int)))/2))).sum

theorem cut_defect_kernel (labels : List Nat) (cx cy sx sy px py : List (List Nat))
    (h : ∀ a ∈ labels, occ a (cx ++ twice px) = occ a (cy ++ twice py)) :
    defect labels (sx ++ px) (sy ++ py) = kernelDefect labels cx cy sx sy := by
  unfold defect kernelDefect
  congr 1
  apply List.map_congr_left
  intro a ha
  have hi := cut_label_identity a cx cy sx sy px py (h a ha)
  omega

-- Labels absent from both cores contribute zero if absent from selected
-- core rows. This allows omission of arbitrarily many peeled labels.
theorem inactive_label (a : Nat) (cx cy sx sy : List (List Nat))
    (hx : occ a cx = 0) (hy : occ a cy = 0)
    (hsx : occ a sx = 0) (hsy : occ a sy = 0) :
    Int.toNat (((2*(occ a sx : Int) - (occ a cx : Int)) -
      (2*(occ a sy : Int) - (occ a cy : Int)))/2) = 0 := by
  simp [hx,hy,hsx,hsy]

end Core38

#print axioms Core38.nonduplicate_bound
#print axioms Core38.extremal_core
#print axioms Core38.witness_and_kernel_bound
#print axioms Core38.three_holders_impossible
#print axioms Core38.duplicate_excludes_overlap
#print axioms Core38.duplicate_spare_unique
#print axioms Core38.connector_injection
#print axioms Core38.kernel_cover
#print axioms Core38.occ_twice
#print axioms Core38.cut_label_identity
#print axioms Core38.cut_defect_kernel
#print axioms Core38.inactive_label
