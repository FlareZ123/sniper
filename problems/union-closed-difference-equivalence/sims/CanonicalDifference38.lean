import Std

/-! Independent finite-incidence proof of the Wiesner implication.
    Also characterizes the canonical supports through elements with a least strict successor.
    No lattice bottom or empty member is required. -/
namespace CanonicalDifference38
universe u

def Inc {alpha : Type u} {n : Nat} (U : List alpha) (M : Fin n -> alpha -> Bool)
    (i j : Fin n) : Prop :=
  forall x, x ∈ U -> M i x = true -> M j x = true

def Sep {alpha : Type u} {n : Nat} (U : List alpha) (M : Fin n -> alpha -> Bool) : Prop :=
  forall i j, (forall x, x ∈ U -> M i x = M j x) -> i = j

def UC {alpha : Type u} {n : Nat} (U : List alpha) (M : Fin n -> alpha -> Bool) : Prop :=
  forall i j, Exists fun k => forall x, x ∈ U -> M k x = (M i x || M j x)

def PrimePair {beta : Type u} (R : beta -> beta -> Prop) (b a : beta) : Prop :=
  R b a ∧ b ≠ a ∧ forall z, R b z -> b ≠ z -> R a z

theorem maximal_list {beta : Type u} (R : beta -> beta -> Prop)
    (trans : forall {a b c}, R a b -> R b c -> R a c)
    (refl : forall a, R a a) (P : beta -> Prop) (L : List beta) (x : beta)
    (hx : P x) : Exists fun y => P y ∧ R x y ∧
      forall z, z ∈ L -> P z -> R y z -> R z y := by
  classical
  induction L with
  | nil => exact ⟨x, hx, refl x, by simp⟩
  | cons a L ih =>
    obtain ⟨y, hy, hxy, hm⟩ := ih
    by_cases h : P a ∧ R y a
    · refine ⟨a, h.1, trans hxy h.2, ?_⟩
      intro z hz hp haz
      rcases List.mem_cons.mp hz with he | ht
      · subst z; exact refl a
      · exact trans (hm z ht hp (trans h.2 haz)) h.2
    · refine ⟨y, hy, hxy, ?_⟩
      intro z hz hp hyz
      rcases List.mem_cons.mp hz with he | ht
      · subst z; exact False.elim (h ⟨hp, hyz⟩)
      · exact hm z ht hp hyz

theorem inc_refl {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool} (i : Fin n) : Inc U M i i := by
  intro x hx h; exact h

