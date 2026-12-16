import Lean

/-! Core compression for the exact fixed-colour independent isolation bound.
The graph-theoretic packing decomposition is proved in the manuscript. This
file checks its aggregate integer constraints, not graph connectivity itself. -/
namespace IsolationCoreAbsorb7

structure Core where
  a : Int
  z : Int
  mass : Int

def Core.Valid (k : Int) (c : Core) : Prop :=
  1 ≤ c.a ∧ 0 ≤ c.z ∧ c.mass ≤ 3*c.a + 2*min c.a k*c.z

def owners (cs : List Core) : Int := (cs.map Core.a).sum
def extras (cs : List Core) : Int := (cs.map (fun c => 2*c.z)).sum
def coreMass (cs : List Core) : Int := (cs.map Core.mass).sum

structure Other where
  r : Int
  mass : Int

def Other.Valid (o : Other) : Prop :=
  0 ≤ o.r ∧ o.mass ≤ 4*o.r ∧ (o.r = 1 → o.mass ≤ 3)

def budget (os : List Other) : Int := (os.map Other.r).sum
def otherMass (os : List Other) : Int := (os.map Other.mass).sum

theorem aggregate_cores (k q : Int) (cs : List Core)
    (hv : ∀ c ∈ cs, c.Valid k ∧ min c.a k ≤ q) :
    coreMass cs ≤ 3*owners cs + q*extras cs := by
  induction cs with
  | nil => simp [coreMass, owners, extras]
  | cons c cs ih =>
    obtain ⟨⟨_ha,hz,hm⟩,hq⟩ := hv c (by simp)
    have ht := ih (fun x hx => hv x (by simp [hx]))
    have hmul := Int.mul_le_mul_of_nonneg_right hq (show 0 ≤ 2*c.z by omega)
    have hl : c.mass ≤ 3*c.a + q*(2*c.z) := by
      rw [Int.mul_comm 2 (min c.a k), Int.mul_assoc] at hm
      omega
    simp only [coreMass, owners, extras, List.map_cons, List.sum_cons, Int.mul_add] at *
    omega

theorem aggregate_other (os : List Other)
    (hv : ∀ o ∈ os, o.Valid) :
    0 ≤ budget os ∧ otherMass os ≤ 4*budget os ∧
      (budget os = 1 → otherMass os ≤ 3) := by
  induction os with
  | nil => simp [budget, otherMass]
  | cons o os ih =>
    obtain ⟨hr,hm,h1⟩ := hv o (by simp)
    obtain ⟨ht,htm,ht1⟩ := ih (fun x hx => hv x (by simp [hx]))
    simp only [budget, otherMass, List.map_cons, List.sum_cons, Int.mul_add] at *
    refine ⟨by omega, by omega, ?_⟩
    intro he
    by_cases hz : o.r = 0
    · have htail : (os.map Other.r).sum = 1 := by omega
      have := ht1 htail
      omega
    · have hone : o.r = 1 := by omega
      have := h1 hone
      omega

-- A convenient form of the aggregate comparison, with no nonlinear tactic.
theorem compare_mass (q d A R b n : Int)
    (hn : n ≤ 3*A + q*(d-A-R) + 4*R)
    (hp : 0 ≤ (q-3)*(A-b) + (q-4)*R) :
    n ≤ 3*b + q*(d-b) := by
  simp only [Int.mul_sub, Int.sub_mul] at *
  omega

theorem compare_mass_one (q d a n : Int)
    (hn : n ≤ 3*a + q*(d-a-1) + 3) :
    n ≤ 3*(a+1) + q*(d-(a+1)) := by
  simp only [Int.mul_sub, Int.mul_add] at *
  omega

