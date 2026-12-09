import Lean
open Lean.Grind

/-! Supporting algebra for the length-six distance-three classification.
The quotient incidence count and six-point cubic geometry are analytic.
These declarations check coordinate identities used in the shorter proof,
not the entire covering-radius theorem. -/
namespace Club63Critic
variable {F : Type} [Field F]

def wedge (a b : Fin 3 → F) : F × F × F :=
  (a 0*b 1-a 1*b 0, a 0*b 2-a 2*b 0, a 1*b 2-a 2*b 1)

def vec (a b c : F) : Fin 3 → F := fun i =>
  if i.val = 0 then a else if i.val = 1 then b else c

-- Every alternating three-coordinate target is a single wedge, including char 2.
theorem wedgeSurj (p q r : F) : ∃ a b : Fin 3 → F, wedge a b = (p,q,r) := by
  by_cases hp : p = 0
  · by_cases hq : q = 0
    · refine ⟨vec 0 1 0,vec 0 0 r,?_⟩
      simp [wedge,vec,hp,hq]
      grind
    · refine ⟨vec 1 (r/q) 0, vec 0 0 q,?_⟩
      simp [wedge,vec,hp]
      grind
  · refine ⟨vec 1 0 (-r/p),vec 0 p q,?_⟩
    simp [wedge,vec]
    grind

theorem wedgeShift (a b : Fin 3 → F) (t : F) :
    wedge a (fun i => b i+t*a i)=wedge a b := by
  simp [wedge]
  grind

-- A binary homogeneous quadratic zero at all F-points has zero coefficients.
theorem binaryQuadratic (a b c : F)
    (h : ∀ x y : F, a*x^2+b*x*y+c*y^2=0) : a=0 ∧ b=0 ∧ c=0 := by
  have h0 := h 1 0
  have h1 := h 0 1
  have h2 := h 1 1
  grind

-- Rank-one locus argument: in coordinates with independent forms X,Y,
-- the quadratic X*L2-Y*L1 can vanish identically only for a common scalar.
theorem proportionalForms (a b c d e f : F)
    (h : ∀ x y z : F, x*(d*x+e*y+f*z)-y*(a*x+b*y+c*z)=0) :
    b=0 ∧ c=0 ∧ d=0 ∧ f=0 ∧ e=a := by
  have h0 := h 1 0 0
  have h1 := h 0 1 0
  have h2 := h 1 1 0
  have h3 := h 1 0 1
  have h4 := h 0 1 1
  grind

-- Scatteredness test for the E-basis model F^2+F(u,v).
theorem scatteredDet (a b c d e f u v : F) :
    (a+c*u)*(e+f*v)-(b+c*v)*(d+f*u)=
      (a*e-b*d)+(c*e-b*f)*u+(a*f-c*d)*v := by
  grind only

-- Relative quadratic relation becomes a fractional-linear involution.
theorem involutionRelation (x y A B C : F)
    (h : A+B*(x+y)+C*x*y=0) :
    (C*x+B)*y = -B*x-A := by grind

theorem involutionDenominator (x y A B C : F)
    (h : A+B*(x+y)+C*x*y=0) :
    (C*x+B)*(C*y+B)=B^2-A*C := by grind

-- Projectively the trace-zero Mobius matrix squares to a scalar.
theorem involutionSquare (a b c : F) :
    (a*a+b*c=a^2+b*c) ∧ (a*b+b*(-a)=0) ∧
      (c*a+(-a)*c=0) ∧ (c*b+(-a)*(-a)=a^2+b*c) := by grind

-- Norm of -(t^q-t)/(t^(q^2)-t), with cyclic conjugates u,v,w.
-- The signed difference factors telescope in every characteristic.
theorem normDifference (u v w : F) :
    (u-v)*(v-w)*(w-u)=(-1:F)^3*(w-v)*(u-w)*(v-u) := by grind only

-- Exact scalar class count: formal arithmetic after the geometric census.
theorem classCount (q I : Int) :
    q^3*(q-1)-q*(q-1)-(q^3+q-1-I)+1 =
      q^4-2*q^3-q^2+2+I := by grind only

theorem oddClassCount (q : Int) :
    q^3*(q-1)-q*(q-1)-(q^3+q-1-q^2)+1 = q^4-2*q^3+2 := by grind only

theorem evenClassCount (q : Int) :
    q^3*(q-1)-q*(q-1)-(q^3+q-1-(q^2-1))+1 = q^4-2*q^3+1 := by grind only

