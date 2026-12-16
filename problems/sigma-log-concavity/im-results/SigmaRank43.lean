import Std

namespace SigmaRank43

abbrev Edge (r : Nat) := Fin r × Fin r

def Satisfies {r : Nat} (es : List (Edge r)) (c : Fin r → Bool) : Prop :=
  ∀ e ∈ es, c e.1 = c e.2

structure Partition (r : Nat) where
  reps : List Nat
  label : Fin r → Nat
  distinct : reps.Nodup
  covers : ∀ v, label v ∈ reps
  realized : ∀ a ∈ reps, ∃ v, label v = a

def compatible {r : Nat} (p : Partition r) (c : Fin r → Bool) : Prop :=
  ∀ u v, p.label u = p.label v → c u = c v

def discrete (r : Nat) : Partition r where
  reps := List.range r
  label := Fin.val
  distinct := List.nodup_range
  covers v := List.mem_range.mpr v.isLt
  realized a ha := ⟨⟨a, List.mem_range.mp ha⟩, rfl⟩

theorem discrete_compatible {r : Nat} (c : Fin r → Bool) : compatible (discrete r) c := by
  intro u v h
  exact congrArg c (Fin.ext h)

def relabel (a b x : Nat) : Nat := if x = b then a else x

def merge {r : Nat} (p : Partition r) (u v : Fin r) : Partition r :=
  if h : p.label u = p.label v then p else
  { reps := p.reps.erase (p.label v)
    label := fun w => relabel (p.label u) (p.label v) (p.label w)
    distinct := p.distinct.erase _
    covers := by
      intro w
      by_cases hw : p.label w = p.label v
      · simp [relabel, hw, h, p.covers u]
      · simpa [relabel, hw] using (List.mem_erase_of_ne hw).mpr (p.covers w)
    realized := by
      intro a ha
      have ha' := p.distinct.mem_erase_iff.mp ha
      obtain ⟨w, hw⟩ := p.realized a ha'.2
      exact ⟨w, by simp [relabel, hw, ha'.1]⟩ }

theorem merge_rank {r : Nat} (p : Partition r) (u v : Fin r) :
    p.reps.length ≤ (merge p u v).reps.length + 1 := by
  unfold merge
  split
  · omega
  · simp [List.length_erase_of_mem (p.covers v)]
    omega

theorem merge_compatible {r : Nat} (p : Partition r) (u v : Fin r) (c : Fin r → Bool) :
    compatible (merge p u v) c ↔ compatible p c ∧ c u = c v := by
  unfold merge
  split
  · rename_i h
    exact ⟨fun hc => ⟨hc, hc u v h⟩, And.left⟩
  · rename_i h
    simp only [compatible]
    constructor
    · intro hc
      constructor
      · intro x y heq
        exact hc x y (congrArg (relabel (p.label u) (p.label v)) heq)
      · apply hc u v
        simp [relabel, h]
    · rintro ⟨hc, huv⟩ x y heq
      change relabel (p.label u) (p.label v) (p.label x) =
        relabel (p.label u) (p.label v) (p.label y) at heq
      by_cases hx : p.label x = p.label v <;> by_cases hy : p.label y = p.label v
      · exact hc x y (hx.trans hy.symm)
      · simp [relabel, hx, hy] at heq
        exact (hc x v hx).trans (huv.symm.trans (hc u y heq))
      · simp [relabel, hx, hy] at heq
        exact (hc x u heq).trans (huv.trans (hc v y hy.symm))
      · simp [relabel, hx, hy] at heq
        exact hc x y heq

def close {r : Nat} (p : Partition r) : List (Edge r) → Partition r
  | [] => p
  | e :: es => close (merge p e.1 e.2) es

theorem close_rank {r : Nat} (p : Partition r) (es : List (Edge r)) :
    p.reps.length ≤ (close p es).reps.length + es.length := by
  induction es generalizing p with
  | nil => simp [close]
  | cons e es ih =>
    have h₁ := merge_rank p e.1 e.2
    have h₂ := ih (merge p e.1 e.2)
    simp [close]
    omega

theorem close_compatible {r : Nat} (p : Partition r) (es : List (Edge r)) (c : Fin r → Bool) :
    compatible (close p es) c ↔ compatible p c ∧ Satisfies es c := by
  induction es generalizing p with
  | nil => simp [close, Satisfies]
  | cons e es ih =>
    rw [close, ih, merge_compatible]
    simp only [Satisfies, List.mem_cons]
    constructor
    · rintro ⟨⟨hp, he⟩, hes⟩
      exact ⟨hp, fun z hz => hz.elim (fun h => h ▸ he) (hes z)⟩
    · rintro ⟨hp, h⟩
      exact ⟨⟨hp, h e (Or.inl rfl)⟩, fun z hz => h z (Or.inr hz)⟩

def components {r : Nat} (es : List (Edge r)) := close (discrete r) es

theorem component_rank {r : Nat} (es : List (Edge r)) :
    r ≤ (components es).reps.length + es.length := by
  simpa [components, discrete] using close_rank (discrete r) es

theorem component_compatible {r : Nat} (es : List (Edge r)) (c : Fin r → Bool) :
    compatible (components es) c ↔ Satisfies es c := by
  rw [components, close_compatible]
  exact ⟨And.right, fun h => ⟨discrete_compatible c, h⟩⟩

-- Index of a component, and a chosen vertex in each component.
def compIndex {r : Nat} (p : Partition r) (v : Fin r) : Fin p.reps.length :=
  ⟨p.reps.idxOf (p.label v), List.idxOf_lt_length_iff.mpr (p.covers v)⟩

theorem index_label {r : Nat} (p : Partition r) (v : Fin r) :
    p.reps[(compIndex p v).val]'(compIndex p v).isLt = p.label v := by
  exact List.getElem_idxOf _

theorem index_eq_iff {r : Nat} (p : Partition r) (u v : Fin r) :
    compIndex p u = compIndex p v ↔ p.label u = p.label v := by
  constructor
  · intro h
    rw [← index_label p u, ← index_label p v, h]
  · intro h
    apply Fin.ext
    exact congrArg (fun x => p.reps.idxOf x) h

theorem compIndex_surjective {r : Nat} (p : Partition r) (i : Fin p.reps.length) :
    ∃ v, compIndex p v = i := by
  obtain ⟨v,hv⟩ := p.realized (p.reps[i.val]'i.isLt) (List.getElem_mem i.isLt)
  refine ⟨v, ?_⟩
  apply Fin.ext
  apply (List.Nodup.getElem_inj p.distinct).mp
  rw [index_label p v, hv]

-- Constructively enumerate all binary functions on a finite index type.
def extend {n : Nat} (b : Bool) (f : Fin n → Bool) : Fin (n+1) → Bool :=
  fun i => if h : i.val < n then f ⟨i.val,h⟩ else b

def bitFunctions : (n : Nat) → List (Fin n → Bool)
  | 0 => [fun i => Fin.elim0 i]
  | n+1 => (bitFunctions n).map (extend false) ++ (bitFunctions n).map (extend true)

theorem bitFunctions_length (n : Nat) : (bitFunctions n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [bitFunctions, ih, Nat.pow_succ]; omega

theorem extend_restrict {n : Nat} (b : Bool) (f : Fin n → Bool) (i : Fin n) :
    extend b f ⟨i.val, Nat.lt_trans i.isLt (Nat.lt_succ_self n)⟩ = f i := by
  simp [extend, i.isLt]

theorem extend_last {n : Nat} (b : Bool) (f : Fin n → Bool) :
    extend b f ⟨n, Nat.lt_succ_self n⟩ = b := by simp [extend]

theorem extend_inj {n : Nat} (b : Bool) (f g : Fin n → Bool) (h : extend b f = extend b g) : f = g := by
  funext i
  have hi := congrFun h ⟨i.val, Nat.lt_trans i.isLt (Nat.lt_succ_self n)⟩
  simpa only [extend_restrict] using hi

theorem extend_diff {n : Nat} (f g : Fin n → Bool) : extend false f ≠ extend true g := by
  intro h
  have h' := congrFun h ⟨n, Nat.lt_succ_self n⟩
  simp only [extend_last] at h'
  contradiction

theorem map_nodup_of_inj {α β : Type} (f : α → β) (hf : ∀ x y, f x = f y → x = y) (l : List α) (h : l.Nodup) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.nodup_cons, List.map_cons] at h ⊢
    refine ⟨?_, ih h.2⟩
    intro hm
    obtain ⟨z,hz,hza⟩ := List.mem_map.mp hm
    exact h.1 (hf z a hza ▸ hz)

theorem bitFunctions_nodup (n : Nat) : (bitFunctions n).Nodup := by
  induction n with
  | zero => simp [bitFunctions]
  | succ n ih =>
    rw [bitFunctions, List.nodup_append]
    refine ⟨map_nodup_of_inj (extend false) (extend_inj false) _ ih,
      map_nodup_of_inj (extend true) (extend_inj true) _ ih, ?_⟩
    intro a ha b hb
    obtain ⟨f,_,rfl⟩ := List.mem_map.mp ha
    obtain ⟨g,_,rfl⟩ := List.mem_map.mp hb
    exact extend_diff f g

theorem bitFunctions_complete (n : Nat) (f : Fin n → Bool) : f ∈ bitFunctions n := by
  induction n with
  | zero =>
    simp only [bitFunctions, List.mem_singleton]
    funext i
    exact Fin.elim0 i
  | succ n ih =>
    let g : Fin n → Bool := fun i => f ⟨i.val, Nat.lt_trans i.isLt (Nat.lt_succ_self n)⟩
    let b := f ⟨n,Nat.lt_succ_self n⟩
    have h : extend b g = f := by
      funext i
      by_cases hi : i.val < n
      · simp [extend, hi, g]
      · have he : i = ⟨n,Nat.lt_succ_self n⟩ := Fin.ext (by
          change i.val = n
          have hlt := i.isLt
          omega)
        simp [he, b, extend]
    rw [← h, bitFunctions, List.mem_append]
    cases hb : b
    · left; exact List.mem_map.mpr ⟨g,ih g,rfl⟩
    · right; exact List.mem_map.mpr ⟨g,ih g,rfl⟩

def liftColor {r : Nat} (p : Partition r) (f : Fin p.reps.length → Bool) : Fin r → Bool :=
  fun v => f (compIndex p v)

theorem liftColor_inj {r : Nat} (p : Partition r) (f g : Fin p.reps.length → Bool)
    (h : liftColor p f = liftColor p g) : f = g := by
  funext i
  obtain ⟨v,hv⟩ := compIndex_surjective p i
  have he := congrFun h v
  simpa [liftColor, hv] using he

theorem liftColor_compatible {r : Nat} (p : Partition r) (f : Fin p.reps.length → Bool) :
    compatible p (liftColor p f) := by
  intro u v h
  exact congrArg f ((index_eq_iff p u v).mpr h)

theorem liftColor_surj {r : Nat} (p : Partition r) (c : Fin r → Bool) (h : compatible p c) :
    ∃ f, liftColor p f = c := by
  classical
  let vertex : Fin p.reps.length → Fin r := fun i => Classical.choose (compIndex_surjective p i)
  let f : Fin p.reps.length → Bool := fun i => c (vertex i)
  refine ⟨f, ?_⟩
  funext v
  apply h
  apply (index_eq_iff p (vertex (compIndex p v)) v).mp
  exact Classical.choose_spec (compIndex_surjective p (compIndex p v))

def satisfyingColors {r : Nat} (es : List (Edge r)) : List (Fin r → Bool) :=
  (bitFunctions (components es).reps.length).map (liftColor (components es))

theorem satisfyingColors_exact {r : Nat} (es : List (Edge r)) (c : Fin r → Bool) :
    c ∈ satisfyingColors es ↔ Satisfies es c := by
  simp only [satisfyingColors, List.mem_map]
  constructor
  · rintro ⟨f,_,rfl⟩
    exact (component_compatible es _).mp (liftColor_compatible _ f)
  · intro h
    obtain ⟨f,hf⟩ := liftColor_surj (components es) c ((component_compatible es c).mpr h)
    exact ⟨f,bitFunctions_complete _ f,hf⟩

theorem satisfyingColors_nodup {r : Nat} (es : List (Edge r)) : (satisfyingColors es).Nodup := by
  exact map_nodup_of_inj _ (liftColor_inj _) _ (bitFunctions_nodup _)

theorem satisfyingColors_count {r : Nat} (es : List (Edge r)) :
    (satisfyingColors es).length = 2^(components es).reps.length := by
  simp [satisfyingColors, bitFunctions_length]

-- Every triple equality is exactly two pair equalities from its anchor.
abbrev Triple (r : Nat) := Fin r × Fin r × Fin r

def tripleEdges {r : Nat} (ts : List (Triple r)) : List (Edge r) :=
  ts.flatMap (fun t => [(t.1,t.2.1),(t.1,t.2.2)])

theorem tripleEdges_length {r : Nat} (ts : List (Triple r)) : (tripleEdges ts).length = 2*ts.length := by
  induction ts with
  | nil => rfl
  | cons t ts ih => simp [tripleEdges] at ih ⊢; omega

theorem pairTriple_exact {r : Nat} (ps : List (Edge r)) (ts : List (Triple r)) (c : Fin r → Bool) :
    Satisfies (ps ++ tripleEdges ts) c ↔
    (∀ e ∈ ps, c e.1 = c e.2) ∧
    (∀ t ∈ ts, c t.1 = c t.2.1 ∧ c t.1 = c t.2.2) := by
  simp only [Satisfies, List.mem_append, tripleEdges, List.mem_flatMap, List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · intro h
    exact ⟨fun e he => h e (Or.inl he), fun t ht => ⟨h _ (Or.inr ⟨t,ht,Or.inl rfl⟩), h _ (Or.inr ⟨t,ht,Or.inr rfl⟩)⟩⟩
  · rintro ⟨hp,ht⟩ e (he|he)
    · exact hp e he
    · obtain ⟨t,htm,rfl|rfl⟩ := he
      · exact (ht t htm).1
      · exact (ht t htm).2

theorem pairTriple_rank {r : Nat} (ps : List (Edge r)) (ts : List (Triple r)) :
    r ≤ (components (ps ++ tripleEdges ts)).reps.length + ps.length + 2*ts.length := by
  have h := component_rank (ps ++ tripleEdges ts)
  simp [tripleEdges_length] at h
  omega

theorem nonempty_components {r : Nat} (hr : 0 < r) (es : List (Edge r)) :
    1 ≤ (components es).reps.length := by
  have h := (components es).covers ⟨0,hr⟩
  have := List.length_pos_of_mem h
  omega

-- A supporting line to the integer interpolation of 2^x, in naturals.
theorem pow_two_ge_succ (n : Nat) : n+1 ≤ 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    omega

theorem pow_two_tangent (c j : Nat) :
    2^j * (1+c) ≤ 2^c + 2^j*j := by
  by_cases h : j ≤ c
  · have hc : c = j + (c-j) := by omega
    have hl := Nat.mul_le_mul_left (2^j) (pow_two_ge_succ (c-j))
    calc
      2^j * (1+c) = 2^j * ((c-j)+1) + 2^j*j := by
        rw [← Nat.mul_add]; congr 1; omega
      _ ≤ 2^j * 2^(c-j) + 2^j*j := Nat.add_le_add_right hl _
      _ = 2^c + 2^j*j := by rw [← Nat.pow_add, ← hc]
  · have hj : 1+c ≤ j := by omega
    exact Nat.le_trans (Nat.mul_le_mul_left _ hj) (Nat.le_add_left _ _)

theorem sum_pow_two_tangent (cs : List Nat) (j : Nat) :
    2^j * (cs.length+cs.sum) ≤ (cs.map (fun c => 2^c)).sum + 2^j*j*cs.length := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have hc := pow_two_tangent c j
    simp only [List.length_cons, List.sum_cons, List.map_cons]
    simp only [Nat.mul_add, Nat.mul_one] at *
    omega

-- Here the list contains the component counts indexed by actual u-subsets U.
-- A lower bound m on their sum implies the manuscript's scaled Jensen bound.
-- No rational arithmetic, ceiling, or real exponent is needed.
theorem scaled_jensen (cs : List Nat) (m j : Nat) (hm : m ≤ cs.sum) :
    2^j * (cs.length+m-j*cs.length) ≤ (cs.map (fun c => 2^c)).sum := by
  have h := sum_pow_two_tangent cs j
  have h' := Nat.mul_le_mul_left (2^j) (Nat.add_le_add_left hm cs.length)
  have hs := Nat.le_trans h' h
  rw [Nat.mul_sub, ← Nat.mul_assoc]
  omega

-- Connect is precisely undirected graph connectivity generated by the pairs.
inductive Connect {r : Nat} (es : List (Edge r)) : Fin r → Fin r → Prop where
  | refl (u) : Connect es u u
  | edge {u v} : (u,v) ∈ es → Connect es u v
  | symm {u v} : Connect es u v → Connect es v u
  | trans {u v w} : Connect es u v → Connect es v w → Connect es u w

theorem connect_label {r : Nat} (es : List (Edge r)) (u v : Fin r) :
    Connect es u v ↔ (components es).label u = (components es).label v := by
  constructor
  · intro h
    induction h with
    | refl => rfl
    | edge he =>
      rename_i x y
      by_cases hn : (components es).label x = (components es).label y
      · exact hn
      · exfalso
        let c : Fin r → Bool := fun z => decide ((components es).label z = (components es).label x)
        have hc : compatible (components es) c := by
          intro a b hab
          simp [c, hab]
        have heq := (component_compatible es c).mp hc (x,y) he
        simp [c, Ne.symm hn] at heq
    | symm _ ih => exact ih.symm
    | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂
  · intro h
    classical
    let c : Fin r → Bool := fun z => if Connect es u z then true else false
    have hc : Satisfies es c := by
      intro e he
      rcases e with ⟨x,y⟩
      have he' : Connect es x y := Connect.edge he
      have iff : Connect es u x ↔ Connect es u y :=
        ⟨fun h => Connect.trans h he', fun h => Connect.trans h (Connect.symm he')⟩
      simp only [c, iff]
    have heq := (component_compatible es c).mpr hc u v h
    simpa [c, Connect.refl u] using heq

#print axioms connect_label
#print axioms component_rank
#print axioms component_compatible
#print axioms satisfyingColors_exact
#print axioms satisfyingColors_nodup
#print axioms satisfyingColors_count
#print axioms pairTriple_exact
#print axioms pairTriple_rank
#print axioms nonempty_components
#print axioms pow_two_tangent
#print axioms sum_pow_two_tangent
#print axioms scaled_jensen
end SigmaRank43
