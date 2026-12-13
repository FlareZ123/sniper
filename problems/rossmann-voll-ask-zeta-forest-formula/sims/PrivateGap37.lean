import Std

namespace PrivateGap37

-- A finite multiset of columns is a list of supports; equal entries count
-- separately. A list of vertex labels represents a set when Nodup holds.
def hit (vs e : List Nat) : Bool := e.any (fun w => vs.contains w)

def coverage (vs : List Nat) : List (List Nat) → Nat
  | [] => 0
  | e :: es => (if hit vs e then 1 else 0) + coverage vs es

def privateCount (v : Nat) : List (List Nat) → Nat
  | [] => 0
  | e :: es => (if e = [v] then 1 else 0) + privateCount v es

def cost (vs : List Nat) (es : List (List Nat)) : Int :=
  (coverage vs es : Int) - (vs.length : Int)

theorem hit_mono_cons (v : Nat) (vs e : List Nat) (h : hit vs e = true) :
    hit (v :: vs) e = true := by
  simp only [hit, List.any_eq_true, List.contains_iff_mem] at h ⊢
  obtain ⟨w, hw, hwvs⟩ := h
  exact ⟨w, hw, List.mem_cons_of_mem _ hwvs⟩

-- Every newly added vertex gains all of its private singleton columns.
theorem coverage_cons_lower (v : Nat) (vs : List Nat) (es : List (List Nat))
    (hv : v ∉ vs) : coverage (v :: vs) es ≥ coverage vs es + privateCount v es := by
  induction es with
  | nil => simp [coverage, privateCount]
  | cons e es ih =>
    by_cases h : e = [v]
    · subst e
      have h0 : hit vs [v] = false := by simp [hit, hv]
      have h1 : hit (v :: vs) [v] = true := by simp [hit]
      simp [coverage, privateCount, h0, h1] at *
      omega
    · have hmono : (if hit vs e then 1 else 0 : Nat) ≤ (if hit (v :: vs) e then 1 else 0) := by
        by_cases he : hit vs e = true
        · have hh := hit_mono_cons v vs e he
          simp [he, hh]
        · simp [he]
      simp only [coverage, privateCount, h, ite_false] at *
      omega

theorem cost_strict_cons (v : Nat) (vs : List Nat) (es : List (List Nat))
    (hv : v ∉ vs) (hp : privateCount v es ≥ 2) :
    cost (v :: vs) es ≥ cost vs es + 1 := by
  have h := coverage_cons_lower v vs es hv
  simp only [cost, List.length_cons]
  omega

-- Arbitrarily many fresh additions. The hypothesis only needs private edges
-- for vertices that are added, not for the starting set.
theorem cost_append_lower (ws vs : List Nat) (es : List (List Nat))
    (hd : (ws ++ vs).Nodup) (hp : ∀ w ∈ ws, privateCount w es ≥ 2) :
    cost (ws ++ vs) es ≥ cost vs es + (ws.length : Int) := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    have hdn : (w :: (ws ++ vs)).Nodup := by simpa using hd
    have h1 : w ∉ ws ++ vs := (List.nodup_cons.mp hdn).1
    have h2 : (ws ++ vs).Nodup := (List.nodup_cons.mp hdn).2
    have hpw : privateCount w es ≥ 2 := hp w (by simp)
    have hpws : ∀ a ∈ ws, privateCount a es ≥ 2 := by
      intro a ha
      exact hp a (List.mem_cons_of_mem _ ha)
    have ha := cost_strict_cons w (ws ++ vs) es h1 hpw
    have hb := ih h2 hpws
    simp only [List.cons_append, List.length_cons]
    omega

-- One private singleton column per vertex is sufficient for monotonicity.
theorem cost_mono_cons (v : Nat) (vs : List Nat) (es : List (List Nat))
    (hv : v ∉ vs) (hp : privateCount v es ≥ 1) :
    cost (v :: vs) es ≥ cost vs es := by
  have h := coverage_cons_lower v vs es hv
  simp only [cost, List.length_cons]
  omega