-- Finite equal-cardinality incidence lemma used to eliminate full product span.
-- Rows and columns represent projective points of the left-vector space and
-- relation space, respectively. Every row has at most one incident column.
theorem finInjSurj {n : Nat} (f : Fin n → Fin n) (hf : Function.Injective f) :
    Function.Surjective f := by
  intro b
  by_cases hb : ∃ a, f a = b
  · exact hb
  · exfalso
    let l := (List.finRange n).map f
    have hn : l.Nodup := by
      change List.Pairwise (· ≠ ·) ((List.finRange n).map f)
      rw [List.pairwise_map]
      exact (List.nodup_finRange n).imp (fun h h' => h (hf h'))
    have hnot : b ∉ l := by
      intro hm
      rcases List.mem_map.mp hm with ⟨a, _, ha⟩
      exact hb ⟨a,ha⟩
    have hn' : (b::l).Nodup := List.nodup_cons.mpr ⟨hnot,hn⟩
    have hs : b::l ⊆ List.finRange n := fun {_} _ => List.mem_finRange _
    have hlen := hn'.length_le_of_subset hs
    simp [l] at hlen
    omega

theorem incidenceBijection {n : Nat} (R : Fin n → Fin n → Prop)
    (hex : ∀ x, ∃ m, R m x)
    (hu : ∀ m x y, R m x → R m y → x=y) :
    (∀ m, ∃ x, R m x) ∧ (∀ x m k, R m x → R k x → m=k) := by
  let f : Fin n → Fin n := fun x => Classical.choose (hex x)
  have hf (x : Fin n) : R (f x) x := Classical.choose_spec (hex x)
  have hi : Function.Injective f := by
    intro x y he
    apply hu (f x) x y (hf x)
    rw [he]
    exact hf y
  have hs := finInjSurj f hi
  constructor
  · intro m
    obtain ⟨x,hx⟩ := hs m
    exact ⟨x,hx ▸ hf x⟩
  · intro x m k hm hk
    obtain ⟨y,hy⟩ := hs m
    obtain ⟨z,hz⟩ := hs k
    have hy' : R m y := hy ▸ hf y
    have hz' : R k z := hz ▸ hf z
    have hxy := hu m x y hm hy'
    have hxz := hu k x z hk hz'
    rw [← hxy] at hy
    rw [← hxz] at hz
    exact hy.symm.trans hz

-- Count of pairs with unequal cubic norms, and exact farthest-word counts.
theorem unequalNormCount (q : Int) :
    q^6-(1+(q-1)*(q^2+q+1)^2)=(q^3-1)*(q^3-q^2-q) := by grind only

theorem deepNonSubfield (q s g : Int) (h : s*(q-1)=q^6-1) :
    s*g*q^9*q^5*(q-1)=(q^6-1)*g*q^14 := by
  calc
    _ = (s*(q-1))*g*q^14 := by grind only
    _ = _ := by rw [h]

theorem deepSubfield (q s g : Int) (h : s*(q^3-1)=q^6-1) :
    s*g*q^9*q^3*((q^3-1)*(q^3-q^2-q)) =
      (q^6-1)*g*q^12*(q^3-q^2-q) := by
  calc
    _ = (s*(q^3-1))*g*q^12*(q^3-q^2-q) := by grind only
    _ = _ := by rw [h]

-- Projective count identity for the rank-one fiber formula.  If a linear
-- functional vanishes on a d-space, the number of solutions is q^d;
-- otherwise its kernel has projective size one dimension lower.
theorem fiberContained (q p : Int) :
    q*p-p+1=(q-1)*p+1 := by grind only

theorem fiberNotContained (q p r : Int) (h : r=q*p+1) :
    q*p-r+1=0 := by grind

-- Aggregate formula: sum the projective-incidence contributions over all
-- right directions.  This verifies aggregation on arbitrary finite lists.
theorem fiberSum (q : Int) (l : List (Int × Int)) :
    (l.map (fun x => q*x.1-x.2+1)).sum =
      q*(l.map Prod.fst).sum-(l.map Prod.snd).sum+(l.length:Int) := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp [List.map, List.sum_cons, ih]
    grind

#print axioms fiberContained
#print axioms fiberNotContained
#print axioms fiberSum
#print axioms unequalNormCount
#print axioms deepNonSubfield
#print axioms deepSubfield
#print axioms finInjSurj
#print axioms incidenceBijection
#print axioms wedgeSurj
#print axioms wedgeShift
#print axioms binaryQuadratic
#print axioms proportionalForms
#print axioms scatteredDet
#print axioms involutionRelation
#print axioms involutionDenominator
#print axioms involutionSquare
#print axioms normDifference
#print axioms classCount
#print axioms oddClassCount
#print axioms evenClassCount
end Club63Critic
