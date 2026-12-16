import Lean

/-! Independent algebraic checks for the wheel and polynomial-degeneration arguments.
The valuation-field and local-cohomology arguments remain in the written review.
-/
namespace DomeAudit25
open Lean.Grind
variable {K : Type} [CommRing K]

def det3 (a b c d e f g h i : K) : K :=
 a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def det4 (a b c d e f g h i j k l m n o p : K) : K :=
 a*det3 f g h j k l n o p - b*det3 e g h i k l m o p +
 c*det3 e f h i j l m n p - d*det3 e f g i j k m n o

theorem block_det (a b d e f g A B C X : K) :
 det4 a b A X b d C B A C e f X B f g =
 (A*B-X*C)*(A*B-X*C)+(a*d-b*b)*(e*g-f*f)
 - A*A*d*g - 2*A*B*b*f + 2*A*C*b*g + 2*A*X*d*f
 - B*B*a*e + 2*B*C*a*f + 2*B*X*b*e - C*C*a*g
 - 2*C*X*b*f - X*X*d*e := by
 unfold det4 det3
 grind

-- Integer-height instance of the strict dominance of all terms with two cross entries.
theorem two_cross_height (A B C X T u v p q : Int)
 (hT : T=A+B) (hA : A<T) (hB : B<T) (hC : C<T) (hX : X<T)
 (hu : u=A ∨ u=B ∨ u=C ∨ u=X) (hv : v=A ∨ v=B ∨ v=C ∨ v=X)
 (hp : p≤0) (hq : q≤0) : u+v+p+q < 2*T := by
 omega

theorem dominant_cross_height (A B C X M : Int)
 (hM : 0≤M) (hCM : C≤M) (hA : M<A) (hB : M<B)
 (hX : X<A+B-M) :
 0<A+B ∧ A<A+B ∧ B<A+B ∧ C<A+B ∧ X<A+B ∧ X+C<A+B := by
 omega

theorem propagated_height (A B C X M : Int)
 (hM : 0≤M) (hCM : C≤M) (hA : M<A) (hB : M<B)
 (hX : A+B-M≤X) : A<X ∧ B<X ∧ 0<X := by
 omega

-- Pure induction once the rank-four local propagation inequality is known.
def Propagation (h : Nat → Nat → Int) (n : Nat) : Prop :=
 ∀ i k, 2≤k → i+k+1<n →
 0<h i (i+k) → 0<h (i+1) (i+k+1) →
 h (i+1) (i+k)<h i (i+k) → h (i+1) (i+k)<h (i+1) (i+k+1) →
 h i (i+k)<h i (i+k+1) ∧ h (i+1) (i+k+1)<h i (i+k+1)

def Gap (h : Nat → Nat → Int) (n k : Nat) : Prop :=
 ∀ i, i+k<n → 0<h i (i+k) ∧ h i (i+k-1)<h i (i+k) ∧ h (i+1) (i+k)<h i (i+k)

theorem all_gaps (h : Nat → Nat → Int) (n : Nat)
 (hadj : ∀ i, i+1<n → h i (i+1)≤0)
 (h2 : ∀ i, i+2<n → 0<h i (i+2)) (hp : Propagation h n) :
 ∀ k, 2≤k → Gap h n k := by
 intro k hk
 induction k using Nat.strongRecOn with
 | ind k ih =>
   intro i hi
   by_cases hk2 : k=2
   · subst k
     have ha := hadj i (by omega)
     have hb := hadj (i+1) (by omega)
     have hc := h2 i hi
     have eq1 : i+2-1=i+1 := by omega
     have eq2 : i+1+1=i+2 := by omega
     rw [eq2] at hb
     rw [eq1]
     exact ⟨hc, by omega, by omega⟩
   · let j := k-1
     have hj : 2≤j := by omega
     have ej : j+1=k := by omega
     have ej2 : i+j+1=i+k := by omega
     have ej3 : i+1+j=i+k := by omega
     have eprev : i+k-1=i+j := by omega
     have ep : i+1+j-1=i+j := by omega
     have ha := ih j (by omega) hj i (by omega)
     have hb := ih j (by omega) hj (i+1) (by omega)
     rw [ep] at hb
     have eB : i+1+j=i+j+1 := by omega
     rw [eB] at hb
     have hc := hp i j hj (by omega) ha.1 hb.1 ha.2.2 hb.2.1
     rw [ej2] at hc
     rw [eprev]
     constructor
     · omega
     constructor
     · exact hc.1
     · simpa only [ej2] using hc.2

