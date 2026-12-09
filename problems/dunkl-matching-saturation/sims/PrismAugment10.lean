import Std
namespace PrismAugment10

/-- Two loop-free multigraphs on three colors with the same color degrees
    have the same counts of each unordered edge type. -/
theorem colorPairCounts (a12 a13 a23 b12 b13 b23 : Nat)
    (h1 : a12+a13=b12+b13)
    (h2 : a12+a23=b12+b23)
    (h3 : a13+a23=b13+b23) :
    a12=b12 ∧ a13=b13 ∧ a23=b23 := by omega

/-- For noncrossing diagrams with no adjacent vertical pair, the opening
    pattern (open,close) is excluded. The opening count determines the pair. -/
def opens (x y : Bool) : Nat := x.toNat+y.toNat
theorem openingPairInjective (a b c d : Bool)
    (h₁ : ¬ (a=true ∧ b=false))
    (h₂ : ¬ (c=true ∧ d=false))
    (h : opens a b=opens c d) : a=c ∧ b=d := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp [opens] at *

inductive Alt : Bool → List Bool → Prop where
  | nil (b : Bool) : Alt b []
  | cons {b c : Bool} {xs : List Bool} :
      b ≠ c → Alt c xs → Alt b (c::xs)

def endColor (b : Bool) (xs : List Bool) : Bool :=
  xs.foldl (fun _ x => x) b

theorem alternatingEndpoint {b : Bool} {xs : List Bool} (h : Alt b xs) :
    endColor b xs = if xs.length % 2 = 0 then b else !b := by
  induction h with
  | nil b => simp [endColor]
  | @cons b c xs hbc h ih =>
    have hc : c = !b := by
      cases b <;> cases c <;> simp_all
    subst c
    change endColor (!b) xs = if (xs.length+1)%2=0 then b else !b
    rw [ih]
    by_cases hpar : xs.length % 2=0
    · have hp : (xs.length+1)%2≠0 := by omega
      simp [hpar,hp]
    · have hp : (xs.length+1)%2=0 := by omega
      simp [hpar,hp]

/-- A closed walk with alternating two-color labels has even length. -/
theorem oddCycleNotAlternating {b : Bool} {xs : List Bool}
    (h : Alt b xs) (hc : endColor b xs = b) : xs.length % 2 = 0 := by
  by_cases hn : xs.length % 2 = 0
  · exact hn
  · have hh := alternatingEndpoint h
    simp [hn,hc] at hh

section UniversalRing
variable {R : Type} [Lean.Grind.CommRing R]

structure Vec (R : Type) where
  x : R
  y : R

structure Mat (R : Type) where
  a : R
  b : R
  c : R
  d : R

def br (u v : Vec R) : R := u.x*v.y-u.y*v.x
def add (X Y : Mat R) : Mat R :=
  ⟨X.a+Y.a, X.b+Y.b, X.c+Y.c, X.d+Y.d⟩
def sub (X Y : Mat R) : Mat R :=
  ⟨X.a-Y.a, X.b-Y.b, X.c-Y.c, X.d-Y.d⟩
def mul (X Y : Mat R) : Mat R :=
  ⟨X.a*Y.a+X.b*Y.c, X.a*Y.b+X.b*Y.d,
   X.c*Y.a+X.d*Y.c, X.c*Y.b+X.d*Y.d⟩
def smul (z : R) (X : Mat R) : Mat R :=
  ⟨z*X.a,z*X.b,z*X.c,z*X.d⟩
def tr (X : Mat R) : R := X.a+X.d
def ident : Mat R := ⟨1,0,0,1⟩
def adjugate (X : Mat R) : Mat R := ⟨X.d,-X.b,-X.c,X.a⟩
def rankOne (u v : Vec R) : Mat R :=
  ⟨u.x*v.y,-(u.x*v.x),u.y*v.y,-(u.y*v.x)⟩

theorem plucker (u v x y : Vec R) :
    br u x*br v y-br v x*br u y = br u v*br x y := by
  cases u; cases v; cases x; cases y
  simp [br]
  grind

/-- Swapping two distinct degree-two vertices factors their mutual bracket
    by two Plucker exchanges, with no division by 2. -/
theorem swapFourFactors (u v x₁ x₂ y₁ y₂ : Vec R) :
    (br u x₁*br v y₁)*(br u x₂*br v y₂) -
      (br v x₁*br u y₁)*(br v x₂*br u y₂) =
    br u v * (br x₁ y₁*(br u x₂*br v y₂) +
      (br v x₁*br u y₁)*br x₂ y₂) := by
  have h₁ := plucker u v x₁ y₁
  have h₂ := plucker u v x₂ y₂
  grind

theorem adjFlip (X : Mat R) :
    adjugate X = sub (smul (tr X) ident) X := by
  cases X
  simp [adjugate,sub,smul,tr,ident]
  constructor <;> grind

theorem adjMul (X Y : Mat R) :
    adjugate (mul X Y) = mul (adjugate Y) (adjugate X) := by
  cases X; cases Y
  simp [adjugate,mul]
  constructor <;> grind

theorem traceMerge (X Y : Mat R) :
    tr X * tr Y = tr (mul X Y) + tr (mul X (adjugate Y)) := by
  cases X; cases Y
  simp [tr,mul,adjugate]
  grind

theorem traceCyclic (X Y : Mat R) : tr (mul X Y) = tr (mul Y X) := by
  cases X; cases Y
  simp [tr,mul]
  grind

theorem rankOneTrace (u v : Vec R) : tr (rankOne u v) = br u v := by
  cases u; cases v
  simp [rankOne,tr,br]
  grind

theorem rankOneAdj (u v : Vec R) :
    adjugate (rankOne u v) = smul (-1) (rankOne v u) := by
  cases u; cases v
  simp [adjugate,rankOne,smul]
  constructor <;> grind

theorem rankOneMul (u v x y : Vec R) :
    mul (rankOne u v) (rankOne x y) =
      smul (br x v) (rankOne u y) := by
  cases u; cases v; cases x; cases y
  simp [mul,rankOne,smul,br]
  constructor <;> grind

end UniversalRing

#print axioms colorPairCounts
#print axioms openingPairInjective
#print axioms oddCycleNotAlternating
#print axioms plucker
#print axioms swapFourFactors
#print axioms adjFlip
#print axioms adjMul
#print axioms traceMerge
#print axioms traceCyclic
#print axioms rankOneTrace
#print axioms rankOneAdj
#print axioms rankOneMul
end PrismAugment10
