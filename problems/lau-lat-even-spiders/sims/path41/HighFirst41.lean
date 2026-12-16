import Std

namespace HighFirst41

-- Integer coordinates used by the alternating-matchings proof.
def edgeBlock (m x : Int) : Int := x + 2*m+1
def startColor (m x y : Int) : Int := 3*m-3-x-y
def endColor (m x y : Int) : Int := 3*m-4-x-y

theorem block_partition (m z : Int) (_hm : 2 ≤ m) (hz : 0 ≤ z ∧ z ≤ 4*m+1) :
    (0 ≤ z ∧ z ≤ 2*m-3) ∨ z=2*m-2 ∨ z=2*m-1 ∨ z=2*m ∨
    (2*m+1 ≤ z ∧ z ≤ 4*m) ∨ z=4*m+1 := by omega

theorem regular_double_cover (m z : Int) (_hm : 2 ≤ m) (hz : 0 ≤ z ∧ z ≤ 2*m-3) :
    ∃ r : Int, 0 ≤ r ∧ r ≤ m-2 ∧ (z=2*r ∨ z=2*r+1) := by
  refine ⟨z/2, ?_, ?_, ?_⟩ <;> omega

theorem block_color_translation (m x y : Int) :
    edgeBlock m x + edgeBlock m y + startColor m x y = 7*m-1 ∧
    edgeBlock m x + edgeBlock m y + endColor m x y = 7*m-2 := by
  simp [edgeBlock, startColor, endColor]; omega

theorem endpoint_blocks (m : Int) :
    edgeBlock m (2*m-2) = 4*m-1 ∧ edgeBlock m (m-2) = 3*m-1 ∧
    startColor m (2*m-2) (m-1) = 0 := by
  simp [edgeBlock,startColor]; omega

-- The internal/leaf incidence equations for the literal k-block labeling.
def el (k b i : Int) := (b+1)*k+1-i
def vOdd (k c i : Int) := c*k+2*i
def vEven (k c i : Int) := c*k+2*i-1

theorem odd_weight (m k b d c i : Int) (h : b+d+c=7*m-1) :
    el k b i + el k d i + vOdd k c i = (7*m+1)*k+2 := by
  have hh : (b+d+c)*k=(7*m-1)*k := congrArg (fun x : Int => x*k) h
  simp only [Int.add_mul,Int.sub_mul,Int.one_mul] at hh ⊢
  unfold el vOdd
  simp only [Int.add_mul,Int.one_mul]
  omega

theorem even_weight (m k b d c i : Int) (h : b+d+c=7*m-2) :
    el k b i + el k d i + vEven k c i = 7*m*k+1 := by
  have hh : (b+d+c)*k=(7*m-2)*k := congrArg (fun x : Int => x*k) h
  simp only [Int.add_mul,Int.sub_mul] at hh
  unfold el vEven
  simp only [Int.add_mul,Int.one_mul]
  omega

theorem leaf_weight (m k i : Int) :
    el k (3*m-1) i + ((4*m+1)*k+i+1) = (7*m+1)*k+2 := by
  unfold el
  simp only [Int.add_mul,Int.sub_mul,Int.one_mul,Int.mul_assoc]
  omega

theorem hub_weight (m k : Int) (h : k=3*m-2) :
    (4*m+1)*k+1+k*(k+1)=7*m*k+1 := by
  have hh : k*k=(3*m-2)*k := congrArg (fun x : Int => x*k) h
  simp only [Int.add_mul,Int.sub_mul,Int.mul_add,Int.one_mul,Int.mul_one] at hh ⊢
  have hmk : 3*m*k + 4*m*k = 7*m*k := by
    calc
      3*m*k + 4*m*k = ((3+4)*m)*k := by simp only [Int.add_mul]
      _ = 7*m*k := by rfl
  omega

theorem distinct_weights (m k : Int) (hk : 0 < k) :
    (7*m+1)*k+2 ≠ 7*m*k+1 := by
  simp only [Int.add_mul,Int.one_mul]; omega

