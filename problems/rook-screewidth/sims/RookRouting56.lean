import Std

namespace RookRouting56

def cart (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap fun x => ys.map fun y => (x,y)

theorem mem_cart {xs : List α} {ys : List β} {x : α} {y : β} :
    (x,y) ∈ cart xs ys ↔ x ∈ xs ∧ y ∈ ys := by
  simp [cart, List.mem_flatMap, List.mem_map, Prod.mk.injEq, and_assoc, and_left_comm, and_comm]

theorem length_cart (xs : List α) (ys : List β) :
    (cart xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [cart]
  | cons a xs ih =>
    change ((ys.map fun y => (a,y)) ++ cart xs ys).length = (xs.length+1)*ys.length
    rw [List.length_append, List.length_map, ih, Nat.add_mul]
    simp [Nat.add_comm]

theorem nodup_map_inj (f : α → β) (hf : ∀ a b, f a = f b → a = b)
    (xs : List α) (hx : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hx
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hx.2⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    have hba := hf b a he
    exact hx.1 (hba ▸ hb)

theorem nodup_cart (xs : List α) (ys : List β)
    (hx : xs.Nodup) (hy : ys.Nodup) : (cart xs ys).Nodup := by
  induction xs with
  | nil => simp [cart]
  | cons a xs ih =>
    rw [List.nodup_cons] at hx
    change ((ys.map fun y => (a,y)) ++ cart xs ys).Nodup
    rw [List.nodup_append]
    refine ⟨nodup_map_inj _ (fun b c h => congrArg Prod.snd h) _ hy, ih hx.2, ?_⟩
    intro p hp q hq hpeq
    subst q
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hp
    subst p
    exact hx.1 (mem_cart.mp hq).1

abbrev Vertex (m n : Nat) := Fin m × Fin n

def vertices (m n : Nat) := cart (List.finRange m) (List.finRange n)

def inside (f : Vertex m n → Bool) := (vertices m n).filter f
def outside (f : Vertex m n → Bool) := (vertices m n).filter (fun v => !f v)

def rowCross (f : Vertex m n → Bool) : List (Fin m × (Fin n × Fin n)) :=
  (cart (List.finRange m) (cart (List.finRange n) (List.finRange n))).filter
    (fun p => f (p.1,p.2.1) && !f (p.1,p.2.2))

def colCross (f : Vertex m n → Bool) : List (Fin n × (Fin m × Fin m)) :=
  (cart (List.finRange n) (cart (List.finRange m) (List.finRange m))).filter
    (fun p => f (p.2.1,p.1) && !f (p.2.2,p.1))

def rowRoute (f : Vertex m n → Bool) : List (Vertex m n × Vertex m n) :=
  (cart (rowCross f) (List.finRange m)).map fun p =>
    ((p.1.1,p.1.2.1),(p.2,p.1.2.2))

def colRoute (f : Vertex m n → Bool) : List (Vertex m n × Vertex m n) :=
  (cart (colCross f) (List.finRange n)).map fun p =>
    ((p.1.2.1,p.2),(p.1.2.2,p.1.1))

theorem routeBound (f : Vertex m n → Bool) :
    (inside f).length * (outside f).length ≤
      (rowCross f).length*m + (colCross f).length*n := by
  have hv : (vertices m n).Nodup := nodup_cart _ _ (List.nodup_finRange _) (List.nodup_finRange _)
  have hs : (cart (inside f) (outside f)).Nodup :=
    nodup_cart _ _ (List.filter_sublist.nodup hv) (List.filter_sublist.nodup hv)
  have hsub : cart (inside f) (outside f) ⊆ rowRoute f ++ colRoute f := by
    intro p hp
    rcases p with ⟨⟨i,j⟩,⟨i',j'⟩⟩
    obtain ⟨ha,hb⟩ := mem_cart.mp hp
    have hA := (List.mem_filter.mp ha).2
    have hB := (List.mem_filter.mp hb).2
    change f (i,j) = true at hA
    change (!f (i',j')) = true at hB
    rw [List.mem_append]
    cases hmid : f (i,j')
    · left
      apply List.mem_map.mpr
      refine ⟨((i,j,j'),i'), mem_cart.mpr ⟨?_, List.mem_finRange _⟩, rfl⟩
      apply List.mem_filter.mpr
      exact ⟨mem_cart.mpr ⟨List.mem_finRange _,mem_cart.mpr ⟨List.mem_finRange _,List.mem_finRange _⟩⟩,by simp [hA,hmid]⟩
    · right
      apply List.mem_map.mpr
      refine ⟨((j',i,i'),j),mem_cart.mpr ⟨?_,List.mem_finRange _⟩,rfl⟩
      apply List.mem_filter.mpr
      exact ⟨mem_cart.mpr ⟨List.mem_finRange _,mem_cart.mpr ⟨List.mem_finRange _,List.mem_finRange _⟩⟩,by simp [hmid,hB]⟩
  have hh := hs.length_le_of_subset hsub
  simpa [rowRoute,colRoute,length_cart] using hh

theorem partition_length (p : α → Bool) (xs : List α) :
    (xs.filter p).length + (xs.filter fun x => !p x).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih => cases h : p a <;> simp [h] <;> omega

theorem rookCutBound (f : Vertex m n → Bool) (hmn : m ≤ n) :
    (inside f).length * (m*n - (inside f).length) ≤
      n*((rowCross f).length + (colCross f).length) := by
  have he : (inside f).length + (outside f).length = m*n := by
    simpa [inside,outside,vertices,length_cart] using partition_length f (vertices m n)
  have hO : m*n - (inside f).length = (outside f).length := by omega
  rw [hO]
  calc
    _ ≤ (rowCross f).length*m + (colCross f).length*n := routeBound f
    _ ≤ (rowCross f).length*n + (colCross f).length*n := Nat.add_le_add_right (Nat.mul_le_mul_left _ hmn) _
    _ = _ := by rw [Nat.mul_add, Nat.mul_comm n (rowCross f).length, Nat.mul_comm n (colCross f).length]

-- These are exactly the edges of the undirected rook cut, each oriented
-- from the inside to the outside, so each edge is counted exactly once.
def adj (u v : Vertex m n) : Bool :=
  decide (u ≠ v ∧ (u.1 = v.1 ∨ u.2 = v.2))

def cutEdges (f : Vertex m n → Bool) : List (Vertex m n × Vertex m n) :=
  (cart (inside f) (outside f)).filter (fun p => adj p.1 p.2)

def rowEdge (p : Fin m × (Fin n × Fin n)) : Vertex m n × Vertex m n :=
  ((p.1,p.2.1),(p.1,p.2.2))
def colEdge (p : Fin n × (Fin m × Fin m)) : Vertex m n × Vertex m n :=
  ((p.2.1,p.1),(p.2.2,p.1))

theorem rowEdge_inj (a b : Fin m × (Fin n × Fin n)) (h : rowEdge a = rowEdge b) : a = b := by
  rcases a with ⟨i,j,k⟩
  rcases b with ⟨i',j',k'⟩
  simp [rowEdge,Prod.mk.injEq] at h
  simp [h.1.1,h.1.2,h.2.2]

theorem colEdge_inj (a b : Fin n × (Fin m × Fin m)) (h : colEdge a = colEdge b) : a = b := by
  rcases a with ⟨i,j,k⟩
  rcases b with ⟨i',j',k'⟩
  simp [colEdge,Prod.mk.injEq] at h
  simp [h.1.1,h.1.2,h.2.1]

theorem cutEdgeCount (f : Vertex m n → Bool) :
    (cutEdges f).length = (rowCross f).length + (colCross f).length := by
  let rs := (rowCross f).map rowEdge
  let cs := (colCross f).map colEdge
  have hv : (vertices m n).Nodup := nodup_cart _ _ (List.nodup_finRange _) (List.nodup_finRange _)
  have he : (cutEdges f).Nodup := List.filter_sublist.nodup
    (nodup_cart _ _ (List.filter_sublist.nodup hv) (List.filter_sublist.nodup hv))
  have hr : rs.Nodup := nodup_map_inj _ rowEdge_inj _ (List.filter_sublist.nodup
    (nodup_cart _ _ (List.nodup_finRange _) (nodup_cart _ _ (List.nodup_finRange _) (List.nodup_finRange _))))
  have hc : cs.Nodup := nodup_map_inj _ colEdge_inj _ (List.filter_sublist.nodup
    (nodup_cart _ _ (List.nodup_finRange _) (nodup_cart _ _ (List.nodup_finRange _) (List.nodup_finRange _))))
  have hmrow (u v : Vertex m n) : (u,v) ∈ rs ↔ f u = true ∧ f v = false ∧ u.1 = v.1 := by
    rcases u with ⟨i,j⟩; rcases v with ⟨i',j'⟩
    change ((i,j),(i',j')) ∈ (rowCross f).map rowEdge ↔ _
    rw [List.mem_map]
    constructor
    · rintro ⟨⟨a,b,c⟩,hp,he⟩
      have hf := (List.mem_filter.mp hp).2
      change (f (a,b) && !f (a,c)) = true at hf
      simp [rowEdge,Prod.mk.injEq] at he
      rcases he with ⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩⟩
      simpa using hf
    · rintro ⟨h1,h2,h3⟩
      change i = i' at h3
      subst i'
      refine ⟨(i,j,j'),List.mem_filter.mpr ⟨?_,?_⟩,rfl⟩
      · exact mem_cart.mpr ⟨List.mem_finRange _,mem_cart.mpr ⟨List.mem_finRange _,List.mem_finRange _⟩⟩
      · simp [h1,h2]
  have hmcol (u v : Vertex m n) : (u,v) ∈ cs ↔ f u = true ∧ f v = false ∧ u.2 = v.2 := by
    rcases u with ⟨i,j⟩; rcases v with ⟨i',j'⟩
    change ((i,j),(i',j')) ∈ (colCross f).map colEdge ↔ _
    rw [List.mem_map]
    constructor
    · rintro ⟨⟨a,b,c⟩,hp,he⟩
      have hf := (List.mem_filter.mp hp).2
      change (f (b,a) && !f (c,a)) = true at hf
      simp [colEdge,Prod.mk.injEq] at he
      rcases he with ⟨⟨rfl,rfl⟩,⟨rfl,rfl⟩⟩
      simpa using hf
    · rintro ⟨h1,h2,h3⟩
      change j = j' at h3
      subst j'
      refine ⟨(j,i,i'),List.mem_filter.mpr ⟨?_,?_⟩,rfl⟩
      · exact mem_cart.mpr ⟨List.mem_finRange _,mem_cart.mpr ⟨List.mem_finRange _,List.mem_finRange _⟩⟩
      · simp [h1,h2]
  have hdis : ∀ a ∈ rs, ∀ b ∈ cs, a ≠ b := by
    rintro ⟨u,v⟩ hu ⟨u',v'⟩ hv h
    have hr' := (hmrow u v).mp hu
    cases h
    have hc' := (hmcol u v).mp hv
    have huv : u = v := Prod.ext hr'.2.2 hc'.2.2
    rw [huv] at hr'
    simp_all
  have hrc := List.nodup_append.mpr ⟨hr,hc,hdis⟩
  have hmem (p : Vertex m n × Vertex m n) : p ∈ cutEdges f ↔ p ∈ rs ++ cs := by
    rcases p with ⟨u,v⟩
    have hne : f u = true → f v = false → u ≠ v := by
      intro h1 h2 h; subst v; simp_all
    simp only [cutEdges,List.mem_filter,mem_cart,inside,outside,vertices, List.mem_append,hmrow,hmcol,adj,decide_eq_true_eq]
    have hu : u ∈ cart (List.finRange m) (List.finRange n) := mem_cart.mpr ⟨List.mem_finRange _,List.mem_finRange _⟩
    have hv' : v ∈ cart (List.finRange m) (List.finRange n) := mem_cart.mpr ⟨List.mem_finRange _,List.mem_finRange _⟩
    simp [hu,hv']
    constructor
    · rintro ⟨⟨h1,h2⟩,_,h3|h3⟩
      · exact Or.inl ⟨h1,h2,h3⟩
      · exact Or.inr ⟨h1,h2,h3⟩
    · rintro (⟨h1,h2,h3⟩|⟨h1,h2,h3⟩)
      · exact ⟨⟨h1,h2⟩,hne h1 h2,Or.inl h3⟩
      · exact ⟨⟨h1,h2⟩,hne h1 h2,Or.inr h3⟩
  have hlen := Nat.le_antisymm (he.length_le_of_subset (fun {p} hp => (hmem p).mp hp))
    (hrc.length_le_of_subset (fun {p} hp => (hmem p).mpr hp))
  simpa [rs,cs] using hlen

theorem actualRookCutBound (f : Vertex m n → Bool) (hmn : m ≤ n) :
    (inside f).length * (m*n - (inside f).length) ≤ n*(cutEdges f).length := by
  rw [cutEdgeCount]
  exact rookCutBound f hmn

-- A cardinal gap without eigenvalues or real-number arithmetic.
theorem large_cut_gap (m n t c : Nat) (hn : 0 < n)
    (ht : n ≤ t) (hhalf : 2*t ≤ m*n)
    (hr : t*(m*n-t) ≤ n*c) : (m-1)*n ≤ c := by
  let k := t-n
  let q := m*n-2*t
  have ht' : t = n+k := by dsimp [k]; omega
  have hN : m*n = n+n+k+k+q := by dsimp [k,q]; omega
  have hcomp : m*n-t = n+k+q := by omega
  have hcomp' : m*n-n = n+k+k+q := by omega
  have hprod : n*(m*n-n) ≤ t*(m*n-t) := by
    rw [hcomp',hcomp,ht']
    simp only [Nat.mul_add,Nat.add_mul]
    rw [Nat.mul_comm k n]
    omega
  have hh : m*n-n = (m-1)*n := by
    rw [Nat.sub_mul]; simp
  rw [hh] at hprod
  have h' : n*((m-1)*n) ≤ n*c := Nat.le_trans hprod hr
  exact Nat.le_of_mul_le_mul_left h' hn

theorem medium_cut_gap (m n t c : Nat) (hm : 1 ≤ m) (ht : m-1 ≤ t)
    (hT : t ≤ n) (hr : t*(m+n-1-t) ≤ c) : (m-1)*n ≤ c := by
  let k := t-(m-1)
  let q := n-t
  have ht' : t = (m-1)+k := by dsimp [k]; omega
  have hn' : n = (m-1)+k+q := by dsimp [k,q]; omega
  have hc : m+n-1-t = (m-1)+q := by omega
  have hp : (m-1)*n ≤ t*(m+n-1-t) := by
    rw [hc,ht',hn']
    simp only [Nat.mul_add,Nat.add_mul]
    rw [Nat.mul_comm k (m-1)]
    omega
  exact Nat.le_trans hp hr

#print axioms rookCutBound
#print axioms cutEdgeCount
#print axioms actualRookCutBound
#print axioms large_cut_gap
#print axioms medium_cut_gap
end RookRouting56
