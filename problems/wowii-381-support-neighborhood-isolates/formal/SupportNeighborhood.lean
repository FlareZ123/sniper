import Std

namespace SupportNeighborhood

abbrev Adj (n : Nat) := Fin n → Fin n → Bool

def vertices (n : Nat) := List.finRange n

def neighbors {n : Nat} (g : Adj n) (v : Fin n) : List (Fin n) :=
  (vertices n).filter (g v)

def neighborhood {n : Nat} (g : Adj n) (S : List (Fin n)) : List (Fin n) :=
  (vertices n).filter (fun v => S.any (g v))

def isolates {n : Nat} (g : Adj n) (S : List (Fin n)) : List (Fin n) :=
  S.filter (fun v => !(S.any (g v)))

def supports {n : Nat} (g : Adj n) : List (Fin n) :=
  (vertices n).filter (fun u => (vertices n).any (fun l => neighbors g l == [u]))

def TotalDominating {n : Nat} (g : Adj n) (D : List (Fin n)) : Prop :=
  ∀ v : Fin n, ∃ u ∈ D, g v u = true

theorem vertices_nodup (n : Nat) : (vertices n).Nodup := List.nodup_finRange n

theorem neighbors_mem {n : Nat} (g : Adj n) (v u : Fin n) :
    u ∈ neighbors g v ↔ g v u = true := by
  simp [neighbors, vertices, List.mem_finRange]

theorem neighborhood_mem {n : Nat} (g : Adj n) (S : List (Fin n)) (v : Fin n) :
    v ∈ neighborhood g S ↔ ∃ u ∈ S, g v u = true := by
  simp [neighborhood, vertices, List.mem_finRange, List.any_eq_true]

theorem isolates_mem {n : Nat} (g : Adj n) (S : List (Fin n)) (v : Fin n) :
    v ∈ isolates g S ↔ v ∈ S ∧ ∀ u ∈ S, g v u ≠ true := by
  simp [isolates, List.any_eq_false]

theorem supports_subset {n : Nat} (g : Adj n) (D : List (Fin n))
    (td : TotalDominating g D) : supports g ⊆ D := by
  intro u hu
  simp [supports, vertices, List.mem_finRange, List.any_eq_true] at hu
  obtain ⟨l, hl⟩ := hu
  obtain ⟨w, hw, hgw⟩ := td l
  have hmem : w ∈ neighbors g l := (neighbors_mem g l w).2 hgw
  rw [hl] at hmem
  have hwu : w = u := by simpa using hmem
  simpa [← hwu] using hw

private theorem filter_split {α : Type} (l : List α) (p : α → Bool) :
    (l.filter p).length + (l.filter (fun x => !p x)).length = l.length := by
  induction l with
  | nil => simp
  | cons a l ih => cases h : p a <;> simp [h, List.filter, ← ih] <;> omega

theorem support_neighbor_isolation {n : Nat} (g : Adj n) (S : List (Fin n))
    (sym : ∀ v u, g v u = g u v) (v : Fin n)
    (hv : v ∈ isolates g (neighborhood g S)) :
    v ∉ S ∧ ∃ u ∈ isolates g S, g v u = true := by
  obtain ⟨hn, hi⟩ := (isolates_mem g (neighborhood g S) v).1 hv
  obtain ⟨u, hu, hgu⟩ := (neighborhood_mem g S v).1 hn
  constructor
  · intro hs
    have hun : u ∈ neighborhood g S := (neighborhood_mem g S u).2 ⟨v, hs, by rw [← sym v u]; exact hgu⟩
    exact hi u hun hgu
  · refine ⟨u, (isolates_mem g S u).2 ⟨hu, ?_⟩, hgu⟩
    intro w hw hgw
    exact hi u ((neighborhood_mem g S u).2 ⟨w, hw, hgw⟩) hgu

private theorem length_nodup_filter {n : Nat} (l : List (Fin n)) (p : Fin n → Bool)
    (h : l.Nodup) : (l.filter p).Nodup :=
  List.Nodup.sublist List.filter_sublist h

