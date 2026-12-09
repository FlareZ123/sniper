import Std

/-! Independent blowups of finite simple graphs.  All traces are literal
closed-neighborhood row/witness traces on Fin n × Fin t; no graph parameter
or combinatorial counting principle is axiomatized. -/
namespace BlowupRecognition95
abbrev Clone (n t : Nat) := Fin n × Fin t

def Cover (E : Fin n → Fin n → Prop) (r w : Clone n t) : Prop :=
  r = w ∨ E r.1 w.1

def Legal (E : Fin n → Fin n → Prop) (r w : Fin k → Clone n t) : Prop :=
  (∀ i, Cover E (r i) (w i)) ∧ ∀ i j, i < j → ¬ Cover E (r i) (w j)

def Early (E : Fin n → Fin n → Prop) (r : Fin k → Clone n t) (x : Fin n) : Prop :=
  ∃ i, (r i).1 = x ∧ ∀ j, j < i → ¬ E (r j).1 x

def Independent (E : Fin n → Fin n → Prop) (I : List (Fin n)) : Prop :=
  I.Nodup ∧ ∀ x ∈ I, ∀ y ∈ I, ¬ E x y

def Good (E : Fin n → Fin n → Prop) (I : List (Fin n)) : Prop :=
  ∀ x y, x ∉ I → y ∉ I → E x y → ∃ u ∈ I, E x u ∧ E y u

def MaxIndependent (E : Fin n → Fin n → Prop) (a : Nat) : Prop :=
  (∀ I, Independent E I → I.length ≤ a) ∧
  ∃ I, Independent E I ∧ I.length = a

variable {n t k a : Nat} {E : Fin n → Fin n → Prop}
variable {r w : Fin k → Clone n t}

theorem row_injective (h : Legal E r w) (i j : Fin k) (he : r i = r j) : i = j := by
  rcases Nat.lt_trichotomy i.val j.val with hlt | hEq | hgt
  · have hh := h.1 j
    rw [← he] at hh
    exact False.elim (h.2 i j hlt hh)
  · exact Fin.ext hEq
  · have hh := h.1 i
    rw [he] at hh
    exact False.elim (h.2 j i hgt hh)

theorem witness_injective (h : Legal E r w) (i j : Fin k) (he : w i = w j) : i = j := by
  rcases Nat.lt_trichotomy i.val j.val with hlt | hEq | hgt
  · have hh := h.1 i
    rw [he] at hh
    exact False.elim (h.2 i j hlt hh)
  · exact Fin.ext hEq
  · have hh := h.1 j
    rw [← he] at hh
    exact False.elim (h.2 j i hgt hh)

theorem early_independent (hsym : ∀ x y, E x y → E y x)
    (hirr : ∀ x, ¬ E x x) {r : Fin k → Clone n t}
    {x y : Fin n} (hx : Early E r x) (hy : Early E r y) : ¬ E x y := by
  rintro hxy
  obtain ⟨i,hi,hip⟩ := hx
  obtain ⟨j,hj,hjp⟩ := hy
  rcases Nat.lt_trichotomy i.val j.val with hlt | he | hgt
  · exact hjp i hlt (hi ▸ hxy)
  · have h : i = j := Fin.ext he
    subst j
    have hxyEq : x = y := hi.symm.trans hj
    exact hirr x (by simpa only [←hxyEq] using hxy)
  · exact hip j hgt (hj ▸ hsym x y hxy)

theorem early_precedes_neighbor (_hsym : ∀ x y, E x y → E y x)
    (hirr : ∀ x, ¬ E x x) {r : Fin k → Clone n t}
    {y : Fin n} (hy : Early E r y) (i : Fin k) (he : E (r i).1 y) :
    ∃ j, j < i ∧ (r j).1 = y := by
  obtain ⟨j,hj,hp⟩ := hy
  refine ⟨j,?_,hj⟩
  rcases Nat.lt_trichotomy j.val i.val with hlt | hEq | hgt
  · exact hlt
  · have hjj : j = i := Fin.ext hEq
    subst j
    exact False.elim (hirr y (hj ▸ he))
  · exact False.elim (hp i hgt he)

