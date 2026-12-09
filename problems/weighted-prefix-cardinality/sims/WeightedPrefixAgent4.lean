import Std

namespace WeightedPrefixAgent4
abbrev Word := List Bool
abbrev Runs := Nat × Nat

def word (i j : Nat) : Word := List.replicate i false ++ [true] ++ List.replicate j false

def aw (w : Word) : Nat := w.count true
def wt (w : Word) : Nat := 2 ^ aw w
def total (C : List Word) : Nat := (C.map wt).sum
def slice (C : List Word) (k : Nat) : List Word := C.filter (fun w => w.length == k)
def profile (C : List Word) (k : Nat) : Nat := total (slice C k)
def sameProfile (C P : List Word) : Prop := ∀ k, profile C k = profile P k
-- Pairwise incomparability also enforces that there are no duplicate codewords.
def prefixFree (P : List Word) : Prop := P.Pairwise (fun u v => ¬ u <+: v ∧ ¬ v <+: u)
def firstA (w : Word) : Nat := w.findIdx id

theorem aw_zero (w : Word) (h : aw w = 0) : w = List.replicate w.length false := by
  induction w with
  | nil => rfl
  | cons x xs ih =>
    cases x
    · simp [aw, List.count_cons] at h
      rw [List.length_cons,List.replicate_succ]
      exact congrArg (List.cons false) (ih h)
    · simp [aw, List.count_cons] at h

@[simp] theorem word_length (i j : Nat) : (word i j).length = i+1+j := by simp [word]; omega
@[simp] theorem word_aw (i j : Nat) : aw (word i j) = 1 := by
  simp [word, aw, List.count_append, List.count_replicate]

@[simp] theorem first_word (i j : Nat) : firstA (word i j) = i := by
  induction i with
  | zero => simp [word, firstA, List.findIdx_cons]
  | succ i ih => simpa [word, firstA, List.replicate_succ, List.findIdx_cons] using ih

