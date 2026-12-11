import Std

set_option warningAsError true
set_option autoImplicit false
namespace Sparsity91

-- A diamond on vertices 0,1,2,3, with a path of n new vertices
-- starting at vertex 3. Every edge is recorded in increasing order.
def coreEdges : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3)]
def vertexOK (n v : Nat) : Prop := v < n+4
def edgeOK (n : Nat) (e : Nat × Nat) : Prop :=
  e.1 < e.2 ∧ vertexOK n e.2 ∧
    (e ∈ coreEdges ∨ (3 ≤ e.1 ∧ e.2 = e.1+1))
def adj (n u v : Nat) : Prop := edgeOK n (u,v) ∨ edgeOK n (v,u)

-- Finite subgraphs are represented by arbitrary duplicate-free lists.
-- We bound even disconnected subgraphs, so in particular connected ones.
def Subgraph (n : Nat) (vs : List Nat) (es : List (Nat × Nat)) : Prop :=
  vs.Nodup ∧ es.Nodup ∧ (∀ v ∈ vs, vertexOK n v) ∧
    ∀ e ∈ es, edgeOK n e ∧ e.1 ∈ vs ∧ e.2 ∈ vs

theorem filter_partition {A : Type} (p : A → Bool) (xs : List A) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> simp [hp, List.filter] <;> omega

theorem nodup_map_on {A B : Type} (f : A → B) (xs : List A) (nd : xs.Nodup)
    (inj : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) : (xs.map f).Nodup := by
  unfold List.Nodup at nd ⊢
  rw [List.pairwise_map]
  apply List.Pairwise.imp_of_mem _ nd
  intro a b ha hb hneq heq
  exact hneq (inj a ha b hb heq)

def selectedCoreVertices (vs : List Nat) : List Nat :=
  [0,1,2,3].filter (fun v => vs.contains v)
def selectedCoreEdges (vs : List Nat) : List (Nat × Nat) :=
  coreEdges.filter (fun e => vs.contains e.1 && vs.contains e.2)

-- The only finite check is the 16 subsets of the four core vertices.
theorem core_density_bound (vs : List Nat) :
    4*(selectedCoreEdges vs).length ≤ 5*(selectedCoreVertices vs).length := by
  by_cases h0 : 0 ∈ vs <;> by_cases h1 : 1 ∈ vs <;>
    by_cases h2 : 2 ∈ vs <;> by_cases h3 : 3 ∈ vs <;>
    simp [selectedCoreVertices,selectedCoreEdges,coreEdges,List.filter, *]