theorem nonEarly_prior {r : Fin k → Clone n t} (i : Fin k)
    (hb : ¬Early E r (r i).1) : ∃ j, j < i ∧ E (r j).1 (r i).1 := by
  classical
  apply Classical.byContradiction
  intro hn
  apply hb
  exact ⟨i,rfl,fun j hj he => hn ⟨j,hj,he⟩⟩

theorem nonEarly_witness_neighbor (h : Legal E r w) (i : Fin k)
    (hb : ¬Early E r (r i).1) : E (r i).1 (w i).1 := by
  rcases h.1 i with he | he
  · obtain ⟨j,hj,hadj⟩ := nonEarly_prior i hb
    exact False.elim (h.2 j i hj (Or.inr (he ▸ hadj)))
  · exact he

theorem nonEarly_group_injective (h : Legal E r w) (i j : Fin k)
    (hi : ¬ Early E r (r i).1) (hj : ¬ Early E r (r j).1)
    (he : (r i).1 = (r j).1) : i = j := by
  rcases Nat.lt_trichotomy i.val j.val with hlt | hEq | hgt
  · have hadj := nonEarly_witness_neighbor h j hj
    exact False.elim (h.2 i j hlt (Or.inr (he.symm ▸ hadj)))
  · exact Fin.ext hEq
  · have hadj := nonEarly_witness_neighbor h i hi
    exact False.elim (h.2 j i hgt (Or.inr (he ▸ hadj)))

theorem good_nonEarly_witness_early (hsym : ∀ x y, E x y → E y x)
    (hirr : ∀ x, ¬ E x x) (h : Legal E r w) (I : List (Fin n))
    (hI : ∀ x, x ∈ I ↔ Early E r x) (hg : Good E I) (i : Fin k)
    (hb : ¬Early E r (r i).1) : Early E r (w i).1 := by
  classical
  apply Classical.byContradiction
  intro hy
  obtain ⟨u,hu,hxu,hyu⟩ := hg (r i).1 (w i).1
    (fun hx => hb ((hI _).mp hx)) (fun hx => hy ((hI _).mp hx))
    (nonEarly_witness_neighbor h i hb)
  obtain ⟨j,hji,hju⟩ := early_precedes_neighbor hsym hirr ((hI _).mp hu) i hxu
  exact h.2 j i hji (Or.inr (hju ▸ hsym _ _ hyu))

theorem early_witness_not_selected (hsym : ∀ x y, E x y → E y x)
    (hirr : ∀ x, ¬ E x x) (h : Legal E r w) (i j : Fin k)
    (hb : ¬Early E r (r i).1) (hy : Early E r (w i).1) : w i ≠ r j := by
  intro he
  have hadj := nonEarly_witness_neighbor h i hb
  obtain ⟨u,hui,hu⟩ := early_precedes_neighbor hsym hirr hy i hadj
  rcases Nat.lt_trichotomy j.val i.val with hlt | hEq | hgt
  · exact h.2 j i hlt (Or.inl he.symm)
  · have hj : j = i := Fin.ext hEq
    subst j
    rw [he] at hadj
    exact hirr _ hadj
  · rcases h.1 j with hself | hneighbor
    · have hcov : E (r i).1 (w j).1 := by
        rw [←hself,←he]
        exact hadj
      exact h.2 i j hgt (Or.inr hcov)
    · have huj : u < j := by omega
      have hcov : E (r u).1 (w j).1 := by
        rw [hu,he]
        exact hneighbor
      exact h.2 u j huj (Or.inr hcov)

theorem ofFn_nodup_of_injective {f : Fin k → A}
    (hinj : ∀ i j, f i = f j → i = j) : (List.ofFn f).Nodup := by
  rw [List.nodup_iff_eq_of_getElem_eq]
  intro i j hi hj he
  simp only [List.getElem_ofFn] at he
  exact congrArg Fin.val (hinj _ _ he)

