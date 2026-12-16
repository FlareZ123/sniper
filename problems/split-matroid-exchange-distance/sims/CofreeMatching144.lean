import Lean

/-! Numerical core of the stronger cofree matching count.  All geometric
and finite positive-splice inputs are hypotheses of these arithmetic lemmas. -/
namespace CofreeMatching144

structure Row where
  free : Nat
  self : Bool
  arcs : Nat
  internal : Nat
  external : Nat

def count (p : Row → Bool) : List Row → Nat
  | [] => 0
  | r :: rs => (if p r then 1 else 0) + count p rs

def mass : List Row → Nat
  | [] => 0
  | r :: rs => r.free + mass rs

def arcSum : List Row → Nat
  | [] => 0
  | r :: rs => r.arcs + arcSum rs

def internalSum : List Row → Nat
  | [] => 0
  | r :: rs => r.internal + internalSum rs

def missing : List Row → Nat
  | [] => 0
  | r :: rs => (2-r.external) + missing rs

def zeros := count (fun r => r.free == 0)
def threes := count (fun r => r.free == 3)
def selves := count (fun r => r.self)
def twos := count (fun r => r.free == 2)
def noExt := count (fun r => r.external == 0)

-- h2 + 2*h3 = h0 when average free count is exactly one.
theorem mass_identity (rs : List Row) (h : ∀ r ∈ rs, r.free ≤ 3) :
    mass rs + zeros rs = rs.length + twos rs + 2 * threes rs := by
  induction rs with
  | nil => simp [mass,zeros,twos,threes,count]
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [mass,zeros,twos,threes,count,List.length_cons] at ht ⊢
    have cases : r.free = 0 ∨ r.free = 1 ∨ r.free = 2 ∨ r.free = 3 := by omega
    rcases cases with hc|hc|hc|hc <;> simp [hc] <;> omega

-- A shared-owner graph is a matching on <=3 vertices, and an owner
-- which is self-free cannot own an edge.
theorem arc_bound (rs : List Row)
    (ha : ∀ r ∈ rs, r.arcs ≤ 1)
    (he : ∀ r ∈ rs, r.arcs > 0 → r.free = 2 ∨ r.free = 3)
    (hs : ∀ r ∈ rs, r.self = true → r.free = 3 ∧ r.arcs = 0) :
    arcSum rs + selves rs ≤ twos rs + threes rs := by
  induction rs with
  | nil => simp [arcSum,selves,twos,threes,count]
  | cons r rs ih =>
    have h1 := ha r (by simp)
    have h2 := he r (by simp)
    have h3 := hs r (by simp)
    have ht := ih (fun y hy => ha y (by simp [hy]))
      (fun y hy => he y (by simp [hy])) (fun y hy => hs y (by simp [hy]))
    simp only [arcSum,selves,twos,threes,count] at ht ⊢
    by_cases hself : r.self = true
    ·
      obtain ⟨hf,harc⟩ := h3 hself
      simp [hself,hf,harc]
      omega
    ·
      by_cases hzero : r.arcs = 0
      · simp [hself,hzero]; omega
      · have hp : r.arcs > 0 := by omega
        rcases h2 hp with hf|hf <;> simp [hself,hf] <;> omega

-- Every all-free row has no outgoing demands, hence zero external.
theorem three_no_external (rs : List Row)
    (h : ∀ r ∈ rs, r.free = 3 → r.external = 0) :
    threes rs ≤ noExt rs := by
  induction rs with
  | nil => simp [threes,noExt,count]
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [threes,noExt,count] at ht ⊢
    by_cases h3 : r.free = 3
    · simp [h3,hr h3]; omega
    · simp [h3]; omega

-- Every self-free row is all-free by the dirty-head/clean-head splices.
theorem self_three (rs : List Row) (h : ∀ r ∈ rs, r.self = true → r.free = 3) :
    selves rs ≤ threes rs := by
  induction rs with
  | nil => simp [selves,threes,count]
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [selves,threes,count] at ht ⊢
    by_cases hs : r.self = true
    · simp [hs,hr hs]; omega
    · simp [hs]; omega

-- Precise scalar obstruction, using C2 = clean vertices with two external
-- outgoing arcs, T = zero-external rows, D2 = dirty vertices with two arcs.
theorem refined_count (k E D D2 T N3 F I Z B C2 g : Nat)
    (hc : k + T ≤ C2 + D2 + E)
    (hg : C2 ≤ g) (hcap : g + I ≤ 2*D + B)
    (hb : B + N3 + F ≤ Z) (hz : Z ≤ E) :
    k + T + I + N3 + F + (E-Z) ≤ 2*D + D2 + 2*E := by omega

theorem simplified (k E D D2 T N3 F I Z : Nat)
    (h : k + T + I + N3 + F + (E-Z) ≤ 2*D+D2+2*E)
    (ht : N3 ≤ T) (hd : D2 ≤ D) :
    k + 2*N3 + F + I ≤ 3*D + 2*E := by omega

theorem self_count (k E D N3 F I : Nat)
    (h : k+2*N3+F+I ≤ 3*D+2*E) (hf : F ≤ N3) :
    k + 3*F + I ≤ 3*D + 2*E := by omega

#print axioms mass_identity
#print axioms arc_bound
#print axioms three_no_external
#print axioms self_three
#print axioms refined_count
#print axioms simplified
#print axioms self_count

end CofreeMatching144

/-- Third-target charge arithmetic: exceptional owners pay either a
dirty vertex, a missing external slot, or a good arc entering a dirty
vertex; the last class is bounded by the remaining dirty indegree. -/
theorem third_target_charge (Q D M C I : Nat)
    (hq : Q <= D + M + C) (hc : C + I <= 2 * D) :
    Q + I <= 3 * D + M := by omega

#print axioms third_target_charge
