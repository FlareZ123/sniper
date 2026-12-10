import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace CentralTwoWeight18

def signs : List Int := [-1, 0, 1]
def signedSums : List Int → List Int
  | [] => [0]
  | w :: ws => signs.flatMap (fun e => (signedSums ws).map (fun s => e*w+s))
def digits : List Int := [-10,-7,-4,-3,0,3,4,7,10]

theorem exact_digit_set : signedSums [7,3] = digits := by decide

def cover (b : Nat) (a c : Int) : Bool :=
  (List.range b).all (fun r => (signedSums [a,c]).any (fun s => s % (Int.ofNat b) == Int.ofNat r))

theorem cover_eight : cover 8 3 7 = true := by decide
theorem cover_nine : cover 9 3 7 = true := by decide

theorem cover8_criteria (a c : Fin 8) :
  cover 8 (Int.ofNat a.val) (Int.ofNat c.val) =
    ((a.val % 2 == 1) && (c.val % 2 == 1) &&
      !(a.val == c.val || a.val + c.val == 8)) := by
  revert a c
  decide

theorem cover9_criteria (a c : Fin 9) :
  cover 9 (Int.ofNat a.val) (Int.ofNat c.val) =
    (((a.val == 3 || a.val == 6) && c.val % 3 != 0) ||
      ((c.val == 3 || c.val == 6) && a.val % 3 != 0)) := by
  revert a c
  decide

theorem digit_division8 (t : Int) : ∃ s ∈ digits, ∃ z : Int, t = 8*z+s := by
  have h : ∀ r : Fin 8, ∃ s : Fin 9,
      (digits[s.val]!) % 8 = Int.ofNat r.val := by decide
  let r : Fin 8 := ⟨(t % 8).toNat, by omega⟩
  obtain ⟨s, hs⟩ := h r
  let d := digits[s.val]!
  have hd : d ∈ digits := by
    have hb : ∀ i : Fin 9, digits[i.val]! ∈ digits := by decide
    exact hb s
  refine ⟨d, hd, t / 8 - d / 8, ?_⟩
  change d % 8 = Int.ofNat (t % 8).toNat at hs
  have hcast : Int.ofNat (t % 8).toNat = t % 8 := Int.toNat_of_nonneg (Int.emod_nonneg t (by decide))
  rw [hcast] at hs
  omega

theorem digit_division9 (t : Int) : ∃ s ∈ digits, ∃ z : Int, t = 9*z+s := by
  have h : ∀ r : Fin 9, ∃ s : Fin 9,
      (digits[s.val]!) % 9 = Int.ofNat r.val := by decide
  let r : Fin 9 := ⟨(t % 9).toNat, by omega⟩
  obtain ⟨s, hs⟩ := h r
  let d := digits[s.val]!
  have hd : d ∈ digits := by
    have hb : ∀ i : Fin 9, digits[i.val]! ∈ digits := by decide
    exact hb s
  refine ⟨d, hd, t / 9 - d / 9, ?_⟩
  change d % 9 = Int.ofNat (t % 9).toNat at hs
  have hcast : Int.ofNat (t % 9).toNat = t % 9 := Int.toNat_of_nonneg (Int.emod_nonneg t (by decide))
  rw [hcast] at hs
  omega

-- A finite word is a genuine signed digit expansion, not just a residue assertion.
def Word (b : Int) : Nat → Int → Prop
  | 0, x => x = 0
  | n+1, x => ∃ y s : Int, Word b n y ∧ s ∈ digits ∧ x = b*y+s

theorem all_depth (b : Int)
    (h : ∀ t : Int, ∃ s ∈ digits, ∃ z : Int, t = b*z+s) :
    ∀ n : Nat, ∀ t : Int, ∃ y z : Int, Word b n y ∧ t = y+b^n*z := by
  intro n
  induction n with
  | zero => intro t; exact ⟨0,t,rfl,by simp⟩
  | succ n ih =>
    intro t
    obtain ⟨s,hs,u,hu⟩ := h t
    obtain ⟨y,z,hy,huz⟩ := ih u
    refine ⟨b*y+s,z,⟨y,s,hy,hs,rfl⟩,?_⟩
    rw [hu,huz,Int.mul_add,Int.pow_succ]
    rw [Int.mul_comm (b^n) b, Int.mul_assoc]
    omega

theorem all_depth8 (n : Nat) (t : Int) : ∃ y z : Int, Word 8 n y ∧ t = y+8^n*z := all_depth 8 digit_division8 n t
theorem all_depth9 (n : Nat) (t : Int) : ∃ y z : Int, Word 9 n y ∧ t = y+9^n*z := all_depth 9 digit_division9 n t

def admissible (b a c : Nat) : Bool :=
  (a > 0) && (c > a) && (2*(a+c) < (b-1)*min a (c-a)) &&
    cover b (Int.ofNat a) (Int.ofNat c)

theorem two_weight_minimal_finite : ∀ a c : Fin 11,
  a.val + c.val ≤ 10 →
  (admissible 8 a.val c.val = true ∨ admissible 9 a.val c.val = true) →
  a.val = 3 ∧ c.val = 7 := by decide

theorem two_weight_admissible : admissible 8 3 7 = true ∧ admissible 9 3 7 = true := by decide

-- Exact interval isolation: x in (13/36,5/12) has exactly one possible
-- translate in the support envelope, because x-1 is in a level-one hole.
-- Scale x by 36 to avoid invoking real-analysis axioms.
theorem level_one_gap9 (x d : Int) (_hd : 0 < d)
    (hx : 13*d < x) (hx' : x < 15*d) :
  ∀ s ∈ digits, ¬ ((4*s-5)*d ≤ x-36*d ∧ x-36*d ≤ (4*s+5)*d) := by
  intro s hs
  simp [digits] at hs
  rcases hs with h|h|h|h|h|h|h|h|h <;> subst s <;> omega

-- Cross-multiplication identities for the actual parameters, with all
-- numerators and denominators explicit and positive.
theorem central_parameters9 :
    10*4 = 5*8 ∧ (4*4-5)*45 = 11*(10*4+5) ∧
    (3*4-5)*17 = 7*(3*4+5) ∧ 13*4*45 = 13*36*5 ∧
    5*4*3 = 12*5 ∧ (3*4-5) = 7 := by decide

theorem central_parameters8 :
    (4*7-10)*40 = 9*(10*7+10) ∧
    (3*7-10)*31 = 11*(3*7+10) ∧ (3*7-10) = 11 := by decide

#print axioms exact_digit_set
#print axioms cover_eight
#print axioms cover_nine
#print axioms cover8_criteria
#print axioms cover9_criteria
#print axioms digit_division8
#print axioms digit_division9
#print axioms all_depth
#print axioms all_depth8
#print axioms all_depth9
#print axioms two_weight_minimal_finite
#print axioms two_weight_admissible
#print axioms level_one_gap9
#print axioms central_parameters9
#print axioms central_parameters8
end CentralTwoWeight18