theorem count_into {f : Fin k → A} (L : List A)
    (hinj : ∀ i j, f i = f j → i = j) (hmem : ∀ i, f i ∈ L) : k ≤ L.length := by
  have hh := List.Nodup.length_le_of_subset (ofFn_nodup_of_injective hinj)
    (show List.ofFn f ⊆ L from by
      intro x hx
      obtain ⟨i,rfl⟩ := List.mem_ofFn.mp hx
      exact hmem i)
  simpa using hh

def cloneList (I : List (Fin n)) (t : Nat) : List (Clone n t) :=
  I.flatMap (fun x => (List.finRange t).map (fun c => (x,c)))

theorem cloneList_length (I : List (Fin n)) (t : Nat) :
    (cloneList I t).length = I.length*t := by
  induction I with
  | nil => simp [cloneList]
  | cons x xs ih => simp [cloneList, Nat.add_mul, ← ih]; omega

theorem cloneList_mem (I : List (Fin n)) (x : Clone n t) :
    x ∈ cloneList I t ↔ x.1 ∈ I := by
  constructor
  · intro hm
    obtain ⟨y,hy,hx⟩ := List.mem_flatMap.mp hm
    obtain ⟨c,_,he⟩ := List.mem_map.mp hx
    simpa [← he] using hy
  · intro hx
    apply List.mem_flatMap.mpr
    exact ⟨x.1,hx,List.mem_map.mpr ⟨x.2,List.mem_finRange _,rfl⟩⟩

theorem coarse_bound (h : Legal E r w) (I : List (Fin n))
    (hI : ∀ x, x ∈ I ↔ Early E r x) : k ≤ I.length*t+n := by
  classical
  let f : Fin k → Sum (Clone n t) (Fin n) := fun i =>
    if Early E r (r i).1 then .inl (r i) else .inr (r i).1
  have hinj : ∀ i j, f i = f j → i = j := by
    intro i j he
    by_cases hi : Early E r (r i).1 <;> by_cases hj : Early E r (r j).1 <;>
      simp only [f, hi,hj,ite_true,ite_false,Sum.inl.injEq,Sum.inr.injEq] at he
    · exact row_injective h i j he
    · contradiction
    · contradiction
    · exact nonEarly_group_injective h i j hi hj he
  let L : List (Sum (Clone n t) (Fin n)) :=
    (cloneList I t).map Sum.inl ++ (List.finRange n).map Sum.inr
  have hmem : ∀ i, f i ∈ L := by
    intro i
    by_cases hi : Early E r (r i).1
    · simp only [f, hi,ite_true,L,List.mem_append]
      left
      exact List.mem_map.mpr ⟨r i,(cloneList_mem I (r i)).mpr ((hI _).mpr hi),rfl⟩
    · simp only [f,hi,ite_false,L,List.mem_append]
      right
      exact List.mem_map.mpr ⟨(r i).1,List.mem_finRange _,rfl⟩
  simpa [L,cloneList_length] using count_into L hinj hmem

theorem good_bound (hsym : ∀ x y, E x y → E y x)
    (hirr : ∀ x, ¬E x x) (h : Legal E r w) (I : List (Fin n))
    (hI : ∀ x, x ∈ I ↔ Early E r x) (hg : Good E I) : k ≤ I.length*t := by
  classical
  let f : Fin k → Clone n t := fun i => if Early E r (r i).1 then r i else w i
  have hearly : ∀ i, ¬Early E r (r i).1 → Early E r (w i).1 :=
    good_nonEarly_witness_early hsym hirr h I hI hg
  have hinj : ∀ i j, f i = f j → i = j := by
    intro i j he
    by_cases hi : Early E r (r i).1 <;> by_cases hj : Early E r (r j).1 <;>
      simp only [f,hi,hj,ite_true,ite_false] at he
    · exact row_injective h i j he
    · exact False.elim (early_witness_not_selected hsym hirr h j i hj (hearly j hj) he.symm)
    · exact False.elim (early_witness_not_selected hsym hirr h i j hi (hearly i hi) he)
    · exact witness_injective h i j he
  have hmem : ∀ i, f i ∈ cloneList I t := by
    intro i
    rw [cloneList_mem]
    by_cases hi : Early E r (r i).1
    · simpa [f,hi] using (hI _).mpr hi
    · simpa [f,hi] using (hI _).mpr (hearly i hi)
  simpa [cloneList_length] using count_into (cloneList I t) hinj hmem

