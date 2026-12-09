import Std

/-! Independent local algebra for the high-grading chromatic presentation.
    Integer module calculations do not assume torsion-freeness. -/
namespace AllAlgebrasReview78
open Lean.Grind
open Lean.Grind.AddCommMonoid Lean.Grind.AddCommGroup

variable {M : Type} [IntModule M]

-- Integral affine reconstruction from literal three-variable columns.
theorem affine_triangle (L : Nat) (X Y Z : Nat → M)
    (tri : ∀ a b c, a+b+c=L → X a+Y b+Z c=0) :
    ∃ V : M, (∀ a ≤ L, X a = X 0 + (Int.ofNat a) • V ∧
                         Y a = Y 0 + (Int.ofNat a) • V ∧
                         Z a = Z 0 + (Int.ofNat a) • V) ∧
        X 0 + Y 0 + Z 0 + (Int.ofNat L) • V = 0 := by
  let V := X 1 - X 0
  by_cases hL : L = 0
  · subst L
    refine ⟨0, ?_, ?_⟩
    · intro a ha
      have he : a=0 := by omega
      subst a
      grind
    · have h := tri 0 0 0 (by omega)
      grind
  have hxy : ∀ a ≤ L, X a - X 0 = Y a - Y 0 := by
    intro a ha
    have h1 := tri a 0 (L-a) (by omega)
    have h2 := tri 0 a (L-a) (by omega)
    grind
  have hxz : ∀ a ≤ L, X a - X 0 = Z a - Z 0 := by
    intro a ha
    have h1 := tri a (L-a) 0 (by omega)
    have h2 := tri 0 (L-a) a (by omega)
    grind
  have hY1 : Y 1 = Y 0 + V := by
    have := hxy 1 (by omega)
    dsimp [V]; grind
  have hX : ∀ a ≤ L, X a = X 0 + (Int.ofNat a) • V := by
    intro a ha
    induction a with
    | zero => grind
    | succ a ih =>
      have h1 := tri (a+1) 0 (L-(a+1)) (by omega)
      have h2 := tri a 1 (L-(a+1)) (by omega)
      have hstep : X (a+1)=X a+V := by grind
      have hn : Int.ofNat (a+1)=Int.ofNat a+1 := rfl
      rw [hstep, ih (by omega), hn, IntModule.add_zsmul]
      grind
  refine ⟨V, ?_, ?_⟩
  · intro a ha
    have h1:=hX a ha
    have h2:=hxy a ha
    have h3:=hxz a ha
    grind
  · have h1 := tri L 0 0 (by omega)
    have h2 := hX L (by omega)
    grind

-- All no-max four-positive columns use exactly one of each complementary
-- pair; a family of three edges with no disjoint pair is a star or triangle.
def qualify (D a b : Nat) : Bool := decide (D+1 ≤ a+b)

theorem complementary_pair (D a b c d : Nat) (h : a+b+c+d=2*D+1) :
    qualify D a b = !(qualify D c d) := by
  unfold qualify
  by_cases hab : D+1 ≤ a+b <;> by_cases hcd : D+1 ≤ c+d <;> simp_all <;> omega

theorem star_or_triangle (a b c d e f : Bool)
    (h1 : a = !f) (h2 : b = !e) (h3 : c = !d) :
    (a && b && c) || (a && d && e) || (b && d && f) || (c && e && f) ||
    (a && b && d) || (a && c && e) || (b && c && f) || (d && e && f) = true := by
  rw [h1,h2,h3]
  cases d <;> cases e <;> cases f <;> decide

-- Five-support inverse parity. For each vertex labelled one, the other
-- four labels sum to 2D. An odd complementary pair can dominate its
-- other member plus one, and exactly one of two odd-sum pairs qualifies.
def term (D a b c d : Nat) : Nat :=
    if D+1 ≤ a+b ∧ (c+d)%2=1 then 1 else 0

theorem opposite_terms (D a b c d : Nat) (hD : D%2=0)
    (hs : a+b+c+d=2*D) :
    term D a b c d + term D c d a b = (a+b)%2 := by
  unfold term
  split <;> split <;> omega

theorem five_inverse_parity (D a b c d : Nat) (hD : D%2=0)
    (hs : a+b+c+d=2*D) :
    (term D a b c d + term D c d a b +
     (term D a c b d + term D b d a c) +
     (term D a d b c + term D b c a d))%2=0 := by
  rw [opposite_terms D a b c d hD hs,
      opposite_terms D a c b d hD (by omega),
      opposite_terms D a d b c hD (by omega)]
  omega

theorem odd_pair_dominates (a b : Nat) (h : (a+b)%2=1) :
    a≥b+1 ∨ b≥a+1 := by omega

-- Four-support star sums and opposite difference are an exact integral
-- identity; no rational division by 2 is permitted.
theorem four_stars (a b c d e f s : M)
    (h0 : a+b+c=s) (h1 : a+d+e=s) (h2 : b+d+f=s) (h3 : c+e+f=s) :
    a-f=b-e ∧ b-e=c-d ∧ (2:Int) • (a-f)=0 ∧
    a+b+d=s+(a-f) := by
  grind

theorem four_star_torsion (a b c d e f : M)
    (h0 : a+b+c=0) (h1 : a+d+e=0) (h2 : b+d+f=0) (h3 : c+e+f=0) :
    let t := a+b+c+d+e+f
    (2:Int) • t=0 ∧ a-f=t ∧ b-e=t ∧ c-d=t := by
  dsimp
  grind

-- Missing-edge coupling at m=4: triangle-free induced four-graphs
-- cannot carry the local order-two class.  Booleans are literal edges.
def hasTriangle (a b c d e f : Bool) : Bool :=
    (a && b && d) || (a && c && e) || (b && c && f) || (d && e && f)

