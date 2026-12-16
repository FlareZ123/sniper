/-! Generic missing-incidence support algebra for the Agent 91 k>=90 extension.
The list contains one internal degree per missing incidence, so repeated
vertices appear repeatedly. Graph-to-list incidence facts remain hypotheses.
-/
namespace WeightedSupport91

def cappedSum (ds : List Nat) : Nat := (ds.map (fun d => min 2 d)).sum
def zeros (ds : List Nat) : Nat := (ds.filter (fun d => decide (d=0))).length
def ones (ds : List Nat) : Nat := (ds.filter (fun d => decide (d=1))).length

theorem capped_degree (cap d : Nat) (hc : 2 ≤ cap) (hd : d ≤ cap) :
    2*d ≤ cap*min 2 d := by
  by_cases h : 2 ≤ d
  · rw [Nat.min_eq_left h]
    omega
  · have cases : d=0 ∨ d=1 := by omega
    rcases cases with h0 | h1
    · subst d; simp
    · subst d; simpa using hc

theorem capped_sum (cap : Nat) (ds : List Nat) (hc : 2 ≤ cap)
    (hall : ∀ d ∈ ds, d ≤ cap) : 2*ds.sum ≤ cap*cappedSum ds := by
  induction ds with
  | nil => simp [cappedSum]
  | cons d ds ih =>
    have hd : d ≤ cap := hall d (by simp)
    have htail : ∀ x ∈ ds, x ≤ cap := by
      intro x hx; exact hall x (by simp [hx])
    have hs := ih htail
    have hv := capped_degree cap d hc hd
    simp only [cappedSum, List.map_cons, List.sum_cons, Nat.mul_add] at *
    omega

theorem incidence_identity (ds : List Nat) :
    cappedSum ds+2*zeros ds+ones ds = 2*ds.length := by
  induction ds with
  | nil => simp [cappedSum,zeros,ones]
  | cons d ds ih =>
    rcases d with _ | d
    · simp [cappedSum,zeros,ones] at *
      omega
    · rcases d with _ | d
      · simp [cappedSum,zeros,ones] at *
        omega
      · have hm : min 2 (d+1+1) = 2 := Nat.min_eq_left (by omega)
        simp [cappedSum,zeros,ones,hm] at *
        omega

/-- Pure support accounting. hTouched counts touched K2 components; z counts
missing-only vertices; reward is any independently established support credit.
The incidence hypothesis counts multiplicity and therefore permits repeated
missing neighbors at one vertex. -/
theorem weighted_support (ds : List Nat)
    (W s z n t E hTouched reward m : Nat)
    (hn : W+s+z=n)
    (hs : 2*s+reward ≤ 3*t+E+hTouched)
    (hi : 2*z+hTouched ≤ 2*zeros ds+ones ds)
    (hm : ds.length=2*m) :
    2*n+reward+cappedSum ds ≤ 2*W+3*t+E+4*m := by
  have hid := incidence_identity ds
  omega

/-- Denominator-cleared form of the extra credit used in the checker. If
Slo is a nonnegative lower bound on missing charge, then ceil(2*Slo/cap)
is at most cappedSum. The negative-lower-bound case needs no extra credit. -/
theorem lower_charge_credit (ds : List Nat) (cap Slo : Nat)
    (hc : 2 ≤ cap) (hall : ∀ d ∈ ds, d ≤ cap)
    (hS : Slo ≤ ds.sum) : 2*Slo ≤ cap*cappedSum ds := by
  have h := capped_sum cap ds hc hall
  omega

/-- Charged eligible-neighbor count. The graph supplies the degree-product
premise; delta>=1 is essential. The square guard is satisfied by
L=max(0,floor(sqrt(2*T))-1). -/
theorem eligible_neighbor_bound (N delta L T : Nat)
    (hd : 1 ≤ delta)
    (hp : N*(N+1-delta) ≤ 2*T)
    (hs : 2*T < (L+2)*(L+2)) : N ≤ delta+L := by
  by_cases hn : N ≤ delta+L
  · exact hn
  · have h1 : L+2 ≤ N := by omega
    have h2 : L+2 ≤ N+1-delta := by omega
    have hprod := Nat.mul_le_mul h1 h2
    omega

/-- The one-side support inequality, including touched K2 components.
It cannot be derived by treating every K2 edge as an ambient tie. -/
theorem side_support (a U s z t E hd reward m v : Nat)
    (hn : U+s+z=a) (hu : U+1 ≤ v)
    (hs : 2*s+reward ≤ 3*t+E+hd)
    (hi : 2*z+hd ≤ 2*m) :
    2*a+2+reward ≤ 3*t+E+2*v+2*m := by omega

/-- Minimum size of a nontrivial complete two-class product. -/
theorem cross_class_product (b r : Nat) (hr : 1 ≤ r) (hb : r < b) :
    b-1 ≤ r*(b-r) := by
  have hs : 1 ≤ b-r := by omega
  have hp := Nat.mul_le_mul_left (r-1) hs
  simp only [Nat.mul_one] at hp
  have hi := Nat.add_mul (r-1) 1 (b-r)
  have he : r-1+1=r := by omega
  rw [he] at hi
  simp only [Nat.one_mul] at hi
  omega

/-- A global bound on all straddling nonedges yields a pure palette. -/
theorem pure_palette (b r m Q : Nat)
    (hb : r < b) (hbudget : r*(b-r) ≤ m+Q)
    (hstrict : m+Q < b-1) : r=0 := by
  by_cases hn : r=0
  · exact hn
  · have hr : 1 ≤ r := by omega
    have hp := cross_class_product b r hr hb
    omega

/-- Equality of ambient degrees preserves a weakly monotone candidate.
Only a strictly inverted present cross edge needs loss charging. Here g is
the difference of the high-side and low-side ambient baselines. -/
theorem strict_bad_loss (dH dL deltaH deltaL g c m : Int)
    (hlow : dL-deltaL ≤ g+c-2)
    (hstrict : g+(dH-deltaH) < dL-deltaL)
    (hmissing : deltaH+deltaL ≤ m) :
    dH+dL ≤ m+g+2*c-5 := by omega

#print axioms capped_degree
#print axioms capped_sum
#print axioms incidence_identity
#print axioms weighted_support
#print axioms lower_charge_credit
#print axioms eligible_neighbor_bound
#print axioms side_support
#print axioms cross_class_product
#print axioms pure_palette
#print axioms strict_bad_loss
end WeightedSupport91