theorem inc_trans {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    {i j k : Fin n} (hij : Inc U M i j) (hjk : Inc U M j k) : Inc U M i k := by
  intro x hx hi; exact hjk x hx (hij x hx hi)

theorem inc_antisymm {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    (hs : Sep U M) {i j : Fin n} (hij : Inc U M i j) (hji : Inc U M j i) : i = j := by
  apply hs i j
  intro x hx
  cases hi : M i x <;> cases hj : M j x <;> try rfl
  · exact hi.symm.trans (hji x hx hj)
  · exact (hij x hx hi).symm.trans hj

theorem union_inc {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    {i j k : Fin n} (h : forall x, x ∈ U -> M k x = (M i x || M j x)) :
    Inc U M i k ∧ Inc U M j k ∧ forall z, Inc U M k z ↔ Inc U M i z ∧ Inc U M j z := by
  have hi : Inc U M i k := by intro x hx hx'; simp [h x hx, hx']
  have hj : Inc U M j k := by intro x hx hx'; simp [h x hx, hx']
  refine ⟨hi, hj, ?_⟩
  intro z
  constructor
  · intro hz; exact ⟨inc_trans hi hz, inc_trans hj hz⟩
  · intro hz x hx hk
    rw [h x hx] at hk
    cases hi' : M i x <;> cases hj' : M j x <;> simp_all [Inc]

theorem not_inc_witness {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    {i j : Fin n} (h : ¬ Inc U M i j) : Exists fun x => x ∈ U ∧ M i x = true ∧ M j x = false := by
  classical
  by_cases hn : ∃ x, x ∈ U ∧ M i x = true ∧ M j x = false
  · exact hn
  · exfalso
    apply h
    intro x hx hi
    cases hj : M j x
    · exact False.elim (hn ⟨x, hx, hi, hj⟩)
    · rfl

theorem find_prime_pair {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    (hs : Sep U M) (hc : UC U M) {i j : Fin n} (h : ¬ Inc U M i j) :
    Exists fun b => Exists fun a => Inc U M j b ∧ ¬ Inc U M i b ∧ PrimePair (Inc U M) b a := by
  classical
  obtain ⟨b, hb, hjb, hm⟩ := maximal_list (Inc U M) (fun h1 h2 => inc_trans h1 h2)
    inc_refl (fun z => ¬ Inc U M i z) (List.finRange n) j h
  obtain ⟨a, ha⟩ := hc i b
  obtain ⟨hia, hba, hjoin⟩ := union_inc ha
  have hne : b ≠ a := by intro he; subst a; exact hb hia
  refine ⟨b, a, hjb, hb, hba, hne, ?_⟩
  intro z hbz hnez
  have hiz : Inc U M i z := by
    by_cases hn : Inc U M i z
    · exact hn
    · exact False.elim (hnez (inc_antisymm hs hbz (hm z (by simp) hn hbz)))
  exact (hjoin z).mpr ⟨hiz, hbz⟩

theorem prime_coordinate {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    (_hs : Sep U M) (hc : UC U M) {b a : Fin n} (hp : PrimePair (Inc U M) b a)
    {x : alpha} (hx : x ∈ U) (hax : M a x = true) (hbx : M b x = false) (k : Fin n) :
    M k x = true ↔ ¬ Inc U M k b := by
  constructor
  · intro hk hkb; exact Bool.noConfusion (hbx.symm.trans (hkb x hx hk))
  · intro hn
    obtain ⟨c, hcu⟩ := hc b k
    obtain ⟨hbc, hkc, _⟩ := union_inc hcu
    have hne : b ≠ c := by intro he; subst c; exact hn hkc
    have hac := hp.2.2 c hbc hne
    have hcx := hac x hx hax
    rw [hcu x hx, hbx] at hcx
    simpa using hcx

def ContainsDiff {alpha : Type u} {n : Nat} (U : List alpha) (M : Fin n -> alpha -> Bool)
    (i j k : Fin n) : Prop := forall x, x ∈ U -> M i x = true -> M j x = false -> M k x = true

theorem prime_difference {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    (hs : Sep U M) (hc : UC U M) {b a : Fin n} (hp : PrimePair (Inc U M) b a) (k : Fin n) :
    ContainsDiff U M a b k ↔ ¬ Inc U M k b := by
  constructor
  · intro hd
    have hn : ¬ Inc U M a b := by
      intro hab; exact hp.2.1 (inc_antisymm hs hp.1 hab)
    obtain ⟨x, hx, ha, hb⟩ := not_inc_witness hn
    exact (prime_coordinate hs hc hp hx ha hb k).mp (hd x hx ha hb)
  · intro hk x hx ha hb
    exact (prime_coordinate hs hc hp hx ha hb k).mpr hk

theorem dominates_all_differences {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    (hs : Sep U M) (hc : UC U M) {i j : Fin n} (h : ¬ Inc U M i j) :
    Exists fun b => Exists fun a => PrimePair (Inc U M) b a ∧
      forall k, ContainsDiff U M i j k -> ContainsDiff U M a b k := by
  obtain ⟨b, a, hjb, hnb, hp⟩ := find_prime_pair hs hc h
  refine ⟨b, a, hp, ?_⟩
  intro k hd
  apply (prime_difference hs hc hp k).mpr
  intro hkb
  obtain ⟨x, hx, hi, hb⟩ := not_inc_witness hnb
  have hj : M j x = false := by
    cases h' : M j x
    · rfl
    · exact False.elim (Bool.noConfusion (hb.symm.trans (hjb x hx h')))
  exact Bool.noConfusion (hb.symm.trans (hkb x hx (hd x hx hi hj)))

def Frankl : Prop := forall (n : Nat) (alpha : Type u) (U : List alpha) (M : Fin n -> alpha -> Bool),
  1 < n -> Sep U M -> UC U M -> Exists fun x => x ∈ U ∧ n <= 2 * (List.finRange n).countP (fun i => M i x)

-- The ground list may include duplicate coordinates, but Fin n indexes distinct family members.
def DiffCount {alpha : Type u} {n : Nat} (U : List alpha) (M : Fin n -> alpha -> Bool) (i j : Fin n) : Nat :=
  (List.finRange n).countP (fun k => U.all (fun x => !(M i x && !M j x) || M k x))

theorem diff_bool_spec {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool} {i j k : Fin n} :
    U.all (fun x => !(M i x && !M j x) || M k x) = true ↔ ContainsDiff U M i j k := by
  rw [List.all_eq_true]
  constructor
  · intro h x hx hi hj; have := h x hx; simpa [hi, hj] using this
  · intro h x hx
    cases hi : M i x <;> cases hj : M j x <;> simp
    exact h x hx hi hj

def Difference : Prop := forall (n : Nat) (alpha : Type u) (U : List alpha) (M : Fin n -> alpha -> Bool),
  1 < n -> Sep U M -> UC U M -> Exists fun i => Exists fun j =>
    (Exists fun x => x ∈ U ∧ M i x = true ∧ M j x = false) ∧ n <= 2 * DiffCount U M i j


noncomputable def CanonGround {alpha : Type u} {n : Nat} (U : List alpha) (M : Fin n -> alpha -> Bool) : List (ULift.{u} (Fin n)) := by
  classical
  exact ((List.finRange n).map ULift.up).filter (fun b => decide (∃ a, PrimePair (Inc U M) b.down a))

noncomputable def CanonM {alpha : Type u} {n : Nat} (U : List alpha) (M : Fin n -> alpha -> Bool) (i : Fin n) (b : ULift.{u} (Fin n)) : Bool := by
  classical
  exact decide (¬ Inc U M i b.down)

theorem canon_mem {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool} (b : ULift.{u} (Fin n)) :
    b ∈ CanonGround U M ↔ ∃ a, PrimePair (Inc U M) b.down a := by
  classical
  simp only [CanonGround, List.mem_filter, decide_eq_true_eq, List.mem_map]
  constructor
  · intro h; exact h.2
  · intro h; exact ⟨⟨b.down, List.mem_finRange _, by cases b; rfl⟩, h⟩

theorem canon_true {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool} (i : Fin n) (b : ULift.{u} (Fin n)) :
    CanonM U M i b = true ↔ ¬ Inc U M i b.down := by
  classical
  simp [CanonM]

theorem canon_sep {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    (hs : Sep U M) (hc : UC U M) : Sep (CanonGround U M) (CanonM U M) := by
  classical
  intro i j h
  have hsub : forall p q, (∀ b ∈ CanonGround U M, CanonM U M p b = CanonM U M q b) -> Inc U M p q := by
    intro p q he
    by_cases hpq : Inc U M p q
    · exact hpq
    · obtain ⟨b, a, hqb, hpb, hpair⟩ := find_prime_pair hs hc hpq
      let B : ULift.{u} (Fin n) := ULift.up b
      have hB : B ∈ CanonGround U M := (canon_mem B).mpr ⟨a, hpair⟩
      have hp : CanonM U M p B = true := (canon_true p B).mpr hpb
      have hq : CanonM U M q B = true := (he B hB).symm.trans hp
      exact False.elim (((canon_true q B).mp hq) hqb)
  exact inc_antisymm hs (hsub i j h) (hsub j i (fun b hb => (h b hb).symm))

theorem canon_uc {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    (hc : UC U M) : UC (CanonGround U M) (CanonM U M) := by
  classical
  intro i j
  obtain ⟨k, hk⟩ := hc i j
  obtain ⟨_, _, hjoin⟩ := union_inc hk
  refine ⟨k, ?_⟩
  intro b _
  apply Bool.eq_iff_iff.mpr
  rw [Bool.or_eq_true, canon_true, canon_true, canon_true, hjoin b.down]
  constructor
  · intro hn
    by_cases hi : Inc U M i b.down
    · exact Or.inr (fun hj => hn ⟨hi, hj⟩)
    · exact Or.inl hi
  · intro h hp
    exact h.elim (fun hi => hi hp.1) (fun hj => hj hp.2)

theorem canon_count_exact {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    (hs : Sep U M) (hc : UC U M) {b a : Fin n} (hp : PrimePair (Inc U M) b a) :
    DiffCount U M a b = (List.finRange n).countP (fun k => CanonM U M k (ULift.up b)) := by
  unfold DiffCount
  apply List.countP_congr
  intro k _
  rw [diff_bool_spec, canon_true]
  exact prime_difference hs hc hp k

theorem prime_pair_nonempty {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    (hs : Sep U M) {b a : Fin n} (hp : PrimePair (Inc U M) b a) :
    ∃ x ∈ U, M a x = true ∧ M b x = false := by
  apply not_inc_witness
  intro hab
  exact hp.2.1 (inc_antisymm hs hp.1 hab)

theorem frankl_implies_difference : Frankl.{u} -> Difference.{u} := by
  intro h n alpha U M hn hs hc
  obtain ⟨b, hb, hf⟩ := h n (ULift.{u} (Fin n)) (CanonGround U M) (CanonM U M) hn (canon_sep hs hc) (canon_uc hc)
  obtain ⟨a, hp⟩ := (canon_mem b).mp hb
  refine ⟨a, b.down, prime_pair_nonempty hs hp, ?_⟩
  rw [canon_count_exact hs hc hp]
  cases b
  exact hf

theorem count_monotone {beta : Type u} (p q : beta -> Bool) (L : List beta)
    (h : forall k, p k = true -> q k = true) : L.countP p <= L.countP q := by
  induction L with
  | nil => simp
  | cons a L ih => cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

theorem difference_implies_frankl : Difference.{u} -> Frankl.{u} := by
  intro h n alpha U M hn hs hc
  obtain ⟨i, j, ⟨x, hx, hi, hj⟩, hf⟩ := h n alpha U M hn hs hc
  have hle : DiffCount U M i j <= (List.finRange n).countP (fun k => M k x) := by
    unfold DiffCount
    apply count_monotone
    intro k hk
    exact (diff_bool_spec.mp hk) x hx hi hj
  exact ⟨x, hx, by omega⟩

theorem equivalence : Frankl.{u} ↔ Difference.{u} := ⟨frankl_implies_difference, difference_implies_frankl⟩

/- Every inclusion-minimal separating coordinate family chooses exactly one
   representative from each irreducible-bottom coordinate class. -/
def Essential {alpha : Type u} {n : Nat} (S : List alpha) (M : Fin n -> alpha -> Bool) : Prop :=
  forall x, x ∈ S -> ∃ i j, i ≠ j ∧ ∀ z ∈ S, z ≠ x -> M i z = M j z

theorem prime_has_representative {alpha : Type u} {n : Nat} {U S : List alpha} {M : Fin n -> alpha -> Bool}
    (hsub : forall x, x ∈ S -> x ∈ U) (hsep : Sep S M) {b a : Fin n}
    (hp : PrimePair (Inc U M) b a) : ∃ x ∈ S, M a x = true ∧ M b x = false := by
  apply not_inc_witness
  intro hab
  have hba : Inc S M b a := by
    intro x hx hb; exact hp.1 x (hsub x hx) hb
  exact hp.2.1 (inc_antisymm hsep hba hab)

theorem essential_is_prime {alpha : Type u} {n : Nat} {U S : List alpha} {M : Fin n -> alpha -> Bool}
    (hsub : forall x, x ∈ S -> x ∈ U) (hsep : Sep S M) (hs : Sep U M) (hc : UC U M)
    (he : Essential S M) {x : alpha} (hx : x ∈ S) :
    ∃ b a, PrimePair (Inc U M) b a ∧ M a x = true ∧ M b x = false := by
  classical
  obtain ⟨i, j, hne, hag⟩ := he x hx
  have hdiff : M i x ≠ M j x := by
    intro eq
    apply hne
    apply hsep
    intro z hz
    by_cases hz' : z = x
    · simpa [hz'] using eq
    · exact hag z hz hz'
  suffices hh : forall p q, M p x = true -> M q x = false ->
      (∀ z ∈ S, z ≠ x -> M p z = M q z) ->
      ∃ b a, PrimePair (Inc U M) b a ∧ M a x = true ∧ M b x = false by
    cases hi : M i x <;> cases hj : M j x
    · exact False.elim (hdiff (hi.trans hj.symm))
    · exact hh j i hj hi (fun z hz hzx => (hag z hz hzx).symm)
    · exact hh i j hi hj hag
    · exact False.elim (hdiff (hi.trans hj.symm))
  intro p q hp hq heq
  have hpq : ¬ Inc U M p q := by
    intro h; exact Bool.noConfusion (hq.symm.trans (h x (hsub x hx) hp))
  obtain ⟨b, a, hqb, hpb, hpair⟩ := find_prime_pair hs hc hpq
  obtain ⟨z, hz, haz, hbz⟩ := prime_has_representative hsub hsep hpair
  have hpz := (prime_coordinate hs hc hpair (hsub z hz) haz hbz p).mpr hpb
  have hqz : M q z = false := by
    apply Bool.eq_false_iff.mpr
    intro h; exact ((prime_coordinate hs hc hpair (hsub z hz) haz hbz q).mp h) hqb
  have hzx : z = x := by
    by_cases h : z = x
    · exact h
    · exact False.elim (Bool.noConfusion (hpz.symm.trans ((heq z hz h).trans hqz)))
  subst z
  exact ⟨b, a, hpair, haz, hbz⟩

theorem representative_unique_bottom {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    (hs : Sep U M) (hc : UC U M) {b a b' a' : Fin n}
    (hp : PrimePair (Inc U M) b a) (hp' : PrimePair (Inc U M) b' a')
    {x : alpha} (hx : x ∈ U) (ha : M a x = true) (hb : M b x = false)
    (ha' : M a' x = true) (hb' : M b' x = false) : b = b' := by
  classical
  have h1 : Inc U M b b' := by
    by_cases h : Inc U M b b'
    · exact h
    · exact False.elim (Bool.noConfusion (hb.symm.trans ((prime_coordinate hs hc hp' hx ha' hb' b).mpr h)))
  have h2 : Inc U M b' b := by
    by_cases h : Inc U M b' b
    · exact h
    · exact False.elim (Bool.noConfusion (hb'.symm.trans ((prime_coordinate hs hc hp hx ha hb b').mpr h)))
  exact inc_antisymm hs h1 h2

theorem essential_no_duplicate_profile {alpha : Type u} {n : Nat} {S : List alpha} {M : Fin n -> alpha -> Bool}
    (hsep : Sep S M) (he : Essential S M) {x y : alpha} (hx : x ∈ S) (hy : y ∈ S)
    (hprofile : forall k, M k x = M k y) : x = y := by
  classical
  by_cases hxy : x = y
  · exact hxy
  · obtain ⟨i, j, hne, hag⟩ := he x hx
    exfalso
    apply hne
    apply hsep
    intro z hz
    by_cases hzx : z = x
    · subst z
      exact (hprofile i).trans ((hag y hy (Ne.symm hxy)).trans (hprofile j).symm)
    · exact hag z hz hzx

/-- The domination theorem also works for arbitrary nonnegative natural weights. -/
def WeightSum {beta : Type u} (p : beta -> Bool) (w : beta -> Nat) (L : List beta) : Nat :=
  (L.map (fun k => if p k then w k else 0)).sum

theorem weight_monotone {beta : Type u} (p q : beta -> Bool) (w : beta -> Nat) (L : List beta)
    (h : forall k, p k = true -> q k = true) : WeightSum p w L <= WeightSum q w L := by
  induction L with
  | nil => simp [WeightSum]
  | cons a L ih =>
    unfold WeightSum at *
    simp only [List.map_cons, List.sum_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

theorem weighted_canonical_bound {alpha : Type u} {n : Nat} {U : List alpha} {M : Fin n -> alpha -> Bool}
    (hs : Sep U M) (hc : UC U M) {i j : Fin n} (h : ¬ Inc U M i j) (w : Fin n -> Nat) :
    ∃ b a, PrimePair (Inc U M) b a ∧
      WeightSum (fun k => U.all (fun x => !(M i x && !M j x) || M k x)) w (List.finRange n) <=
      WeightSum (fun k => CanonM U M k (ULift.up b)) w (List.finRange n) := by
  obtain ⟨b, a, hp, hd⟩ := dominates_all_differences hs hc h
  refine ⟨b, a, hp, ?_⟩
  apply weight_monotone
  intro k hk
  exact (canon_true k (ULift.up b)).mpr ((prime_difference hs hc hp k).mp (hd k (diff_bool_spec.mp hk)))

#print axioms maximal_list
#print axioms find_prime_pair
#print axioms prime_coordinate
#print axioms prime_difference
#print axioms dominates_all_differences
#print axioms canon_sep
#print axioms canon_uc
#print axioms equivalence
#print axioms prime_has_representative
#print axioms essential_is_prime
#print axioms representative_unique_bottom
#print axioms essential_no_duplicate_profile
#print axioms weighted_canonical_bound
end CanonicalDifference38