theorem aw_one (w : Word) (h : aw w = 1) : ∃ i j, w = word i j := by
  induction w with
  | nil => simp [aw] at h
  | cons x xs ih =>
    cases x
    · have h' : aw xs = 1 := by simpa [aw, List.count_cons] using h
      obtain ⟨i,j,e⟩ := ih h'
      exact ⟨i+1,j,by simp [e,word,List.replicate_succ]⟩
    · have h' : aw xs = 0 := by simp [aw, List.count_cons] at h; simpa [aw] using h
      exact ⟨0,xs.length,by simp [word, ← aw_zero xs h']⟩

theorem run_prefix (i j k : Nat) (h : j ≤ k) : word i j <+: word i k := by
  refine ⟨List.replicate (k-j) false, ?_⟩
  simp [word, List.append_assoc, List.replicate_append_replicate, Nat.add_sub_of_le h]

theorem prefixFree_nodup (P : List Word) (hp : prefixFree P) : P.Nodup := by
  apply List.nodup_iff_pairwise_ne.mpr
  apply List.Pairwise.imp _ hp
  intro a b h e
  subst b
  exact h.1 ⟨[], by simp⟩

def ones (P : List Word) : List Word := P.filter (fun w => aw w == 1)

theorem one_position_bound (P : List Word) (K : Nat) (hp : prefixFree P)
    (hlen : ∀ w ∈ P, w.length ≤ K) : (ones P).length ≤ K := by
  have hp' : (ones P).Pairwise (fun u v => ¬ u <+: v ∧ ¬ v <+: u) :=
    List.Pairwise.filter _ hp
  -- We need membership to get aw=1, so establish the strengthened pairwise predicate by induction.
  have pair_mem : ∀ l : List Word, l.Pairwise (fun u v => ¬ u <+: v ∧ ¬ v <+: u) →
      (∀ w ∈ l, aw w = 1) → (l.map firstA).Nodup := by
    intro l
    induction l with
    | nil => simp
    | cons u us ih =>
      intro hl hOne
      rw [List.pairwise_cons] at hl
      rw [List.map_cons, List.nodup_cons]
      constructor
      · intro hm
        obtain ⟨v,hv,heq⟩ := List.mem_map.mp hm
        obtain ⟨i,j,hu⟩ := aw_one u (hOne u (by simp))
        obtain ⟨i',j',hv'⟩ := aw_one v (hOne v (by simp [hv]))
        have hieq : i = i' := by simpa [hu,hv',first_word] using heq.symm
        subst i'
        have hn := hl.1 v hv
        rw [hu,hv'] at hn
        by_cases hj : j ≤ j'
        · exact hn.1 (run_prefix i j j' hj)
        · exact hn.2 (run_prefix i j' j (by omega))
      · exact ih hl.2 (fun w hw => hOne w (by simp [hw]))
  have ho : ∀ w ∈ ones P, aw w = 1 := by
    intro w hw
    simpa [ones] using (List.mem_filter.mp hw).2
  have hn := pair_mem (ones P) hp' ho
  have hsub : (ones P).map firstA ⊆ List.range K := by
    intro i hi
    obtain ⟨w,hw,hi⟩ := List.mem_map.mp hi
    obtain ⟨a,b,e⟩ := aw_one w (ho w hw)
    have hl := hlen w (List.mem_filter.mp hw).1
    rw [e,word_length] at hl
    rw [e,first_word] at hi
    exact List.mem_range.mpr (by omega)
  simpa using hn.length_le_of_subset hsub

theorem total_positive_of_mem (C : List Word) (w : Word) (hw : w ∈ C) : 0 < total C := by
  induction C with
  | nil => simp at hw
  | cons u us ih =>
    simp only [List.mem_cons] at hw
    simp only [total,List.map_cons,List.sum_cons]
    have hpos : 0 < wt u := Nat.pow_pos (by decide)
    omega

theorem total_cons (w : Word) (C : List Word) : total (w::C) = wt w + total C := rfl

theorem total_ones (C : List Word) (h : ∀ w ∈ C, aw w = 1) : total C = 2*C.length := by
  induction C with
  | nil => rfl
  | cons w ws ih =>
    have hw := h w (by simp)
    have ht := ih (fun u hu => h u (by simp [hu]))
    simp [total_cons,wt,hw,ht]
    omega

theorem total_lower (P : List Word) (h : ∀ w ∈ P, 0 < aw w) :
    4*P.length ≤ total P + 2*(ones P).length := by
  induction P with
  | nil => decide
  | cons w ws ih =>
    have hw := h w (by simp)
    have ht := ih (fun u hu => h u (by simp [hu]))
    by_cases h1 : aw w = 1
    · simp [total_cons,ones,h1,wt] at *
      omega
    · have h4 : 4 ≤ wt w := Nat.pow_le_pow_right (by decide : 0 < (2:Nat)) (by omega : 2 ≤ aw w)
      simp [total_cons,ones,h1] at *
      omega

theorem wt_even (w : Word) (h : 0 < aw w) : wt w % 2 = 0 := by
  unfold wt
  obtain ⟨a,ha⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : aw w ≠ 0)
  rw [ha,Nat.pow_succ]
  omega

theorem total_even (C : List Word) (h : ∀ w ∈ C, 0 < aw w) : total C % 2 = 0 := by
  induction C with
  | nil => rfl
  | cons w ws ih =>
    have he := wt_even w (h w (by simp))
    have ht := ih (fun u hu => h u (by simp [hu]))
    rw [total_cons]
    omega

-- A nodup fixed-length list with one all-b word has odd total weight.
theorem odd_of_zero (C : List Word) (k : Nat) (hn : C.Nodup)
    (hlen : ∀ w ∈ C, w.length = k) (hz : ∃ w ∈ C, aw w = 0) : total C % 2 = 1 := by
  induction C with
  | nil => simp at hz
  | cons w ws ih =>
    rw [List.nodup_cons] at hn
    have hlw := hlen w (by simp)
    have hls : ∀ u ∈ ws, u.length = k := fun u hu => hlen u (by simp [hu])
    by_cases hw : aw w = 0
    · have hpos : ∀ u ∈ ws, 0 < aw u := by
        intro u hu
        by_cases hneg : 0 < aw u
        · exact hneg
        · exfalso
          have hu0 : aw u = 0 := by omega
          have e : w = u := by rw [aw_zero w hw,aw_zero u hu0,hlw,hls u hu]
          exact hn.1 (by simpa [e] using hu)
      have ht := total_even ws hpos
      simp [total_cons,wt,hw]
      omega
    · obtain ⟨u,hu,hu0⟩ := hz
      have hm : u ∈ ws := by
        rcases List.mem_cons.mp hu with e|e
        · subst u; contradiction
        · exact e
      have ht := ih hn.2 hls ⟨u,hm,hu0⟩
      have he := wt_even w (by omega)
      rw [total_cons]
      omega

def prefixMass (C : List Word) (k : Nat) : Nat := total (C.filter (fun w => decide (w.length ≤ k)))

theorem partial_zero (C : List Word) : prefixMass C 0 = profile C 0 := by
  unfold prefixMass profile slice
  congr 1
  apply List.filter_congr
  intro w _
  by_cases h : w.length = 0 <;> simp [h,show (w.length ≤ 0) ↔ w.length = 0 by omega]

theorem partial_step (C : List Word) (k : Nat) : prefixMass C (k+1) = prefixMass C k + profile C (k+1) := by
  induction C with
  | nil => rfl
  | cons w ws ih =>
    unfold prefixMass profile slice at *
    by_cases h : w.length ≤ k
    · have h' : w.length ≤ k+1 := by omega
      have hne : w.length ≠ k+1 := by omega
      simp [h,h',hne,total_cons] at *
      omega
    · by_cases he : w.length = k+1
      · simp [h,he,total_cons] at *
        omega
      · have h' : ¬ w.length ≤ k+1 := by omega
        simp [h,h',he,total_cons] at *
        omega

theorem partial_full (C : List Word) (K : Nat) (h : ∀ w ∈ C, w.length ≤ K) : prefixMass C K = total C := by
  unfold prefixMass
  rw [List.filter_eq_self.mpr (by intro w hw; simpa using h w hw)]

theorem profile_total_eq (C P : List Word) (K : Nat) (h : sameProfile C P)
    (hc : ∀ w ∈ C, w.length ≤ K) (hp : ∀ w ∈ P, w.length ≤ K) : total C = total P := by
  have he : ∀ k, prefixMass C k = prefixMass P k := by
    intro k
    induction k with
    | zero => rw [partial_zero,partial_zero,h 0]
    | succ k ih => rw [partial_step,partial_step,ih,h (k+1)]
  rw [← partial_full C K hc,← partial_full P K hp,he]

theorem profile_length_bound (C P : List Word) (K : Nat) (h : sameProfile C P)
    (hc : ∀ w ∈ C, w.length ≤ K) : ∀ w ∈ P, w.length ≤ K := by
  intro w hw
  by_cases hbad : w.length ≤ K
  · exact hbad
  · exfalso
    have hempty : slice C w.length = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro u hu
      have hl := hc u hu
      simp
      omega
    have hpos : 0 < profile P w.length := by
      exact total_positive_of_mem _ w (List.mem_filter.mpr ⟨hw,by simp⟩)
    have he := h w.length
    have hz : profile C w.length = 0 := by simp [profile,hempty,total]
    rw [hz] at he
    omega

theorem profile_no_zero (C P : List Word) (h : sameProfile C P) (hp : prefixFree P)
    (hc : ∀ w ∈ C, 0 < aw w) : ∀ w ∈ P, 0 < aw w := by
  intro w hw
  by_cases hbad : 0 < aw w
  · exact hbad
  · exfalso
    have hzero : aw w = 0 := by omega
    have he := total_even (slice C w.length) (fun u hu => hc u (List.mem_filter.mp hu).1)
    have hn := List.Nodup.sublist (List.filter_sublist (p := fun v : Word => v.length == w.length)) (prefixFree_nodup P hp)
    have ho := odd_of_zero (slice P w.length) w.length hn
      (fun u hu => by simpa using (List.mem_filter.mp hu).2)
      ⟨w,List.mem_filter.mpr ⟨hw,by simp⟩,hzero⟩
    have hh := h w.length
    unfold profile at hh
    omega

-- Literal matching of per-length sums, not merely one global weight sum.
theorem one_a_discrepancy_bound (C P : List Word) (K : Nat)
    (hC : ∀ w ∈ C, aw w = 1) (hK : ∀ w ∈ C, w.length ≤ K)
    (hP : prefixFree P) (hm : sameProfile C P) : 2*P.length ≤ C.length+K := by
  have hlen := profile_length_bound C P K hm hK
  have hpos := profile_no_zero C P hm hP (fun w hw => by rw [hC w hw]; decide)
  have heq := profile_total_eq C P K hm hK hlen
  have hc := total_ones C hC
  have hl := total_lower P hpos
  have hk := one_position_bound P K hP hlen
  omega

-- A code consisting of words b^i a b^j can be read using its b-run lengths.
def gapSig : Word → Nat → List Nat
  | [], n => [n]
  | false :: w, n => gapSig w (n+1)
  | true :: w, n => n :: gapSig w 0

def runSig : List Runs → Nat → List Nat
  | [], n => [n]
  | p :: ps, n => (n+p.1) :: runSig ps p.2

def letters (p : Runs) : Word := word p.1 p.2

def encode (ps : List Runs) : Word := (ps.map letters).flatten

theorem gap_replicate (i n : Nat) (w : Word) :
    gapSig (List.replicate i false ++ w) n = gapSig w (n+i) := by
  induction i generalizing n with
  | zero => simp
  | succ i ih =>
    simp [List.replicate_succ,gapSig,ih]
    congr 1
    omega

theorem gap_encode_aux (ps : List Runs) (n i : Nat) :
    gapSig (List.replicate i false ++ encode ps) n = runSig ps (n+i) := by
  induction ps generalizing n i with
  | nil => rw [gap_replicate]; simp [encode,gapSig,runSig]
  | cons p ps ih =>
    rw [gap_replicate]
    have he : encode (p::ps) = List.replicate p.1 false ++ true :: (List.replicate p.2 false ++ encode ps) := by
      simp [encode,letters,word,List.append_assoc]
    rw [he,gap_replicate]
    simp [gapSig,ih,runSig]

theorem gap_encode (ps : List Runs) : gapSig (encode ps) 0 = runSig ps 0 := by
  simpa using gap_encode_aux ps 0 0

-- Separation is sufficient for a one-marker-delay decoder. If two words
-- start at the same marker and have different suffix runs, their possible
-- next inter-marker gap lengths must be disjoint.
def separated (R : List Runs) : Prop :=
  ∀ p ∈ R, ∀ q ∈ R, ∀ r ∈ R, ∀ s ∈ R,
    p.1 = q.1 → p.2 + r.1 = q.2 + s.1 → p.2 = q.2

theorem runSig_length (ps : List Runs) (n : Nat) : (runSig ps n).length = ps.length+1 := by
  induction ps generalizing n with
  | nil => rfl
  | cons p ps ih => simp [runSig,ih]

theorem runSig_injective (R : List Runs) (hs : separated R) (ps qs : List Runs) (n : Nat)
    (hp : ∀ p ∈ ps, p ∈ R) (hq : ∀ q ∈ qs, q ∈ R)
    (he : runSig ps n = runSig qs n) : ps = qs := by
  induction ps generalizing qs n with
  | nil =>
    have hlen := congrArg List.length he
    rw [runSig_length,runSig_length] at hlen
    cases qs with
    | nil => rfl
    | cons q qs => simp at hlen
  | cons p ps ih =>
    cases qs with
    | nil =>
      have hlen := congrArg List.length he
      rw [runSig_length,runSig_length] at hlen
      simp at hlen
    | cons q qs =>
      have hp0 : p ∈ R := hp p (by simp)
      have hq0 : q ∈ R := hq q (by simp)
      have hpt : ∀ r ∈ ps, r ∈ R := fun r hr => hp r (by simp [hr])
      have hqt : ∀ s ∈ qs, s ∈ R := fun s hs' => hq s (by simp [hs'])
      simp only [runSig,List.cons.injEq] at he
      have hstart : p.1 = q.1 := by omega
      have htail := he.2
      have hend : p.2 = q.2 := by
        cases ps with
        | nil =>
          cases qs with
          | nil => simpa [runSig] using htail
          | cons s ss =>
            have hlen := congrArg List.length htail
            rw [runSig_length,runSig_length] at hlen
            simp at hlen
        | cons r rs =>
          cases qs with
          | nil =>
            have hlen := congrArg List.length htail
            rw [runSig_length,runSig_length] at hlen
            simp at hlen
          | cons s ss =>
            simp only [runSig,List.cons.injEq] at htail
            exact hs p hp0 q hq0 r (hpt r (by simp)) s (hqt s (by simp)) hstart htail.1
      have e : p = q := Prod.ext hstart hend
      have ht : runSig ps p.2 = runSig qs p.2 := by simpa [hend] using htail
      rw [e,ih qs p.2 hpt hqt ht]

-- Unique decodability of literal concatenated binary words.
def uniquelyDecodable (C : List Word) : Prop :=
  ∀ xs ys : List Word, (∀ w ∈ xs, w ∈ C) → (∀ w ∈ ys, w ∈ C) →
    xs.flatten = ys.flatten → xs = ys

theorem lift_words (R : List Runs) (xs : List Word) (h : ∀ w ∈ xs, w ∈ R.map letters) :
    ∃ ps : List Runs, ps.map letters = xs ∧ (∀ p ∈ ps, p ∈ R) := by
  induction xs with
  | nil => exact ⟨[], rfl, by simp⟩
  | cons x xs ih =>
    obtain ⟨p,hp,he⟩ := List.mem_map.mp (h x (by simp))
    obtain ⟨ps,hps,hm⟩ := ih (fun w hw => h w (by simp [hw]))
    refine ⟨p::ps,by simp [he,hps],?_⟩
    intro q hq
    rcases List.mem_cons.mp hq with h|h
    · simpa [h] using hp
    · exact hm q h

theorem separated_ud (R : List Runs) (hs : separated R) : uniquelyDecodable (R.map letters) := by
  intro xs ys hx hy he
  obtain ⟨ps,hp,hpm⟩ := lift_words R xs hx
  obtain ⟨qs,hq,hqm⟩ := lift_words R ys hy
  have hw : encode ps = encode qs := by simpa [encode,hp,hq] using he
  have hg := congrArg (fun w => gapSig w 0) hw
  rw [gap_encode,gap_encode] at hg
  have hr := runSig_injective R hs ps qs 0 hpm hqm hg
  rw [← hp,← hq,hr]

def base : List Runs := [(0,0),(0,1),(0,7),(0,13),(0,14),
  (3,0),(3,2),(3,4),(3,6),(8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2)]

def sepCheck (R : List Runs) : Bool := R.all (fun p => R.all (fun q => R.all (fun r => R.all (fun s =>
  decide (p.1 = q.1 → p.2 + r.1 = q.2 + s.1 → p.2 = q.2)))))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem base_check : sepCheck base = true := by decide

theorem base_separated : separated base := by
  intro p hp q hq r hr s hs
  have h := List.all_eq_true.mp base_check p hp
  have h := List.all_eq_true.mp h q hq
  have h := List.all_eq_true.mp h r hr
  have h := List.all_eq_true.mp h s hs
  exact of_decide_eq_true h

def expand (t : Nat) (p : Runs) (r : Nat) : Runs := (t*p.1+r,t*p.2)
def expanded (t : Nat) : List Runs := base.flatMap (fun p => (List.range t).map (expand t p))
def family (t : Nat) : List Word := (expanded t).map letters

theorem mem_expanded (t : Nat) (p : Runs) (h : p ∈ expanded t) :
    ∃ q ∈ base, ∃ r < t, p = expand t q r := by
  obtain ⟨q,hq,hm⟩ := List.mem_flatMap.mp h
  obtain ⟨r,hr,he⟩ := List.mem_map.mp hm
  exact ⟨q,hq,r,List.mem_range.mp hr,he.symm⟩

theorem expand_div (t i r : Nat) (ht : 0 < t) (hr : r < t) : (t*i+r)/t = i := by
  rw [Nat.mul_add_div ht,Nat.div_eq_of_lt hr,Nat.add_zero]

theorem expanded_separated (t : Nat) (ht : 0 < t) : separated (expanded t) := by
  intro p hp q hq r hr s hs hstart hgap
  obtain ⟨p',hp',a,ha,ep⟩ := mem_expanded t p hp
  obtain ⟨q',hq',b,hb,eq⟩ := mem_expanded t q hq
  obtain ⟨r',hr',c,hc,er⟩ := mem_expanded t r hr
  obtain ⟨s',hs',d,hd,es⟩ := mem_expanded t s hs
  rw [ep,eq,er,es] at hgap
  rw [ep,eq] at hstart ⊢
  change t*p'.1+a = t*q'.1+b at hstart
  have e1 := congrArg (fun x : Nat => x/t) hstart
  rw [expand_div t _ _ ht ha,expand_div t _ _ ht hb] at e1
  change t*p'.2+(t*r'.1+c) = t*q'.2+(t*s'.1+d) at hgap
  rw [← Nat.add_assoc,← Nat.mul_add,← Nat.add_assoc,← Nat.mul_add] at hgap
  have e2 := congrArg (fun x : Nat => x/t) hgap
  rw [expand_div t _ _ ht hc,expand_div t _ _ ht hd] at e2
  have e3 := base_separated p' hp' q' hq' r' hr' s' hs' e1 e2
  simp [expand,e3]

