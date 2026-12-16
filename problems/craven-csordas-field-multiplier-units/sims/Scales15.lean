import Std

namespace Agent15Scales
open Lean.Grind
open Std
attribute [local instance] Semiring.natCast

/-- The falling factorial (n)_k, including zero beyond n. -/
def falling (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => (n-k) * falling n k

theorem falling_split (n r k : Nat) :
    falling n (r+k) = falling n r * falling (n-r) k := by
  induction k with
  | zero => simp [falling]
  | succ k ih =>
    have he : n - (r+k) = (n-r)-k := by omega
    change (n-(r+k))*falling n (r+k) = falling n r * ((n-r-k)*falling (n-r) k)
    rw [ih, he]
    ac_rfl

section Ring
variable {F : Type} [CommRing F]

/-- Exact evaluation of a block of an ordinary Jensen polynomial, using EGF
    coefficients and the indicated starting exponent. -/
def jEval (n i : Nat) (cs : List F) (x : F) : F :=
  match cs with
  | [] => 0
  | a::as => (falling n i : F) * a * x^i + jEval n (i+1) as x

theorem jEval_shift (n r i : Nat) (cs : List F) (x : F) :
    jEval n (r+i) cs x = (falling n r : F) * x^r * jEval (n-r) i cs x := by
  induction cs generalizing i with
  | nil => simp [jEval]; grind
  | cons a as ih =>
    have hi : r+i+1 = r+(i+1) := by omega
    simp only [jEval, falling_split n r i, hi, ih (i+1)]
    rw [Semiring.pow_add]
    grind

/-- Horner evaluation of ascending coefficient lists. -/
def pEval (cs : List F) (x : F) : F :=
  match cs with
  | [] => 0
  | a::as => a + x*pEval as x

/-- Synthetic division coefficients, with no trailing zero inserted. -/
def quotient (cs : List F) (r : F) : List F :=
  match cs with
  | [] => []
  | [_] => []
  | _::b::bs => pEval (b::bs) r :: quotient (b::bs) r

theorem quotient_length (cs : List F) (r : F) :
    (quotient cs r).length = cs.length-1 := by
  induction cs with
  | nil => rfl
  | cons a as ih =>
    cases as with
    | nil => rfl
    | cons b bs =>
      simp only [quotient, List.length_cons] at *
      omega

theorem synthetic_identity (cs : List F) (r x : F) :
    pEval cs x - pEval cs r = (x-r)*pEval (quotient cs r) x := by
  induction cs with
  | nil => simp [pEval, quotient]; grind
  | cons a as ih =>
    cases as with
    | nil => simp [pEval, quotient]; grind
    | cons b bs =>
      simp only [pEval, quotient] at *
      grind

/-- Product of linear factors, evaluated at x. -/
def rootProduct (rs : List F) (x : F) : F :=
  match rs with
  | [] => 1
  | r::rs => (x-r)*rootProduct rs x

end Ring

section Field
variable {F : Type} [Field F]

/-- A coefficient list of length n+1 having n distinct roots factors into
    its n indicated linear factors.  The theorem uses only field operations,
    distinctness and the exact list length; it does not assume a root bound. -/
theorem factor_from_roots (cs rs : List F) (hlen : cs.length = rs.length+1)
    (hd : rs.Nodup) (hz : ∀ r ∈ rs, pEval cs r = 0) :
    ∃ c : F, ∀ x : F, pEval cs x = c*rootProduct rs x := by
  induction rs generalizing cs with
  | nil =>
    cases cs with
    | nil => simp at hlen
    | cons a as =>
      have hn : as = [] := by simpa using hlen
      subst as
      refine ⟨a, ?_⟩
      intro x
      simp [pEval, rootProduct]
      grind
  | cons r rs ih =>
    have hn : r ∉ rs ∧ rs.Nodup := by simpa using hd
    have hr : pEval cs r = 0 := hz r (by simp)
    have hq : (quotient cs r).length = rs.length+1 := by
      rw [quotient_length, hlen, List.length_cons]
      omega
    have hqz : ∀ s ∈ rs, pEval (quotient cs r) s = 0 := by
      intro s hs
      have hs0 := hz s (by simp [hs])
      have hsne : s ≠ r := by
        intro he
        subst s
        exact hn.1 hs
      have h := synthetic_identity cs r s
      grind
    obtain ⟨c,hc⟩ := ih (quotient cs r) hq hn.2 hqz
    refine ⟨c, ?_⟩
    intro x
    have h := synthetic_identity cs r x
    have he := hc x
    simp only [rootProduct]
    grind

end Field

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [LawfulOrderLT F]
    [IsLinearOrder F] [OrderedRing F]

/-- Intervals that are strictly ordered from left to right. -/
def OrderedIntervals (is : List (F × F)) : Prop :=
  is.Pairwise (fun i j => i.2 < j.1)

/-- Abstract IVT/root-lifting input: every interval contains a root.  Distinct
    intervals then give a list of exactly the required number of roots. -/
theorem roots_from_intervals (P : F → F) (is : List (F × F))
    (hord : OrderedIntervals is)
    (hex : ∀ i ∈ is, ∃ r : F, i.1 < r ∧ r < i.2 ∧ P r = 0) :
    ∃ rs : List F, rs.length = is.length ∧ rs.Nodup ∧
      (∀ r ∈ rs, P r = 0) ∧
      (∀ r ∈ rs, ∃ i ∈ is, i.1 < r ∧ r < i.2) := by
  induction is with
  | nil => exact ⟨[], by simp⟩
  | cons i is ih =>
    have ho : (∀ j ∈ is, i.2 < j.1) ∧ OrderedIntervals is := by
      simpa [OrderedIntervals] using hord
    obtain ⟨r, hr1, hr2, hrz⟩ := hex i (by simp)
    have hext : ∀ j ∈ is, ∃ r : F, j.1 < r ∧ r < j.2 ∧ P r = 0 := by
      intro j hj
      exact hex j (by simp [hj])
    obtain ⟨rs, hlen, hnd, hz, hloc⟩ := ih ho.2 hext
    have hn : r ∉ rs := by
      intro hm
      obtain ⟨j,hj,hj1,_⟩ := hloc r hm
      have hj2 := ho.1 j hj
      grind
    refine ⟨r::rs, by simp [hlen], by simp [hn,hnd], ?_, ?_⟩
    · intro s hs
      simp only [List.mem_cons] at hs
      rcases hs with he | hm
      · subst s; exact hrz
      · exact hz s hm
    · intro s hs
      simp only [List.mem_cons] at hs
      rcases hs with he | hm
      · subst s; exact ⟨i, by simp, hr1,hr2⟩
      · obtain ⟨j,hj,h1,h2⟩ := hloc s hm
        exact ⟨j, by simp [hj],h1,h2⟩

/-- All roots have been accounted for by disjoint intervals, so the complete
    polynomial splits. This is the exact finite counting step in the theorem. -/
theorem split_from_intervals (cs : List F) (is : List (F×F))
    (hlen : cs.length = is.length+1) (hord : OrderedIntervals is)
    (hex : ∀ i ∈ is, ∃ r : F, i.1 < r ∧ r < i.2 ∧ pEval cs r = 0) :
    ∃ (rs : List F) (c : F), rs.length = is.length ∧ rs.Nodup ∧
      (∀ x : F, pEval cs x = c*rootProduct rs x) := by
  obtain ⟨rs,hls,hnd,hz,_⟩ := roots_from_intervals (pEval cs) is hord hex
  obtain ⟨c,hc⟩ := factor_from_roots cs rs (by omega) hnd hz
  exact ⟨rs,c,hls,hnd,hc⟩

/-- Root scales are ordered even when there are arbitrarily many orders of
    infinitesimals: this is the single denominator-cleared inequality needed
    when the endpoints are fixed positive residue units. -/
theorem negative_interval_separation (rho tau a b : F)
    (hr : 0 < rho) (ht : 0 < tau)
    (h : tau*b < rho*a) :
    -a/tau < -b/rho := by
  have h1 := OrderedRing.mul_pos hr ht
  apply Classical.byContradiction
  intro hn
  have he : -b/rho ≤ -a/tau := by grind
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right he (Std.le_of_lt h1)
  have e1 : -b/rho * (rho*tau) = -(tau*b) := by grind
  have e2 : -a/tau * (rho*tau) = -(rho*a) := by grind
  rw [e1,e2] at h2
  grind

/-- Strict increase of k*gamma_(k-1)/gamma_k, using log concavity and
    positivity.  Here k is a nonnegative field element, so ordinary indices
    are a special case. -/
theorem weighted_ratio_increases (a b c k : F)
    (hb : 0 < b) (hc : 0 < c) (hk : 0 ≤ k)
    (hlc : a*c ≤ b^2) : k*a/b < (k+1)*b/c := by
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hlc hk
  have h2 : 0 < b*b := OrderedRing.mul_pos hb hb
  have h3 : k*a*c < (k+1)*b*b := by grind
  have hbc : 0 < b*c := OrderedRing.mul_pos hb hc
  apply Classical.byContradiction
  intro hn
  have he : (k+1)*b/c ≤ k*a/b := by grind
  have h4 := OrderedRing.mul_le_mul_of_nonneg_right he (Std.le_of_lt hbc)
  have e1 : (k+1)*b/c*(b*c) = (k+1)*b*b := by grind
  have e2 : k*a/b*(b*c) = k*a*c := by grind
  rw [e1,e2] at h4
  grind

/-- The sign of C*gamma_k+k*gamma_(k-1) is exactly the sign of the
    threshold k*gamma_(k-1)/gamma_k+C, when gamma_k>0. -/
theorem transform_threshold (a b k C : F) (hb : 0 < b) :
    C*b+k*a < 0 ↔ C+k*a/b < 0 := by
  have he : (C+k*a/b)*b = C*b+k*a := by grind
  constructor
  · intro hn
    apply Classical.byContradiction
    intro h
    have hpos : 0 ≤ C+k*a/b := by grind
    have hp := OrderedRing.mul_nonneg hpos (Std.le_of_lt hb)
    rw [he] at hp
    grind
  · intro hn
    have hp := OrderedRing.mul_lt_mul_of_pos_right hn hb
    rw [he] at hp
    grind

end Ordered

section Residue
variable {A R : Type} [CommRing A] [CommRing R]

/-- A residue map is multiplicative; no valuation or infinitesimal is
    encoded as an unverified axiom. These are explicit local hypotheses. -/
theorem residue_product (red : A → R) (h1 : red 1 = 1)
    (hm : ∀ a b, red (a*b) = red a*red b) (as : List A) :
    red as.prod = (as.map red).prod := by
  induction as with
  | nil => simpa using h1
  | cons a as ih =>
    simp only [List.prod_cons, List.map_cons, hm, ih]

theorem product_vanishes (as : List R) (hz : 0 ∈ as) : as.prod = 0 := by
  induction as with
  | nil => simp at hz
  | cons a as ih =>
    simp only [List.mem_cons] at hz
    simp only [List.prod_cons]
    rcases hz with h | h
    · subst a; grind
    · rw [ih h]; grind

/-- Products crossing a scale boundary have a zero residue, exactly as
    required to discard every off-block coefficient in the proof. -/
theorem residue_boundary (red : A → R) (h1 : red 1 = 1)
    (hm : ∀ a b, red (a*b) = red a*red b) (as : List A)
    (hzero : ∃ a ∈ as, red a = 0) : red as.prod = 0 := by
  rw [residue_product red h1 hm]
  apply product_vanishes
  obtain ⟨a,ha,hr⟩ := hzero
  exact List.mem_map.mpr ⟨a,ha,hr⟩

end Residue

#print axioms falling_split
#print axioms jEval_shift
#print axioms quotient_length
#print axioms synthetic_identity
#print axioms factor_from_roots
#print axioms roots_from_intervals
#print axioms split_from_intervals
#print axioms negative_interval_separation
#print axioms weighted_ratio_increases
#print axioms transform_threshold
#print axioms residue_product
#print axioms product_vanishes
#print axioms residue_boundary

end Agent15Scales
