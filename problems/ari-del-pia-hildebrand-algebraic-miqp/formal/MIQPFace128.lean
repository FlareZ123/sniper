import Lean

/- The exact finite penalty-face argument in the MIQP proof.  Rat is used
   for a directly executable Lean core.  The proof uses only ordered-ring
   identities, so the same reasoning applies to real algebraic vertices. -/
namespace MIQPFace128

structure Vertex (n : Nat) where
  weight : Rat
  penalty : Rat
  coords : Fin n → Rat

def totalWeight {n : Nat} : List (Vertex n) → Rat
  | [] => 0
  | a::xs => a.weight + totalWeight xs

def badMass {n : Nat} : List (Vertex n) → Rat
  | [] => 0
  | a::xs => (if 0 < a.penalty then a.weight else 0) + badMass xs

def totalPenalty {n : Nat} : List (Vertex n) → Rat
  | [] => 0
  | a::xs => a.weight*a.penalty + totalPenalty xs

def bary {n : Nat} : List (Vertex n) → Fin n → Rat
  | [], _ => 0
  | a::xs, i => a.weight*a.coords i + bary xs i

def replaceBad {n : Nat} (anchor : Fin n → Rat) : List (Vertex n) → List (Vertex n)
  | [] => []
  | a::xs => (if 0 < a.penalty then {a with penalty := 0, coords := anchor} else a) :: replaceBad anchor xs

theorem badMass_nonneg {n : Nat} (xs : List (Vertex n))
    (hw : ∀ a ∈ xs, 0 ≤ a.weight) : 0 ≤ badMass xs := by
  induction xs with
  | nil => simp [badMass]
  | cons a xs ih =>
    have hwa := hw a (by simp)
    have htail := ih (fun b hb => hw b (by simp [hb]))
    simp only [badMass]
    split <;> grind

theorem replace_preserves_weight {n : Nat} (anchor : Fin n → Rat) (xs : List (Vertex n)) :
    totalWeight (replaceBad anchor xs) = totalWeight xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [replaceBad]
    split <;> simp [totalWeight, ih]

theorem replace_penalty_zero {n : Nat} (anchor : Fin n → Rat) (xs : List (Vertex n))
    (hp : ∀ a ∈ xs, 0 ≤ a.penalty) : totalPenalty (replaceBad anchor xs) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have hpa := hp a (by simp)
    have ht := ih (fun b hb => hp b (by simp [hb]))
    simp only [replaceBad]
    split
    · simp [totalPenalty, ht] <;> grind
    · have hzero : a.penalty = 0 := by grind
      simp [totalPenalty, ht, hzero] <;> grind

theorem penalty_lower {n : Nat} (xs : List (Vertex n)) (δ : Rat)
    (hw : ∀ a ∈ xs, 0 ≤ a.weight)
    (hp : ∀ a ∈ xs, a.penalty = 0 ∨ δ ≤ a.penalty)
    (hd : 0 < δ) : δ * badMass xs ≤ totalPenalty xs := by
  induction xs with
  | nil => simp [badMass,totalPenalty]
  | cons a xs ih =>
    have ha := hw a (by simp)
    have hp0 := hp a (by simp)
    have ht := ih (fun b hb => hw b (by simp [hb])) (fun b hb => hp b (by simp [hb]))
    simp only [badMass,totalPenalty]
    split
    · have hpa : δ ≤ a.penalty := by grind
      have hm := Rat.mul_le_mul_of_nonneg_left hpa ha
      have he : δ * (a.weight + badMass xs) = a.weight*δ + δ*badMass xs := by grind
      rw [he]
      grind
    · have hpa : a.penalty = 0 := by grind
      simp [hpa] <;> grind

theorem replacement_coordinate_bounds {n : Nat} (xs : List (Vertex n))
    (anchor : Fin n → Rat) (D : Rat) (i : Fin n)
    (hw : ∀ a ∈ xs, 0 ≤ a.weight)
    (hD : ∀ a ∈ xs, -D ≤ anchor i-a.coords i ∧ anchor i-a.coords i ≤ D) :
    -D * badMass xs ≤ bary (replaceBad anchor xs) i-bary xs i ∧
      bary (replaceBad anchor xs) i-bary xs i ≤ D * badMass xs := by
  induction xs with
  | nil => simp [badMass,bary,replaceBad] <;> grind
  | cons a xs ih =>
    have ha := hw a (by simp)
    obtain ⟨hl,hu⟩ := hD a (by simp)
    obtain ⟨htl,htu⟩ := ih (fun b hb => hw b (by simp [hb])) (fun b hb => hD b (by simp [hb]))
    simp only [badMass,replaceBad]
    split
    · simp only [bary]
      have hla := Rat.mul_le_mul_of_nonneg_left hl ha
      have hua := Rat.mul_le_mul_of_nonneg_left hu ha
      have h1 : -D*(a.weight+badMass xs) = a.weight*(-D)+(-D)*badMass xs := by grind
      have h2 : D*(a.weight+badMass xs) = a.weight*D+D*badMass xs := by grind
      have h3 : a.weight*anchor i+bary (replaceBad anchor xs) i-(a.weight*a.coords i+bary xs i) =
          a.weight*(anchor i-a.coords i)+(bary (replaceBad anchor xs) i-bary xs i) := by grind
      rw [h1,h2,h3]
      grind
    · simp only [bary]
      have h : a.weight*a.coords i+bary (replaceBad anchor xs) i-(a.weight*a.coords i+bary xs i) =
          bary (replaceBad anchor xs) i-bary xs i := by grind
      rw [h]
      have h0 : 0+badMass xs = badMass xs := by grind
      rw [h0]
      exact ⟨htl,htu⟩

