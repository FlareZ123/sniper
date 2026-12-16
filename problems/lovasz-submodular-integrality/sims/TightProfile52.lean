import Std

set_option warningAsError true
set_option maxHeartbeats 800000

namespace TightProfile52

abbrev S (ι : Type) := ι → Bool

def emp : S ι := fun _ => false
def full : S ι := fun _ => true
def cup (a b : S ι) : S ι := fun i => a i || b i
def cap (a b : S ι) : S ι := fun i => a i && b i
def diff (a b : S ι) : S ι := fun i => a i && !b i
def Sub (a b : S ι) : Prop := ∀ i, a i = true → b i = true

structure Algebra (ι : Type) where
  mem : S ι → Prop
  empty_mem : mem emp
  full_mem : mem full
  cup_mem : ∀ a b, mem a → mem b → mem (cup a b)
  cap_mem : ∀ a b, mem a → mem b → mem (cap a b)
  diff_mem : ∀ a b, mem a → mem b → mem (diff a b)

structure Slack (B : Algebra ι) where
  r : S ι → Rat
  nonneg : ∀ a, B.mem a → 0 ≤ r a
  empty_zero : r emp = 0
  submod : ∀ a b, B.mem a → B.mem b → r (cap a b) + r (cup a b) ≤ r a + r b

variable {ι : Type} {B : Algebra ι}

def Tight (R : Slack B) (a : S ι) : Prop := B.mem a ∧ R.r a = 0

def SameProfile (R : Slack B) (x y : ι) : Prop := ∀ a, Tight R a → a x = a y

def DistinctProfile (R : Slack B) (x y : ι) : Prop := ∃ a, Tight R a ∧ a x ≠ a y

def Gap (R : Slack B) (eta : Rat) : Prop := ∀ a, B.mem a → R.r a ≠ 0 → eta ≤ R.r a

def PairOK (R : Slack B) (p q : S ι) (xy : ι × ι) : Prop :=
  SameProfile R xy.1 xy.2 ∧
  (∃ a, B.mem a ∧ a xy.1 ≠ a xy.2) ∧
  p xy.1 = false ∧ p xy.2 = false ∧ q xy.1 = true ∧ q xy.2 = true

def PairDistinct (R : Slack B) (xy uv : ι × ι) : Prop := DistinctProfile R xy.1 uv.1

theorem sub_emp (a : S ι) : Sub emp a := by intro i h; contradiction

theorem sub_full (a : S ι) : Sub a full := by intro i _; rfl

theorem sub_refl (a : S ι) : Sub a a := fun _ h => h

theorem sub_false {a b : S ι} (h : Sub a b) (i : ι) (hb : b i = false) : a i = false := by
  cases ha : a i with
  | false => rfl
  | true => have := h i ha; simp_all

theorem tight_empty (R : Slack B) : Tight R emp := ⟨B.empty_mem, R.empty_zero⟩

theorem tight_both (R : Slack B) {a b : S ι} (ha : Tight R a) (hb : Tight R b) :
    Tight R (cap a b) ∧ Tight R (cup a b) := by
  have hm := B.cap_mem a b ha.1 hb.1
  have hu := B.cup_mem a b ha.1 hb.1
  have hn := R.nonneg _ hm
  have hn' := R.nonneg _ hu
  have hs := R.submod a b ha.1 hb.1
  rw [ha.2, hb.2] at hs
  constructor
  · exact ⟨hm, by grind⟩
  · exact ⟨hu, by grind⟩

-- A tight separator in an interval [P,Q], where P is tight and Q is
-- either tight or the entire space. This makes the splitting recursion
-- stay within the same submodular setfunction.
def cut (p q a : S ι) : S ι := cup p (cap q a)

theorem cut_tight (R : Slack B) {p q a : S ι} (hp : Tight R p)
    (hq : Tight R q ∨ q = full) (ha : Tight R a) : Tight R (cut p q a) := by
  rcases hq with hq | hq
  · exact (tight_both R hp (tight_both R hq ha).1).2
  · subst q
    have he : cap full a = a := by funext i; simp [cap, full]
    unfold cut
    rw [he]
    exact (tight_both R hp ha).2

theorem cut_bounds {p q a : S ι} (hpq : Sub p q) :
    Sub p (cut p q a) ∧ Sub (cut p q a) q := by
  constructor
  · intro i hi; simp [cut, cup, cap, hi]
  · intro i hi
    unfold cut cup cap at hi
    cases hp : p i <;> cases hq : q i <;> cases ha : a i <;> simp_all [hpq i]