private theorem flat_weight_bound {α β : Type} (l : List α) (f : α → List β) (w : α → Nat)
    (h : ∀ a ∈ l, (f a).length ≤ w a) : (l.flatMap f).length ≤ (l.map w).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.flatMap_cons, List.length_append, List.map_cons, List.sum_cons]
    omega

private theorem sum_weight_bound {α : Type} (l : List α) (w : α → Nat) (b : Nat)
    (h : ∀ a ∈ l, w a ≤ b) : (l.map w).sum ≤ b*l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

/-- The counting inequality for any mandatory vertex subset S of a total dominating set. -/
theorem mandatory_degree_bound {n : Nat} (g : Adj n) (D S : List (Fin n))
    (sym : ∀ v u, g v u = g u v) (td : TotalDominating g D)
    (hnD : D.Nodup) (hnS : S.Nodup) (hs : S ⊆ D) :
    (isolates g (neighborhood g S)).length ≤
      ((isolates g S).map (fun u => (neighbors g u).length-1)).sum + (D.length-S.length) := by
  let I := isolates g (neighborhood g S)
  let A := isolates g S
  let B := I.filter (fun v => !(D.contains v))
  let C := I.filter (fun v => D.contains v)
  let E := D.filter (fun v => !(S.contains v))
  let F := D.filter (fun v => S.contains v)
  let f := fun u => (neighbors g u).filter (fun v => !(D.contains v))
  have hnN : (neighborhood g S).Nodup := length_nodup_filter _ _ (vertices_nodup n)
  have hnI : I.Nodup := length_nodup_filter _ _ hnN
  have hBC : C.length+B.length=I.length := filter_split I (fun v => D.contains v)
  have hFE : F.length+E.length=D.length := filter_split D (fun v => S.contains v)
  have hSF : S ⊆ F := by
    intro v hv
    exact List.mem_filter.2 ⟨hs hv, List.contains_iff_mem.2 hv⟩
  have hFS : F ⊆ S := by
    intro v hv
    exact List.contains_iff_mem.1 (List.mem_filter.1 hv).2
  have hSFlen := hnS.length_le_of_subset hSF
  have hFSlen := (length_nodup_filter D _ hnD).length_le_of_subset hFS
  have hE : E.length = D.length-S.length := by
    change S.length ≤ F.length at hSFlen
    change F.length ≤ S.length at hFSlen
    omega
  have hCE : C ⊆ E := by
    intro v hv
    obtain ⟨hvI, hvD⟩ := List.mem_filter.1 hv
    have hvs := (support_neighbor_isolation g S sym v hvI).1
    exact List.mem_filter.2 ⟨List.contains_iff_mem.1 hvD, by simp [hvs]⟩
  have hClen : C.length ≤ E.length := (length_nodup_filter I _ hnI).length_le_of_subset hCE
  have hBA : B ⊆ A.flatMap f := by
    intro v hv
    obtain ⟨hvI, hvD⟩ := List.mem_filter.1 hv
    obtain ⟨u, hu, hgu⟩ := (support_neighbor_isolation g S sym v hvI).2
    exact List.mem_flatMap.2 ⟨u, hu, List.mem_filter.2 ⟨(neighbors_mem g u v).2 (by rw [← sym v u]; exact hgu), hvD⟩⟩
  have hBlen : B.length ≤ (A.flatMap f).length := (length_nodup_filter I _ hnI).length_le_of_subset hBA
  have hf : ∀ u ∈ A, (f u).length ≤ (neighbors g u).length-1 := by
    intro u hu
    obtain ⟨w, hw, hgw⟩ := td u
    have hmem : w ∈ (neighbors g u).filter (fun v => D.contains v) :=
      List.mem_filter.2 ⟨(neighbors_mem g u w).2 hgw, List.contains_iff_mem.2 hw⟩
    have hp := List.length_pos_of_mem hmem
    have hsum : ((neighbors g u).filter (fun v => D.contains v)).length + (f u).length = (neighbors g u).length :=
      filter_split _ _
    omega
  have hAlen := flat_weight_bound A f (fun u => (neighbors g u).length-1) hf
  change I.length ≤ (A.map (fun u => (neighbors g u).length-1)).sum + (D.length-S.length)
  omega