-- d-A-R even is the exact sum of the 2*z core budgets; R contains all
-- noncore mass and all even extension gaps. A contains all core owners.
theorem core_absorption (k a q d A R n : Int)
    (ha : 1 ≤ a) (hq : q = min a k) (hq5 : 5 ≤ q)
    (hA : a ≤ A) (hR : 0 ≤ R) (hd : A+R ≤ d)
    (hpar : (d-A-R) % 2 = 0)
    (hn : n ≤ 3*A + q*(d-A-R) + 4*R)
    (hsmall : R = 1 → n ≤ 3*A + q*(d-A-R) + 3) :
    ∃ b : Int, 1 ≤ b ∧ b ≤ d ∧ b % 2 = d % 2 ∧
      n ≤ 3*b + min b k*(d-b) := by
  have haq : 5 ≤ a := by omega
  have hkq : 5 ≤ k := by omega
  by_cases hp : a % 2 = d % 2
  · refine ⟨a,ha,by omega,hp,?_⟩
    rw [← hq]
    apply compare_mass q d A R a n hn
    have h1 := Int.mul_nonneg (show 0 ≤ q-3 by omega) (show 0 ≤ A-a by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ q-4 by omega) hR
    omega
  · have hab : a+1 ≤ d := by omega
    have hbp : (a+1) % 2 = d % 2 := by omega
    refine ⟨a+1,by omega,hab,hbp,?_⟩
    have hq' : q ≤ min (a+1) k := by omega
    have hmul := Int.mul_le_mul_of_nonneg_right hq' (show 0 ≤ d-(a+1) by omega)
    suffices H : n ≤ 3*(a+1)+q*(d-(a+1)) by omega
    by_cases hA' : a+1 ≤ A
    · apply compare_mass q d A R (a+1) n hn
      have h1 := Int.mul_nonneg (show 0 ≤ q-3 by omega) (show 0 ≤ A-(a+1) by omega)
      have h2 := Int.mul_nonneg (show 0 ≤ q-4 by omega) hR
      omega
    · have hEq : A = a := by omega
      subst A
      have hRodd : R % 2 = 1 := by omega
      by_cases hOne : R = 1
      · have hs := hsmall hOne
        rw [hOne] at hs
        exact compare_mass_one q d a n hs
      · have hR3 : 3 ≤ R := by omega
        have hprod := Int.mul_le_mul_of_nonneg_left (show 3 ≤ R by omega) (show 0 ≤ q-4 by omega)
        have hthree : 3*(q-4) ≤ (q-4)*R := by simpa [Int.mul_comm] using hprod
        apply compare_mass q d a R (a+1) n hn
        have he : a-(a+1) = -1 := by omega
        rw [he, Int.mul_neg, Int.mul_one]
        omega

-- With all effective slopes at most four, every core has positive slack.
theorem small_core_slack (k : Int) (c : Core) (hv : c.Valid k)
    (h : min c.a k ≤ 4) : c.mass ≤ 4*(c.a+2*c.z)-c.a := by
  obtain ⟨_ha,hz,hm⟩ := hv
  have hmul := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ 2*c.z by omega)
  rw [Int.mul_comm 2 (min c.a k), Int.mul_assoc] at hm
  simp only [Int.mul_add] at *
  omega

-- Pure packing overhead and the one-unit edge/cycle deletion budget.
theorem pure_slack (d q2 q5 gap : Int)
    (hd : 4 ≤ d) (_h2 : 0 ≤ q2) (_h5 : 0 ≤ q5) (hg : 0 ≤ gap)
    (hp : 2*q2+q5 ≤ 2*d-2) :
    d+1+2*q2+5*q5 < 4*(d-1+q5+2*gap) := by omega

theorem good_overhead (m x q2 q5 gap : Int)
    (hm : 0 ≤ m) (hx : 0 ≤ x) (h2 : 0 ≤ q2) (h5 : 0 ≤ q5) (hg : 0 ≤ gap)
    (hp : 2*q2+q5 ≤ 2*x) :
    let r := m+x+q5+2*gap
    let b := 3*m+x+2*q2+5*q5
    0 ≤ r ∧ b ≤ 4*r ∧ (r=1 → b≤3) := by omega

-- Finite-order exceptions at k=5.
theorem five_colour_d8_pure (d j p C pos : Int)
    (hd : 4 ≤ d) (hj : 0 ≤ j) (hp : p ≤ 2*d-2)
    (he : 2 = 3*d-5+j-p) (hn : 30=d+1+8*C-3*p+pos)
    (hpos : (j=0 → pos=0) ∧ (j=1 → pos=3 ∨ pos=11)) :
    (d=4 ∧ j=0 ∧ C=5) ∨ (d=4 ∧ j=1 ∧ pos=3 ∧ C=5) ∨
    (d=4 ∧ j=1 ∧ pos=11 ∧ C=4) ∨ (d=5 ∧ j=0 ∧ C=6) := by
  have hc : (d=4 ∧ j=0) ∨ (d=4 ∧ j=1) ∨ (d=5 ∧ j=0) := by omega
  rcases hc with h0 | h1 | h2
  · have h := hpos.1 h0.2; omega
  · have h := hpos.2 h1.2; omega
  · have h := hpos.1 h2.2; omega

#print axioms aggregate_cores
#print axioms aggregate_other
#print axioms compare_mass
#print axioms compare_mass_one
#print axioms core_absorption
#print axioms small_core_slack
#print axioms pure_slack
#print axioms good_overhead
#print axioms five_colour_d8_pure
end IsolationCoreAbsorb7