theorem cut_at {p q a : S ι} (i : ι) (hp : p i = false) (hq : q i = true) :
    cut p q a i = a i := by simp [cut, cup, cap, hp, hq]

-- Recombine two independent choices on the two subintervals. The
-- resulting set has precisely the desired intersection and union with T.
def combine (a c t : S ι) : S ι := cup a (diff c t)

theorem combine_identities {p t q a c : S ι}
    (hpa : Sub p a) (hat : Sub a t) (htc : Sub t c) (hcq : Sub c q) :
    Sub p (combine a c t) ∧ Sub (combine a c t) q ∧
    cap (combine a c t) t = a ∧ cup (combine a c t) t = c := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i hi; have h := hpa i hi; simp [combine, cup, diff, h]
  · intro i hi
    have hor : a i = true ∨ c i = true := by
      unfold combine cup diff at hi
      cases ha : a i <;> cases hc : c i <;> cases ht : t i <;> simp_all
    rcases hor with ha | hc
    · exact hcq i (htc i (hat i ha))
    · exact hcq i hc
  · funext i
    cases ha : a i <;> cases ht : t i <;> cases hc : c i <;>
      simp_all [combine, cup, diff, cap, hat i, htc i]
  · funext i
    cases ha : a i <;> cases ht : t i <;> cases hc : c i <;>
      simp_all [combine, cup, diff, hat i, htc i]

-- Exact length partition for arbitrary Boolean filters.
theorem filter_lengths (ps : List (ι × ι)) (f : ι × ι → Bool) :
    (ps.filter f).length + (ps.filter (fun xy => !f xy)).length = ps.length := by
  induction ps with
  | nil => rfl
  | cons xy ps ih => cases h : f xy <;> simp [h] <;> omega

/-- The gap-profile bound in constructive finite-witness form.
    Given any finite collection of distinct tight-set profiles, each with
    two distinct algebra-separable points, construct a valid set with slack
    at least eta times the number of profiles. No cardinality, topology,
    maximal-chain assumption, or finite ground set is used. -/
