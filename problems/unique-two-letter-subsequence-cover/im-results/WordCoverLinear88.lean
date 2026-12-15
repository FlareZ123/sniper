import Std

namespace WordCoverLinear88

-- Literal positions, not an incidence-only relaxation.
def PairIn {A : Type} (word : List A) (a b : A) : Prop :=
  exists i j : Nat, i < j /\ word[i]? = some a /\ word[j]? = some b

def Cover {p m : Nat} (words : Fin m -> List (Fin p)) : Prop :=
  forall a b, exists w, PairIn (words w) a b /\
    forall v, PairIn (words v) a b -> v = w

def Active {A : Type} (word : List A) (t : Nat) (a : A) : Prop :=
  exists i j : Nat, i < t /\ t < j /\ word[i]? = some a /\ word[j]? = some a

theorem pair_mem {A : Type} {word : List A} {a b : A}
    (h : PairIn word a b) : a ∈ word /\ b ∈ word := by
  obtain ⟨i,j,_,ha,hb⟩ := h
  exact ⟨List.mem_iff_getElem?.2 ⟨i,ha⟩, List.mem_iff_getElem?.2 ⟨j,hb⟩⟩

theorem cooccurs {A : Type} {word : List A} {a b : A}
    (hab : a ≠ b) (ha : a ∈ word) (hb : b ∈ word) :
    PairIn word a b ∨ PairIn word b a := by
  obtain ⟨i,hi⟩ := List.mem_iff_getElem?.1 ha
  obtain ⟨j,hj⟩ := List.mem_iff_getElem?.1 hb
  have hn : i ≠ j := by
    intro h
    subst j
    exact hab (Option.some.inj (hi.symm.trans hj))
  by_cases h : i < j
  · exact Or.inl ⟨i,j,h,hi,hj⟩
  · exact Or.inr ⟨j,i,by omega,hj,hi⟩

theorem unique_position {A : Type} {word : List A} {a : A}
    (h : ¬ PairIn word a a) {i j : Nat}
    (hi : word[i]? = some a) (hj : word[j]? = some a) : i = j := by
  by_cases hn : i = j
  · exact hn
  · by_cases hlt : i < j
    · exact False.elim (h ⟨i,j,hlt,hi,hj⟩)
    · exact False.elim (h ⟨j,i,by omega,hj,hi⟩)

theorem both_directions_repeat {A : Type} {word : List A} {a b : A}
    (hab : PairIn word a b) (hba : PairIn word b a)
    (hna : ¬ PairIn word a a) : PairIn word b b := by
  obtain ⟨i,j,hij,hi,hj⟩ := hab
  obtain ⟨k,l,hkl,hk,hl⟩ := hba
  have hil := unique_position hna hi hl
  exact ⟨k,j,by omega,hk,hj⟩

theorem active_pair {A : Type} {word : List A} {t : Nat} {a b : A}
    (ha : Active word t a) (hb : Active word t b) : PairIn word a b := by
  obtain ⟨i,j,hit,htj,hi,hj⟩ := ha
  obtain ⟨k,l,hkt,htl,hk,hl⟩ := hb
  exact ⟨i,l,by omega,hi,hl⟩

theorem pair_unique {p m : Nat} {words : Fin m -> List (Fin p)}
    (hc : Cover words) {a b : Fin p} {u v : Fin m}
    (hu : PairIn (words u) a b) (hv : PairIn (words v) a b) : u = v := by
  obtain ⟨w,_,hw⟩ := hc a b
  exact (hw u hu).trans (hw v hv).symm

theorem active_exclusive {p m : Nat} {words : Fin m -> List (Fin p)}
    (hc : Cover words) {w v : Fin m} {t : Nat} {a b : Fin p}
    (hab : a ≠ b) (ha : Active (words w) t a) (hb : Active (words w) t b)
    (hva : a ∈ words v) (hvb : b ∈ words v) : v = w := by
  rcases cooccurs hab hva hvb with h | h
  · exact pair_unique hc h (active_pair ha hb)
  · exact pair_unique hc h (active_pair hb ha)

def support {p m : Nat} (words : Fin m -> List (Fin p)) (a : Fin p) : List (Fin m) :=
  (List.finRange m).filter (fun w => (words w).contains a)

