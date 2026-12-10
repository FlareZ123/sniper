import Std

/-! Independent constructive review of ordinary graph jets (A2).
  Literal layer adjacency: i+j<k for k=s+1. The planar-map checker verifies
  oriented face walks and vertex rotations. The surface-classification bridge
  and global block decomposition are mathematical, not asserted as Lean axioms.
-/
set_option maxHeartbeats 800000
set_option maxRecDepth 8192
namespace JetReview2
abbrev Point := Nat × Nat

def pathJetVert (s n : Nat) (p : Point) : Prop := p.1 < n ∧ p.2 ≤ s
def pathJetEdge (s n : Nat) (p q : Point) : Prop :=
  pathJetVert s n p ∧ pathJetVert s n q ∧
  (p.1+1=q.1 ∨ q.1+1=p.1) ∧ p.2+q.2≤s

def coreVert (n : Nat) (p : Point) : Prop :=
  p.1<n ∧ (p.2<2 ∨ (p.2=2 ∧ 0<p.1 ∧ p.1+1<n))
def coreEdge (n : Nat) (p q : Point) : Prop :=
  coreVert n p ∧ coreVert n q ∧
  (p.1+1=q.1 ∨ q.1+1=p.1) ∧ p.2+q.2≤2

/-- The oriented edge formula compresses the six edges of the extension patch.
    a+1=n gives the four low-low edges and the high-low edge;
    a+2=n gives the other high-low edge. -/
def patchF (n a i j : Nat) : Prop :=
  (a+1=n ∧ ((i<2 ∧ j<2) ∨ (i=2 ∧ j=0))) ∨
  (a+2=n ∧ i=0 ∧ j=2)

def patchEdge (n : Nat) (p q : Point) : Prop :=
  (p.1+1=q.1 ∧ patchF n p.1 p.2 q.2) ∨
  (q.1+1=p.1 ∧ patchF n q.1 q.2 p.2)

/-- The extension introduces exactly two new low copies and the old terminal's high copy. -/
theorem coreVert_step (n : Nat) (hn : 2≤n) (p : Point) :
  coreVert (n+1) p ↔ coreVert n p ∨ p=(n,0) ∨ p=(n,1) ∨ p=(n-1,2) := by
  rcases p with ⟨a,i⟩
  simp only [coreVert, Prod.mk.injEq]
  omega

def coreF (n a i j : Nat) : Prop :=
  a+1<n ∧ i+j≤2 ∧ (i<2 ∨ (i=2 ∧ 0<a)) ∧ (j<2 ∨ (j=2 ∧ a+2<n))

theorem coreEdge_oriented (n : Nat) (p q : Point) : coreEdge n p q ↔
  (p.1+1=q.1 ∧ coreF n p.1 p.2 q.2) ∨
  (q.1+1=p.1 ∧ coreF n q.1 q.2 p.2) := by
  rcases p with ⟨a,i⟩; rcases q with ⟨b,j⟩
  simp only [coreEdge,coreVert,coreF]
  omega

theorem coreF_step (n a i j : Nat) (hn : 2≤n) :
    coreF (n+1) a i j ↔ coreF n a i j ∨ patchF n a i j := by
  unfold coreF patchF
  omega