theorem family_ud (t : Nat) (ht : 0 < t) : uniquelyDecodable (family t) := separated_ud _ (expanded_separated t ht)

theorem base_nodup : base.Nodup := by decide

theorem expand_injective (t : Nat) (ht : 0 < t) (p q : Runs) (r s : Nat) (hr : r < t) (hs : s < t)
    (h : expand t p r = expand t q s) : p = q ∧ r = s := by
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  change t*p.1+r = t*q.1+s at h1
  change t*p.2 = t*q.2 at h2
  have e1 := congrArg (fun x : Nat => x/t) h1
  rw [expand_div t _ _ ht hr,expand_div t _ _ ht hs] at e1
  have e2 := Nat.eq_of_mul_eq_mul_left ht h2
  exact ⟨Prod.ext e1 e2, by rw [e1] at h1; omega⟩

theorem expanded_nodup (t : Nat) (ht : 0 < t) : (expanded t).Nodup := by
  unfold expanded
  rw [List.nodup_iff_pairwise_ne,List.pairwise_flatMap]
  constructor
  · intro p hp
    rw [List.pairwise_map]
    apply List.Pairwise.imp _ List.nodup_range
    intro r s hne he
    have e : r = s := by
      have e1 := congrArg Prod.fst he
      change t*p.1+r = t*p.1+s at e1
      omega
    exact hne e
  · apply List.Pairwise.imp _ base_nodup
    intro p q hp x hx y hy he
    obtain ⟨r,hr,er⟩ := List.mem_map.mp hx
    obtain ⟨s,hs,es⟩ := List.mem_map.mp hy
    rw [← er,← es] at he
    exact hp (expand_injective t ht p q r s (List.mem_range.mp hr) (List.mem_range.mp hs) he).1

