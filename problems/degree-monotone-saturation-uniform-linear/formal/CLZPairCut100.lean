import CLZRooted100

/-! Connected pair-deletion traceability forces any cut vertex to be universal. -/
namespace CLZPairCut100
open CLZGirth100 CLZRooted100
variable {V : Type} {E : V → V → Prop}

def DeletedTwo (u v : V) (l : List V) : Prop :=
  Walk E l ∧ (u :: v :: l).Nodup ∧ ∀ w, w ∈ u :: v :: l

def PairDeleteTraceable : Prop :=
  ∀ u v, u ≠ v → ¬ E u v → ∃ l, DeletedTwo (E := E) u v l

def HasNonneighbor : Prop := ∀ u : V, ∃ v, u ≠ v ∧ ¬ E u v

theorem from_constant {R : V → Prop} {a : V} {l : List V}
    (h : From E a l) (rel : ∀ u ∈ a :: l, ∀ v ∈ a :: l, E u v → (R u ↔ R v)) :
    ∀ z ∈ l, R a ↔ R z := by
  induction l generalizing a with
  | nil => simp
  | cons b l ih =>
    have hab := rel a (by simp) b (by simp) h.1
    intro z hz
    rcases List.mem_cons.mp hz with heq | hm
    · simpa [heq] using hab
    · exact hab.trans (ih h.2 (fun u hu v hv he => rel u (by simp [hu]) v (by simp [hv]) he) z hm)

theorem walk_constant {R : V → Prop} {l : List V} (h : Walk E l)
    (rel : ∀ u ∈ l, ∀ v ∈ l, E u v → (R u ↔ R v)) :
    ∀ u ∈ l, ∀ v ∈ l, R u ↔ R v := by
  cases l with
  | nil => simp
  | cons a l =>
    have hall : ∀ z ∈ a :: l, R a ↔ R z := by
      intro z hz
      rcases List.mem_cons.mp hz with heq | hm
      · simp [heq]
      · exact from_constant h rel z hm
    exact fun u hu v hv => (hall u hu).symm.trans (hall v hv)

theorem deleted_two_miss {u v : V} {l : List V} (h : DeletedTwo (E := E) u v l) :
    u ∉ l ∧ v ∉ l := by
  have hu := (List.nodup_cons.mp h.2.1).1
  have hv := (List.nodup_cons.mp (List.nodup_cons.mp h.2.1).2).1
  exact ⟨fun hm => hu (by simp [hm]),hv⟩

theorem deleted_two_mem {u v w : V} {l : List V} (h : DeletedTwo (E := E) u v l)
    (hwu : w ≠ u) (hwv : w ≠ v) : w ∈ l := by
  simpa [hwu,hwv] using h.2.2 w

-- In a graph with a spanning path and pair-deletion traceability, every
-- nonuniversal vertex c has the singleton-deletion cut property.
theorem nonuniversal_not_cut (sym : ∀ {a b}, E a b → E b a)
    (tr : Traceable E) (pdt : PairDeleteTraceable (E := E))
    {c v : V} (hcv : c ≠ v) (hncv : ¬ E c v) (R : V → Prop)
    (hc : ¬ R c) (hR : ∃ w, R w) (hT : ∃ u, u ≠ c ∧ ¬ R u) :
    ∃ w u, R w ∧ ¬ R u ∧ u ≠ c ∧ E u w := by
  classical
  by_cases cross : ∃ w u, R w ∧ ¬ R u ∧ u ≠ c ∧ E u w
  · exact cross
  have nc : ∀ w u, R w → ¬ R u → u ≠ c → ¬ E u w := by
    intro w u hw hu huc he
    exact cross ⟨w,u,hw,hu,huc,he⟩
  obtain ⟨l,h⟩ := pdt c v hcv hncv
  have miss := deleted_two_miss h
  have mono : ∀ a ∈ l, ∀ b ∈ l, R a ↔ R b := by
    apply walk_constant h.1
    intro a ha b hb he
    constructor
    · intro hra
      by_cases hrb : R b
      · exact hrb
      · exact False.elim (nc a b hra hrb (fun eq => miss.1 (eq ▸ hb)) (sym he))
    · intro hrb
      by_cases hra : R a
      · exact hra
      · exact False.elim (nc b a hrb hra (fun eq => miss.1 (eq ▸ ha)) he)
  have iso : ∀ w, w ≠ v → ¬ E v w := by
    intro w hw he
    by_cases hwc : w = c
    · exact hncv (sym (hwc ▸ he))
    by_cases hvr : R v
    · have hwr : R w := by
        by_cases hwr : R w
        · exact hwr
        · exact False.elim (nc v w hvr hwr hwc (sym he))
      obtain ⟨b,hbc,hbr⟩ := hT
      have hbv : b ≠ v := fun eq => hbr (eq ▸ hvr)
      exact hbr ((mono w (deleted_two_mem h hwc hw) b (deleted_two_mem h hbc hbv)).mp hwr)
    · have hwr : ¬ R w := fun hr => nc w v hr hvr (Ne.symm hcv) he
      obtain ⟨a,har⟩ := hR
      have hac : a ≠ c := fun eq => hc (eq ▸ har)
      have hav : a ≠ v := fun eq => hvr (eq ▸ har)
      exact hwr ((mono a (deleted_two_mem h hac hav) w (deleted_two_mem h hwc hw)).mp har)
  obtain ⟨q,hq,_,hcover⟩ := tr
  have all : ∀ a ∈ q, ∀ b ∈ q, a = v ↔ b = v := by
    apply walk_constant hq
    intro a _ b _ he
    constructor
    · intro ha
      by_cases hb : b = v
      · exact hb
      · exact False.elim (iso b hb (ha ▸ he))
    · intro hb
      by_cases ha : a = v
      · exact ha
      · exact False.elim (iso a ha (sym (hb ▸ he)))
  exact False.elim (hcv ((all v (hcover v) c (hcover c)).mp rfl))

