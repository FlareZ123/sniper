import Std

namespace MeteredCorrelated68

-- All weights are nonnegative, so signed lower bounds compose.
def weighted {α : Type} (f : α → Int) : List (Nat × α) → Int
  | [] => 0
  | (w, x) :: l => (w : Int) * f x + weighted f l

theorem weighted_mono {α : Type} (f g : α → Int) (h : ∀ x, f x ≤ g x)
    (l : List (Nat × α)) : weighted f l ≤ weighted g l := by
  induction l with
  | nil => simp [weighted]
  | cons a l ih =>
    rcases a with ⟨w, x⟩
    simp only [weighted]
    exact Int.add_le_add (Int.mul_le_mul_of_nonneg_left (h x) (Int.natCast_nonneg w)) ih

theorem weighted_scale {α : Type} (f : α → Int) (d : Int) (l : List (Nat × α)) :
    weighted (fun x => d * f x) l = d * weighted f l := by
  induction l with
  | nil => simp [weighted]
  | cons a l ih =>
    rcases a with ⟨w, x⟩
    simp only [weighted, ih, Int.mul_add]
    ac_rfl

def transfer {α : Type} (edges : α → List (Nat × α)) (f : α → Int) (q : α) : Int :=
  weighted f (edges q)

theorem transfer_scaled_lower {α : Type} (edges : α → List (Nat × α))
    (f g u : α → Int) (d k s n : Int)
    (hd : 0 ≤ d) (hs : 0 ≤ s)
    (old : ∀ q, d * f q ≤ k * g q)
    (next : ∀ q, n * u q ≤ s * transfer edges f q) :
    ∀ q, (d * n) * u q ≤ (k * s) * transfer edges g q := by
  intro q
  have h := weighted_mono (fun x => d * f x) (fun x => k * g x) old (edges q)
  rw [weighted_scale, weighted_scale] at h
  have h1 := Int.mul_le_mul_of_nonneg_left (next q) hd
  have h2 := Int.mul_le_mul_of_nonneg_left h hs
  have e1 : (d * n) * u q = d * (n * u q) := Int.mul_assoc ..
  have e2 : d * (s * transfer edges f q) = s * (d * transfer edges f q) := by ac_rfl
  have e3 : s * (k * transfer edges g q) = (k * s) * transfer edges g q := by ac_rfl
  rw [e1, ← e3]
  exact Int.le_trans (e2 ▸ h1) h2

-- Per-block affine codes all decode to the same globally scaled integer score.
theorem floor_lower (x d : Int) (hd : 0 < d) : d * (x / d) ≤ x := by
  rw [Int.mul_comm]
  exact Int.ediv_mul_le x (Int.ne_of_gt hd)

theorem local_decode_lower (z m d : Int) (hd : 0 < d) :
    m + d * ((z - m) / d) ≤ z := by
  have h := floor_lower (z-m) d hd
  omega

theorem code_range (z m hi d cap : Int) (hd : 0 < d) (_hcap : 0 ≤ cap)
    (hz : m ≤ z) (hh : z ≤ hi) (hr : hi-m ≤ cap*d) :
    0 ≤ (z-m)/d ∧ (z-m)/d ≤ cap := by
  constructor
  · exact Int.ediv_nonneg (by omega) (by omega)
  · apply (Int.ediv_le_iff_le_mul hd).2
    omega

theorem compressed_step (z m d n s x : Int) (hd : 0 < d) (hn : 0 < n)
    (hz : z = s*x/n) : n * (m + d*((z-m)/d)) ≤ s*x := by
  have h1 := Int.mul_le_mul_of_nonneg_left (local_decode_lower z m d hd) (by omega : 0 ≤ n)
  have h2 := floor_lower (s*x) n hn
  rw [← hz] at h2
  exact Int.le_trans h1 h2

-- A common physical completion across two steps is stronger than allowing
-- the adversary to select a new completion between them.
theorem common_two_step {α β : Type} (π : α → β)
    (e1 e2 : α → List (Nat × α)) (f mid sep common : β → Int)
    (hmid : ∀ q, mid (π q) ≤ transfer e2 (fun x => f (π x)) q)
    (hsep : ∀ q, sep (π q) ≤ transfer e1 (fun x => mid (π x)) q)
    (attain : ∀ p, ∃ q, π q = p ∧ common p =
      transfer e1 (transfer e2 (fun x => f (π x))) q) :
    ∀ p, sep p ≤ common p := by
  intro p
  obtain ⟨q, hq, hc⟩ := attain p
  have h := weighted_mono _ _ hmid (e1 q)
  rw [hc, ← hq]
  exact Int.le_trans (hsep q) h

-- The exact correction when a candidate hole is occupied.
theorem fiber_correction (rest gap old prev : Int) :
    (rest + gap*old) + gap*(prev-old) = rest + gap*prev := by
  rw [Int.mul_sub]
  omega

-- Aggregating the first hidden-hole branch separately gives a bilinear
-- polynomial plus the single correlated displacement term.
theorem correlated_poly (A B C E K z u z2 u1 : Int) :
    (A + B*u) + z*(C+E*u) + (z2-z)*(K*(u1-u)) =
    A+C*z+B*u+E*z*u+K*((z2-z)*(u1-u)) := by
  simp only [Int.mul_add]
  ac_rfl