def meet {p m : Nat} (words : Fin m -> List (Fin p)) (a z : Fin p) : List (Fin m) :=
  (support words z).filter (fun w => (words w).contains a)

theorem mem_support {p m : Nat} {words : Fin m -> List (Fin p)} {a : Fin p} {w : Fin m} :
    w ∈ support words a ↔ a ∈ words w := by simp [support]

theorem mem_meet {p m : Nat} {words : Fin m -> List (Fin p)} {a z : Fin p} {w : Fin m} :
    w ∈ meet words a z ↔ z ∈ words w /\ a ∈ words w := by simp [meet, mem_support]

theorem support_nodup {p m : Nat} (words : Fin m -> List (Fin p)) (a : Fin p) :
    (support words a).Nodup := by
  exact List.Sublist.nodup List.filter_sublist (List.nodup_finRange m)

theorem meet_nodup {p m : Nat} (words : Fin m -> List (Fin p)) (a z : Fin p) :
    (meet words a z).Nodup := by
  exact List.Sublist.nodup List.filter_sublist (support_nodup words z)

-- A list of pairwise disjoint nonempty sublists can use the special
-- element at most once; every sublist without it costs at least two.
theorem packing {A B : Type} (xs : List A) (pool : List B) (f : A -> List B) (home : B)
    (hn : xs.Nodup) (hfn : forall x, x ∈ xs -> (f x).Nodup)
    (hsub : forall x, x ∈ xs -> forall b, b ∈ f x -> b ∈ pool)
    (hdisj : forall x, x ∈ xs -> forall y, y ∈ xs -> x ≠ y -> forall b, b ∈ f x -> b ∉ f y)
    (hsize : forall x, x ∈ xs -> 1 ≤ (f x).length /\ ((f x).length = 1 -> home ∈ f x)) :
    2 * xs.length ≤ pool.length + 1 := by
  have aux : forall ys : List A, ys.Nodup -> (forall x, x ∈ ys -> x ∈ xs) ->
      (ys.flatMap f).Nodup /\
      2 * ys.length ≤ (ys.flatMap f).length + 1 /\
      (home ∉ ys.flatMap f -> 2 * ys.length ≤ (ys.flatMap f).length) := by
    intro ys
    induction ys with
    | nil => simp
    | cons x ys ih =>
      intro hys hy
      have hx : x ∈ xs := hy x (by simp)
      have hnys := (List.nodup_cons.mp hys).2
      have hnx := (List.nodup_cons.mp hys).1
      obtain ⟨hnd,hbound,hstrong⟩ := ih hnys (fun y hy' => hy y (by simp [hy']))
      have hd : forall a, a ∈ f x -> forall b, b ∈ ys.flatMap f -> a ≠ b := by
        intro a ha b hb heq
        subst b
        obtain ⟨y,hy',hay⟩ := List.mem_flatMap.mp hb
        exact hdisj x hx y (hy y (by simp [hy'])) (by intro h; subst y; exact hnx hy') a ha hay
      have hnd' : ((x :: ys).flatMap f).Nodup := by
        simp only [List.flatMap_cons, List.nodup_append]
        exact ⟨hfn x hx,hnd,hd⟩
      have hs := hsize x hx
      refine ⟨hnd',?_,?_⟩
      · simp only [List.length_cons, List.flatMap_cons, List.length_append]
        by_cases h : (f x).length = 1
        · have hh := hs.2 h
          have hnot : home ∉ ys.flatMap f := by
            intro hh'
            exact hd home hh home hh' rfl
          have hst := hstrong hnot
          omega
        · omega
      · intro hnot
        have hn1 : home ∉ f x := by
          intro h
          apply hnot
          simp [h]
        have hn2 : home ∉ ys.flatMap f := by
          intro h
          apply hnot
          simp [h]
        have hs2 : (f x).length ≥ 2 := by
          by_cases h : (f x).length ≥ 2
          · exact h
          · have he : (f x).length = 1 := by omega
            exact False.elim (hn1 (hs.2 he))
        have hst := hstrong hn2
        simp only [List.length_cons, List.flatMap_cons, List.length_append]
        omega
  obtain ⟨ha,hb,_⟩ := aux xs hn (fun _ h => h)
  have hlen := ha.length_le_of_subset (l₂ := pool) (by
    intro b hb'
    obtain ⟨x,hx,hb''⟩ := List.mem_flatMap.mp hb'
    exact hsub x hx b hb'')
  omega

-- Uniform disjoint packing, used both to delete the obstructing
-- intervals at a singleton witness and to charge the remaining intervals.
theorem packing_min {A B : Type} (xs : List A) (pool : List B)
    (f : A -> List B) (r : Nat) (hn : xs.Nodup)
    (hfn : forall x, x ∈ xs -> (f x).Nodup)
    (hsub : forall x, x ∈ xs -> forall b, b ∈ f x -> b ∈ pool)
    (hdisj : forall x, x ∈ xs -> forall y, y ∈ xs -> x ≠ y ->
      forall b, b ∈ f x -> b ∉ f y)
    (hsize : forall x, x ∈ xs -> r <= (f x).length) :
    r * xs.length <= pool.length := by
  have aux : forall ys : List A, ys.Nodup -> (forall x, x ∈ ys -> x ∈ xs) ->
      (ys.flatMap f).Nodup /\ r * ys.length <= (ys.flatMap f).length := by
    intro ys
    induction ys with
    | nil => simp
    | cons x ys ih =>
      intro hys hy
      have hx : x ∈ xs := hy x (by simp)
      have hnys := (List.nodup_cons.mp hys).2
      have hnx := (List.nodup_cons.mp hys).1
      obtain ⟨hnd,hbound⟩ := ih hnys (fun y hy' => hy y (by simp [hy']))
      have hd : forall a, a ∈ f x -> forall b, b ∈ ys.flatMap f -> a ≠ b := by
        intro a ha b hb heq
        subst b
        obtain ⟨y,hy',hay⟩ := List.mem_flatMap.mp hb
        exact hdisj x hx y (hy y (by simp [hy'])) (by intro h; subst y; exact hnx hy') a ha hay
      refine ⟨?_,?_⟩
      · simp only [List.flatMap_cons, List.nodup_append]
        exact ⟨hfn x hx,hnd,hd⟩
      · have hs := hsize x hx
        simp only [List.length_cons, List.flatMap_cons, List.length_append, Nat.mul_add, Nat.mul_one]
        omega
  obtain ⟨ha,hb⟩ := aux xs hn (fun _ h => h)
  exact Nat.le_trans hb (ha.length_le_of_subset (l₂ := pool) (by
    intro b hb'
    obtain ⟨x,hx,hb''⟩ := List.mem_flatMap.mp hb'
    exact hsub x hx b hb''))

def others {B : Type} [BEq B] (l : List B) (w : B) : List B :=
  l.filter (fun v => v != w)

theorem mem_others {B : Type} [BEq B] [LawfulBEq B] {l : List B} {w v : B} :
    v ∈ others l w ↔ v ∈ l /\ v ≠ w := by simp [others]

theorem others_nodup {B : Type} [BEq B] {l : List B} (h : l.Nodup) (w : B) :
    (others l w).Nodup := List.Sublist.nodup List.filter_sublist h

theorem others_length {B : Type} [BEq B] [LawfulBEq B]
    {l : List B} {w : B} (hn : l.Nodup) (hw : w ∈ l) :
    (others l w).length + 1 = l.length := by
  rw [others, ← List.Nodup.erase_eq_filter hn w]
  have h := List.length_erase_of_mem hw
  have hp := List.length_pos_of_mem hw
  omega

theorem active_residual_bound {p m : Nat} (words : Fin m -> List (Fin p))
    (hc : Cover words) (w : Fin m) (t r : Nat) (xs : List (Fin p))
    (hn : xs.Nodup) (ha : forall a, a ∈ xs -> Active (words w) t a)
    (hs : forall a, a ∈ xs -> r+1 <= (support words a).length) :
    r * xs.length + 1 <= m := by
  have hl := packing_min xs (others (List.finRange m) w)
    (fun a => others (support words a) w) r hn
    (fun a _ => others_nodup (support_nodup words a) w)
    (by intro a _ v hv; exact mem_others.mpr ⟨List.mem_finRange v,(mem_others.mp hv).2⟩)
    (by
      intro a hax b hbx hab v hva hvb
      exact (mem_others.mp hva).2 (active_exclusive hc hab (ha a hax) (ha b hbx)
        (mem_support.mp (mem_others.mp hva).1) (mem_support.mp (mem_others.mp hvb).1)))
    (by
      intro a hax
      have hw : w ∈ support words a := mem_support.mpr (pair_mem (active_pair (ha a hax) (ha a hax))).1
      have he := others_length (support_nodup words a) hw
      have hsa := hs a hax
      omega)
  have he := others_length (List.nodup_finRange m) (List.mem_finRange w)
  simp only [List.length_finRange] at he
  omega

theorem present_witness_active_bound {p m : Nat} (words : Fin m -> List (Fin p))
    (hc : Cover words) (w : Fin m) (t : Nat) (z : Fin p) (xs : List (Fin p))
    (hn : xs.Nodup) (ha : forall a, a ∈ xs -> Active (words w) t a)
    (hz : z ∈ words w)
    (hno : forall a, a ∈ xs -> ¬ (PairIn (words w) a z /\ PairIn (words w) z a)) :
    xs.length + 1 <= (support words z).length := by
  have hl := packing_min xs (others (support words z) w)
    (fun a => others (meet words a z) w) 1 hn
    (fun a _ => others_nodup (meet_nodup words a z) w)
    (by
      intro a _ v hv
      exact mem_others.mpr ⟨mem_support.mpr (mem_meet.mp (mem_others.mp hv).1).1,
        (mem_others.mp hv).2⟩)
    (by
      intro a hax b hbx hab v hva hvb
      exact (mem_others.mp hva).2 (active_exclusive hc hab (ha a hax) (ha b hbx)
        (mem_meet.mp (mem_others.mp hva).1).2 (mem_meet.mp (mem_others.mp hvb).1).2))
    (by
      intro a hax
      obtain ⟨u,hu,_⟩ := hc a z
      obtain ⟨v,hv,_⟩ := hc z a
      have hne : u ≠ w ∨ v ≠ w := by
        by_cases h : u = w
        · apply Or.inr; intro hh; subst u; subst v; exact hno a hax ⟨hu,hv⟩
        · exact Or.inl h
      have hex : exists b, b ∈ others (meet words a z) w := by
        rcases hne with h | h
        · exact ⟨u,mem_others.mpr ⟨mem_meet.mpr ⟨(pair_mem hu).2,(pair_mem hu).1⟩,h⟩⟩
        · exact ⟨v,mem_others.mpr ⟨mem_meet.mpr ⟨(pair_mem hv).1,(pair_mem hv).2⟩,h⟩⟩
      obtain ⟨b,hb⟩ := hex
      cases h : others (meet words a z) w with
      | nil => simp [h] at hb
      | cons c cs => simp)
  have he := others_length (support_nodup words z) (mem_support.mpr hz)
  omega

-- The actual literal-word packing lemma used to orient singleton pairs.
theorem missing_letter_active_bound {p m : Nat} (words : Fin m -> List (Fin p))
    (hc : Cover words) (w hz : Fin m) (t : Nat) (z : Fin p) (xs : List (Fin p))
    (hn : xs.Nodup) (ha : forall a, a ∈ xs -> Active (words w) t a)
    (hmissing : z ∉ words w) (hhome : PairIn (words hz) z z) :
    2 * xs.length ≤ (support words z).length + 1 := by
  apply packing xs (support words z) (fun a => meet words a z) hz hn
  · intro a _
    exact meet_nodup words a z
  · intro a _ b hb
    exact mem_support.mpr (mem_meet.mp hb).1
  · intro a hax b hbx hab v hva hvb
    have h := active_exclusive hc hab (ha a hax) (ha b hbx) (mem_meet.mp hva).2 (mem_meet.mp hvb).2
    subst v
    exact hmissing (mem_meet.mp hva).1
  · intro a hax
    obtain ⟨v,haz,_⟩ := hc a z
    have hv : v ∈ meet words a z := mem_meet.mpr ⟨(pair_mem haz).2,(pair_mem haz).1⟩
    have hpos : 1 ≤ (meet words a z).length := by
      cases h : meet words a z with
      | nil => simp [h] at hv
      | cons b bs => simp
    refine ⟨hpos,?_⟩
    intro hlen
    obtain ⟨u,hu⟩ := List.length_eq_one_iff.mp hlen
    have hvu : v = u := by simpa [hu] using hv
    subst u
    obtain ⟨v',hza,_⟩ := hc z a
    have hv' : v' ∈ meet words a z := mem_meet.mpr ⟨(pair_mem hza).1,(pair_mem hza).2⟩
    have hsame : v' = v := by simpa [hu] using hv'
    subst v'
    have hvw : v ≠ w := by
      intro h
      subst v
      exact hmissing (pair_mem haz).2
    have hna : ¬ PairIn (words v) a a := by
      intro h
      exact hvw (pair_unique hc h (active_pair (ha a hax) (ha a hax)))
    have hzz := both_directions_repeat haz hza hna
    have hh := pair_unique hc hhome hzz
    simp [hu,hh]

-- A reverse direction at a later first occurrence forces an earlier
-- letter to be active there. The first occurrence certificate is literal.
theorem later_endpoint_active {A : Type} {word : List A} {a b : A}
    {fa fb : Nat} (hab : fa < fb) (hfa : word[fa]? = some a)
    (hfirst : forall k : Nat, word[k]? = some b -> fb <= k)
    (hba : PairIn word b a) : Active word fb a := by
  obtain ⟨i,j,hij,hi,hj⟩ := hba
  have h := hfirst i hi
  exact ⟨fa,j,hab,by omega,hfa,hj⟩

-- Literal overlap with a singleton position is precisely both directions.
theorem both_at_singleton_active {A : Type} {word : List A} {a z : A}
    {t : Nat} (hpoint : word[t]? = some z) (hz : ¬ PairIn word z z)
    (hab : PairIn word a z) (hba : PairIn word z a) : Active word t a := by
  obtain ⟨i,j,hij,hi,hj⟩ := hab
  obtain ⟨k,l,hkl,hk,hl⟩ := hba
  have h1 := unique_position hz hj hpoint
  have h2 := unique_position hz hk hpoint
  exact ⟨i,l,by omega,by omega,hi,hl⟩

-- If k >= 3(m+1), the missing-letter estimate gives
-- 3*s*(s-1) >= 4*k+12. Expressing s=d+2 proves 2*d^2 >= k.
theorem home_cap_arithmetic (d k : Nat) (hd : 1 <= d)
    (h : 4*k+12 <= 3*(d+2)*(d+1)) : k <= 2*d*d := by
  have he : d = (d-1)+1 := by omega
  let e := d-1
  have he' : d = e+1 := he
  rw [he'] at h ⊢
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_assoc] at h ⊢
  omega

-- This arithmetic is the sharp worst case of the normalized later-endpoint charge.
theorem charge_constant (s c : Nat) (hs : 3 ≤ s) (hc : 2*c ≤ s+1) :
    s*c ≤ 6*(s-2)*(s-2) := by
  have h1 : s ≤ 3*(s-2) := by omega
  have h2 : c ≤ 2*(s-2) := by omega
  calc
    s*c ≤ (3*(s-2)) * (2*(s-2)) := Nat.mul_le_mul h1 h2
    _ = (3*2)*((s-2)*(s-2)) := by ac_rfl
    _ = 6*(s-2)*(s-2) := by rw [← Nat.mul_assoc (3*2) (s-2) (s-2)]

theorem witness_charge (s : Nat) (hs : 3 ≤ s) :
    s*(s-1) ≤ 6*(s-2)*(s-2) := by
  have h1 : s ≤ 3*(s-2) := by omega
  have h2 : s-1 ≤ 2*(s-2) := by omega
  calc
    s*(s-1) ≤ (3*(s-2)) * (2*(s-2)) := Nat.mul_le_mul h1 h2
    _ = (3*2)*((s-2)*(s-2)) := by ac_rfl
    _ = 6*(s-2)*(s-2) := by rw [← Nat.mul_assoc (3*2) (s-2) (s-2)]

#print axioms both_at_singleton_active
#print axioms witness_charge
#print axioms pair_mem
#print axioms cooccurs
#print axioms both_directions_repeat
#print axioms active_exclusive
#print axioms packing
#print axioms packing_min
#print axioms active_residual_bound
#print axioms present_witness_active_bound
#print axioms missing_letter_active_bound
#print axioms later_endpoint_active
#print axioms home_cap_arithmetic
#print axioms charge_constant

end WordCoverLinear88
