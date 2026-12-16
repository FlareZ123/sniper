import Std

namespace TriangularWalk49

inductive Step where
  | e | w | n | s | se | nw
  deriving DecidableEq, Repr

def dx : Step → Int
  | .e => 1 | .w => -1 | .n => 0 | .s => 0 | .se => 1 | .nw => -1

def dy : Step → Int
  | .e => 0 | .w => 0 | .n => 1 | .s => -1 | .se => -1 | .nw => 1

def wx : List Step → Int
  | [] => 0
  | a :: as => dx a + wx as

def wy : List Step → Int
  | [] => 0
  | a :: as => dy a + wy as

def radius (p q : Int) : Int := max (max (max p (-p)) (max q (-q))) (max (p+q) (-(p+q)))

theorem lower_bounds (l : List Step) :
    -(l.length : Int) ≤ wx l ∧ wx l ≤ l.length ∧
    -(l.length : Int) ≤ wy l ∧ wy l ≤ l.length ∧
    -(l.length : Int) ≤ wx l + wy l ∧ wx l + wy l ≤ l.length := by
  induction l with
  | nil => simp [wx, wy]
  | cons a l ih =>
    cases a <;> simp only [wx, wy, dx, dy, List.length_cons, Int.natCast_add, Int.cast_ofNat_Int] <;> omega

theorem radius_le_length (l : List Step) : radius (wx l) (wy l) ≤ l.length := by
  have h := lower_bounds l
  simp [radius]
  omega

theorem wx_append (l m : List Step) : wx (l ++ m) = wx l + wx m := by
  induction l with
  | nil => simp [wx]
  | cons a l ih => simp [wx, ih, Int.add_assoc]

theorem wy_append (l m : List Step) : wy (l ++ m) = wy l + wy m := by
  induction l with
  | nil => simp [wy]
  | cons a l ih => simp [wy, ih, Int.add_assoc]

theorem wx_rep (a : Step) (n : Nat) : wx (List.replicate n a) = (n : Int) * dx a := by
  induction n with
  | zero => simp [wx]
  | succ n ih => simp [List.replicate_succ, wx, ih, Int.add_mul, Int.add_comm]

theorem wy_rep (a : Step) (n : Nat) : wy (List.replicate n a) = (n : Int) * dy a := by
  induction n with
  | zero => simp [wy]
  | succ n ih => simp [List.replicate_succ, wy, ih, Int.add_mul, Int.add_comm]

