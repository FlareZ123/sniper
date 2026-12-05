import Std

namespace SharpFactor

/-- The j-th vertex of the i-th shifted zigzag Hamilton path in K_(2c).
    All coordinates are ordinary natural-number representatives in [0,2c). -/
def pv (c i j : Nat) : Nat :=
  if j % 2 = 0 then i + j/2 else
    if (j+1)/2 ≤ i then i-(j+1)/2 else 2*c+i-(j+1)/2

def sumClass (c a b : Nat) : Nat :=
  if 2*c ≤ a+b then a+b-2*c else a+b

def edgeClass (c i j : Nat) : Nat :=
  if j % 2 = 0 then (if i=0 then 2*c-1 else 2*i-1) else 2*i

 theorem pv_bound {c i j : Nat} (hi : i<c) (hj : j<2*c) : pv c i j < 2*c := by
  unfold pv
  split
  · omega
  · split <;> omega

 theorem pv_injective {c i j k : Nat} (hi : i<c) (hj : j<2*c) (hk : k<2*c)
    (h : pv c i j = pv c i k) : j=k := by
  unfold pv at h
  split at h <;> split at h <;> try omega
  all_goals (repeat' first | split at h | omega)

 theorem pv_first {c i : Nat} : pv c i 0 = i := by simp [pv]
 theorem pv_last {c i : Nat} (hi : i<c) : pv c i (2*c-1)=i+c := by
  unfold pv
  split <;> try omega
  split <;> omega

 theorem adjacent_sum {c i j : Nat} (hi : i<c) (hj : j+1<2*c) :
    sumClass c (pv c i j) (pv c i (j+1)) = edgeClass c i j := by
  unfold sumClass pv edgeClass
  repeat' first | split | omega

 theorem edgeClass_unique {c i k j l : Nat} (hi : i<c) (hk : k<c)
    (h : edgeClass c i j = edgeClass c k l) : i=k := by
  unfold edgeClass at h
  repeat' first | split at h | omega

 theorem different_paths_disjoint {c i k j l : Nat} (hi : i<c) (hk : k<c)
    (hj : j+1<2*c) (hl : l+1<2*c)
    (h : (pv c i j=pv c k l ∧ pv c i (j+1)=pv c k (l+1)) ∨
      (pv c i j=pv c k (l+1) ∧ pv c i (j+1)=pv c k l)) : i=k := by
  apply edgeClass_unique hi hk
  rw [← adjacent_sum hi hj, ← adjacent_sum hk hl]
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · rw [h1,h2]
  · rw [h1,h2]
    unfold sumClass
    rw [Nat.add_comm (pv c k (l+1)) (pv c k l)]

/-- A position inverse, allowing an all-c proof of edge coverage without relying on enumeration. -/
def pos (c i v : Nat) : Nat :=
  if i≤v ∧ v<i+c then 2*(v-i) else
    if v<i then 2*(i-v)-1 else 2*(2*c+i-v)-1

theorem pos_bound {c i v : Nat} (hi : i<c) (hv : v<2*c) : pos c i v < 2*c := by
  unfold pos
  repeat' first | split | omega

theorem pos_inverse {c i v : Nat} (hi : i<c) (hv : v<2*c) : pv c i (pos c i v) = v := by
  unfold pos pv
  repeat' first | split | omega

/-- Select the only shift having the edge's parity/sum class. -/
def edgeColor (c a b : Nat) : Nat :=
  let s := sumClass c a b
  if s % 2 = 0 then s/2 else if s=2*c-1 then 0 else (s+1)/2

theorem edgeColor_bound {c a b : Nat} (ha : a<2*c) (hb : b<2*c) : edgeColor c a b < c := by
  simp only [edgeColor, sumClass]
  repeat' first | split | omega

theorem positions_adjacent {c a b : Nat} (ha : a<2*c) (hb : b<2*c) (hab : a≠b) :
  let i := edgeColor c a b
  pos c i a + 1 = pos c i b ∨ pos c i b + 1 = pos c i a := by
  simp only [edgeColor, sumClass, pos]
  repeat' first | split | omega

theorem every_edge {c a b : Nat} (ha : a<2*c) (hb : b<2*c) (hab : a≠b) :
    ∃ i j : Nat, i<c ∧ j+1<2*c ∧
      ((pv c i j=a ∧ pv c i (j+1)=b) ∨ (pv c i j=b ∧ pv c i (j+1)=a)) := by
  let i := edgeColor c a b
  have hi : i<c := edgeColor_bound ha hb
  have hp := positions_adjacent ha hb hab
  change pos c i a + 1 = pos c i b ∨ pos c i b + 1 = pos c i a at hp
  rcases hp with h|h
  · refine ⟨i,pos c i a,hi,?_,Or.inl ⟨pos_inverse hi ha,?_⟩⟩
    · rw [h]; exact pos_bound hi hb
    · rw [h]; exact pos_inverse hi hb
  · refine ⟨i,pos c i b,hi,?_,Or.inr ⟨pos_inverse hi hb,?_⟩⟩
    · rw [h]; exact pos_bound hi ha
    · rw [h]; exact pos_inverse hi ha

/-- One supporting edge cannot occur twice in the same path. -/
theorem same_path_edge_injective {c i j l : Nat} (hi : i<c)
    (hj : j+1<2*c) (hl : l+1<2*c)
    (h : (pv c i j=pv c i l ∧ pv c i (j+1)=pv c i (l+1)) ∨
      (pv c i j=pv c i (l+1) ∧ pv c i (j+1)=pv c i l)) : j=l := by
  rcases h with ⟨h1,h2⟩|⟨h1,h2⟩
  · exact pv_injective hi (by omega) (by omega) h1
  · have h3 := pv_injective hi (by omega) hl h1
    have h4 := pv_injective hi hj (by omega) h2
    omega

/-- For an edge of integer length 2R with center a strict near offset t,
    distance from the far endpoint is 2R-t. -/
def endpointDist (R t : Nat) (near : Bool) : Nat := if near then t else 2*R-t

/-- If two supports share an endpoint, forbid two near ends; an incoming
    (far) offset must be smaller than an outgoing (near) offset.
    Then the route through that endpoint is strictly longer than 2R. -/
theorem common_endpoint {R t u : Nat} (ht : 0<t ∧ t<R) (hu : 0<u ∧ u<R)
    (p q : Bool) (hnn : ¬ (p=true ∧ q=true))
    (hfn : p=false → q=true → t<u) (hnf : p=true → q=false → u<t) :
    2*R < endpointDist R t p + endpointDist R u q := by
  cases p <;> cases q <;> simp_all [endpointDist] <;> omega

theorem distinct_endpoints {R t u D : Nat} (ht : 0<t ∧ t<R) (hu : 0<u ∧ u<R)
    (hD : 2*R ≤ D) (p q : Bool) :
    2*R < endpointDist R t p + D + endpointDist R u q := by
  cases p <;> cases q <;> simp [endpointDist] <;> omega

/-- Cover an edge by a prefix from a near support and a suffix from the
    marked center at the other endpoint. Lengths are in units of delta. -/
theorem edge_cover {R t d : Nat} (hd : d≤t) (ht : t<R) :
    2*R ≤ (R+t)+(R-d) := by omega

/-- For all c>=4, at most two disjoint palettes of size >= c-1 fit in 2c. -/
theorem palette_bound {c p k : Nat} (hc : 4≤c) (hp : p≤c)
    (hcolors : p*(c-1)≤2*c) (hfresh : c-p≤k) : 3*c-2≤2*c+k := by
  have hp2 : p≤2 := by
    by_cases h : p≤2
    · exact h
    · have h3 : 3≤p := by omega
      have hm := Nat.mul_le_mul_right (c-1) h3
      omega
  omega

#print axioms every_edge
#print axioms different_paths_disjoint
#print axioms same_path_edge_injective
#print axioms pv_last
#print axioms common_endpoint
#print axioms distinct_endpoints
#print axioms edge_cover
#print axioms palette_bound
end SharpFactor