/-- Upper bound for an actual independent t-blowup. A maximum independent
set has size a. Every independent set of that size has the common-neighbor
property. The conclusion quantifies over all literal trace lengths k. -/
theorem largeBlowup_upper (E : Fin n → Fin n → Prop)
    (hsym : ∀ x y, E x y → E y x) (hirr : ∀ x, ¬E x x)
    (hmax : MaxIndependent E a)
    (hgood : ∀ I, Independent E I → I.length = a → Good E I)
    (ht : n < t) (r w : Fin k → Clone n t) (h : Legal E r w) : k ≤ a*t := by
  classical
  let I := (List.finRange n).filter (fun x => decide (Early E r x))
  have hI : ∀ x, x ∈ I ↔ Early E r x := by intro x; simp [I]
  have hind : Independent E I := by
    refine ⟨List.Nodup.sublist List.filter_sublist (List.nodup_finRange n),?_⟩
    intro x hx y hy
    exact early_independent hsym hirr ((hI _).mp hx) ((hI _).mp hy)
  have hle := hmax.1 I hind
  by_cases he : I.length = a
  · have hh := good_bound hsym hirr h I hI (hgood I hind he)
    simpa [he] using hh
  · have hlt : I.length+1 ≤ a := by omega
    have hmul := Nat.mul_le_mul_right t hlt
    rw [Nat.add_mul, Nat.one_mul] at hmul
    have hc := coarse_bound h I hI
    omega

/-! Literal lower witnesses and converse. -/
def ListTrace (E : Fin n → Fin n → Prop) (ps : List (Clone n t × Clone n t)) : Prop :=
  (∀ p ∈ ps, Cover E p.1 p.2) ∧
  ps.Pairwise (fun p q => ¬Cover E p.1 q.2)

theorem listTrace_append (P Q : List (Clone n t × Clone n t))
    (hp : ListTrace E P) (hq : ListTrace E Q)
    (hcross : ∀ p ∈ P, ∀ q ∈ Q, ¬Cover E p.1 q.2) : ListTrace E (P++Q) := by
  refine ⟨?_,List.pairwise_append.mpr ⟨hp.2,hq.2,hcross⟩⟩
  intro p hm
  rcases List.mem_append.mp hm with hm|hm
  · exact hp.1 p hm
  · exact hq.1 p hm

theorem listTrace_indexed (ps : List (Clone n t × Clone n t)) (h : ListTrace E ps) :
    ∃ (r w : Fin ps.length → Clone n t), Legal E r w := by
  refine ⟨fun i => ps[i.val].1,fun i => ps[i.val].2,?_,?_⟩
  · intro i
    exact h.1 _ (List.getElem_mem i.isLt)
  · intro i j hij
    exact List.pairwise_iff_getElem.mp h.2 _ _ i.isLt j.isLt hij

theorem cloneList_nodup (I : List (Fin n)) (h : I.Nodup) : (cloneList I t).Nodup := by
  induction I with
  | nil => simp [cloneList]
  | cons x xs ih =>
    obtain ⟨hx,hxs⟩ := List.nodup_cons.mp h
    change List.Pairwise (· ≠ ·) (((List.finRange t).map fun c => (x,c)) ++ cloneList xs t)
    apply List.pairwise_append.mpr
    refine ⟨?_,ih hxs,?_⟩
    · apply List.pairwise_map.mpr
      exact (List.nodup_finRange t).imp (fun hn he => hn (congrArg Prod.snd he))
    · intro a ha b hb he
      obtain ⟨c,_,rfl⟩ := List.mem_map.mp ha
      have hm := (cloneList_mem xs b).mp hb
      rw [←he] at hm
      exact hx hm