theorem traceable_pairdelete_nocut (sym : ∀ {a b}, E a b → E b a)
    (tr : Traceable E) (pdt : PairDeleteTraceable (E := E))
    (nn : HasNonneighbor (E := E)) : NoSingletonCut (E := E) := by
  intro c R hc hr ht
  obtain ⟨v,hcv,hncv⟩ := nn c
  exact nonuniversal_not_cut sym tr pdt hcv hncv R hc hr ht

-- The exact endpoint conclusion relevant to a degree class larger than d+1:
-- every root supporting a Hamilton path has two nonadjacent reachable ends.
theorem rooted_nonadjacent_ends (sym : ∀ {a b}, E a b → E b a)
    (pdt : PairDeleteTraceable (E := E)) (nn : HasNonneighbor (E := E))
    {x y : V} (hxy : Reach (E := E) x y) :
    ∃ a b, Reach (E := E) x a ∧ Reach (E := E) x b ∧ a ≠ b ∧ ¬ E a b := by
  classical
  by_cases ex : ∃ a b, Reach (E := E) x a ∧ Reach (E := E) x b ∧ a ≠ b ∧ ¬ E a b
  · exact ex
  have cl : IsClique (E := E) (Reach (E := E) x) := by
    intro a b ha hb hab
    by_cases e : E a b
    · exact e
    · exact False.elim (ex ⟨a,b,ha,hb,hab,e⟩)
  obtain ⟨z,hxz,hnxz⟩ := nn x
  have tr : Traceable E := by
    obtain ⟨l,h,_⟩ := hxy
    exact ⟨l,h.2.1,h.2.2.1,h.2.2.2⟩
  have all := rooted_clique_all_but_root sym (traceable_pairdelete_nocut sym tr pdt nn) (Ne.symm hxz) hxy cl
  -- A clique of all vertices other than x plus a neighbor of x contains a
  -- universal vertex, contradicting the nonneighbor hypothesis.
  obtain ⟨l,h,_⟩ := hxy
  obtain ⟨t,eq⟩ := List.head?_eq_some_iff.mp h.1
  rw [eq] at h
  cases t with
  | nil =>
    have he : z = x := by simpa using h.2.2.2 z
    exact False.elim (hxz he.symm)
  | cons a t =>
    have hax : a ≠ x := by
      intro heq
      exact (List.nodup_cons.mp h.2.2.1).1 (by simp [heq])
    obtain ⟨b,hab,hnab⟩ := nn a
    by_cases hbx : b = x
    · exact False.elim (hnab (hbx ▸ sym h.2.1.1))
    · exact False.elim (hnab (cl a b ((all a).mpr hax) ((all b).mpr hbx) hab))

#print axioms nonuniversal_not_cut
#print axioms rooted_nonadjacent_ends
end CLZPairCut100
