import Std

namespace FlowMajorant94

/-- The deletion-contraction tree of a flow polynomial, indexed by
    number of remaining edges. Reverse coefficients are those of
    z^nullity * F(1/z). Loop gives (1-z)F'; ordinary edge C-zD;
    bridge gives zero. The graph-to-tree bridge is analytic. -/
inductive DC : Nat → Type where
  | empty : DC 0
  | zero : DC m
  | loop : DC m → DC (m+1)
  | edge : DC m → DC m → DC (m+1)

def coeff : {m : Nat} → DC m → Nat → Int
  | _, .empty, 0 => 1
  | _, .empty, _+1 => 0
  | _, .zero, _ => 0
  | _, .loop t, 0 => coeff t 0
  | _, .loop t, i+1 => coeff t (i+1) - coeff t i
  | _, .edge c _, 0 => coeff c 0
  | _, .edge c d, i+1 => coeff c (i+1) - coeff d i

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, i+1 => choose n i + choose n (i+1)

theorem choose_zero (m : Nat) : choose m 0 = 1 := by cases m <;> rfl

theorem choose_above (m i : Nat) (h : m < i) : choose m i = 0 := by
  induction m generalizing i with
  | zero => cases i <;> simp [choose] at *
  | succ m ih =>
    cases i with
    | zero => omega
    | succ i => simp [choose, ih i (by omega), ih (i+1) (by omega)]

/-- Universal coefficient envelope, independent of graph size. -/
theorem coeff_bound {m : Nat} (T : DC m) (i : Nat) :
    (coeff T i).natAbs ≤ choose m i := by
  induction T generalizing i with
  | empty => cases i <;> simp [coeff,choose]
  | zero => simp [coeff]
  | loop t ih =>
    cases i with
    | zero => simpa [coeff,choose_zero] using ih 0
    | succ i =>
      simp only [coeff,choose]
      have h := Int.natAbs_sub_le (coeff t (i+1)) (coeff t i)
      have a := ih (i+1)
      have b := ih i
      omega
  | edge c d ihc ihd =>
    cases i with
    | zero => simpa [coeff,choose_zero] using ihc 0
    | succ i =>
      simp only [coeff,choose]
      have h := Int.natAbs_sub_le (coeff c (i+1)) (coeff d i)
      have a := ihc (i+1)
      have b := ihd i
      omega

theorem coeff_above {m : Nat} (T : DC m) (i : Nat) (h : m < i) : coeff T i = 0 := by
  have h' := coeff_bound T i
  rw [choose_above m i h] at h'
  omega

/-- Number of subsets of a set of size r containing at least two elements.
    Recurrence: subsets not using new element, subsets using it and at least
    two old elements, or new element plus exactly one old element. -/
def sat : Nat → Nat
  | 0 => 0
  | r+1 => 2 * sat r + r

theorem sat_closed (r : Nat) : sat r + r + 1 = 2^r := by
  induction r with
  | zero => decide
  | succ r ih => simp only [sat,Nat.pow_succ]; omega

theorem sat_adjacent (r : Nat) (h : 1 ≤ r) :
    (r+1) * sat r ≤ r * sat (r+1) := by
  simp only [sat,Nat.mul_add,Nat.add_mul]
  have he : r * (2 * sat r) = 2 * (r * sat r) := by ac_rfl
  rw [he]
  have h' : sat r ≤ r * sat r := by
    simpa using Nat.mul_le_mul_right (sat r) h
  omega

theorem sat_ratio (r d : Nat) (h : r ≤ d) : d * sat r ≤ r * sat d := by
  induction d with
  | zero => simp
  | succ d ih =>
    by_cases hr : r = d+1
    · subst r; exact Nat.le_refl _
    · have hrd : r ≤ d := by omega
      by_cases hd : d = 0
      · have : r = 0 := by omega
        subst r; simp [sat]
      · have p := ih hrd
        have q := sat_adjacent d (by omega)
        apply Nat.le_of_mul_le_mul_left (c:=d) _ (by omega)
        calc
          d * ((d+1) * sat r) = (d+1) * (d * sat r) := by ac_rfl
          _ ≤ (d+1) * (r * sat d) := Nat.mul_le_mul_left _ p
          _ = r * ((d+1) * sat d) := by ac_rfl
          _ ≤ r * (d * sat (d+1)) := Nat.mul_le_mul_left _ q
          _ = d * (r * sat (d+1)) := by ac_rfl

/-- Orientation satellite cost: sum over nonexceptional vertices with at
    most d outgoing arcs to the core; the total incoming incidence budget
    is bounded by k*s. -/
theorem satellite_budget (L : List Nat) (d k s : Nat)
    (hr : ∀ r ∈ L, r ≤ d) (hs : L.sum ≤ k*s) :
    d * (L.map sat).sum ≤ k*s*sat d := by
  have haux : d * (L.map sat).sum ≤ L.sum * sat d := by
    induction L with
    | nil => simp
    | cons r L ih =>
      simp only [List.map_cons,List.sum_cons,Nat.mul_add,Nat.add_mul]
      have a := sat_ratio r d (hr r (by simp))
      have hsum : L.sum ≤ k*s := by
        have h := hs
        simp only [List.sum_cons] at h
        omega
      have b := ih (fun x hx => hr x (by simp [hx])) hsum
      omega
  exact Nat.le_trans haux (Nat.mul_le_mul_right _ hs)

/-- Planar bipartite core-to-high-satellite incidence bound (Euler bound
    supplied as a hypothesis), and simple planar core edge bound. -/
theorem planar_high_satellites (s t e c : Nat)
    (h₁ : 3*t+4 ≤ 2*(s+t)) (h₂ : 3*t ≤ e)
    (h₃ : e+4 ≤ 2*(s+t)) (h₄ : c+6 ≤ 3*s) :
    t+4 ≤ 2*s ∧ e+12 ≤ 6*s ∧ c+e+18 ≤ 9*s := by omega

theorem planar_low_satellites (s t k : Nat) (h : 2*t ≤ k*s) :
    t ≤ k*s/2 := by omega

#print axioms coeff_bound
#print axioms coeff_above
#print axioms sat_closed
#print axioms sat_adjacent
#print axioms sat_ratio
#print axioms satellite_budget
#print axioms planar_high_satellites
#print axioms planar_low_satellites

end FlowMajorant94