/-- Uniform degree-cap form of the counting inequality. -/
theorem mandatory_subset_bound {n : Nat} (g : Adj n) (D S : List (Fin n)) (d : Nat)
    (sym : ∀ v u, g v u = g u v) (td : TotalDominating g D)
    (hnD : D.Nodup) (hnS : S.Nodup) (hs : S ⊆ D)
    (hdeg : ∀ u ∈ S, (neighbors g u).length ≤ d) :
    (isolates g (neighborhood g S)).length ≤
      (d-1)*(isolates g S).length + (D.length-S.length) := by
  have h := mandatory_degree_bound g D S sym td hnD hnS hs
  have hs' : ∀ u ∈ isolates g S, (neighbors g u).length-1 ≤ d-1 := by
    intro u hu
    have hd := hdeg u ((isolates_mem g S u).1 hu).1
    omega
  have hb := sum_weight_bound (isolates g S) (fun u => (neighbors g u).length-1) (d-1) hs'
  omega

/-- The other, degree-sum, half of the weighted minimum bound. -/
theorem neighborhood_degree_sum {n : Nat} (g : Adj n) (S : List (Fin n))
    (sym : ∀ v u, g v u = g u v) :
    (isolates g (neighborhood g S)).length ≤ ((isolates g S).map (fun u => (neighbors g u).length)).sum := by
  let I := isolates g (neighborhood g S)
  let A := isolates g S
  have hnN : (neighborhood g S).Nodup := length_nodup_filter _ _ (vertices_nodup n)
  have hnI : I.Nodup := length_nodup_filter _ _ hnN
  have hsub : I ⊆ A.flatMap (neighbors g) := by
    intro v hv
    obtain ⟨u, hu, hgu⟩ := (support_neighbor_isolation g S sym v hv).2
    exact List.mem_flatMap.2 ⟨u, hu, (neighbors_mem g u v).2 (by rw [← sym v u]; exact hgu)⟩
  exact (List.length_flatMap ▸ hnI.length_le_of_subset hsub)

/-- Sharp upper envelope, valid for arbitrary finite symmetric graphs with mandatory S. -/
theorem mandatory_sharp_bound {n : Nat} (g : Adj n) (D S : List (Fin n)) (d : Nat)
    (sym : ∀ v u, g v u = g u v) (td : TotalDominating g D)
    (hnD : D.Nodup) (hnS : S.Nodup) (hs : S ⊆ D)
    (hdeg : ∀ u ∈ S, (neighbors g u).length ≤ d) (hd : 2 ≤ d) :
    (isolates g (neighborhood g S)).length ≤ (d-1)*(D.length-1)+1 := by
  let I := isolates g (neighborhood g S)
  let A := isolates g S
  have h := mandatory_subset_bound g D S d sym td hnD hnS hs hdeg
  have hAS : A.length ≤ S.length := List.length_filter_le _ _
  by_cases hA : A = []
  · have hi : I = [] := by
      cases hI : I with
      | nil => rfl
      | cons v l =>
        have hv : v ∈ I := by rw [hI]; simp
        obtain ⟨u, hu, _⟩ := (support_neighbor_isolation g S sym v hv).2
        change u ∈ A at hu
        simp [hA] at hu
    change I.length ≤ _
    simp [hi]
  · obtain ⟨u, hu⟩ := List.exists_mem_of_ne_nil A hA
    obtain ⟨v, hv, hgv⟩ := td u
    have hvS : v ∉ S := fun hvS => ((isolates_mem g S u).1 hu).2 v hvS hgv
    have hsub : S ⊆ D.filter (fun w => w != v) := by
      intro w hw
      have hne : w ≠ v := by intro he; exact hvS (he ▸ hw)
      exact List.mem_filter.2 ⟨hs hw, by simp [hne]⟩
    have hl := hnS.length_le_of_subset hsub
    have hp : v ∈ D.filter (fun w => w == v) := List.mem_filter.2 ⟨hv, by simp⟩
    have hpos := List.length_pos_of_mem hp
    have hsplit := filter_split D (fun w => w == v)
    have hsk : S.length ≤ D.length-1 := by
      simp only [bne] at hl
      omega
    have hmul := Nat.mul_le_mul_left (d-1) hAS
    have hm : (d-2)*S.length ≤ (d-2)*(D.length-1) := Nat.mul_le_mul_left (d-2) hsk
    have heq : d-1 = (d-2)+1 := by omega
    have hk : D.length-1+1=D.length := by omega
    change I.length ≤ (d-1)*(D.length-1)+1
    change I.length ≤ (d-1)*A.length+(D.length-S.length) at h
    simp only [heq, Nat.add_mul, Nat.one_mul] at hmul h ⊢
    omega

