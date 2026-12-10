import EternalMinrank94

namespace GramFamily5
open EternalMinrank94

-- The literal dot product on the first d bits over F_2.
def dot : Nat → Nat → Nat → Bool
  | 0, _, _ => false
  | d+1, x, y => dot d x y ^^ (x.testBit d && y.testBit d)

def active (d x : Nat) : Prop := x < 2^d ∧ dot d x x = true

def arc (d x y : Nat) : Prop := x ≠ y ∧ dot d x y = true

def basis (d : Nat) : List Nat := (List.range d).map (fun i => 2^i)

def support (d x : Nat) : List Nat :=
  ((List.range d).filter (fun i => x.testBit i)).map (fun i => 2^i)

theorem dot_unit (d i y : Nat) : dot d (2^i) y = if i < d then y.testBit i else false := by
  induction d with
  | zero => simp [dot]
  | succ d ih =>
    rw [dot, ih, Nat.testBit_two_pow]
    by_cases h : i < d
    · have hne : i ≠ d := by omega
      have hs : i < d+1 := by omega
      simp [h,hne,hs]
    · by_cases he : i=d
      · subst i; simp
      · have hs : ¬ i<d+1 := by omega
        simp [h,he,hs]

theorem dot_symm (d x y : Nat) : dot d x y = dot d y x := by
  induction d with
  | zero => rfl
  | succ d ih => simp [dot, ih, Bool.and_comm]

theorem basis_mem (d u : Nat) : u∈basis d ↔ ∃ i<d, u=2^i := by
  simp only [basis,List.mem_map,List.mem_range]
  constructor
  · rintro ⟨i,hi,he⟩; exact ⟨i,hi,he.symm⟩
  · rintro ⟨i,hi,he⟩; exact ⟨i,hi,he.symm⟩

theorem basis_nodup (d : Nat) : (basis d).Nodup := by
  induction d with
  | zero => simp [basis]
  | succ d ih =>
    have hb : basis (d+1) = basis d ++ [2^d] := by simp [basis,List.range_succ]
    rw [hb,List.nodup_append]
    refine ⟨ih,by simp,?_⟩
    intro u hu v hv
    obtain ⟨i,hi,rfl⟩ := (basis_mem d u).mp hu
    simp at hv; subst v
    exact Nat.ne_of_lt (Nat.pow_lt_pow_right (by decide : 1<2) hi)

theorem basis_length (d : Nat) : (basis d).length=d := by simp [basis]

theorem basis_active (d : Nat) : ∀ u∈basis d,active d u := by
  intro u hu
  obtain ⟨i,hi,rfl⟩ := (basis_mem d u).mp hu
  exact ⟨Nat.pow_lt_pow_right (by decide : 1<2) hi,by simp [dot_unit,hi,Nat.testBit_two_pow_self]⟩

theorem basis_independent (d : Nat) : ∀ u∈basis d,∀ v∈basis d, ¬arc d u v := by
  intro u hu v hv ha
  obtain ⟨i,hi,rfl⟩ := (basis_mem d u).mp hu
  obtain ⟨j,hj,rfl⟩ := (basis_mem d v).mp hv
  have hji : j≠i := by intro h; subst j; exact ha.1 rfl
  have h := ha.2
  simp [dot_unit,hi,hji] at h

theorem support_sublist (d x : Nat) : (support d x).Sublist (basis d) := by
  exact (List.filter_sublist (p := fun i => x.testBit i)).map _

theorem support_succ (n x : Nat) : support (n+1) x =
    support n x ++ (if x.testBit n then [2^n] else []) := by
  cases h : x.testBit n <;> simp [support,List.range_succ,h]

theorem sum_append (col : Nat → Vec) (A B : List Nat) :
    sum col (A++B) = add (sum col A) (sum col B) := by
  induction A with
  | nil => simp [sum,zero_add]
  | cons a A ih => simp [sum,ih,add_assoc]

theorem support_sum (D n x y : Nat) (hn : n≤D) :
    sum (dot D) (support n x) y = dot n x y := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hlt : n<D := by omega
    have hle : n≤D := by omega
    rw [support_succ,sum_append,dot]
    cases h : x.testBit n <;>
      simp [add,sum,zero,ih hle,dot_unit,hlt]

theorem basis_spans (d x : Nat) : Span (dot d) (basis d) (dot d x) := by
  refine ⟨support d x,(support_sublist d x).nodup (basis_nodup d),
    (support_sublist d x).subset,?_⟩
  funext y
  exact support_sum d d x y (Nat.le_refl d)

