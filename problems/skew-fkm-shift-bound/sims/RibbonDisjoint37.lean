import RibbonMerge37

namespace RibbonDisjoint37

-- Multiply two nonnegative integer sums of shifted words by concatenating
-- their factor lists and multiplying their multiplicities.
def multiplyWords (m : Nat) (w : List Nat) : List ShiftWord -> List ShiftWord
  | [] => []
  | (n,v)::ws => (m*n,w++v)::multiplyWords m w ws

def productWords : List ShiftWord -> List ShiftWord -> List ShiftWord
  | [], _ => []
  | (m,w)::xs, ys => multiplyWords m w ys ++ productWords xs ys

theorem evalWords_append (t : Int) (xs ys : List ShiftWord) :
    evalWords t (xs++ys) = evalWords t xs + evalWords t ys := by
  induction xs with
  | nil => simp [evalWords]
  | cons x xs ih =>
    rcases x with ⟨m,w⟩
    simp [evalWords, ih, Int.add_assoc]

theorem eval_multiplyWords (t : Int) (m : Nat) (w : List Nat) (ys : List ShiftWord) :
    evalWords t (multiplyWords m w ys) = (m : Int) * evalWord t w * evalWords t ys := by
  induction ys with
  | nil => simp [multiplyWords, evalWords]
  | cons y ys ih =>
    rcases y with ⟨n,v⟩
    simp only [multiplyWords, evalWords, eval_append, Int.natCast_mul]
    rw [ih, Int.mul_add]
    congr 1
    ac_rfl

theorem eval_productWords (t : Int) (xs ys : List ShiftWord) :
    evalWords t (productWords xs ys) = evalWords t xs * evalWords t ys := by
  induction xs with
  | nil => simp [productWords, evalWords]
  | cons x xs ih =>
    rcases x with ⟨m,w⟩
    simp only [productWords, evalWords_append, eval_multiplyWords, ih, evalWords]
    rw [Int.add_mul]

theorem multiplyWords_valid (m : Nat) (w : List Nat) (ys : List ShiftWord)
    (len Aw Ay : Nat)
    (hw : ∀ s ∈ w, s ≤ Aw)
    (hys : ∀ z ∈ ys, z.2.length = len ∧ ∀ s ∈ z.2, s ≤ Ay) :
    ∀ z ∈ multiplyWords m w ys, z.2.length = w.length+len ∧ ∀ s ∈ z.2, s ≤ max Aw Ay := by
  induction ys with
  | nil => simp [multiplyWords]
  | cons y ys ih =>
    rcases y with ⟨n,v⟩
    simp only [multiplyWords, List.mem_cons]
    intro z hz
    rcases hz with hz0|hz1
    · subst z
      have hy := hys (n,v) (by simp)
      constructor
      · simp [hy.1]
      · intro s hs
        simp only [List.mem_append] at hs
        rcases hs with hs|hs
        · exact Nat.le_trans (hw s hs) (Nat.le_max_left _ _)
        · exact Nat.le_trans (hy.2 s hs) (Nat.le_max_right _ _)
    · have htail : ∀ z ∈ ys, z.2.length = len ∧ ∀ s ∈ z.2, s ≤ Ay := by
        intro z hz'; exact hys z (by simp [hz'])
      exact ih htail z hz1

theorem productWords_valid (xs ys : List ShiftWord) (lenX lenY A B : Nat)
    (hx : ∀ z ∈ xs, z.2.length = lenX ∧ ∀ s ∈ z.2, s ≤ A)
    (hy : ∀ z ∈ ys, z.2.length = lenY ∧ ∀ s ∈ z.2, s ≤ B) :
    ∀ z ∈ productWords xs ys, z.2.length = lenX+lenY ∧ ∀ s ∈ z.2, s ≤ max A B := by
  induction xs with
  | nil => simp [productWords]
  | cons x xs ih =>
    rcases x with ⟨m,w⟩
    simp only [productWords, List.mem_append]
    intro z hz
    rcases hz with hz|hz
    · have hfirst := hx (m,w) (by simp)
      have hw : ∀ s ∈ w, s ≤ A := by intro s hs; exact hfirst.2 s hs
      have hv := multiplyWords_valid m w ys lenY A B hw hy
      have hvz := hv z hz
      constructor
      · simpa [hfirst.1, Nat.add_assoc] using hvz.1
      · exact hvz.2
    · have htail : ∀ z ∈ xs, z.2.length = lenX ∧ ∀ s ∈ z.2, s ≤ A := by
        intro z hz'; exact hx z (by simp [hz'])
      exact ih htail z hz

