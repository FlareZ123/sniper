import Std

namespace A32

/-- Integer-weighted evaluation of a nonnegative vector. Repeated indices
are allowed, so this also represents sums of certificate rows. -/
def dot (x : Nat → Nat) : List (Nat × Int) → Int
  | [] => 0
  | (i,w) :: cs => w * (x i : Int) + dot x cs

def mono (rel : Nat → Nat → Prop) (x : Nat → Nat) : Prop :=
  ∀ i j, rel i j → x i ≤ x j

def layer (x : Nat → Nat) (i : Nat) : Nat := if x i = 0 then 0 else 1

def peel (x : Nat → Nat) (i : Nat) : Nat := x i - 1

theorem layer_mono {rel : Nat → Nat → Prop} {x : Nat → Nat}
    (h : mono rel x) : mono rel (layer x) := by
  intro i j hij
  have h0 := h i j hij
  unfold layer
  split <;> split <;> omega

theorem peel_mono {rel : Nat → Nat → Prop} {x : Nat → Nat}
    (h : mono rel x) : mono rel (peel x) := by
  intro i j hij
  have h0 := h i j hij
  unfold peel
  omega

theorem layer_plus_peel (x : Nat → Nat) (i : Nat) :
    x i = layer x i + peel x i := by
  unfold layer peel
  split <;> omega

theorem dot_peel (x : Nat → Nat) (cs : List (Nat × Int)) :
    dot x cs = dot (layer x) cs + dot (peel x) cs := by
  induction cs with
  | nil => simp [dot]
  | cons c cs ih =>
    obtain ⟨i,w⟩ := c
    simp only [dot, ih]
    have he : (x i : Int) = (layer x i : Int) + (peel x i : Int) := by
      exact_mod_cast layer_plus_peel x i
    rw [he, Int.mul_add]
    omega

theorem dot_zero (x : Nat → Nat) (cs : List (Nat × Int))
    (hz : ∀ i, x i = 0) : dot x cs = 0 := by
  induction cs with
  | nil => rfl
  | cons c cs ih => obtain ⟨i,w⟩ := c; simp [dot, hz, ih]

/-- A lower bound checked on every closed binary cut is a lower bound
on the entire rational order polytope after a common denominator is
cleared. This proof implements the discrete layer-cake identity. -/
theorem layerCakeBound (rel : Nat → Nat → Prop) (cs : List (Nat × Int))
    (G : Int) (_hG : 0 ≤ G)
    (hcut : ∀ z : Nat → Nat, (∀ i, z i ≤ 1) → mono rel z → -G ≤ dot z cs)
    (M : Nat) (x : Nat → Nat) (hx : ∀ i, x i ≤ M) (hm : mono rel x) :
    -(M : Int)*G ≤ dot x cs := by
  induction M generalizing x with
  | zero =>
    have hz : ∀ i, x i = 0 := fun i => Nat.eq_zero_of_le_zero (hx i)
    simp [dot_zero x cs hz]
  | succ M ih =>
    have h1 := hcut (layer x) (by intro i; unfold layer; split <;> omega) (layer_mono hm)
    have h2 := ih (peel x) (by intro i; have := hx i; unfold peel; omega) (peel_mono hm)
    rw [dot_peel]
    have he : -(↑(M+1) : Int)*G = -(M : Int)*G - G := by
      simp only [Int.natCast_add, Int.natCast_one, Int.neg_add, Int.add_mul, Int.neg_mul, Int.one_mul]
      omega
    change -(↑(M+1) : Int)*G ≤ _
    rw [he]
    omega

/-- Positive and negative coefficient terms of a cut capacity. -/
def negMass : List (Nat × Int) → Int
  | [] => 0
  | (_,w) :: cs => max 0 (-w) + negMass cs

def cutCap (z : Nat → Nat) : List (Nat × Int) → Int
  | [] => 0
  | (i,w) :: cs => (if w < 0 then (-w)*(1-(z i : Int)) else w*(z i : Int)) + cutCap z cs

theorem cutCapIdentity (z : Nat → Nat) (cs : List (Nat × Int)) :
    cutCap z cs = negMass cs + dot z cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    obtain ⟨i,w⟩ := c
    simp only [cutCap, negMass, dot, ih]
    split
    · rename_i h
      rw [Int.max_eq_right (by omega : 0 ≤ -w), Int.mul_sub, Int.mul_one, Int.neg_mul]
      omega
    · rename_i h
      rw [Int.max_eq_left (by omega : -w ≤ 0)]
      omega

/-- If a feasible-flow value F is no larger than every closed-cut
capacity, the rational weighted objective is at least F - B. -/
theorem flowLowerBound (rel : Nat → Nat → Prop) (cs : List (Nat × Int))
    (F : Int) (hF : F ≤ negMass cs)
    (hcut : ∀ z : Nat → Nat, (∀ i, z i ≤ 1) → mono rel z → F ≤ cutCap z cs)
    (M : Nat) (x : Nat → Nat) (hx : ∀ i, x i ≤ M) (hm : mono rel x) :
    (M : Int)*(F-negMass cs) ≤ dot x cs := by
  have h := layerCakeBound rel cs (negMass cs-F) (by omega)
    (by intro z hz hmono; have hc := hcut z hz hmono; rw [cutCapIdentity] at hc; omega) M x hx hm
  have he : -(M : Int)*(negMass cs-F) = (M : Int)*(F-negMass cs) := by
    rw [Int.neg_mul, Int.mul_sub, Int.mul_sub]
    omega
  rwa [he] at h

end A32

#print axioms A32.layerCakeBound
#print axioms A32.cutCapIdentity
#print axioms A32.flowLowerBound