theorem cost_append_mono (ws vs : List Nat) (es : List (List Nat))
    (hd : (ws ++ vs).Nodup) (hp : ∀ w ∈ ws, privateCount w es ≥ 1) :
    cost (ws ++ vs) es ≥ cost vs es := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    have hdn : (w :: (ws ++ vs)).Nodup := by simpa using hd
    have ha := cost_mono_cons w (ws ++ vs) es (List.nodup_cons.mp hdn).1 (hp w (by simp))
    have hb := ih (List.nodup_cons.mp hdn).2 (by intro a ha; exact hp a (List.mem_cons_of_mem _ ha))
    simp only [List.cons_append]
    omega

theorem equality_forces_one (v : Nat) (vs : List Nat) (es : List (List Nat))
    (hv : v ∉ vs) (hp : privateCount v es ≥ 1)
    (he : cost (v :: vs) es = cost vs es) : privateCount v es = 1 := by
  have h := coverage_cons_lower v vs es hv
  simp only [cost, List.length_cons] at he
  omega

-- Algebra of the exact pairing of a chain entirely containing the unique
-- minimum vertex with that chain followed by the minimum singleton.
theorem compatible_chain_pair (u a : Int) : (1-u)*a + u*a = a := by grind

-- At the critical half-integer slope, if the only incompatible minimum-next
-- set is {j}, the compatible pair {i,j} term and the chain {i,j}>{j}
-- cancel exactly at Z=1, after clearing y(1-y).
theorem critical_pair_cancel (y a : Int) : a*(y*(1-y)+(y-1)*y) = 0 := by grind

-- The noncyclotomic repeated-minimum face criterion uses the elementary
-- inequality 2^k > 2k for k>=3.
theorem pow_two_gt_double (k : Nat) (hk : k ≥ 3) : 2^k > 2*k := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k ≥ 3
    · have hp := ih h
      rw [Nat.pow_succ]
      omega
    · have hk2 : k = 2 := by omega
      subst k
      decide

-- Special repeated-minimum classes of sizes 2 and 1 have H=1+2Z-Z^2.
theorem classes_two_one (z : Int) : (1+z)+(1-z)-(1-z)^2 = 1+2*z-z^2 := by grind

-- Work with doubled exponent units, F = 2 min(1,d/2) = min(2,d).
-- For unique minimum d>0, all other chain factors have positive valuation.
theorem other_gap_positive (d a : Int) (hd : d > 0) (ha : a ≥ d) :
    2*a - min 2 d ≥ 1 := by omega

-- A chain containing a nonsingleton support has one full x-order extra
-- beyond the leading cross term, after clearing the minimum denominator.
theorem chain_error_gap (d a : Int) (_hd : d > 0) (ha : a ≥ d+1)
    (rest : Int) (hr : rest ≥ 0) :
    (2*a - min 2 d) + rest - min 2 d ≥ 2*d - 2*min 2 d + 2 := by omega

-- The unique-minimum terms: empty + its singleton.
theorem min_combine (x h : Int) : (1-h)+(1-x)*h = 1-x*h := by grind

-- Critical d=1, unique second singleton, x=y^2, h1*T=1/y, h2*T=y.
-- Clearing denominator y(1-y) gives the exact correction
-- (1-1/y)(1-y^2)y/(1-y)=-(1-y^2).
theorem d1_cross (y : Int) :
    (y-1)*(1-y^2)*y = -(1-y^2)*y*(1-y) := by grind

theorem d1_at_one (y : Int) : 1-y-(1-y^2) = -y+y^2 := by grind

-- d>=3, h1*T=1/x, h2*T=x*w. The cleared cross term is
-- (1-1/x)(1-x)*x*w/(1-x*w) = -(1-x)^2*w/(1-x*w).
theorem large_d_cross (x w : Int) :
    (x-1)*(1-x)*x*w = -((1-x)^2)*w*x := by grind

-- Repeated minimum: only empty and minimum singleton chains survive at
-- leading order; higher chains have a positive exponent.
theorem repeated_face (m z : Int) : (1-z)+m*z = 1+(m-1)*z := by grind

#print axioms coverage_cons_lower
#print axioms cost_strict_cons
#print axioms cost_append_lower
#print axioms cost_mono_cons
#print axioms cost_append_mono
#print axioms equality_forces_one
#print axioms compatible_chain_pair
#print axioms critical_pair_cancel
#print axioms pow_two_gt_double
#print axioms classes_two_one
#print axioms other_gap_positive
#print axioms chain_error_gap
#print axioms min_combine
#print axioms d1_cross
#print axioms d1_at_one
#print axioms large_d_cross
#print axioms repeated_face

end PrivateGap37