theorem wheel_gap_two_finite (h : Nat → Nat → Int) (n : Nat) (hn : 4≤n)
 (hadj : ∀ i, i+1<n → h i (i+1)≤0)
 (hclose : h 0 (n-1)≤0) (hp : Propagation h n) :
 ∃ i, i+2<n ∧ h i (i+2)≤0 := by
 apply Classical.byContradiction
 intro hnex
 have h2 : ∀ i, i+2<n → 0<h i (i+2) := by
   intro i hi
   apply Classical.byContradiction
   intro hh
   exact hnex ⟨i,hi,by omega⟩
 have hx := all_gaps h n hadj h2 hp (n-1) (by omega) 0 (by omega)
 simp only [Nat.zero_add] at hx
 omega

-- Algebraic witnesses for all nonconsecutive squared-distance poles.
structure V3 (K : Type) where
 x : K
 y : K
 z : K

def nullvec (ii z : K) : V3 K := ⟨1-z*z,ii*(1+z*z),2*z⟩
def dot (u v : V3 K) : K := u.x*v.x+u.y*v.y+u.z*v.z

theorem null_dot (ii z w : K) (hi : ii*ii = -1) :
 dot (nullvec ii z) (nullvec ii w) = -2*(z-w)*(z-w) := by
 unfold dot nullvec
 grind

theorem null_self (ii z : K) (hi : ii*ii = -1) : dot (nullvec ii z) (nullvec ii z)=0 := by
 rw [null_dot ii z z hi]
 grind

-- Explicit 4-column Vandermonde cofactor relation; no division is used.
def w1 (b c d : K) := (c-b)*(d-b)*(d-c)
def w2 (a c d : K) := -(c-a)*(d-a)*(d-c)
def w3 (a b d : K) := (b-a)*(d-a)*(d-b)
def w4 (a b c : K) := -(b-a)*(c-a)*(c-b)

theorem vandermonde_weights (a b c d : K) :
 w1 b c d+w2 a c d+w3 a b d+w4 a b c=0 ∧
 a*w1 b c d+b*w2 a c d+c*w3 a b d+d*w4 a b c=0 ∧
 a*a*w1 b c d+b*b*w2 a c d+c*c*w3 a b d+d*d*w4 a b c=0 := by
 unfold w1 w2 w3 w4
 constructor <;> grind

-- The arithmetic of the Laurent-coefficient obstruction, conditional on the
-- localization embeddings used in the review. No local cohomology is claimed.
theorem coefficient_obstruction (a b c d : Int → Int → Int → Int → Int)
 (ha : ∀ i j k l, 0>i → a i j k l=0)
 (hb : ∀ i j k l, 0>j → b i j k l=0)
 (hc : ∀ i j k l, 0>k → c i j k l=0)
 (hd : ∀ i j k l, 0>l → d i j k l=0) :
 a (-1) (-1) (-1) (-1)+b (-1) (-1) (-1) (-1)+
 c (-1) (-1) (-1) (-1)+d (-1) (-1) (-1) (-1) ≠ 1 := by
 rw [ha (-1) (-1) (-1) (-1) (by omega),hb (-1) (-1) (-1) (-1) (by omega),
 hc (-1) (-1) (-1) (-1) (by omega),hd (-1) (-1) (-1) (-1) (by omega)]
 decide

#print axioms block_det
#print axioms two_cross_height
#print axioms dominant_cross_height
#print axioms propagated_height
#print axioms all_gaps
#print axioms wheel_gap_two_finite
#print axioms null_dot
#print axioms null_self
#print axioms vandermonde_weights
#print axioms coefficient_obstruction
end DomeAudit25