theorem product_merge_certificate (u1 v1 u2 v2 : Nat) :
    ∃ ws : List ShiftWord,
      (∀ z ∈ ws, z.2.length = u1+v1+u2+v2 ∧ ∀ s ∈ z.2, s ≤ max (u1+v1) (u2+v2)) ∧
      (∀ t : Int,
        ((rectChoose u1 v1 : Int)*rising t u1*rising t v1 - rising t (u1+v1)) *
        ((rectChoose u2 v2 : Int)*rising t u2*rising t v2 - rising t (u2+v2)) =
        evalWords t ws) := by
  obtain ⟨ws1,h1,e1⟩ := full_merge_certificate u1 v1
  obtain ⟨ws2,h2,e2⟩ := full_merge_certificate u2 v2
  refine ⟨productWords ws1 ws2, ?_, ?_⟩
  · intro z hz
    have hv := productWords_valid ws1 ws2 (u1+v1) (u2+v2) (u1+v1) (u2+v2) h1 h2 z hz
    simpa [Nat.add_assoc] using hv
  · intro t
    rw [eval_productWords, ← e1 t, ← e2 t]

theorem product_merge_certificate_context (p u1 v1 u2 v2 : Nat)
    (other : List Nat)
    (h1 : u1+v1 ≤ p) (h2 : u2+v2 ≤ p)
    (hother : ∀ s ∈ other, s ≤ p) :
    ∃ ws : List ShiftWord,
      (∀ z ∈ ws, z.2.length = other.length+u1+v1+u2+v2 ∧ ∀ s ∈ z.2, s ≤ p) ∧
      (∀ t : Int,
        evalWord t other *
        (((rectChoose u1 v1 : Int)*rising t u1*rising t v1 - rising t (u1+v1)) *
         ((rectChoose u2 v2 : Int)*rising t u2*rising t v2 - rising t (u2+v2))) =
        evalWords t ws) := by
  obtain ⟨ws,hvalid,heval⟩ := product_merge_certificate u1 v1 u2 v2
  refine ⟨appendAll other ws, ?_, ?_⟩
  · intro z hz
    simp only [appendAll, List.mem_map] at hz
    obtain ⟨zz,hzz,heq⟩ := hz
    subst z
    have hv := hvalid zz hzz
    constructor
    · simp [hv.1, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
    · intro s hs
      simp only [List.mem_append] at hs
      rcases hs with hs|hs
      · exact hother s hs
      · have hm : max (u1+v1) (u2+v2) ≤ p := Nat.max_le.mpr ⟨h1,h2⟩
        exact Nat.le_trans (hv.2 s hs) hm
  · intro t
    rw [eval_appendAll, heval]

-- The five-block cut expansion.  A two-cut partition with a three-block
-- group has constant coefficient 2; the two-pair partitions have 1.
theorem five_partition (t W X1 X2 X3 X4 Y12 Y13 Y14 Y23 Y24 Y34 Z1 Z2 Z3 Z4 H : Int) :
    (1-t)*(2-t)*(3-t)*(4-t)*W
      + t*(1-t)*(2-t)*(3-t)*X1
      + t*(1-t)^2*(2-t)*X2
      + t*(1-t)^2*(2-t)*X3
      + t*(1-t)*(2-t)*(3-t)*X4
      + t^2*((1-t)*(2-t)*(Y12+Y14+Y34) + (1-t)^2*(Y13+Y23+Y24))
      + t^3*(1-t)*(Z1+Z2+Z3+Z4) + t^4*H
    = (t+1)*(t+2)*(t+3)*(t+4)*W
      + t*(6*X1+2*X2+2*X3+6*X4-100*W)
      + t^2*(2*Y12+Y13+2*Y14+Y23+Y24+2*Y34-11*X1-5*X2-5*X3-11*X4)
      + t^3*(Z1+Z2+Z3+Z4-3*Y12-2*Y13-3*Y14-2*Y23-2*Y24-3*Y34+6*X1+4*X2+4*X3+6*X4-20*W)
      + t^4*(H-Z1-Z2-Z3-Z4+Y12+Y13+Y14+Y23+Y24+Y34-X1-X2-X3-X4) := by grind

#print axioms eval_productWords
#print axioms productWords_valid
#print axioms product_merge_certificate
#print axioms product_merge_certificate_context
#print axioms five_partition

end RibbonDisjoint37