theorem letters_injective (p q : Runs) (h : letters p = letters q) : p = q := by
  have h1 := congrArg firstA h
  have h2 := congrArg List.length h
  simp [letters] at h1 h2
  exact Prod.ext h1 (by omega)

theorem family_nodup (t : Nat) (ht : 0 < t) : (family t).Nodup := by
  unfold family
  rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
  apply List.Pairwise.imp _ (expanded_nodup t ht)
  intro p q hp h
  exact hp (letters_injective p q h)

theorem family_length (t : Nat) : (family t).length = 16*t := by
  simp [family,expanded,List.length_flatMap,base]
  omega

theorem family_one (t : Nat) : ∀ w ∈ family t, aw w = 1 := by
  intro w hw
  obtain ⟨p,hp,he⟩ := List.mem_map.mp hw
  rw [← he]
  exact word_aw _ _

theorem base_len_bound (p : Runs) (h : p ∈ base) : p.1+p.2+1 ≤ 15 := by
  have hc : base.all (fun q => decide (q.1+q.2+1 ≤ 15)) = true := by decide
  exact of_decide_eq_true (List.all_eq_true.mp hc p h)

theorem family_len_bound (t : Nat) : ∀ w ∈ family t, w.length ≤ 15*t := by
  intro w hw
  obtain ⟨p,hp,he⟩ := List.mem_map.mp hw
  obtain ⟨q,hq,r,hr,ep⟩ := mem_expanded t p hp
  rw [← he,ep]
  simp only [letters,word_length,expand]
  have hq' := base_len_bound q hq
  have hmul := Nat.mul_le_mul_left t hq'
  simp only [Nat.mul_add] at hmul
  omega