-- Existence of a walk attaining the lower bound in each of the six cones.
theorem geodesic (p q : Int) : ∃ l : List Step, wx l = p ∧ wy l = q ∧ (l.length : Int) = radius p q := by
  by_cases hp : 0 ≤ p
  · by_cases hq : 0 ≤ q
    · refine ⟨List.replicate p.toNat .e ++ List.replicate q.toNat .n, ?_⟩
      simp only [wx_append, wy_append, wx_rep, wy_rep, dx, dy, List.length_append, List.length_replicate, Int.natCast_add, Int.toNat_of_nonneg hp, Int.toNat_of_nonneg hq, Int.mul_one, Int.mul_zero, Int.add_zero, Int.zero_add]
      simp [radius]
      omega
    · by_cases hs : 0 ≤ p+q
      · have hq' : 0 ≤ -q := by omega
        refine ⟨List.replicate (p+q).toNat .e ++ List.replicate (-q).toNat .se, ?_⟩
        simp only [wx_append, wy_append, wx_rep, wy_rep, dx, dy, List.length_append, List.length_replicate, Int.natCast_add, Int.toNat_of_nonneg hs, Int.toNat_of_nonneg hq', Int.mul_one, Int.mul_zero, Int.mul_neg, Int.zero_add]
        simp [radius]
        omega
      · have hs' : 0 ≤ -(p+q) := by omega
        refine ⟨List.replicate p.toNat .se ++ List.replicate (-(p+q)).toNat .s, ?_⟩
        simp only [wx_append, wy_append, wx_rep, wy_rep, dx, dy, List.length_append, List.length_replicate, Int.natCast_add, Int.toNat_of_nonneg hp, Int.toNat_of_nonneg hs', Int.mul_one, Int.mul_zero, Int.mul_neg, Int.add_zero]
        simp [radius]
        omega
  · by_cases hq : 0 ≤ q
    · by_cases hs : 0 ≤ p+q
      · have hp' : 0 ≤ -p := by omega
        refine ⟨List.replicate (-p).toNat .nw ++ List.replicate (p+q).toNat .n, ?_⟩
        simp only [wx_append, wy_append, wx_rep, wy_rep, dx, dy, List.length_append, List.length_replicate, Int.natCast_add, Int.toNat_of_nonneg hp', Int.toNat_of_nonneg hs, Int.mul_one, Int.mul_zero, Int.mul_neg, Int.add_zero]
        simp [radius]
        omega
      · have hs' : 0 ≤ -(p+q) := by omega
        refine ⟨List.replicate q.toNat .nw ++ List.replicate (-(p+q)).toNat .w, ?_⟩
        simp only [wx_append, wy_append, wx_rep, wy_rep, dx, dy, List.length_append, List.length_replicate, Int.natCast_add, Int.toNat_of_nonneg hq, Int.toNat_of_nonneg hs', Int.mul_one, Int.mul_zero, Int.mul_neg, Int.add_zero]
        simp [radius]
        omega
    · have hp' : 0 ≤ -p := by omega
      have hq' : 0 ≤ -q := by omega
      refine ⟨List.replicate (-p).toNat .w ++ List.replicate (-q).toNat .s, ?_⟩
      simp only [wx_append, wy_append, wx_rep, wy_rep, dx, dy, List.length_append, List.length_replicate, Int.natCast_add, Int.toNat_of_nonneg hp', Int.toNat_of_nonneg hq', Int.mul_one, Int.mul_zero, Int.mul_neg, Int.add_zero, Int.zero_add]
      simp [radius]
      omega

def sw (f : Step → Int) : List Step → Int
  | [] => 0
  | a :: as => f a + sw f as

theorem weight_le (f : Step → Int) (hf : ∀ a, f a ≤ 1) (l : List Step) : sw f l ≤ l.length := by
  induction l with
  | nil => simp [sw]
  | cons a l ih =>
    have h := hf a
    simp only [sw, List.length_cons, Int.natCast_add, Int.cast_ofNat_Int]
    omega

theorem saturated (f : Step → Int) (hf : ∀ a, f a ≤ 1) (l : List Step)
    (h : sw f l = l.length) : ∀ a ∈ l, f a = 1 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := hf a
    have hl := weight_le f hf l
    simp only [sw, List.length_cons, Int.natCast_add, Int.cast_ofNat_Int] at h
    have ha' : f a = 1 := by omega
    have hl' : sw f l = l.length := by omega
    intro b hb
    simp only [List.mem_cons] at hb
    rcases hb with rfl | hb
    · exact ha'
    · exact ih hl' b hb

theorem weight_linear (a b : Int) (l : List Step) : sw (fun s => a * dx s + b * dy s) l = a * wx l + b * wy l := by
  induction l with
  | nil => simp [sw, wx, wy]
  | cons s l ih =>
    simp only [sw, wx, wy, ih, Int.mul_add]
    omega

-- Each geodesic on a saturated face uses only its two extreme steps.
theorem geodesic_face (a b : Int) (l : List Step)
    (hf : ∀ s : Step, a * dx s + b * dy s ≤ 1)
    (h : a * wx l + b * wy l = l.length) :
    ∀ s ∈ l, a * dx s + b * dy s = 1 := by
  apply saturated _ hf l
  rw [weight_linear, h]

theorem same_sign_shortest (l : List Step) (h : wx l + wy l = l.length) :
    ∀ s ∈ l, s = .e ∨ s = .n := by
  have hh : ∀ s ∈ l, (1 : Int) * dx s + (1 : Int) * dy s = 1 :=
    geodesic_face 1 1 l (by intro s; cases s <;> decide) (by simpa using h)
  intro s hs
  have hs' := hh s hs
  cases s <;> simp [dx, dy] at hs' ⊢

theorem two_valleys_coincide (p q : Int) : (2*(p-q)) % 3 = 0 ↔ (p-q) % 3 = 0 := by omega

#print axioms radius_le_length
#print axioms geodesic
#print axioms geodesic_face
#print axioms same_sign_shortest
#print axioms two_valleys_coincide

end TriangularWalk49