theorem gram_upper (d : Nat) : ∃ W, Closed (arc d) (active d) d W ∧ ∃ C,W C := by
  apply binary_strategy_exists (dot d) (arc d) (active d) d
  · intro a ha; exact ha.2
  · intro a v ha hv hne h; exact ⟨Ne.symm hne,h⟩
  · refine ⟨basis d,basis_length d,basis_nodup d,basis_active d,?_⟩
    intro a ha; exact basis_spans d a

-- An independent active set can be forced into an occupied placement.
theorem independent_forces (a : Nat → Nat → Prop) (act : Nat → Prop) (g : Nat)
    (W : List Nat → Prop) (hc : Closed a act g W) (I : List Nat)
    (hi : ∀ u∈I,act u) (hn : ∀ u∈I,∀ v∈I,¬a u v)
    (hex : ∃ C,W C) : ∃ C,W C ∧ I⊆C := by
  induction I with
  | nil => obtain ⟨C,hC⟩ := hex; exact ⟨C,hC,by simp⟩
  | cons u I ih =>
    have hin : ∀ v∈I,act v := fun v hv => hi v (by simp [hv])
    have hnn : ∀ v∈I,∀ w∈I,¬a v w := fun v hv w hw => hn v (by simp [hv]) w (by simp [hw])
    obtain ⟨C,hC,hsub⟩ := ih hin hnn
    by_cases hu : u∈C
    · exact ⟨C,hC,by intro x hx; rcases List.mem_cons.mp hx with rfl|hx; exact hu; exact hsub hx⟩
    · obtain ⟨v,hv,har,hnext⟩ := (hc C hC).2.2.2 u (hi u (by simp)) hu
      have hvI : v∉I := fun h => hn v (by simp [h]) u (by simp) har
      refine ⟨u::C.erase v,hnext,?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with rfl|hx
      · simp
      · have hne : x≠v := fun h => hvI (h ▸ hx)
        exact List.mem_cons.mpr (Or.inr ((List.mem_erase_of_ne hne).mpr (hsub hx)))

theorem gram_lower (d g : Nat) (W : List Nat → Prop) (hc : Closed (arc d) (active d) g W)
    (hex : ∃ C,W C) : d≤g := by
  obtain ⟨C,hC,hsub⟩ := independent_forces (arc d) (active d) g W hc (basis d)
    (basis_active d) (basis_independent d) hex
  have hh := (basis_nodup d).length_le_of_subset hsub
  rwa [basis_length,(hc C hC).1] at hh

-- Exact minimum guard count for the entire Gram-graph family.
theorem gram_exact (d : Nat) :
    (∃ W,Closed (arc d) (active d) d W ∧ ∃ C,W C) ∧
    (∀ g W,Closed (arc d) (active d) g W → (∃ C,W C) → d≤g) :=
  ⟨gram_upper d,gram_lower d⟩

-- Cardinality of the vertex set: each pair 2x,2x+1 has opposite parity.
def vertices (d : Nat) : List Nat := (List.range (2^d)).filter (fun x => dot d x x)

theorem vertices_mem (d x : Nat) : x∈vertices d ↔ active d x := by
  simp [vertices,active]

theorem vertices_nodup (d : Nat) : (vertices d).Nodup :=
  List.filter_sublist.nodup List.nodup_range

theorem dot_shift (d x y : Nat) : dot (d+1) x y =
    ((x.testBit 0 && y.testBit 0) ^^ dot d (x/2) (y/2)) := by
  induction d with
  | zero => simp [dot]
  | succ d ih =>
    rw [dot,ih,Nat.testBit_succ,Nat.testBit_succ,dot,Bool.xor_assoc]

theorem dot_even (d x : Nat) : dot (d+1) (2*x) (2*x) = dot d x x := by
  rw [dot_shift,Nat.testBit_zero]
  have he : (2*x)%2=0 := by omega
  have hd : (2*x)/2=x := by omega
  simp [he,hd]

theorem dot_odd (d x : Nat) : dot (d+1) (2*x+1) (2*x+1) = !(dot d x x) := by
  rw [dot_shift,Nat.testBit_zero]
  have he : (2*x+1)%2=1 := by omega
  have hd : (2*x+1)/2=x := by omega
  simp [he,hd]

theorem range_pairs (n : Nat) : List.range (2*n) =
    (List.range n).flatMap (fun x => [2*x,2*x+1]) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he : 2*(n+1)=2*n+1+1 := by omega
    rw [he,List.range_succ,List.range_succ,List.range_succ,List.flatMap_append,←ih]
    simp [List.append_assoc]

