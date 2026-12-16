import Std

namespace GraphFace37

-- Increasing-index independent sets, on a list of distinct vertices.
-- For symmetric irreflexive adjacency this enumerates each independent set
-- exactly once. The deletion/filter identity holds even without those axioms.
def indSets (adj : Nat → Nat → Bool) : List Nat → List (List Nat)
  | [] => [[]]
  | v :: vs =>
    let tail := indSets adj vs
    tail ++ ((tail.filter (fun s => s.all (fun w => !adj v w))).map (v :: ·))

theorem filter_sets (adj : Nat → Nat → Bool) (p : Nat → Bool)
    (vs : List Nat) :
    (indSets adj vs).filter (fun s => s.all p) = indSets adj (vs.filter p) := by
  induction vs with
  | nil => simp [indSets]
  | cons v vs ih =>
    rw [indSets, List.filter_append, List.filter_map, List.filter_cons]
    by_cases h : p v = true
    · simp [h, indSets, Function.comp_def, List.all_cons, ← ih,
        List.filter_filter, Bool.and_comm]
    · simp [h, Function.comp_def, List.all_cons, List.filter_filter, ih]

-- Polynomial evaluation. The exact recurrence follows by choosing v or not.
def indPoly (adj : Nat → Nat → Bool) (u : Int) (vs : List Nat) : Int :=
  ((indSets adj vs).map (fun s => u ^ s.length)).sum

theorem sum_mul (a : Int) (xs : List Int) : (xs.map (fun x => a*x)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

theorem deletion (adj : Nat → Nat → Bool) (u : Int) (v : Nat) (vs : List Nat) :
    indPoly adj u (v :: vs) = indPoly adj u vs +
      u * indPoly adj u (vs.filter (fun w => !adj v w)) := by
  unfold indPoly
  rw [indSets, List.map_append, List.sum_append, List.map_map, filter_sets]
  congr 1
  rw [← sum_mul, List.map_map]
  apply congrArg List.sum
  apply List.map_congr_left
  intro a ha
  simp [Int.pow_succ, Int.mul_comm]

-- Correct enumeration as sublists satisfying pairwise nonadjacency.
theorem mem_indSets (adj : Nat → Nat → Bool) (vs s : List Nat) :
    s ∈ indSets adj vs ↔ s.Sublist vs ∧ s.Pairwise (fun a b => adj a b = false) := by
  induction vs generalizing s with
  | nil => simp [indSets]; intro h; subst s; simp
  | cons v vs ih =>
    rw [indSets, List.mem_append, List.mem_map, List.sublist_cons_iff]
    constructor
    · intro h
      rcases h with h | ⟨r, hr, hsr⟩
      · exact ⟨Or.inl (ih s |>.mp h).1, (ih s |>.mp h).2⟩
      · subst s
        obtain ⟨hm, hall⟩ := List.mem_filter.mp hr
        obtain ⟨hs, hp⟩ := (ih r).mp hm
        exact ⟨Or.inr ⟨r, rfl, hs⟩, List.pairwise_cons.mpr
          ⟨fun w hw => by simpa using List.all_eq_true.mp hall w hw, hp⟩⟩
    · rintro ⟨h, hp⟩
      rcases h with hs | ⟨r, rfl, hs⟩
      · exact Or.inl ((ih s).mpr ⟨hs, hp⟩)
      · obtain ⟨hv, hpr⟩ := List.pairwise_cons.mp hp
        exact Or.inr ⟨r, List.mem_filter.mpr ⟨(ih r).mpr ⟨hs,hpr⟩,
          List.all_eq_true.mpr (fun w hw => by simpa using hv w hw)⟩, rfl⟩

-- Exact homogeneous evaluation at -1/2 for the two induced three-vertex
-- branching obstructions. This is I(-1/2)*2^3, so strict negativity is certified.
def halfNeg (adj : Nat → Nat → Bool) (vs : List Nat) : Int :=
  ((indSets adj vs).map (fun s => (-1:Int)^s.length * 2^(vs.length-s.length))).sum

def p3 (a b : Nat) : Bool := (a+1 == b) || (b+1 == a)
def k3 (a b : Nat) : Bool := a != b

theorem p3_half_neg : halfNeg p3 [0,1,2] = -2 := by decide
theorem k3_half_neg : halfNeg k3 [0,1,2] = -4 := by decide

-- The rational substitution Z = -t/(1-t) lies strictly inside the unit disc
-- for 0<t<1/2. Integer homogeneous version for t=a/b.
theorem half_root_inside (a b : Int) (ha : 0 < a) (hb : 2*a < b) :
    0 < b-a ∧ a < b-a := by omega

-- Six-exponentials counting: once each obstruction is assigned at most
-- two distinct primes, strict excess of candidates implies a survivor.
theorem two_per_obstruction (n z : Nat) (h : 2*z < n) (bad : Nat)
    (hb : bad ≤ 2*z) : bad < n := by omega

-- Product bound for the real-axis root-one branch: if |lambda|<=1,
-- |1-lambda*z|^2 >= (1-z)^2 for real z in [0,1]. Homogeneous exact
-- inequality with z=a/b and Re(lambda)=c/d, |lambda|^2=e/d^2,
-- using e>=c^2. First bound by (1-Re(lambda)*z)^2.
theorem real_radial_identity (a b c d e : Int) :
    b^2*d^2-2*a*b*c*d+a^2*e - (b*d-a*c)^2 = a^2*(e-c^2) := by grind

theorem real_radial_lower (a b c d e : Int) (ha : 0 ≤ a) (hab : a ≤ b)
    (hd : 0 ≤ d) (hc : c ≤ d) (he : c^2 ≤ e) :
    (b-a)^2*d^2 ≤ b^2*d^2-2*a*b*c*d+a^2*e := by
  have h1 : 0 ≤ (b-a)*d := Int.mul_nonneg (by omega) hd
  have h2 : (b-a)*d ≤ b*d-a*c := by
    have hh := Int.mul_nonneg ha (show 0 ≤ d-c by omega)
    grind
  have h3 : 0 ≤ b*d-a*c := by omega
  have hs : ((b-a)*d)*((b-a)*d) ≤ (b*d-a*c)*(b*d-a*c) := by
    exact Int.le_trans (Int.mul_le_mul_of_nonneg_right h2 h1) (Int.mul_le_mul_of_nonneg_left h2 h3)
  have he2 : 0 ≤ a^2*(e-c^2) := by
    exact Int.mul_nonneg (by rw [Int.pow_succ, Int.pow_one]; exact Int.mul_nonneg ha ha) (by omega)
  have hid := real_radial_identity a b c d e
  grind

#print axioms mem_indSets
#print axioms p3_half_neg
#print axioms k3_half_neg
#print axioms half_root_inside
#print axioms two_per_obstruction
#print axioms real_radial_identity
#print axioms real_radial_lower
#print axioms filter_sets
#print axioms deletion

end GraphFace37
