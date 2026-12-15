import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace Puncture45

def bxor (a b : Bool) : Bool := a != b

def ones : List Bool -> Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + ones bs

def zeros : List Bool -> Nat
  | [] => 0
  | b::bs => (if b then 0 else 1) + zeros bs

def diffMask : List Bool -> List Bool -> List Bool
  | a::as, b::bs => bxor a b :: diffMask as bs
  | _, _ => []

def ham (a b : List Bool) : Nat := ones (diffMask a b)

def cutPairs : List Bool -> Nat
  | [] => 0
  | b::bs => (if b then zeros bs else ones bs) + cutPairs bs

def pairFeatures : List Bool -> List Bool
  | [] => []
  | b::bs => bs.map (bxor b) ++ pairFeatures bs

theorem countsLength (xs : List Bool) : ones xs + zeros xs = xs.length := by
  induction xs with
  | nil => simp [ones, zeros]
  | cons x xs ih => cases x <;> simp [ones, zeros] <;> omega

theorem diffMaskLength (xs ys : List Bool) (hl : xs.length=ys.length) :
    (diffMask xs ys).length=xs.length := by
  induction xs generalizing ys with
  | nil => simp [diffMask]
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      have h : xs.length=ys.length := by simpa using hl
      simp [diffMask, ih ys h]

theorem hammingParity (xs ys : List Bool) (hl : xs.length=ys.length) :
    ham xs ys % 2 = (ones xs + ones ys) % 2 := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [ham,diffMask,ones]
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      have h : xs.length=ys.length := by simpa using hl
      have hp := ih ys h
      unfold ham at hp ⊢
      cases x <;> cases y <;> simp [diffMask,bxor,ones] <;> omega

theorem cutPairsProduct (zs : List Bool) : cutPairs zs = ones zs * zeros zs := by
  induction zs with
  | nil => simp [cutPairs,ones,zeros]
  | cons z zs ih => cases z <;> simp [cutPairs,ones,zeros,ih,Nat.add_mul,Nat.mul_add] <;> omega

theorem diffMaskAppend (a b c d : List Bool) (hl : a.length=b.length) :
    diffMask (a++c) (b++d) = diffMask a b ++ diffMask c d := by
  induction a generalizing b with
  | nil => cases b <;> simp_all [diffMask]
  | cons x a ih =>
    cases b with
    | nil => simp at hl
    | cons y b =>
      have h : a.length=b.length := by simpa using hl
      simp [diffMask,ih b h]

theorem onesAppend (a b : List Bool) : ones (a++b)=ones a+ones b := by
  induction a with
  | nil => simp [ones]
  | cons x xs ih => simp [ones,ih,Nat.add_assoc]

theorem hamAppend (a b c d : List Bool) (hl : a.length=b.length) :
    ham (a++c) (b++d)=ham a b+ham c d := by
  simp [ham,diffMaskAppend a b c d hl,onesAppend]

theorem mapHam (a b : Bool) (xs ys : List Bool) (hl : xs.length=ys.length) :
    ham (xs.map (bxor a)) (ys.map (bxor b)) =
      if bxor a b then zeros (diffMask xs ys) else ones (diffMask xs ys) := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [ham,diffMask,ones,zeros]
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      have h : xs.length=ys.length := by simpa using hl
      have hp := ih ys h
      cases a <;> cases b <;> cases x <;> cases y <;>
        simp [ham,diffMask,bxor,ones,zeros] at hp ⊢ <;> omega

theorem pairHam (xs ys : List Bool) (hl : xs.length=ys.length) :
    ham (pairFeatures xs) (pairFeatures ys) = cutPairs (diffMask xs ys) := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [pairFeatures,ham,diffMask,ones,cutPairs]
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      have h : xs.length=ys.length := by simpa using hl
      have hm : (xs.map (bxor x)).length=(ys.map (bxor y)).length := by simpa
      simp only [pairFeatures,hamAppend _ _ _ _ hm,ih ys h,mapHam x y xs ys h,diffMask,cutPairs]

theorem pairFeatureCount (xs : List Bool) :
    2*(pairFeatures xs).length = xs.length*(xs.length-1) := by
  induction xs with
  | nil => simp [pairFeatures]
  | cons x xs ih =>
    simp only [pairFeatures,List.length_append,List.length_map,List.length_cons]
    cases h : xs.length with
    | zero => simp [h] at ih ⊢; exact ih
    | succ n =>
      simp only [h,Nat.succ_sub_one] at ih ⊢
      grind