theorem count_pairs (d : Nat) (L : List Nat) :
    ((L.flatMap (fun x => [2*x,2*x+1])).filter (fun x => dot (d+1) x x)).length = L.length := by
  induction L with
  | nil => rfl
  | cons x L ih =>
    simp only [List.flatMap_cons,List.filter_append,List.length_append,ih,List.length_cons]
    simp only [List.filter_cons,dot_even,dot_odd]
    cases dot d x x <;> simp <;> omega

theorem vertices_count (d : Nat) : (vertices (d+1)).length = 2^d := by
  unfold vertices
  have he : 2^(d+1)=2*2^d := by rw [Nat.pow_succ,Nat.mul_comm]
  rw [he,range_pairs,count_pairs,List.length_range]

-- Finite clique-cover certificate in the d=6 member.
def adjB (d x y : Nat) : Bool := (x != y) && dot d x y

theorem adjB_iff (d x y : Nat) : adjB d x y = true ↔ arc d x y := by
  simp [adjB,arc]

instance (d x y : Nat) : Decidable (arc d x y) :=
  decidable_of_iff (adjB d x y = true) (adjB_iff d x y)

def hasClique (d : Nat) : Nat → List Nat → Bool
  | 0, _ => true
  | k+1, L => L.any (fun x => hasClique d k (L.filter (adjB d x)))

theorem clique_search_complete (d : Nat) (C L : List Nat)
    (hc : C.Pairwise (arc d)) (hs : C⊆L) : hasClique d C.length L = true := by
  induction C generalizing L with
  | nil => rfl
  | cons x C ih =>
    rw [List.pairwise_cons] at hc
    change L.any (fun y => hasClique d C.length (L.filter (adjB d y))) = true
    refine List.any_eq_true.mpr ⟨x,hs (by simp),?_⟩
    apply ih (L.filter (adjB d x)) hc.2
    intro y hy
    exact List.mem_filter.mpr ⟨hs (by simp [hy]),(adjB_iff d x y).mpr (hc.1 y hy)⟩

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem no_five_clique : hasClique 6 5 (vertices 6) = false := by decide

theorem clique6_size (C : List Nat) (hc : C.Pairwise (arc 6))
    (hs : C⊆vertices 6) : C.length≤4 := by
  by_cases hn : C.length≤4
  · exact hn
  have hlen : (C.take 5).length=5 := by rw [List.length_take]; omega
  have h := clique_search_complete 6 (C.take 5) (vertices 6)
    ((List.Pairwise.sublist (List.take_sublist 5 C) hc)) ((List.take_sublist 5 C).subset.trans hs)
  rw [hlen,no_five_clique] at h
  contradiction

def CliqueCover (d : Nat) (L : List (List Nat)) : Prop :=
  (∀ C∈L, C.Pairwise (arc d) ∧ C⊆vertices d) ∧ vertices d⊆L.flatten

def cover6 : List (List Nat) :=
  [[1,13,49,61],[2,14,50,62],[4,7,52,55],[8,11,56,59],
   [16,19,28,31],[21,26,38,41],[22,25,37,42],[32,35,44,47]]

theorem cover6_valid : CliqueCover 6 cover6 := by
  change (∀ C∈cover6, C.Pairwise (arc 6) ∧ ∀ x∈C, x∈vertices 6) ∧
    ∀ x∈vertices 6, x∈cover6.flatten
  decide

theorem cover6_flatten_bound (L : List (List Nat))
    (h : ∀ C∈L,C.Pairwise (arc 6) ∧ C⊆vertices 6) : L.flatten.length≤4*L.length := by
  induction L with
  | nil => simp
  | cons C L ih =>
    have hb := h C (by simp)
    have hc := clique6_size C hb.1 hb.2
    have hl := ih (fun X hX => h X (by simp [hX]))
    simp only [List.flatten_cons,List.length_append,List.length_cons]
    omega

theorem cover6_lower (L : List (List Nat)) (h : CliqueCover 6 L) : 8≤L.length := by
  have h1 := (vertices_nodup 6).length_le_of_subset h.2
  have h2 := cover6_flatten_bound L h.1
  have h3 : (vertices 6).length=32 := vertices_count 5
  omega

theorem cover6_exact :
    (∃ L,CliqueCover 6 L ∧ L.length=8) ∧ (∀ L,CliqueCover 6 L → 8≤L.length) :=
  ⟨⟨cover6,cover6_valid,rfl⟩,cover6_lower⟩

#print axioms dot_unit
#print axioms support_sum
#print axioms basis_independent
#print axioms gram_upper
#print axioms independent_forces
#print axioms gram_exact
#print axioms vertices_count
#print axioms clique_search_complete
#print axioms no_five_clique
#print axioms cover6_exact

end GramFamily5