theorem no_triangle_no_tau (A B C D E F : Bool) (a b c d e f : M)
    (ha : A=false → a=0) (hb : B=false → b=0) (hc : C=false → c=0)
    (hd : D=false → d=0) (he : E=false → e=0) (hf : F=false → f=0)
    (h0 : a+b+c=0) (h1 : a+d+e=0) (h2 : b+d+f=0) (h3 : c+e+f=0)
    (ht : hasTriangle A B C D E F=false) : a+b+c+d+e+f=0 := by
  cases A <;> cases B <;> cases C <;> cases D <;> cases E <;> cases F <;>
    simp [hasTriangle] at * <;>
    (try subst a) <;> (try subst b) <;> (try subst c) <;>
    (try subst d) <;> (try subst e) <;> (try subst f) <;>
    simp only [zero_add,add_zero] at * <;> grind

theorem missing_opposite (A B C D E F : Bool) (a b c d e f : M)
    (ha : A=false → a=0) (hb : B=false → b=0) (hc : C=false → c=0)
    (hd : D=false → d=0) (he : E=false → e=0) (hf : F=false → f=0)
    (h0 : a+b+c=0) (h1 : a+d+e=0) (h2 : b+d+f=0) (h3 : c+e+f=0)
    (hmiss : F=false) :
    a = if hasTriangle A B C D E F then a+b+c+d+e+f else 0 := by
  have hzero := hf hmiss
  have h := four_star_torsion a b c d e f h0 h1 h2 h3
  dsimp at h
  have heq : a = a+b+c+d+e+f := by
    have heq := h.2.1
    rw [hzero,sub_eq_add_neg,neg_zero,add_zero] at heq
    simpa only [hzero] using heq
  by_cases ht : hasTriangle A B C D E F=true
  · simpa [ht] using heq
  · have htf : hasTriangle A B C D E F=false := Bool.eq_false_iff.mpr ht
    have hz := no_triangle_no_tau A B C D E F a b c d e f ha hb hc hd he hf h0 h1 h2 h3 htf
    simp [htf]
    exact heq.trans hz

-- Pair equations add two vertex-star sums minus a shared edge; equal
-- stars make the two competing centre equations exactly the same.
theorem pair_glue (a b c d e s : M)
    (h1 : a+b+c=s) (h2 : a+d+e=s) : b+c=d+e := by grind

-- The coefficient of each five-support generator appears twice in the
-- tetrahedron/triple coupling. This all-list proof checks cancellation
-- without a finite graph-size cutoff.
def pairOrdered (P : Nat → Nat → M) : List Nat → M
  | [] => 0
  | x::xs => ((xs.map (fun y => P x y + P y x)).sum) + pairOrdered P xs

theorem double_count_cancel (P : Nat → Nat → M) (l : List Nat)
    (hs : ∀ i j, P i j=P j i) (h2 : ∀ i j, (2:Int) • P i j=0) :
    pairOrdered P l=0 := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    have hpair : ∀ y, P x y+P y x=0 := by
      intro y
      have h := h2 x y
      rw [← hs x y]
      grind
    have hm : xs.map (fun y => P x y+P y x)=xs.map (fun _=> (0:M)) := by
      apply List.map_congr_left
      intro y hy
      exact hpair y
    have hz : ∀ l : List Nat, (l.map (fun _=> (0:M))).sum=0 := by
      intro l
      induction l with
      | nil => rfl
      | cons a as iha => simp [iha,zero_add]
    simp [pairOrdered, hm, hz xs, ih, zero_add]

-- Odd-m triangle torsion decoupling by an integral generator shift.
theorem odd_shift (m : Int) (V E : M) (hm : m%2=1)
    (hE : (2:Int) • E=0) :
    m • V + E = 0 ↔ m • (V+E)=0 := by
  have hmod : m=2*(m/2)+1 := by omega
  have hme : m • E=E := by
    calc
      m • E = (2*(m/2)+1) • E := by rw [← hmod]
      _ = E := by
        rw [IntModule.add_zsmul, Int.mul_comm 2 (m/2), IntModule.mul_zsmul, hE, IntModule.zsmul_zero, IntModule.one_zsmul, zero_add]
  rw [IntModule.zsmul_add, hme]

-- Exterior-wedge bridge on one literal four-set with a chosen triangle.
-- Coordinate booleans indicate whether a triple is a triangle. At abc
-- (the chosen triangle) the projection to nontriangle triples is zero;
-- the other three coordinates are exactly those of (∂abc)∧d.
def projectedBoundary (abc abd acd bcd : Bool) : Bool × Bool × Bool × Bool :=
  (!abc,!abd,!acd,!bcd)
def projectedWedge (abd acd bcd : Bool) : Bool × Bool × Bool × Bool :=
  (false,!abd,!acd,!bcd)
theorem triangle_wedge_bridge (abc abd acd bcd : Bool) (h : abc=true) :
    projectedBoundary abc abd acd bcd = projectedWedge abd acd bcd := by
  simp [projectedBoundary,projectedWedge,h]

#print axioms affine_triangle
#print axioms complementary_pair
#print axioms star_or_triangle
#print axioms opposite_terms
#print axioms five_inverse_parity
#print axioms odd_pair_dominates
#print axioms four_stars
#print axioms four_star_torsion
#print axioms no_triangle_no_tau
#print axioms missing_opposite
#print axioms pair_glue
#print axioms double_count_cancel
#print axioms odd_shift
#print axioms triangle_wedge_bridge
end AllAlgebrasReview78
