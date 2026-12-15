import Std

namespace ProfilePacking86

/-- The actual direct-product adjacency relation on part labels. -/
def Adj {d : Nat} (x y : Fin d → Nat) : Prop := ∀ i, x i ≠ y i

def ZeroMask {d : Nat} (y : Fin d → Nat) : Fin d → Nat :=
  fun i => if y i = 0 then 1 else 0

def Down {d : Nat} (F : (Fin d → Nat) → Prop) : Prop :=
  ∀ x y, F x → (∀ i, y i ≤ x i) → F y

/-- For downward part-cell families, the open neighborhood is exactly the
    complement-support condition; no finite truncation or graph hypothesis. -/
theorem neighbor_iff_zeroMask {d : Nat} (F : (Fin d → Nat) → Prop)
    (hF : Down F) (y : Fin d → Nat) :
    (∃ x, F x ∧ Adj x y) ↔ F (ZeroMask y) := by
  constructor
  · rintro ⟨x, hx, hxy⟩
    apply hF x (ZeroMask y) hx
    intro i
    unfold ZeroMask
    by_cases h : y i = 0
    · have hne := hxy i
      simp [h] at hne ⊢
      omega
    · simp [h]
  · intro h
    refine ⟨ZeroMask y, h, ?_⟩
    intro i
    unfold ZeroMask
    by_cases h' : y i = 0
    · simp [h']
    · simpa [h'] using Ne.symm h'

/-- Carry inequalities for the two binary-prefix sums, with r=1.
    They are symmetric in the two row lengths. -/
def CarryUp (C : Nat) (P : Nat → Nat) : Prop :=
  ∀ a b, a ≤ C → b ≤ C →
    P a + P b ≤ P (min C (a+b)) + P (a+b-min C (a+b))

def CarryDown (C : Nat) (Q : Nat → Nat) : Prop :=
  ∀ a b, a ≤ C → b ≤ C →
    Q (min C (a+b)) + Q (a+b-min C (a+b)) ≤ Q a + Q b

def Mono (P : Nat → Nat) : Prop := ∀ a b, a ≤ b → P a ≤ P b

/-- Moving a unit of prefix mass to an earlier, more valuable row is safe. -/
theorem weightedUp (u v A B Z W : Nat) (hw : v ≤ u)
    (ha : A ≤ Z) (hb : W ≤ B) (hc : A+B ≤ Z+W) :
    u*A+v*B ≤ u*Z+v*W := by
  have hd : B-W ≤ Z-A := by omega
  have h := Nat.mul_le_mul hw hd
  have h1 := Nat.mul_le_mul_left u ha
  have h2 := Nat.mul_le_mul_left v hb
  rw [Nat.mul_sub, Nat.mul_sub] at h
  omega

theorem weightedDown (u v A B Z W : Nat) (hw : u ≤ v)
    (ha : A ≤ Z) (hb : W ≤ B) (hc : Z+W ≤ A+B) :
    u*Z+v*W ≤ u*A+v*B := by
  have hd : Z-A ≤ B-W := by omega
  have h := Nat.mul_le_mul hw hd
  have h1 := Nat.mul_le_mul_left u ha
  have h2 := Nat.mul_le_mul_left v hb
  rw [Nat.mul_sub, Nat.mul_sub] at h
  omega

structure Row where
  x : Nat
  y : Nat
  len : Nat
  deriving Repr

def weight (r : Row) : Nat × Nat := (r.x,r.y)
def weights (rs : List Row) : List (Nat × Nat) := rs.map weight

def total : List Row → Nat
  | [] => 0
  | r::rs => r.len + total rs

def mass (P : Nat → Nat) : List Row → Nat
  | [] => 0
  | r::rs => r.x * P r.len + mass P rs

def cost (Q : Nat → Nat) : List Row → Nat
  | [] => 0
  | r::rs => r.y * Q r.len + cost Q rs

def Good (C : Nat) (rs : List Row) : Prop := ∀ r ∈ rs, r.len ≤ C

def RowOrder (a b : Nat × Nat) : Prop := b.1 ≤ a.1 ∧ a.2 ≤ b.2

/-- Fill the head from all later rows, retaining each later row's weights. -/
def fill (C : Nat) (a : Nat) : List Row → Nat × List Row
  | [] => (a,[])
  | r::rs =>
    let z := min C (a+r.len)
    let w := a+r.len-z
    let out := fill C z rs
    (out.1, {r with len := w} :: out.2)

theorem fill_spec (C : Nat) (P Q : Nat → Nat)
    (hp : Mono P) (hq : Mono Q) (cp : CarryUp C P) (cq : CarryDown C Q)
    (u v : Nat) (rs : List Row) (a : Nat) (ha : a ≤ C)
    (hg : Good C rs) (hw : ∀ r ∈ rs, r.x ≤ u ∧ v ≤ r.y) :
    let out := fill C a rs
    out.1 = min C (a+total rs) ∧
    out.1+total out.2 = a+total rs ∧
    weights out.2 = weights rs ∧ Good C out.2 ∧
    u*P a + mass P rs ≤ u*P out.1 + mass P out.2 ∧
    v*Q out.1 + cost Q out.2 ≤ v*Q a + cost Q rs := by
  induction rs generalizing a with
  | nil => simp [fill, total, weights, Good, mass, cost, Nat.min_eq_right ha]
  | cons r rs ih =>
    have hb : r.len ≤ C := hg r (by simp)
    have hg' : Good C rs := fun s hs => hg s (by simp [hs])
    have hwr := hw r (by simp)
    have hw' : ∀ s ∈ rs, s.x ≤ u ∧ v ≤ s.y := fun s hs => hw s (by simp [hs])
    let z := min C (a+r.len)
    let w := a+r.len-z
    have hz : z ≤ C := Nat.min_le_left _ _
    have hza : a ≤ z := by dsimp [z]; omega
    have hwle : w ≤ r.len := by dsimp [w]; omega
    have hsum : z+w = a+r.len := by dsimp [w,z]; omega
    have hpu := cp a r.len ha hb
    have hqd := cq a r.len ha hb
    change P a + P r.len ≤ P z + P w at hpu
    change Q z + Q w ≤ Q a + Q r.len at hqd
    have hmoveP := weightedUp u r.x (P a) (P r.len) (P z) (P w)
      hwr.1 (hp a z hza) (hp w r.len hwle) hpu
    have hmoveQ := weightedDown v r.y (Q a) (Q r.len) (Q z) (Q w)
      hwr.2 (hq a z hza) (hq w r.len hwle) hqd
    obtain ⟨hhead, htot, hweights, hgood, hm, hc⟩ := ih z hz hg' hw'
    change (fill C z rs).1 = min C (z+total rs) at hhead
    change (fill C z rs).1 + total (fill C z rs).2 = z+total rs at htot
    change weights (fill C z rs).2 = weights rs at hweights
    change Good C (fill C z rs).2 at hgood
    change u*P z+mass P rs ≤ u*P (fill C z rs).1+mass P (fill C z rs).2 at hm
    change v*Q (fill C z rs).1+cost Q (fill C z rs).2 ≤ v*Q z+cost Q rs at hc
    change (fill C z rs).1 = min C (a+total (r::rs)) ∧
      (fill C z rs).1+total ({r with len := w}::(fill C z rs).2) = a+total (r::rs) ∧
      weights ({r with len := w}::(fill C z rs).2) = weights (r::rs) ∧
      Good C ({r with len := w}::(fill C z rs).2) ∧
      u*P a+mass P (r::rs) ≤ u*P (fill C z rs).1+mass P ({r with len := w}::(fill C z rs).2) ∧
      v*Q (fill C z rs).1+cost Q ({r with len := w}::(fill C z rs).2) ≤ v*Q a+cost Q (r::rs)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp only [total, hhead]
      dsimp [z]
      omega
    · simp only [total]
      omega
    · simp [weights, weight]
      exact hweights
    · intro s hs
      simp only [List.mem_cons] at hs
      rcases hs with rfl | hs
      · exact Nat.le_trans hwle hb
      · exact hgood s hs
    · simp only [mass]
      omega
    · simp only [cost]
      omega

/-- Prefix lengths (row-major order) for k occupied atoms. -/
def packedLens (C : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | n+1,k => min C k :: packedLens C n (k-C)

def packedMass (P : Nat → Nat) (C : Nat) : List (Nat × Nat) → Nat → Nat
  | [],_ => 0
  | r::rs,k => r.1 * P (min C k) + packedMass P C rs (k-C)

def packedCost (Q : Nat → Nat) (C : Nat) : List (Nat × Nat) → Nat → Nat
  | [],_ => 0
  | r::rs,k => r.2 * Q (min C k) + packedCost Q C rs (k-C)

/-- Full all-order row packing theorem. Its carry hypotheses are exactly the
    r=1 specialization of the two signed binary-prefix inequalities. -/
theorem row_major_dominates (C : Nat) (P Q : Nat → Nat)
    (hp : Mono P) (hq : Mono Q) (cp : CarryUp C P) (cq : CarryDown C Q)
    (ws : List (Nat × Nat)) (ho : ws.Pairwise RowOrder) :
    ∀ rs, weights rs = ws → Good C rs →
      mass P rs ≤ packedMass P C ws (total rs) ∧
      packedCost Q C ws (total rs) ≤ cost Q rs := by
  induction ws with
  | nil =>
    intro rs he hg
    cases rs with
    | nil => simp [mass, cost, packedMass, packedCost]
    | cons r rs => simp [weights] at he
  | cons w ws ih =>
    intro rs he hg
    cases rs with
    | nil => simp [weights] at he
    | cons r rs =>
      have hsplit : weight r = w ∧ weights rs = ws := by simpa [weights] using he
      have ho' := List.pairwise_cons.mp ho
      have hwr : ∀ s ∈ rs, s.x ≤ r.x ∧ r.y ≤ s.y := by
        intro s hs
        have hs' : weight s ∈ ws := by rw [← hsplit.2]; exact List.mem_map.mpr ⟨s,hs,rfl⟩
        have h := ho'.1 (weight s) hs'
        rw [← hsplit.1] at h
        exact h
      have ha := hg r (by simp)
      have hg' : Good C rs := fun s hs => hg s (by simp [hs])
      obtain ⟨hhead, htot, hweight, hgood, hm, hc⟩ := fill_spec C P Q hp hq cp cq r.x r.y rs r.len ha hg' hwr
      let o := fill C r.len rs
      change o.1 = min C (r.len+total rs) at hhead
      change o.1+total o.2 = r.len+total rs at htot
      change weights o.2 = weights rs at hweight
      change Good C o.2 at hgood
      change r.x*P r.len+mass P rs ≤ r.x*P o.1+mass P o.2 at hm
      change r.y*Q o.1+cost Q o.2 ≤ r.y*Q r.len+cost Q rs at hc
      have hremain : total o.2 = total (r::rs)-C := by simp only [total]; omega
      have hin := ih ho'.2 o.2 (hweight.trans hsplit.2) hgood
      have hx : r.x = w.1 := congrArg Prod.fst hsplit.1
      have hy : r.y = w.2 := congrArg Prod.snd hsplit.1
      rw [hremain] at hin
      simp only [total, packedMass, packedCost, mass, cost]
      rw [hhead,hx] at hm
      rw [hhead,hy] at hc
      rw [hx,hy]
      have h1 := hin.1
      have h2 := hin.2
      simp only [total] at h1 h2
      omega

/-- The packed lengths are a genuine k-element prefix whenever k fits. -/
theorem packedLens_sum (C n k : Nat) : (packedLens C n k).sum = min k (C*n) := by
  induction n generalizing k with
  | zero => simp [packedLens]
  | succ n ih =>
    simp only [packedLens, List.sum_cons, ih, Nat.mul_succ]
    omega

#print axioms neighbor_iff_zeroMask
#print axioms weightedUp
#print axioms weightedDown
#print axioms fill_spec
#print axioms row_major_dominates
#print axioms packedLens_sum

end ProfilePacking86