-- The exact nonlinear objective cost may be any function whose change on
-- the two barycenters is at most K*D*badMass.  No strict feasibility margin
-- is assumed: the replacement preserves non-strict feasibility as well.
theorem replacement_cost_nonincrease {n : Nat} (xs : List (Vertex n))
    (anchor : Fin n → Rat) (δ L K D : Rat)
    (g : (Fin n → Rat) → Rat)
    (hw : ∀ a ∈ xs, 0 ≤ a.weight)
    (hp : ∀ a ∈ xs, a.penalty = 0 ∨ δ ≤ a.penalty)
    (hd : 0 < δ) (hL : 0 ≤ L) (hdom : K*D ≤ L*δ)
    (hLip : g (bary (replaceBad anchor xs))-g (bary xs) ≤ K*D*badMass xs) :
    g (bary (replaceBad anchor xs)) ≤ g (bary xs) + L*totalPenalty xs := by
  have ht := badMass_nonneg xs hw
  have hpen := penalty_lower xs δ hw hp hd
  have h1 := Rat.mul_le_mul_of_nonneg_left hpen hL
  have h2 := Rat.mul_le_mul_of_nonneg_left hdom ht
  have he1 : L*(δ*badMass xs) = badMass xs*(L*δ) := by grind
  have he2 : badMass xs*(K*D) = K*D*badMass xs := by grind
  rw [he1] at h1
  rw [he2] at h2
  grind

-- Positive-kernel shift: the center already has the desired projection;
-- coordinate errors smaller than its common positive margin preserve the orthant.
theorem positive_shift (base v K err E : Rat)
    (hv : 1 ≤ v) (hK : 0 ≤ K) (hmargin : E ≤ base+K) (herr : -E ≤ err) :
    0 ≤ base+K*v+err := by
  have hm := Rat.mul_le_mul_of_nonneg_left hv hK
  simp at hm
  grind

-- Separation of large coefficient pairs: positive cross products cannot occur
-- between two large copositive zero-ray coefficients when total cost is bounded.
theorem large_pair_zero (a b c δ T M : Rat)
    (ha : T ≤ a) (hb : T ≤ b) (ht : 0 ≤ T)
    (hc : c = 0 ∨ δ ≤ c) (hd : 0 < δ)
    (hbound : 2*a*b*c ≤ M) (hsep : M < 2*T*T*δ) : c = 0 := by
  rcases hc with h | h
  · exact h
  · have ha0 : 0 ≤ a := by grind
    have hb0 : 0 ≤ b := by grind
    have hc0 : 0 ≤ c := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_left ha ht
    have h2 := Rat.mul_le_mul_of_nonneg_left hb ha0
    have he : T*a = a*T := by grind
    rw [he] at h1
    have hab : T*T ≤ a*b := Rat.le_trans h1 h2
    have h3 := Rat.mul_le_mul_of_nonneg_left hab (Rat.le_of_lt hd)
    have h4 := Rat.mul_le_mul_of_nonneg_left h (Rat.mul_nonneg ha0 hb0)
    have hmul : δ*(a*b) = a*b*δ := by grind
    rw [hmul] at h3
    have h5 : δ*(T*T) ≤ a*b*c := Rat.le_trans h3 h4
    have h6 := Rat.mul_le_mul_of_nonneg_left h5 (show (0:Rat) ≤ 2 by decide)
    have h7 : 2*(δ*(T*T)) = 2*T*T*δ := by grind
    have h8 : 2*(a*b*c) = 2*a*b*c := by grind
    rw [h7,h8] at h6
    grind

#print axioms badMass_nonneg
#print axioms replace_preserves_weight
#print axioms replace_penalty_zero
#print axioms penalty_lower
#print axioms replacement_coordinate_bounds
#print axioms replacement_cost_nonincrease
#print axioms positive_shift
#print axioms large_pair_zero
end MIQPFace128