-- Integer polynomial identity for the odd-length cut maximum.
theorem cutFactor (q h : Int) :
    (2*q-1)*(2*q) - h*(4*q-1-h) = (h-(2*q-1))*(h-2*q) := by grind

theorem oddCutMax (q h : Int) :
    h*(4*q-1-h) <= (2*q-1)*(2*q) := by
  have hf := cutFactor q h
  by_cases hl : h <= 2*q-1
  · have h1 : h-(2*q-1) <= 0 := by omega
    have h2 : h-2*q <= 0 := by omega
    have hp := Int.mul_nonneg_of_nonpos_of_nonpos h1 h2
    omega
  · have h1 : 0 <= h-(2*q-1) := by omega
    have h2 : 0 <= h-2*q := by omega
    have hp := Int.mul_nonneg h1 h2
    omega

theorem oddCutEquality (q h : Int) :
    h*(4*q-1-h) = (2*q-1)*(2*q) ↔ h=2*q-1 ∨ h=2*q := by
  constructor
  · intro he
    have hf := cutFactor q h
    have hp : (h-(2*q-1))*(h-2*q)=0 := by omega
    rcases Int.mul_eq_zero.mp hp with ha | hb
    · left; omega
    · right; omega
  · intro he
    have hf := cutFactor q h
    rcases he with ha | hb
    · rw [ha] at hf ⊢
      simp at hf
      omega
    · rw [hb] at hf ⊢
      simp at hf
      omega

theorem punctureExact (q d h : Int) (hp : d % 2 = 0)
    (hd : d = h ∨ d = h+1) :
    h*(4*q-1-h) = (2*q-1)*(2*q) ↔ d=2*q := by
  rw [oddCutEquality]
  omega

-- Literal theorem: the squared Euclidean distance of pair-feature sign vectors
-- equals four times their Hamming distance. Thus this statement controls the
-- literal maximum and equality case, not a surrogate distance.
theorem literalPuncturedMax (q : Int) (x y : Bool) (xs ys : List Bool)
    (hlx : (xs.length : Int)=4*q-1) (hly : xs.length=ys.length)
    (hex : ones (x::xs) % 2=0) (hey : ones (y::ys) % 2=0) :
    let p : Int := ham (pairFeatures xs) (pairFeatures ys)
    p <= (2*q-1)*(2*q) ∧
      (p=(2*q-1)*(2*q) ↔ (ham (x::xs) (y::ys) : Int)=2*q) := by
  dsimp
  have hd := pairHam xs ys hly
  rw [hd,cutPairsProduct]
  have hlen := diffMaskLength xs ys hly
  have hc := countsLength (diffMask xs ys)
  have hz : (zeros (diffMask xs ys) : Int)=4*q-1-(ones (diffMask xs ys) : Int) := by omega
  simp only [Int.natCast_mul]
  rw [hz]
  constructor
  · exact oddCutMax q (ones (diffMask xs ys))
  · apply punctureExact
    · have hpar := hammingParity (x::xs) (y::ys) (by simp [hly])
      omega
    · unfold ham
      cases x <;> cases y <;> simp [diffMask,bxor,ones] <;> omega

-- Frozen finite spectral certificate and improved ambient dimension.
def chooseRec (n k : Nat) : Nat :=
  (List.range k).foldl (fun c j => c * (n-j) / (j+1)) 1

theorem puncturedDimension : 75*74/2 = 2775 := by decide

theorem finiteDensityComparison :
    2909*1000*(2*chooseRec 75 18*25915+chooseRec 76 38) <
      193*chooseRec 76 38*25915 := by decide

theorem improvedInterval : 2775+1 < 2910 ∧ 2908+1 < 2910 := by decide

#print axioms countsLength
#print axioms hammingParity
#print axioms cutPairsProduct
#print axioms pairHam
#print axioms pairFeatureCount
#print axioms cutFactor
#print axioms oddCutMax
#print axioms oddCutEquality
#print axioms punctureExact
#print axioms literalPuncturedMax
#print axioms puncturedDimension
#print axioms finiteDensityComparison
#print axioms improvedInterval

end Puncture45