-- Fully literal original problem: every candidate prefix-free replacement
-- has size at most floor(31t/2), while the code is uniquely decodable and
-- has exactly 16t distinct words.  No finite search assumption in t.
theorem family_discrepancy (t : Nat) (ht : 0 < t) :
    (family t).Nodup ∧ uniquelyDecodable (family t) ∧ (family t).length = 16*t ∧
      ∀ P : List Word, prefixFree P → sameProfile (family t) P →
        t ≤ 2*((family t).length-P.length) := by
  refine ⟨family_nodup t ht,family_ud t ht,family_length t,?_⟩
  intro P hP hm
  have hb := one_a_discrepancy_bound (family t) P (15*t) (family_one t) (family_len_bound t) hP hm
  rw [family_length] at hb ⊢
  omega

-- This refutes even a uniform *one-sided* bound, hence also the absolute gap.
theorem no_uniform_constant : ¬ ∃ B : Nat, ∀ C : List Word,
    C.Nodup → uniquelyDecodable C → ∃ P : List Word,
      prefixFree P ∧ sameProfile C P ∧ C.length-P.length ≤ B := by
  intro h
  obtain ⟨B,hB⟩ := h
  let t := 2*B+1
  have ht : 0 < t := by omega
  obtain ⟨hn,hu,hl,hgap⟩ := family_discrepancy t ht
  obtain ⟨P,hP,hm,hb⟩ := hB (family t) hn hu
  have he := hgap P hP hm
  omega

