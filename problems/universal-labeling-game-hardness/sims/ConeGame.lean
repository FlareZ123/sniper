import Lean.Elab.Tactic.Omega

def PosCenter (a k : Int) : Prop := a = 0 ∨ a = k ∨ 2*k ≤ a

def PosValue (x C k : Int) : Prop := (1 ≤ x ∧ x ≤ C) ∨ (k < x ∧ x ≤ k+C)

theorem pos_center_safe (a x C k : Int)
    (hk : C+2 ≤ k) (hC : 0 ≤ C) (ha : PosCenter a k)
    (hx : PosValue x C k) : a ≠ x ∧ a+k ≠ x ∧ PosCenter (a+k) k := by
  unfold PosCenter at ha ⊢
  unfold PosValue at hx
  omega

theorem shifted_values_distinct (x y C k : Int) (hk : C+2 ≤ k)
    (hx0 : 0 ≤ x) (hxC : x ≤ C) (hy0 : 0 ≤ y) (hyC : y ≤ C)
    (hne : x ≠ y) : x+k ≠ y ∧ x ≠ y+k ∧ x+k ≠ y+k := by omega

def smallTag (a k : Int) : Int := if k-a = a then k-a-1 else k-a

theorem small_tag_safe (a C k : Int) (_hC : 0 ≤ C)
    (hk : C+2 ≤ k) (ha0 : 1 ≤ a) (haC : a ≤ C) :
    let t := smallTag a k
    1 ≤ t ∧ t ≤ k ∧ t ≠ a ∧ C < a+t ∧ a+t ≤ k ∧ a < a+t ∧ t < a+t := by
  unfold smallTag
  split <;> omega

theorem small_tag_prior (a C k x : Int) (hC : 0 ≤ C)
    (hk : C+2 ≤ k) (ha0 : 1 ≤ a) (haC : a ≤ C)
    (hx : x < a ∨ x = smallTag a k) : x ≠ a+smallTag a k := by
  have h := small_tag_safe a C k hC hk ha0 haC
  dsimp at h
  omega

def largeTag (a k : Int) : Int := if a = k then k-1 else k

theorem large_tag_safe (a C k : Int) (hC : 0 ≤ C) (hk : C+2 ≤ k)
    (ha : (C < a ∧ a ≤ k) ∨ k+C < a) :
    let t := largeTag a k
    C < t ∧ t ≤ k ∧ t ≠ a ∧ k+C < a+t := by
  unfold largeTag
  split <;> omega

theorem large_tag_neighbors (a C k x : Int) (hC : 0 ≤ C) (hk : C+2 ≤ k)
    (ha : (C < a ∧ a ≤ k) ∨ k+C < a)
    (hx : 0 ≤ x ∧ x ≤ k+C) : a+largeTag a k ≠ x := by
  have h := large_tag_safe a C k hC hk ha
  dsimp at h
  omega

theorem zero_tag_positive_distinct (t x C k : Int) (ht : C < t ∧ t ≤ k)
    (hx : PosValue x C k) : t ≠ x := by
  unfold PosValue at hx
  omega

theorem exact_cone_recovery (alpha padded game C : Nat)
    (hp : padded = alpha+C+2) (hl : padded ≤ game)
    (hu : game ≤ max padded (C+2)) : game = alpha+C+2 := by omega

theorem exact_cone_threshold (alpha s game C : Nat)
    (h : game = alpha+C+2) : s ≤ alpha ↔ s+C+2 ≤ game := by omega

#print axioms pos_center_safe
#print axioms shifted_values_distinct
#print axioms small_tag_safe
#print axioms small_tag_prior
#print axioms large_tag_safe
#print axioms large_tag_neighbors
#print axioms zero_tag_positive_distinct
#print axioms exact_cone_recovery
#print axioms exact_cone_threshold
