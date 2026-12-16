import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace PalisIntegerTransfer42

-- A finite additive map preserves every collision, and cannot increase the
-- number of distinct subset sums. No field or real-number axioms required.
def subsums {A : Type} [Add A] [OfNat A 0] : List A → List A
  | [] => [0]
  | x :: xs => subsums xs ++ (subsums xs).map (x + ·)

theorem image_subsums {A : Type} [Add A] [OfNat A 0]
    (f : A → Int) (hzero : f 0 = 0)
    (hadd : ∀ a b, f (a + b) = f a + f b) (xs : List A) :
    (subsums xs).map f = subsums (xs.map f) := by
  induction xs with
  | nil => simp [subsums, hzero]
  | cons a xs ih =>
    simp [subsums, List.map_append, List.map_map, Function.comp_def, hadd, ← ih]

theorem compression_bound {A : Type} [Add A] [OfNat A 0]
    (f : A → Int) (hzero : f 0 = 0)
    (hadd : ∀ a b, f (a + b) = f a + f b)
    (word reps : List A) (out : List Int)
    (cover : ∀ x ∈ subsums word, x ∈ reps)
    (hout : ∀ z ∈ out, z ∈ subsums (word.map f))
    (hn : out.Nodup) : out.length ≤ reps.length := by
  have hh : out ⊆ reps.map f := by
    intro z hz
    have h := hout z hz
    rw [← image_subsums f hzero hadd word] at h
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp h
    exact List.mem_map.mpr ⟨x, cover x hx, rfl⟩
  simpa using hn.length_le_of_subset hh

-- Check strict lower/upper ratio bounds after each positive integer removal.
-- R is the current residual width numerator, with denominator Q-1.
def checkRatios (Q al ad bl bd : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | R, x :: xs =>
    let used := (Q-1)*x
    let R' := R-used
    (decide (0 < x ∧ used < R ∧ al*R < ad*R' ∧ bd*R' < bl*R)) &&
      checkRatios Q al ad bl bd R' xs

def checkWord (Q al ad bl bd : Nat) (xs : List Nat) : Bool :=
  decide (1 < Q ∧ 0 < xs.sum) && checkRatios Q al ad bl bd (Q*xs.sum) xs

-- Lucas traces of x^2-x-1. The recurrence follows from the polynomial.
def lucasPair : Nat → Nat × Nat
  | 0 => (2,1)
  | n+1 => let (a,b) := lucasPair n; (b,a+b)
def lucas (n : Nat) : Nat := (lucasPair n).1

def goldenWord1 : List Nat := (List.range 18).map (fun j => lucas (44-2*j))
def goldenWord2 : List Nat := (List.range 12).map (fun j => lucas (44-3*j))

theorem golden_integer_period :
    lucas 36 = 33385282 ∧ 32278353 < lucas 36 ∧
    checkWord (lucas 36) 3819 10000 3820 10000 goldenWord1 = true ∧
    checkWord (lucas 36) 2360 10000 2361 10000 goldenWord2 = true := by decide

-- Newton traces of x^4-x^3-2x^2-2x-1, s0=4,s1=1,s2=5,s3=13.
def quarticState : Nat → Nat × Nat × Nat × Nat
  | 0 => (4,1,5,13)
  | n+1 => let (a,b,c,d) := quarticState n; (b,c,d,a+2*b+2*c+d)
def quartic (n : Nat) : Nat := (quarticState n).1

def quarticWord1 : List Nat := (List.range 242).map (fun j => quartic (248-j))
def quarticWord2 : List Nat := (List.range 121).map (fun j => quartic (248-2*j))

theorem quartic_integer_period :
    quartic 242 = 19497620215351392425047161274471574992581565046114858189454694331945097530768973104822405 ∧
    19471499062240493831828215606204626478118450707894520485755760478141522103370930247271210 < quartic 242 ∧
    checkWord (quartic 242) 4316 10000 4318 10000 quarticWord1 = true ∧
    checkWord (quartic 242) 1863 10000 1865 10000 quarticWord2 = true := by decide

#print axioms image_subsums
#print axioms compression_bound
#print axioms golden_integer_period
#print axioms quartic_integer_period

end PalisIntegerTransfer42