def selfRows (I : List (Fin n)) (t : Nat) : List (Clone n t × Clone n t) :=
  (cloneList I t).map fun p => (p,p)

theorem selfRows_length (I : List (Fin n)) (t : Nat) : (selfRows I t).length=I.length*t := by
  simp [selfRows,cloneList_length]

theorem selfRows_mem (I : List (Fin n)) (p : Clone n t × Clone n t) (h : p ∈ selfRows I t) :
    p.1 = p.2 ∧ p.1.1 ∈ I := by
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp h
  exact ⟨rfl,(cloneList_mem I x).mp hx⟩

theorem selfRows_legal (I : List (Fin n)) (hind : Independent E I) : ListTrace E (selfRows I t) := by
  constructor
  · intro p hp
    exact Or.inl (selfRows_mem I p hp).1
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ (cloneList_nodup I hind.1)
    intro x y hx hy hne hcov
    rcases hcov with he|he
    · exact hne he
    · exact hind.2 x.1 ((cloneList_mem I x).mp hx) y.1 ((cloneList_mem I y).mp hy) he

theorem alpha_trace (E : Fin n → Fin n → Prop) (hmax : MaxIndependent E a) (t : Nat) :
    ∃ (r w : Fin (a*t) → Clone n t), Legal E r w := by
  obtain ⟨I,hI,ha⟩ := hmax.2
  have h := listTrace_indexed (selfRows I t) (selfRows_legal I hI)
  rwa [selfRows_length,ha] at h

theorem filter_partition_length (p : A → Bool) (L : List A) :
    (L.filter p).length + (L.filter fun x => !(p x)).length = L.length := by
  induction L with
  | nil => rfl
  | cons x xs ih => cases h : p x <;> simp [h] <;> omega