-- Color-preserving switches: the three new sums are exactly the old three.
theorem even_three_trade (m d a : Int) (h : m=3*d) :
    a+(m+a+2*d-2)=(a+d)+(m+a+d-2) ∧
    (a+d)+(a+2*d)=a+(m+a) ∧
    (m+a)+(m+a+d-2)=(a+2*d)+(m+a+2*d-2) := by omega

theorem odd_three_trade (m d a : Int) (h : m+3=3*d) :
    a+(m+a+2*d-1)=(a+d)+(m+a+d-1) ∧
    (a+d)+(a+2*d)=a+(m+a+3) ∧
    (m+a+3)+(m+a+d-1)=(a+2*d)+(m+a+2*d-1) := by omega

theorem even_chain_failure (s : Int) :
    (2*s-2)%3 = (s-2)%3 ↔ s%3=0 := by omega

theorem odd_chain_failure (s : Int) :
    (2*s-1)%3 = (s-2)%3 ↔ s%3=2 := by omega

theorem variant_A_failure (s : Int) :
    (s%3=0 ∧ (s+1)%3=2) ∨ (s%3=2 ∧ (s+1)%3=0) ↔ s%3=2 := by omega

theorem even_trade_ranges (h : Int) (hh : 1 ≤ h) :
    let a := 2*h+(if h%3=0 then 0 else 1)
    let c := a+4*h
    let e := a+8*h
    0 ≤ a ∧ a ≤ 6*h-3 ∧ 6*h ≤ c ∧ c<e ∧ e ≤ 12*h-1 := by
  dsimp; split <;> omega

theorem even_trade_components (h : Int) (_hh : 1 ≤ h) :
    let a := 2*h+(if h%3=0 then 0 else 1)
    let c := a+4*h
    let e := a+8*h
    (h%3=0 ∧ c%2=0 ∧ e%2=0 ∧ (c/2)%3=0 ∧ (e/2)%3=0) ∨
    (h%3≠0 ∧ c%2=1 ∧ e%2=1 ∧ ((c-5)/2)%3=1 ∧ ((e-5)/2)%3≠1) := by
  dsimp; split <;> omega

theorem odd_trade_ranges (h : Int) (hh : 3 ≤ h) :
    let a := 2*h+4+(if h%3=2 then 2 else 0)
    let c := a+4*h+4
    let e := a+8*h+8
    0 ≤ a ∧ a<6*h+4 ∧ 6*h+8 ≤ c ∧ c<e ∧ e ≤ 12*h+6 ∧
    a%2=0 ∧ c%2=0 ∧ e%2=0 ∧ (a/2)%3≠1 := by
  dsimp; split <;> omega

-- Remaining two arithmetic variants of the odd matching.
theorem variant_B3 (h : Int) (_hh : 1 ≤ h) :
    let m:=12*h+3; let a:=4*h-1; let b:=8*h+2; let z:=b
    a+b=m-2 ∧ (z-4)/2=a ∧ (m+a)/2=b-1 ∧ a%2=1 ∧ b%2=0 := by
  dsimp; omega

theorem variant_B7 (h : Int) (_hh : 0 ≤ h) :
    let m:=12*h+7; let a:=4*h+1; let b:=8*h+4; let z:=b+2
    a+b=m-2 ∧ (z-4)/2=a ∧ (m+a)/2=b ∧ a%2=1 ∧ b%2=0 := by
  dsimp; omega

#print axioms regular_double_cover
#print axioms block_color_translation
#print axioms endpoint_blocks
#print axioms odd_weight
#print axioms even_weight
#print axioms leaf_weight
#print axioms hub_weight
#print axioms distinct_weights
#print axioms even_three_trade
#print axioms odd_three_trade
#print axioms even_chain_failure
#print axioms odd_chain_failure
#print axioms variant_A_failure
#print axioms even_trade_ranges
#print axioms even_trade_components
#print axioms odd_trade_ranges
#print axioms variant_B3
#print axioms variant_B7
end HighFirst41
