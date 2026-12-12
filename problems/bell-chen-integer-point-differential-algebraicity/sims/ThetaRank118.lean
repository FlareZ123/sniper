import Std

namespace ThetaRank118

abbrev Vec (n : Nat) := Fin n -> Int

def va {n : Nat} (x y : Vec n) : Vec n := fun i => x i + y i
def vs {n : Nat} (x y : Vec n) : Vec n := fun i => x i - y i
def vn {n : Nat} (x : Vec n) : Vec n := fun i => -x i

def pol {n : Nat} (f : Vec n -> Int) (x y : Vec n) : Int :=
  f (va x y) - f (vs x y)

theorem polarSymmetric {n : Nat} (f : Vec n -> Int)
    (he : forall x, f (vn x) = f x) (x y : Vec n) :
    pol f x y = pol f y x := by
  have ha : va x y = va y x := by funext i; simp [va]; omega
  have hs : vs x y = vn (vs y x) := by funext i; simp [vs, vn]; omega
  unfold pol
  rw [ha, hs, he]

theorem polarOdd {n : Nat} (f : Vec n -> Int)
    (he : forall x, f (vn x) = f x) (x y : Vec n) :
    pol f (vn x) y = -pol f x y := by
  have h1 : va (vn x) y = vn (vs x y) := by funext i; simp [va, vn, vs]; omega
  have h2 : vs (vn x) y = vn (va x y) := by funext i; simp [va, vn, vs]; omega
  unfold pol
  rw [h1, h2, he, he]
  omega

theorem polarMidpoint {n : Nat} (f : Vec n -> Int)
    (hp : forall x y, f (va x y) + f (vs x y) = 2*f x + 2*f y)
    (x y t : Vec n) :
    pol f (va x y) t + pol f (vs x y) t = 2*pol f x t := by
  have h1 : va (va x y) t = va (va x t) y := by funext i; simp [va]; omega
  have h2 : va (vs x y) t = vs (va x t) y := by funext i; simp [va,vs]; omega
  have h3 : vs (va x y) t = va (vs x t) y := by funext i; simp [va,vs]; omega
  have h4 : vs (vs x y) t = vs (vs x t) y := by funext i; simp [vs]; omega
  have hA := hp (va x t) y
  have hB := hp (vs x t) y
  unfold pol
  rw [h1,h2,h3,h4]
  omega

theorem polarAdditive {n : Nat} (f : Vec n -> Int)
    (he : forall x, f (vn x) = f x)
    (hp : forall x y, f (va x y) + f (vs x y) = 2*f x + 2*f y)
    (x y t : Vec n) :
    pol f (va x y) t = pol f x t + pol f y t := by
  have hA := polarMidpoint f hp x y t
  have hB := polarMidpoint f hp y x t
  have ha : va y x = va x y := by funext i; simp [va]; omega
  have hs : vs y x = vn (vs x y) := by funext i; simp [vs,vn]; omega
  rw [ha,hs,polarOdd f he] at hB
  omega

theorem polarDiagonal {n : Nat} (f : Vec n -> Int)
    (hz : f (fun _ => 0) = 0)
    (hp : forall x y, f (va x y) + f (vs x y) = 2*f x + 2*f y)
    (x : Vec n) : pol f x x = 4*f x := by
  have hs : vs x x = (fun _ => 0) := by funext i; simp [vs]
  have h := hp x x
  rw [hs,hz] at h
  unfold pol
  rw [hs,hz]
  omega

/-- The different tensor exponent combinations give distinct cusp rates unless
    their Gaussian difference is an integer multiple of the nome rate. -/
theorem distinctRates (a b p m n : Int) (h : ¬ (p ∣ a-b)) :
    a-p*m ≠ b-p*n := by
  intro hEq
  apply h
  refine ⟨m-n, ?_⟩
  grind

theorem gaussianExpansion (u v t : Int) :
    (u+t*v)^2=u^2+2*t*u*v+t^2*v^2 := by grind

/-- Three distinct directions in rank two can give three independent tensors. -/
theorem sampleTensorIndependence (a b c : Int)
    (h11 : a+c=0) (h12 : c=0) (h22 : b+c=0) :
    a=0 /\ b=0 /\ c=0 := by omega

/-- Integer affine parameter change preserves a projected rank-one tensor up
    to its nonzero scalar factor. The multiple of the quadratic vector is
    removed by projection; this is the arithmetic identity after projection. -/
theorem affineChangeTensor (alpha vi vj : Int) :
    (alpha*vi)*(alpha*vj)=alpha^2*(vi*vj) := by grind

#print axioms polarSymmetric
#print axioms polarOdd
#print axioms polarMidpoint
#print axioms polarAdditive
#print axioms polarDiagonal
#print axioms distinctRates
#print axioms gaussianExpansion
#print axioms sampleTensorIndependence
#print axioms affineChangeTensor
end ThetaRank118