/-- Exact, unbounded literal adjacency for the quadrilateral extension. -/
theorem coreEdge_step (n : Nat) (hn : 2≤n) (p q : Point) :
  coreEdge (n+1) p q ↔ coreEdge n p q ∨ patchEdge n p q := by
  rw [coreEdge_oriented, coreEdge_oriented, coreF_step n _ _ _ hn, coreF_step n _ _ _ hn]
  unfold patchEdge
  constructor
  · rintro (⟨h,h'|h'⟩|⟨h,h'|h'⟩)
    · exact Or.inl (Or.inl ⟨h,h'⟩)
    · exact Or.inr (Or.inl ⟨h,h'⟩)
    · exact Or.inl (Or.inr ⟨h,h'⟩)
    · exact Or.inr (Or.inr ⟨h,h'⟩)
  · rintro ((⟨h,h'⟩|⟨h,h'⟩)|(⟨h,h'⟩|⟨h,h'⟩))
    · exact Or.inl ⟨h,Or.inl h'⟩
    · exact Or.inr ⟨h,Or.inl h'⟩
    · exact Or.inl ⟨h,Or.inr h'⟩
    · exact Or.inr ⟨h,Or.inr h'⟩

/-- The only omitted vertices of the full second jet are the two end leaves. -/
theorem fullPathVert (n : Nat) (hn : 2≤n) (p : Point) :
  pathJetVert 2 n p ↔ coreVert n p ∨ p=(0,2) ∨ p=(n-1,2) := by
  rcases p with ⟨a,i⟩
  simp only [pathJetVert,coreVert,Prod.mk.injEq]
  omega

def leafF (n a i j : Nat) : Prop :=
    (a=0 ∧ i=2 ∧ j=0) ∨ (a+2=n ∧ i=0 ∧ j=2)

def leafEdge (n : Nat) (p q : Point) : Prop :=
  (p.1+1=q.1 ∧ leafF n p.1 p.2 q.2) ∨
  (q.1+1=p.1 ∧ leafF n q.1 q.2 p.2)

theorem fullPathOriented (n : Nat) (p q : Point) : pathJetEdge 2 n p q ↔
  (p.1+1=q.1 ∧ p.1+1<n ∧ p.2+q.2≤2) ∨
  (q.1+1=p.1 ∧ q.1+1<n ∧ p.2+q.2≤2) := by
  rcases p with ⟨a,i⟩; rcases q with ⟨b,j⟩
  simp only [pathJetEdge,pathJetVert]
  omega

theorem fullPathF (n a i j : Nat) (hn : 2≤n) :
  (a+1<n ∧ i+j≤2) ↔ coreF n a i j ∨ leafF n a i j := by
  unfold coreF leafF
  omega

theorem fullPathEdge (n : Nat) (hn : 2≤n) (p q : Point) :
  pathJetEdge 2 n p q ↔ coreEdge n p q ∨ leafEdge n p q := by
  rw [fullPathOriented,coreEdge_oriented]
  have h : (q.1+1<n ∧ p.2+q.2≤2) ↔ coreF n q.1 q.2 p.2 ∨ leafF n q.1 q.2 p.2 := by
    rw [Nat.add_comm p.2 q.2]; exact fullPathF n _ _ _ hn
  rw [fullPathF n _ _ _ hn,h]
  unfold leafEdge
  constructor
  · rintro (⟨h,h'|h'⟩|⟨h,h'|h'⟩)
    · exact Or.inl (Or.inl ⟨h,h'⟩)
    · exact Or.inr (Or.inl ⟨h,h'⟩)
    · exact Or.inl (Or.inr ⟨h,h'⟩)
    · exact Or.inr (Or.inr ⟨h,h'⟩)
  · rintro ((⟨h,h'⟩|⟨h,h'⟩)|(⟨h,h'⟩|⟨h,h'⟩))
    · exact Or.inl ⟨h,Or.inl h'⟩
    · exact Or.inr ⟨h,Or.inl h'⟩
    · exact Or.inl ⟨h,Or.inr h'⟩
    · exact Or.inr ⟨h,Or.inr h'⟩

/-- The starting core of P2 is exactly the K2,2 square. -/
theorem coreEdge_two (p q : Point) : coreEdge 2 p q ↔
  ((p.1=0 ∧ q.1=1) ∨ (p.1=1 ∧ q.1=0)) ∧ p.2<2 ∧ q.2<2 := by
  rcases p with ⟨a,i⟩; rcases q with ⟨b,j⟩
  simp only [coreEdge,coreVert]
  omega

/-- Cyclic adjacency, including the wraparound edge. -/
def cycleAdj (n a b : Nat) : Prop := a<n ∧ b<n ∧
  (a+1=b ∨ b+1=a ∨ (a=0 ∧ b+1=n) ∨ (b=0 ∧ a+1=n))

theorem cycleAlternation (n a b : Nat) (he : n%2=0) (h : cycleAdj n a b) :
  a%2 ≠ b%2 := by
  unfold cycleAdj at h
  omega

/-- Same-side detour arcs never share a base edge. They may share endpoints. -/
theorem sameSideArcsDisjoint (n i j a b : Nat) (he : n%2=0)
    (hne : i≠j) (hp : i%2=j%2) (hab : cycleAdj n a b)
    (hi : i=a ∨ i=b) (hj : j=a ∨ j=b) : False := by
  have h := cycleAlternation n a b he hab
  rcases hi with rfl|rfl <;> rcases hj with rfl|rfl
  · exact hne rfl
  · exact h hp
  · exact h hp.symm
  · exact hne rfl

/-- Literal graph with all s-jet layers, where k=s+1. -/
def Jet {V : Type} (k : Nat) (E : V → V → Prop)
    (p q : V × Fin k) : Prop := E p.1 q.1 ∧ p.2.val+q.2.val<k

/-- Jet distributes over a union of edge relations, hence over block edge sets. -/
theorem jet_union {V : Type} (k : Nat) (E F : V → V → Prop) (p q : V × Fin k) :
  Jet k (fun x y => E x y ∨ F x y) p q ↔ Jet k E p q ∨ Jet k F p q := by
  unfold Jet
  constructor
  · rintro ⟨h,hl⟩; rcases h with h|h
    · exact Or.inl ⟨h,hl⟩
    · exact Or.inr ⟨h,hl⟩
  · rintro (⟨h,hl⟩|⟨h,hl⟩)
    · exact ⟨Or.inl h,hl⟩
    · exact ⟨Or.inr h,hl⟩

/-- A particularly simple clique-minor certificate: branch sets are nonempty
    disjoint cliques of size one or two, and every pair has a cross edge.
    Connected branch sets give a clique minor by ordinary graph contraction. -/
structure CliqueMinor {V : Type} (E : V → V → Prop) (I : Type) where
  branch : I → List V
  nonempty : ∀ i, branch i ≠ []
  disjoint : ∀ i j, i ≠ j → ∀ v, v ∈ branch i → v ∈ branch j → False
  internal : ∀ i u v, u ∈ branch i → v ∈ branch i → u ≠ v → E u v
  complete : ∀ i j, i ≠ j → ∃ u v, u ∈ branch i ∧ v ∈ branch j ∧ E u v

def opposite {k : Nat} (i : Fin k) : Fin k :=
  ⟨k-1-i.val, by have := i.isLt; omega⟩

theorem opposite_involutive {k : Nat} (i : Fin k) : opposite (opposite i) = i := by
  apply Fin.ext
  change k-1-(k-1-i.val)=i.val
  have := i.isLt
  omega

theorem opposite_injective {k : Nat} {i j : Fin k} (h : opposite i=opposite j) : i=j := by
  have h' := congrArg opposite h
  simpa only [opposite_involutive] using h'

theorem antiEdge {k : Nat} (i : Fin k) : i.val+(opposite i).val<k := by
  change i.val+(k-1-i.val)<k
  have := i.isLt
  omega

theorem antiCross {k : Nat} (i j : Fin k) (h : i.val≤j.val) :
  i.val+(opposite j).val<k := by
  have h' := antiEdge j
  omega

/-- Each base edge produces a K_k minor, by contracting anti-diagonal pairs. -/
def edgeCliqueMinor {V : Type} (k : Nat) (E : V → V → Prop)
    (a b : V) (hab : a≠b) (hE : E a b) (hE' : E b a) :
    CliqueMinor (Jet k E) (Fin k) where
  branch i := [(a,i),(b,opposite i)]
  nonempty := by intro i; simp
  disjoint := by
    intro i j hij v hi hj
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hi hj
    rcases hi with rfl|rfl <;> rcases hj with h|h <;> simp only [Prod.mk.injEq] at h
    · exact hij h.2
    · exact hab h.1
    · exact hab h.1.symm
    · exact hij (opposite_injective h.2)
  internal := by
    intro i u v hu hv hne
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hu hv
    rcases hu with rfl|rfl <;> rcases hv with rfl|rfl
    · exact False.elim (hne rfl)
    · exact ⟨hE,antiEdge i⟩
    · exact ⟨hE', by change (opposite i).val+i.val<k; have := antiEdge i; omega⟩
    · exact False.elim (hne rfl)
  complete := by
    intro i j hij
    by_cases h : i.val≤j.val
    · exact ⟨(a,i),(b,opposite j),by simp,by simp,⟨hE,antiCross i j h⟩⟩
    · exact ⟨(b,opposite i),(a,j),by simp,by simp,⟨hE',by
        change (opposite i).val+j.val<k
        have h' := antiCross j i (by omega); omega⟩⟩

/-- At a vertex of degree at least two, the anti-diagonal clique minor gains
    one additional branch vertex, the second neighbor at layer zero. -/
def wedgeCliqueMinor {V : Type} (k : Nat) (hk : 0<k) (E : V → V → Prop)
    (a b c : V) (hab : a≠b) (hac : a≠c) (hbc : b≠c)
    (hE : E a b) (hE' : E b a) (hC : E a c) (hC' : E c a) :
    CliqueMinor (Jet k E) (Option (Fin k)) where
  branch i := match i with
    | none => [(c,⟨0,hk⟩)]
    | some j => (edgeCliqueMinor k E a b hab hE hE').branch j
  nonempty := by
    intro i; cases i with
    | none => simp
    | some j => exact (edgeCliqueMinor k E a b hab hE hE').nonempty j
  disjoint := by
    intro i j hij v hi hj
    cases i with
    | none =>
      cases j with
      | none => exact hij rfl
      | some j =>
        simp [edgeCliqueMinor] at hi hj
        subst v
        rcases hj with h|h
        · exact hac (congrArg Prod.fst h).symm
        · exact hbc (congrArg Prod.fst h).symm
    | some i =>
      cases j with
      | none =>
        simp [edgeCliqueMinor] at hi hj
        subst v
        rcases hi with h|h
        · exact hac (congrArg Prod.fst h).symm
        · exact hbc (congrArg Prod.fst h).symm
      | some j =>
        exact (edgeCliqueMinor k E a b hab hE hE').disjoint i j
          (fun h => hij (congrArg some h)) v hi hj
  internal := by
    intro i u v hu hv hne
    cases i with
    | none =>
      simp at hu hv
      exact False.elim (hne (hu.trans hv.symm))
    | some i => exact (edgeCliqueMinor k E a b hab hE hE').internal i u v hu hv hne
  complete := by
    intro i j hij
    cases i with
    | none =>
      cases j with
      | none => exact False.elim (hij rfl)
      | some j =>
        exact ⟨(c,⟨0,hk⟩),(a,j),by simp,by simp [edgeCliqueMinor],⟨hC',by
          change 0+j.val<k
          have := j.isLt; omega⟩⟩
    | some i =>
      cases j with
      | none =>
        exact ⟨(a,i),(c,⟨0,hk⟩),by simp [edgeCliqueMinor],by simp,⟨hC,by
          change i.val+0<k
          have := i.isLt; omega⟩⟩
      | some j =>
        exact (edgeCliqueMinor k E a b hab hE hE').complete i j
          (fun h => hij (congrArg some h))

/-- Along a base edge, the bag at split t contains u[0..t] and
    v[0..k-1-t]. Every jet edge is covered by the bag at its u-index. -/
def edgeBagU {k : Nat} (t i : Fin k) : Prop := i.val≤t.val
def edgeBagV {k : Nat} (t j : Fin k) : Prop := j.val+t.val<k

theorem edgeBagCovers {k : Nat} (i j : Fin k) (h : i.val+j.val<k) :
    edgeBagU i i ∧ edgeBagV i j := by
  exact ⟨Nat.le_refl _,by unfold edgeBagV; omega⟩

theorem edgeBagRunningU {k : Nat} (i p q r : Fin k)
    (hpq : p.val≤q.val) (hqr : q.val≤r.val) (hp : edgeBagU p i) :
    edgeBagU q i ∧ edgeBagU r i := by
  unfold edgeBagU at *; omega

theorem edgeBagRunningV {k : Nat} (i p q r : Fin k)
    (hpq : p.val≤q.val) (hqr : q.val≤r.val) (hr : edgeBagV r i) :
    edgeBagV p i ∧ edgeBagV q i := by
  unfold edgeBagV at *; omega

theorem edgeBagSize {k : Nat} (t : Fin k) : (t.val+1)+(k-t.val)=k+1 := by
  have := t.isLt; omega

/-- The central bag of a single-edge star decomposition has k vertices;
    each nonzero u-index has at most k-1 opposite neighbors. -/
theorem singleEdgeBagSize {k : Nat} (_hk : 2≤k) (i : Fin k) (hi : 0<i.val) :
    1+(k-i.val)≤k := by omega

end JetReview2

#print axioms JetReview2.coreVert_step
#print axioms JetReview2.coreEdge_step
#print axioms JetReview2.fullPathVert
#print axioms JetReview2.fullPathEdge
#print axioms JetReview2.coreEdge_two
#print axioms JetReview2.sameSideArcsDisjoint
#print axioms JetReview2.jet_union
#print axioms JetReview2.edgeCliqueMinor
#print axioms JetReview2.wedgeCliqueMinor
#print axioms JetReview2.edgeBagCovers
#print axioms JetReview2.edgeBagRunningU
#print axioms JetReview2.edgeBagRunningV
#print axioms JetReview2.edgeBagSize
#print axioms JetReview2.singleEdgeBagSize