-- The counterexample attributed in Remark 1.10 to the *unswapped* Shor code
-- is not an obstruction: the following 16 literal words preserve its profile.
def fromString (s : String) : Word := s.toList.map (fun c => c == 'a')
def shorOriginal : List Word := (family 1).map (List.map not)
def shorWitness : List Word := ["b", "ab", "aaab", "aaaaab", "aaaaaaab", "aaaaaaba",
  "aaaaaaaab", "aaaaaaaaab", "aaaaaaaaaab", "aaaaaabbaaaa", "aaaabaaaaaab",
  "aaaaaaaaaaaab", "aaaaaaaaaaaba", "aaaaaaaaaaaaab", "aaaabaaaaaaaaa", "aaaaaaaaaaaaaaa"].map fromString

def pfCheck : List Word → Bool
  | [] => true
  | u::us => (us.all (fun v => !u.isPrefixOf v && !v.isPrefixOf u)) && pfCheck us

theorem pfCheck_sound (P : List Word) (h : pfCheck P = true) : prefixFree P := by
  unfold prefixFree
  induction P with
  | nil => simp
  | cons u us ih =>
    simp only [pfCheck,Bool.and_eq_true] at h
    apply List.pairwise_cons.mpr
    refine ⟨?_,ih h.2⟩
    intro v hv
    have he := List.all_eq_true.mp h.1 v hv
    simp only [Bool.and_eq_true,Bool.not_eq_true'] at he
    exact ⟨fun hp => by have hq := List.isPrefixOf_iff_prefix.mpr hp; rw [he.1] at hq; contradiction,
      fun hp => by have hq := List.isPrefixOf_iff_prefix.mpr hp; rw [he.2] at hq; contradiction⟩

theorem profile_zero_above (C : List Word) (K k : Nat) (hK : ∀ w ∈ C, w.length ≤ K)
    (hk : K < k) : profile C k = 0 := by
  have h : slice C k = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro w hw
    have hlen := hK w hw
    simp
    omega
  simp [profile,h,total]

theorem shor_remark_counterexample : prefixFree shorWitness ∧ shorOriginal.length = 16 ∧
    shorWitness.length = 16 ∧ sameProfile shorOriginal shorWitness := by
  refine ⟨pfCheck_sound _ (by decide),by decide,by decide,?_⟩
  intro k
  by_cases hk : k < 16
  · have hc : (List.range 16).all (fun n => decide (profile shorOriginal n = profile shorWitness n)) = true := by decide
    exact of_decide_eq_true (List.all_eq_true.mp hc k (List.mem_range.mpr hk))
  · have ho : shorOriginal.all (fun w => decide (w.length ≤ 15)) = true := by decide
    have hw : shorWitness.all (fun w => decide (w.length ≤ 15)) = true := by decide
    rw [profile_zero_above shorOriginal 15 k (fun w hm => of_decide_eq_true (List.all_eq_true.mp ho w hm)) (by omega),
      profile_zero_above shorWitness 15 k (fun w hm => of_decide_eq_true (List.all_eq_true.mp hw w hm)) (by omega)]

#print axioms one_a_discrepancy_bound
#print axioms family_discrepancy
#print axioms no_uniform_constant
#print axioms shor_remark_counterexample

end WeightedPrefixAgent4