theorem large_slack (R : Slack B) (eta : Rat) (hgap : Gap R eta)
    (ps : List (ι × ι)) (p q : S ι)
    (hp : Tight R p) (hq : Tight R q ∨ q = full) (hpq : Sub p q)
    (hok : ∀ xy ∈ ps, PairOK R p q xy) (hd : ps.Pairwise (PairDistinct R)) :
    ∃ a, B.mem a ∧ Sub p a ∧ Sub a q ∧ eta * (ps.length : Rat) ≤ R.r a := by
  have main : ∀ n : Nat, ∀ xs : List (ι × ι), xs.length = n →
      ∀ p q : S ι, Tight R p → (Tight R q ∨ q = full) → Sub p q →
      (∀ xy ∈ xs, PairOK R p q xy) → xs.Pairwise (PairDistinct R) →
      ∃ a, B.mem a ∧ Sub p a ∧ Sub a q ∧ eta * (xs.length : Rat) ≤ R.r a := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro xs hlen p q hp hq hpq hok hd
      have hqm : B.mem q := by
        rcases hq with h | h
        · exact h.1
        · rw [h]; exact B.full_mem
      cases xs with
      | nil =>
        refine ⟨p,hp.1,sub_refl p,hpq,?_⟩
        simp [hp.2]
      | cons xy rest =>
        cases rest with
        | nil =>
          have hxy := hok xy (by simp)
          obtain ⟨a,ha,hne⟩ := hxy.2.1
          let c := cut p q a
          have hcm : B.mem c := B.cup_mem p _ hp.1 (B.cap_mem q a hqm ha)
          have hne' : c xy.1 ≠ c xy.2 := by
            change cut p q a xy.1 ≠ cut p q a xy.2
            rw [cut_at xy.1 hxy.2.2.1 hxy.2.2.2.2.1,
                cut_at xy.2 hxy.2.2.2.1 hxy.2.2.2.2.2]
            exact hne
          have hnz : R.r c ≠ 0 := by
            intro hz
            exact hne' (hxy.1 c ⟨hcm,hz⟩)
          have hcb := cut_bounds (a:=a) hpq
          refine ⟨c,hcm,hcb.1,hcb.2,?_⟩
          simpa using hgap c hcm hnz
        | cons uv rest =>
          let all := xy :: uv :: rest
          have hxy := hok xy (by simp)
          have huv := hok uv (by simp)
          have hdu : PairDistinct R xy uv := (List.pairwise_cons.mp hd).1 uv (by simp)
          obtain ⟨s,hs,hsd⟩ := hdu
          let t := cut p q s
          have ht : Tight R t := cut_tight R hp hq hs
          have hpt := (cut_bounds (a:=s) hpq).1
          have htq := (cut_bounds (a:=s) hpq).2
          have htd : t xy.1 ≠ t uv.1 := by
            change cut p q s xy.1 ≠ cut p q s uv.1
            rw [cut_at xy.1 hxy.2.2.1 hxy.2.2.2.2.1,
                cut_at uv.1 huv.2.2.1 huv.2.2.2.2.1]
            exact hsd
          let f : ι × ι → Bool := fun z => t z.1
          let yes := all.filter f
          let no := all.filter (fun z => !f z)
          have hyshort : yes.length < n := by
            rw [← hlen]
            apply List.length_filter_lt_length_iff_exists.mpr
            cases hx : t xy.1 <;> cases hu : t uv.1 <;> simp_all [f, all]
          have hnshort : no.length < n := by
            rw [← hlen]
            apply List.length_filter_lt_length_iff_exists.mpr
            cases hx : t xy.1 <;> cases hu : t uv.1 <;> simp_all [f, all]
          have hyok : ∀ z ∈ yes, PairOK R p t z := by
            intro z hz
            have hm := List.mem_filter.mp hz
            have hz0 := hok z hm.1
            have hz1 : t z.1 = true := hm.2
            have hz2 : t z.2 = true := (hz0.1 t ht).symm.trans hz1
            exact ⟨hz0.1,hz0.2.1,hz0.2.2.1,hz0.2.2.2.1,hz1,hz2⟩
          have hnok : ∀ z ∈ no, PairOK R t q z := by
            intro z hz
            have hm := List.mem_filter.mp hz
            have hz0 := hok z hm.1
            have hz1 : t z.1 = false := by
              have h := hm.2
              change (!t z.1) = true at h
              cases he : t z.1 <;> simp_all
            have hz2 : t z.2 = false := (hz0.1 t ht).symm.trans hz1
            exact ⟨hz0.1,hz0.2.1,hz1,hz2,hz0.2.2.2.2.1,hz0.2.2.2.2.2⟩
          obtain ⟨a,ha,hpa,hat,hra⟩ := ih yes.length hyshort yes rfl p t hp (Or.inl ht) hpt hyok (hd.filter f)
          obtain ⟨c,hc,htc,hcq,hrc⟩ := ih no.length hnshort no rfl t q ht hq htq hnok (hd.filter (fun z => !f z))
          let b := combine a c t
          have hbm : B.mem b := B.cup_mem a _ ha (B.diff_mem c t hc ht.1)
          obtain ⟨hpb,hbq,hbt,hbtu⟩ := combine_identities hpa hat htc hcq
          have hs := R.submod b t hbm ht.1
          change cap b t = a at hbt
          change cup b t = c at hbtu
          rw [hbt,hbtu,ht.2] at hs
          have hcount := filter_lengths all f
          change yes.length + no.length = (xy :: uv :: rest).length at hcount
          have hcast : ((yes.length : Nat) : Rat) + (no.length : Rat) = ((xy :: uv :: rest).length : Rat) := by
            rw [← Rat.natCast_add,hcount]
          refine ⟨b,hbm,hpb,hbq,?_⟩
          rw [← hcast, Rat.mul_add]
          grind
  exact main ps.length ps rfl p q hp hq hpq hok hd

/-- For any finite family of distinct nonsingleton tight profiles, the
    product eta * count is bounded by the supremum bound M. Consequently
    at most floor(M/eta) such profiles exist when eta > 0. -/
theorem profile_count_bound (R : Slack B) (eta M : Rat) (hgap : Gap R eta)
    (hM : ∀ a, B.mem a → R.r a ≤ M) (ps : List (ι × ι))
    (hpair : ∀ xy ∈ ps, SameProfile R xy.1 xy.2 ∧ ∃ a, B.mem a ∧ a xy.1 ≠ a xy.2)
    (hd : ps.Pairwise (PairDistinct R)) : eta * (ps.length : Rat) ≤ M := by
  have hok : ∀ xy ∈ ps, PairOK R emp full xy := by
    intro xy h
    exact ⟨(hpair xy h).1,(hpair xy h).2,rfl,rfl,rfl,rfl⟩
  obtain ⟨a,ha,_,_,hr⟩ := large_slack R eta hgap ps emp full (tight_empty R) (Or.inr rfl) (sub_emp full) hok hd
  exact Rat.le_trans hr (hM a ha)

#print axioms tight_both
#print axioms cut_tight
#print axioms combine_identities
#print axioms large_slack
#print axioms profile_count_bound

end TightProfile52