theorem no_release_extreme (H z z2 : Int)
    (hz : z < z2) (hb : z2 ≤ H+1) :
    1 ≤ (z2-z)*(z2-z) ∧ (z2-z)*(z2-z) ≤ (H+1-z)*(H+1-z) := by
  have hp : 1 ≤ z2-z := by omega
  have hq : z2-z ≤ H+1-z := by omega
  have hn : 0 ≤ H+1-z := by omega
  constructor
  · have h := Int.mul_le_mul_of_nonneg_left hp (by omega : 0 ≤ z2-z)
    simp at h
    omega
  · exact Int.le_trans (Int.mul_le_mul_of_nonneg_left hq (by omega))
      (Int.mul_le_mul_of_nonneg_right hq hn)

theorem hidden_release_extreme (H z z2 u1 : Int)
    (hz : z < z2) (hu : z < u1) (hb : z2 ≤ H+1) (hc : u1 ≤ H) :
    1 ≤ (z2-z)*(u1-z) ∧ (z2-z)*(u1-z) ≤ (H+1-z)*(H-z) := by
  have hp : 1 ≤ z2-z := by omega
  have hq : 1 ≤ u1-z := by omega
  constructor
  · have h := Int.mul_le_mul_of_nonneg_left hq (by omega : 0 ≤ z2-z)
    simp at h
    omega
  · have h1 := Int.mul_le_mul_of_nonneg_left (by omega : u1-z ≤ H-z) (by omega : 0 ≤ z2-z)
    have h2 := Int.mul_le_mul_of_nonneg_right (by omega : z2-z ≤ H+1-z) (by omega : 0 ≤ H-z)
    exact Int.le_trans h1 h2

theorem one_hole_release_extreme (H z u1 : Int) (hz : z < u1) (hu : u1 ≤ H) :
    H+1-z ≤ (H+1-z)*(u1-z) ∧ (H+1-z)*(u1-z) ≤ (H+1-z)*(H-z) := by
  constructor
  · have h := Int.mul_le_mul_of_nonneg_left (by omega : 1 ≤ u1-z) (by omega : 0 ≤ H+1-z)
    simpa using h
  · exact Int.mul_le_mul_of_nonneg_left (by omega) (by omega)

def quad (A B C z : Int) : Int := A*z*z+B*z+C

theorem quad_difference (A B C x y : Int) :
    quad A B C y - quad A B C x = (y-x)*(A*(y+x)+B) := by
  simp only [quad, Int.sub_mul, Int.mul_add]
  grind

theorem quadratic_concave_endpoints (A B C lo hi x : Int) (ha : A ≤ 0)
    (hl : lo ≤ x) (hh : x ≤ hi) :
    min (quad A B C lo) (quad A B C hi) ≤ quad A B C x := by
  by_cases h : 0 ≤ A*(lo+x)+B
  · have h0 := Int.mul_nonneg (by omega : 0 ≤ x-lo) (by simpa [Int.add_comm lo x] using h : 0 ≤ A*(x+lo)+B)
    rw [← quad_difference A B C lo x] at h0
    exact Int.le_trans (Int.min_le_left ..) (by omega)
  · have h0 := Int.mul_le_mul_of_nonpos_left ha (by omega : lo+x ≤ hi+x)
    have h1 : A*(hi+x)+B ≤ 0 := by omega
    have h2 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ hi-x) h1
    rw [← quad_difference A B C x hi] at h2
    exact Int.le_trans (Int.min_le_right ..) (by omega)

theorem quadratic_left (A B C x y k : Int) (ha : 0 ≤ A)
    (hxy : x ≤ y) (hy : y ≤ k) (hk : A*(2*k)+B ≤ 0) :
    quad A B C y ≤ quad A B C x := by
  have h1 := Int.mul_le_mul_of_nonneg_left (by omega : y+x ≤ 2*k) ha
  have h2 : A*(y+x)+B ≤ 0 := by omega
  have h3 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ y-x) h2
  rw [← quad_difference A B C x y] at h3
  omega

theorem quadratic_right (A B C x y k : Int) (ha : 0 ≤ A)
    (hxy : x ≤ y) (hx : k ≤ x) (hk : 0 ≤ A*(2*k)+B) :
    quad A B C x ≤ quad A B C y := by
  have h1 := Int.mul_le_mul_of_nonneg_left (by omega : 2*k ≤ y+x) ha
  have h2 : 0 ≤ A*(y+x)+B := by omega
  have h3 := Int.mul_nonneg (by omega : 0 ≤ y-x) h2
  rw [← quad_difference A B C x y] at h3
  omega

theorem vertex_signs (A B : Int) (ha : 0 < A) :
    let k := (-B)/(2*A)
    A*(2*k)+B ≤ 0 ∧ 0 ≤ A*(2*(k+1))+B := by
  dsimp
  have hd : 0 < 2*A := by omega
  have h1 := floor_lower (-B) (2*A) hd
  have h2 := (Int.ediv_le_iff_le_mul hd).1 (Int.le_refl ((-B)/(2*A)))
  constructor
  · have e : A*(2*((-B)/(2*A))) = (2*A)*((-B)/(2*A)) := by ac_rfl
    rw [e]
    omega
  · have e : A*(2*((-B)/(2*A)+1)) = ((-B)/(2*A))*(2*A)+2*A := by
      simp only [Int.mul_add, Int.mul_one]
      ac_rfl
    rw [e]
    omega

#print axioms weighted_mono
#print axioms weighted_scale
#print axioms transfer_scaled_lower
#print axioms local_decode_lower
#print axioms code_range
#print axioms compressed_step
#print axioms common_two_step
#print axioms fiber_correction
#print axioms correlated_poly
#print axioms no_release_extreme
#print axioms hidden_release_extreme
#print axioms one_hole_release_extreme
#print axioms quadratic_concave_endpoints
#print axioms quadratic_left
#print axioms quadratic_right
#print axioms vertex_signs

end MeteredCorrelated68