theorem subgraph_upper {n : Nat} {vs : List Nat} {es : List (Nat × Nat)}
    (sg : Subgraph n vs es) : 4*es.length ≤ 5*vs.length := by
  rcases sg with ⟨ndv, nde, _, hv⟩
  let cv := vs.filter (fun x => x < 4)
  let tv := vs.filter (fun x => !(x < 4))
  let ce := es.filter (fun e => e.2 < 4)
  let te := es.filter (fun e => !(e.2 < 4))
  have cvs : (selectedCoreVertices vs).Nodup := by
    apply List.Nodup.sublist List.filter_sublist
    decide
  have cvsub : selectedCoreVertices vs ⊆ cv := by
    intro x hx
    obtain ⟨ha,hb⟩ := List.mem_filter.mp hx
    have hxv : x ∈ vs := by simpa using hb
    have hx4 : x < 4 := by simp at ha; omega
    exact List.mem_filter.mpr ⟨hxv,by simpa using hx4⟩
  have cvle := cvs.length_le_of_subset cvsub
  have cend : ce.Nodup := List.Nodup.sublist List.filter_sublist nde
  have cesub : ce ⊆ selectedCoreEdges vs := by
    intro e he
    obtain ⟨ha,hb⟩ := List.mem_filter.mp he
    have he4 : e.2 < 4 := by simpa using hb
    obtain ⟨hok,he1,he2⟩ := hv e ha
    obtain ⟨_,_,hc⟩ := hok
    have hc' : e ∈ coreEdges := by
      rcases hc with hc | ⟨h3,hs⟩
      · exact hc
      · omega
    exact List.mem_filter.mpr ⟨hc',by simp [he1,he2]⟩
  have cele := cend.length_le_of_subset cesub
  have tet : ∀ e ∈ te, e.2 = e.1+1 := by
    intro e he
    obtain ⟨ha,hb⟩ := List.mem_filter.mp he
    have hge : 4 ≤ e.2 := by simpa using hb
    rcases (hv e ha).1.2.2 with hc | ⟨_,hs⟩
    · simp [coreEdges] at hc
      rcases hc with h|h|h|h|h <;> simp [h] at hge
    · exact hs
  have tend : te.Nodup := List.Nodup.sublist List.filter_sublist nde
  have tmapnd : (te.map Prod.snd).Nodup := nodup_map_on Prod.snd te tend (by
    intro a ha b hb he
    have ha' := tet a ha
    have hb' := tet b hb
    apply Prod.ext
    · omega
    · exact he)
  have tsub : te.map Prod.snd ⊆ tv := by
    intro x hx
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hx
    obtain ⟨he',hp⟩ := List.mem_filter.mp he
    exact List.mem_filter.mpr ⟨(hv e he').2.2,hp⟩
  have tele : te.length ≤ tv.length := by
    simpa using tmapnd.length_le_of_subset tsub
  have cden := core_density_bound vs
  have pV : cv.length+tv.length=vs.length := filter_partition (fun x : Nat => x<4) vs
  have pE : ce.length+te.length=es.length := filter_partition (fun e : Nat×Nat => e.2<4) es
  omega

theorem core_witness (n : Nat) : Subgraph n [0,1,2,3] coreEdges ∧
    4*coreEdges.length = 5*([0,1,2,3] : List Nat).length := by
  refine ⟨?_,rfl⟩
  refine ⟨by decide,by decide,?_,?_⟩
  · intro v hv; simp at hv; unfold vertexOK; omega
  · intro e he
    simp [coreEdges] at he
    rcases he with rfl|rfl|rfl|rfl|rfl <;> simp [edgeOK,vertexOK,coreEdges] <;> omega

theorem adj_symm {n u v : Nat} (h : adj n u v) : adj n v u := h.elim Or.inr Or.inl

theorem adj_loopless (n v : Nat) : ¬ adj n v v := by
  intro h; rcases h with h|h <;> exact Nat.lt_irrefl _ h.1

theorem adj_valid {n u v : Nat} (h : adj n u v) : vertexOK n u ∧ vertexOK n v := by
  rcases h with ⟨h,hh,_⟩|⟨h,hh,_⟩ <;> unfold vertexOK at * <;> omega

def neighborCandidates (v : Nat) : List Nat :=
  if v=0 then [1,2,3] else if v=1 then [0,2,3] else if v=2 then [0,1]
  else if v=3 then [0,1,4] else [v-1,v+1]

theorem neighbor_bound (v : Nat) : (neighborCandidates v).length ≤ 3 := by
  unfold neighborCandidates; split <;> (try split) <;> (try split) <;> (try split) <;> simp

theorem neighbor_cover {n u v : Nat} (h : adj n u v) : v ∈ neighborCandidates u := by
  rcases h with h|h
  · rcases h.2.2 with hc|⟨h3,heq⟩
    · simp [coreEdges] at hc
      rcases hc with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> decide
    · by_cases hu : u=3
      · subst u
        have hv : v=4 := by simpa using heq
        subst v
        decide
      · have h4 : 4≤u := by omega
        have hu0 : u≠0 := by omega
        have hu1 : u≠1 := by omega
        have hu2 : u≠2 := by omega
        change v=u+1 at heq
        simp [neighborCandidates,hu0,hu1,hu2,hu,heq]
  · rcases h.2.2 with hc|⟨h3,heq⟩
    · simp [coreEdges] at hc
      rcases hc with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> decide
    · have h4 : 4≤u := by omega
      have hu0 : u≠0 := by omega
      have hu1 : u≠1 := by omega
      have hu2 : u≠2 := by omega
      have hu3 : u≠3 := by omega
      have hv : v=u-1 := by omega
      simp [neighborCandidates,hu0,hu1,hu2,hu3,hv]

theorem degree_bound {n u : Nat} (ns : List Nat) (nd : ns.Nodup)
    (h : ∀ v ∈ ns, adj n u v) : ns.length ≤ 3 :=
  Nat.le_trans (nd.length_le_of_subset (fun _ hx => neighbor_cover (h _ hx))) (neighbor_bound u)

-- Radius-r ball membership is existence of a walk of length <= r,
-- implemented with one extra stay or edge step per successor.
inductive Within {A : Type} (a : A → A → Prop) (o : A) : Nat → A → Prop where
  | zero : Within a o 0 o
  | stay {r : Nat} {v : A} : Within a o r v → Within a o (r+1) v
  | step {r : Nat} {u v : A} : Within a o r u → a u v → Within a o (r+1) v

theorem tail_adj {n u v : Nat} (hu : 4≤u) (h : adj n u v) :
    u+1=v ∨ v+1=u := by
  rcases h with h|h
  · rcases h.2.2 with hc|⟨_,he⟩
    · simp [coreEdges] at hc
      rcases hc with hc|hc|hc|hc|hc <;> cases hc <;> omega
    · exact Or.inl he.symm
  · rcases h.2.2 with hc|⟨_,he⟩
    · simp [coreEdges] at hc
      rcases hc with hc|hc|hc|hc|hc <;> cases hc <;> omega
    · exact Or.inr he.symm

theorem consecutive_adj {n u : Nat} (h3 : 3≤u) (hv : u+1<n+4) :
    adj n u (u+1) := Or.inl ⟨by omega,hv,Or.inr ⟨h3,rfl⟩⟩

theorem tail_ball_sound {n o r x : Nat} (h : Within (adj n) o r x)
    (lower : r+4≤o) : o≤x+r ∧ x≤o+r := by
  induction h with
  | zero => omega
  | stay h ih => have hh := ih (by omega); omega
  | @step r u v h ha ih =>
    have hh := ih (by omega)
    have h4 : 4≤u := by omega
    have hd := tail_adj h4 ha
    omega

theorem tail_ball_complete {n o r x : Nat} (lower : r+4≤o) (upper : o+r<n+4)
    (left : o≤x+r) (right : x≤o+r) : Within (adj n) o r x := by
  induction r generalizing x with
  | zero =>
    have hx : x=o := by omega
    subst x
    exact Within.zero
  | succ r ih =>
    by_cases h : o≤x+r ∧ x≤o+r
    · exact Within.stay (ih (by omega) (by omega) h.1 h.2)
    · by_cases hh : x=o+r+1
      · subst x
        apply Within.step (ih (x:=o+r) (by omega) (by omega) (by omega) (by omega))
        exact consecutive_adj (by omega) (by omega)
      · have hx : x+r+1=o := by omega
        apply Within.step (ih (x:=x+1) (by omega) (by omega) (by omega) (by omega))
        exact adj_symm (consecutive_adj (by omega) (by omega))

theorem tail_ball_iff {n o r x : Nat} (lower : r+4≤o) (upper : o+r<n+4) :
    Within (adj n) o r x ↔ o≤x+r ∧ x≤o+r :=
  ⟨fun h => tail_ball_sound h lower,fun h => tail_ball_complete lower upper h.1 h.2⟩

-- The limit graph is the integer line, not a finite truncated interval.
def lineAdj (u v : Int) : Prop := u+1=v ∨ v+1=u

theorem line_ball_sound {o : Int} {r : Nat} {x : Int} (h : Within lineAdj o r x) :
    o-(r:Int)≤x ∧ x≤o+(r:Int) := by
  induction h with
  | zero => omega
  | stay _ ih => omega
  | step _ ha ih => unfold lineAdj at ha; omega

theorem line_ball_complete {o : Int} {r : Nat} {x : Int}
    (left : o-(r:Int)≤x) (right : x≤o+(r:Int)) : Within lineAdj o r x := by
  induction r generalizing x with
  | zero =>
    have hx : x=o := by omega
    subst x
    exact Within.zero
  | succ r ih =>
    by_cases h : o-(r:Int)≤x ∧ x≤o+(r:Int)
    · exact Within.stay (ih h.1 h.2)
    · by_cases hh : x=o+(r:Int)+1
      · apply Within.step (ih (x:=x-1) (by omega) (by omega))
        exact Or.inl (by omega)
      · apply Within.step (ih (x:=x+1) (by omega) (by omega))
        exact Or.inr (by omega)

theorem line_ball_iff {o : Int} {r : Nat} {x : Int} :
    Within lineAdj o r x ↔ o-(r:Int)≤x ∧ x≤o+(r:Int) :=
  ⟨line_ball_sound,fun h => line_ball_complete h.1 h.2⟩

def offset (o x : Nat) : Int := (x:Int)-(o:Int)

-- Exact rooted induced-ball isomorphism expressed as a bijection of
-- the radius-r vertex predicates and preservation/reflection of edges.
theorem induced_ball_match {n o r : Nat} (lower : r+4≤o) (upper : o+r<n+4) :
    offset o o=0 ∧
    (∀ x, Within (adj n) o r x ↔ Within lineAdj 0 r (offset o x)) ∧
    (∀ z, Within lineAdj 0 r z → ∃ x, Within (adj n) o r x ∧ offset o x=z ∧
       ∀ y, offset o y=z → y=x) ∧
    (∀ x y, Within (adj n) o r x → Within (adj n) o r y →
       (adj n x y ↔ lineAdj (offset o x) (offset o y))) := by
  refine ⟨by simp [offset],?_,?_,?_⟩
  · intro x
    rw [tail_ball_iff lower upper,line_ball_iff]
    unfold offset; omega
  · intro z hz
    have h := line_ball_sound hz
    let x := ((o:Int)+z).toNat
    have hx : (x:Int)=(o:Int)+z := by
      unfold x; exact Int.toNat_of_nonneg (by omega)
    refine ⟨x,tail_ball_complete lower upper (by omega) (by omega),?_,?_⟩
    · unfold offset; omega
    · intro y hy; unfold offset at hy; omega
  · intro x y hx hy
    have bx := tail_ball_sound hx lower
    have by' := tail_ball_sound hy lower
    have h4 : 4≤x := by omega
    unfold lineAdj offset
    constructor
    · intro ha; have hh := tail_adj h4 ha; omega
    · intro hh
      rcases hh with hh|hh
      · have h : y=x+1 := by omega
        subst y; exact consecutive_adj (by omega) (by omega)
      · have h : x=y+1 := by omega
        subst x; exact adj_symm (consecutive_adj (by omega) (by omega))

-- Connectivity of the finite graph (every vertex connects to 3).
theorem reachable_from_hub {n v : Nat} (hv : vertexOK n v) :
    ∃ r, Within (adj n) 3 r v := by
  unfold vertexOK at hv
  by_cases h : v<3
  · have hcases : v=0 ∨ v=1 ∨ v=2 := by omega
    rcases hcases with rfl|rfl|rfl
    · exact ⟨1,Within.step Within.zero (Or.inr ⟨by decide,by unfold vertexOK; omega,Or.inl (by decide)⟩)⟩
    · exact ⟨1,Within.step Within.zero (Or.inr ⟨by decide,by unfold vertexOK; omega,Or.inl (by decide)⟩)⟩
    · have h30 : adj n 3 0 := Or.inr ⟨by decide,by unfold vertexOK; omega,Or.inl (by decide)⟩
      have h02 : adj n 0 2 := Or.inl ⟨by decide,by unfold vertexOK; omega,Or.inl (by decide)⟩
      exact ⟨2,Within.step (Within.step Within.zero h30) h02⟩
  · have htail : ∀ k : Nat, k+3<n+4 → Within (adj n) 3 k (k+3) := by
      intro k
      induction k with
      | zero => intro _; exact Within.zero
      | succ k ih =>
        intro hk
        exact Within.step (ih (by omega)) (consecutive_adj (by omega) (by omega))
    refine ⟨v-3,?_⟩
    have he : v-3+3=v := by omega
    have hh := htail (v-3) (by omega)
    rwa [he] at hh

-- Finite-subgraph density on the limit graph is <= 1.
theorem line_subgraph_upper (vs : List Int) (es : List (Int×Int))
    (nd : es.Nodup) (valid : ∀ e ∈ es, e.2=e.1+1 ∧ e.1∈vs ∧ e.2∈vs) :
    es.length ≤ vs.length := by
  have hnd := nodup_map_on Prod.snd es nd (by
    intro a ha b hb he
    apply Prod.ext
    · have h1 := (valid a ha).1
      have h2 := (valid b hb).1
      omega
    · exact he)
  have hsub : es.map Prod.snd ⊆ vs := by
    intro x hx
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp hx
    exact (valid e he).2.2
  simpa using hnd.length_le_of_subset hsub

def lineVertices (k : Nat) : List Int := (List.range (k+1)).map Int.ofNat
def lineEdges (k : Nat) : List (Int×Int) :=
  (List.range k).map (fun i => (Int.ofNat i,Int.ofNat i+1))

-- Exact interval witnesses have k edges and k+1 vertices for every k.
theorem line_interval_witness (k : Nat) :
    (lineVertices k).Nodup ∧ (lineEdges k).Nodup ∧
    (lineVertices k).length=k+1 ∧ (lineEdges k).length=k ∧
    (∀ e ∈ lineEdges k, e.2=e.1+1 ∧ e.1∈lineVertices k ∧ e.2∈lineVertices k) := by
  refine ⟨?_,?_,by simp [lineVertices],by simp [lineEdges],?_⟩
  · apply nodup_map_on _ _ List.nodup_range
    intro a _ b _ he
    change (a:Int)=(b:Int) at he
    omega
  · apply nodup_map_on _ _ List.nodup_range
    intro a _ b _ he
    have hh : (a:Int)=(b:Int) := congrArg Prod.fst he
    omega
  · intro e he
    obtain ⟨i,hi,rfl⟩ := List.mem_map.mp he
    have hik := List.mem_range.mp hi
    refine ⟨rfl,List.mem_map.mpr ⟨i,List.mem_range.mpr (by omega),rfl⟩,?_⟩
    exact List.mem_map.mpr ⟨i+1,List.mem_range.mpr (by omega),by change ((i+1:Nat):Int)=(i:Int)+1; omega⟩

def goodRoot (n r o : Nat) : Bool := decide (r+4≤o ∧ o+r<n+4)

-- Exact good/bad root counts for a uniform vertex of the n+4 graph.
theorem good_root_count {n r : Nat} (hn : 2*r≤n) :
    ((List.range (n+4)).filter (goodRoot n r)).length=n-2*r := by
  let a := (List.range (n+4)).filter (goodRoot n r)
  let b := List.range' (r+4) (n-2*r)
  have hndA : a.Nodup := List.Nodup.sublist List.filter_sublist List.nodup_range
  have hndB : b.Nodup := List.nodup_range' 1
  have hab : ∀ x : Nat, x∈a ↔ x∈b := by
    intro x
    change x∈(List.range (n+4)).filter (goodRoot n r) ↔ x∈List.range' (r+4) (n-2*r)
    rw [List.mem_filter,List.mem_range,List.mem_range']
    simp [goodRoot]
    constructor
    · intro h
      refine ⟨x-(r+4),by omega,by omega⟩
    · rintro ⟨i,hi,rfl⟩; omega
  have he := Nat.le_antisymm (hndA.length_le_of_subset (fun x => (hab x).1))
    (hndB.length_le_of_subset (fun x => (hab x).2))
  simpa [a,b] using he

theorem bad_root_count {n r : Nat} (hn : 2*r≤n) :
    ((List.range (n+4)).filter (fun o => !goodRoot n r o)).length=2*r+4 := by
  have h := filter_partition (goodRoot n r) (List.range (n+4))
  rw [good_root_count hn,List.length_range] at h
  omega

-- One literal all-n package: separation of rational densities and
-- exact agreement of all but 2r+4 uniformly sampled rooted balls.
theorem counterexample_family (n r : Nat) (hn : 2*r≤n) :
    (∀ vs es, Subgraph n vs es → 4*es.length≤5*vs.length) ∧
    (Subgraph n [0,1,2,3] coreEdges ∧ 4*coreEdges.length=5*([0,1,2,3]:List Nat).length) ∧
    ((List.range (n+4)).filter (fun o => !goodRoot n r o)).length=2*r+4 ∧
    (∀ o, goodRoot n r o=true →
      (∀ x, Within (adj n) o r x ↔ Within lineAdj 0 r (offset o x))) := by
  refine ⟨fun _ _ h => subgraph_upper h,core_witness n,bad_root_count hn,?_⟩
  intro o ho
  have h : r+4≤o ∧ o+r<n+4 := by simpa [goodRoot] using ho
  exact (induced_ball_match h.1 h.2).2.1

#print axioms core_density_bound
#print axioms subgraph_upper
#print axioms core_witness
#print axioms adj_symm
#print axioms adj_loopless
#print axioms adj_valid
#print axioms degree_bound
#print axioms tail_ball_iff
#print axioms line_ball_iff
#print axioms induced_ball_match
#print axioms reachable_from_hub
#print axioms line_subgraph_upper
#print axioms line_interval_witness
#print axioms good_root_count
#print axioms bad_root_count
#print axioms counterexample_family

end Sparsity91