/-- The conjecture, and its sharp improvement, expressed using any total dominating set.
    Taking a set of minimum cardinality gives the gamma_t statement. -/
theorem wowii381 {n : Nat} (g : Adj n) (D : List (Fin n)) (d : Nat)
    (sym : ∀ v u, g v u = g u v) (td : TotalDominating g D) (hnD : D.Nodup)
    (hdeg : ∀ u ∈ supports g, (neighbors g u).length ≤ d) (hd : 2 ≤ d) :
    (isolates g (neighborhood g (supports g))).length ≤ (d-1)*(D.length-1)+1 := by
  exact mandatory_sharp_bound g D (supports g) d sym td hnD
    (length_nodup_filter _ _ (vertices_nodup n)) (supports_subset g D td) hdeg hd

/-- Original conjecture, with the positive denominator cleared. -/
theorem wowii381_original {n : Nat} (g : Adj n) (D : List (Fin n)) (d : Nat)
    (hn : 0 < n) (sym : ∀ v u, g v u = g u v) (td : TotalDominating g D)
    (hnD : D.Nodup) (hdeg : ∀ u ∈ supports g, (neighbors g u).length ≤ d) (hd : 2 ≤ d) :
    (isolates g (neighborhood g (supports g))).length ≤ (d-1)*D.length := by
  obtain ⟨u, hu, _⟩ := td ⟨0, hn⟩
  have hk := List.length_pos_of_mem hu
  have he : D.length-1+1=D.length := by omega
  calc
    _ ≤ (d-1)*(D.length-1)+1 := wowii381 g D d sym td hnD hdeg hd
    _ ≤ (d-1)*(D.length-1)+(d-1) := by omega
    _ = (d-1)*(D.length-1+1) := by simp [Nat.mul_add]
    _ = (d-1)*D.length := by rw [he]

theorem supports_mem_iff {n : Nat} (g : Adj n) (u : Fin n) :
    u ∈ supports g ↔ ∃ l : Fin n, (neighbors g l).length = 1 ∧ g l u = true := by
  simp [supports, vertices, List.mem_finRange, List.any_eq_true]
  constructor
  · rintro ⟨l, hl⟩
    exact ⟨l, by rw [hl]; rfl, (neighbors_mem g l u).1 (by rw [hl]; simp)⟩
  · rintro ⟨l, hlen, hgu⟩
    have hu := (neighbors_mem g l u).2 hgu
    refine ⟨l, ?_⟩
    cases h : neighbors g l with
    | nil => simp [h] at hlen
    | cons a t =>
      have ht : t = [] := by simpa [h] using hlen
      simp [h, ht] at hu
      simp [ht, hu]

#print axioms mandatory_degree_bound
#print axioms neighborhood_degree_sum
#print axioms wowii381
#print axioms wowii381_original
#print axioms supports_mem_iff
end SupportNeighborhood