theorem bad_max_trace (hsym : ∀ x y, E x y → E y x)
    (I : List (Fin n)) (hind : Independent E I)
    (x y : Fin n) (hx : x ∉ I) (hy : y ∉ I) (he : E x y)
    (hnc : ∀ u ∈ I, E x u → ¬E y u) (ht : 0 < t) :
    ∃ (r w : Fin (I.length*t+1) → Clone n t), Legal E r w := by
  classical
  let I₁ := I.filter fun u => decide (E x u)
  let I₂ := I.filter fun u => !(decide (E x u))
  have h₁ : ∀ u, u ∈ I₁ ↔ u ∈ I ∧ E x u := by intro u; simp [I₁]
  have h₂ : ∀ u, u ∈ I₂ ↔ u ∈ I ∧ ¬ E x u := by intro u; simp [I₂]
  have hsub₁ : ∀ u, u ∈ I₁ → u ∈ I := fun u hu => ((h₁ u).mp hu).1
  have hsub₂ : ∀ u, u ∈ I₂ → u ∈ I := fun u hu => ((h₂ u).mp hu).1
  have hind₁ : Independent E I₁ := ⟨List.Nodup.sublist List.filter_sublist hind.1,
    fun u hu v hv => hind.2 u (hsub₁ u hu) v (hsub₁ v hv)⟩
  have hind₂ : Independent E I₂ := ⟨List.Nodup.sublist List.filter_sublist hind.1,
    fun u hu v hv => hind.2 u (hsub₂ u hu) v (hsub₂ v hv)⟩
  let p : Clone n t × Clone n t := ((x,⟨0,ht⟩),(y,⟨0,ht⟩))
  have hp : ListTrace E [p] := by
    constructor
    · intro q hq
      simp only [List.mem_singleton] at hq
      subst q
      exact Or.inr he
    · simp
  have hcross₁ : ∀ q ∈ selfRows I₁ t, ∀ s ∈ [p], ¬ Cover E q.1 s.2 := by
    intro q hq s hs hcov
    simp only [List.mem_singleton] at hs
    subst s
    have hm := (selfRows_mem I₁ q hq).2
    obtain ⟨hu,heu⟩ := (h₁ q.1.1).mp hm
    rcases hcov with hEq|hAdj
    · have hxy : q.1.1 = y := congrArg Prod.fst hEq
      exact hy (hxy ▸ hu)
    · exact hnc q.1.1 hu heu (hsym _ _ hAdj)
  have hfirst := listTrace_append (selfRows I₁ t) [p] (selfRows_legal I₁ hind₁) hp hcross₁
  have hcross₂ : ∀ q ∈ selfRows I₁ t ++ [p], ∀ s ∈ selfRows I₂ t, ¬ Cover E q.1 s.2 := by
    intro q hq s hs hcov
    obtain ⟨hse,hsm⟩ := selfRows_mem I₂ s hs
    obtain ⟨hsi,hsn⟩ := (h₂ s.1.1).mp hsm
    rcases List.mem_append.mp hq with hq|hq
    · obtain ⟨_,hqm⟩ := selfRows_mem I₁ q hq
      obtain ⟨hqi,hqe⟩ := (h₁ q.1.1).mp hqm
      rcases hcov with hEq|hAdj
      · have hEq' : q.1.1 = s.1.1 := congrArg Prod.fst (hEq.trans hse.symm)
        exact hsn (hEq' ▸ hqe)
      · rw [←hse] at hAdj
        exact hind.2 _ hqi _ hsi hAdj
    · simp only [List.mem_singleton] at hq
      subst q
      rcases hcov with hEq|hAdj
      · have hEq' : x = s.1.1 := congrArg Prod.fst (hEq.trans hse.symm)
        exact hx (hEq'.symm ▸ hsi)
      · rw [←hse] at hAdj
        exact hsn hAdj
  have hall := listTrace_append (selfRows I₁ t ++ [p]) (selfRows I₂ t) hfirst (selfRows_legal I₂ hind₂) hcross₂
  have hlen : (selfRows I₁ t ++ [p] ++ selfRows I₂ t).length = I.length*t+1 := by
    simp only [List.length_append,selfRows_length,List.length_singleton]
    have hp := filter_partition_length (fun u => decide (E x u)) I
    change I₁.length + I₂.length = I.length at hp
    have hm := congrArg (fun z : Nat => z*t) hp
    rw [Nat.add_mul] at hm
    omega
  have hh := listTrace_indexed _ hall
  rwa [hlen] at hh

def ExactGrundy (E : Fin n → Fin n → Prop) (t b : Nat) : Prop :=
  (∀ k (r w : Fin k → Clone n t), Legal E r w → k ≤ b) ∧
  ∃ (r w : Fin b → Clone n t), Legal E r w

/-- The full large-blowup iff. The graph and trace definitions are literal;
no assumptions about the value of the Grundy number are built into Good. -/
theorem largeBlowup_iff (E : Fin n → Fin n → Prop)
    (hsym : ∀ x y, E x y → E y x) (hirr : ∀ x, ¬E x x)
    (hmax : MaxIndependent E a) (ht : n < t) :
    ExactGrundy E t (a*t) ↔ ∀ I, Independent E I → I.length = a → Good E I := by
  constructor
  · intro hex I hind hlen x y hx hy he
    classical
    apply Classical.byContradiction
    intro hn
    have hnc : ∀ u ∈ I, E x u → ¬E y u := by
      intro u hu hxu hyu
      exact hn ⟨u,hu,hxu,hyu⟩
    obtain ⟨r,w,hl⟩ := bad_max_trace hsym I hind x y hx hy he hnc (by omega : 0<t)
    have hbound := hex.1 _ r w hl
    rw [hlen] at hbound
    omega
  · intro hgood
    exact ⟨fun k r w h => largeBlowup_upper E hsym hirr hmax hgood ht r w h,alpha_trace E hmax t⟩

#print axioms row_injective
#print axioms witness_injective
#print axioms early_independent
#print axioms early_witness_not_selected
#print axioms coarse_bound
#print axioms good_bound
#print axioms largeBlowup_upper
#print axioms alpha_trace
#print axioms bad_max_trace
#print axioms largeBlowup_iff
end BlowupRecognition95
