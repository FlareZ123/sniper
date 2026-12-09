import Std

namespace StarCounter10

-- The literal four bit-sliced counters in A42's choices routine.
structure Counter where
  one : Bool
  two : Bool
  four : Bool
  eight : Bool

def bval (b : Bool) : Nat := if b then 1 else 0

def value (c : Counter) : Nat :=
  bval c.one + 2*bval c.two + 4*bval c.four + 8*bval c.eight

def zero : Counter := ⟨false,false,false,false⟩

def add (c : Counter) (t : Bool) : Counter :=
  let carry := c.one && t
  let c2 := c.two && carry
  let c3 := c.four && c2
  ⟨c.one ^^ t, c.two ^^ carry, c.four ^^ c2, c.eight ^^ c3⟩

theorem add_spec (c : Counter) (t : Bool) :
    value (add c t) = (value c + bval t) % 16 := by
  rcases c with ⟨a,b,c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases t <;> decide

def positives (xs : List Bool) : Nat := (xs.map bval).sum

theorem positives_le (xs : List Bool) : positives xs ≤ xs.length := by
  induction xs with
  | nil => simp [positives]
  | cons x xs ih => cases x <;> simp [positives,bval] at * <;> omega

def count (xs : List Bool) : Counter := xs.foldl add zero

theorem fold_value (xs : List Bool) (c : Counter) :
    value (xs.foldl add c) = (value c + positives xs) % 16 := by
  induction xs generalizing c with
  | nil =>
    rcases c with ⟨a,b,c,d⟩
    cases a <;> cases b <;> cases c <;> cases d <;> decide
  | cons x xs ih =>
    simp only [List.foldl_cons, ih, add_spec, positives, List.map_cons, List.sum_cons]
    omega

theorem count_exact (xs : List Bool) (h : xs.length < 16) : value (count xs) = positives xs := by
  have h' := positives_le xs
  unfold count
  rw [fold_value]
  change (0 + positives xs) % 16 = positives xs
  omega

-- A bit-mask is a family of Boolean predicates on candidate values.
abbrev Mask := Nat → Bool
structure Sliced where
  one : Mask
  two : Mask
  four : Mask
  eight : Mask

def slice (s : Sliced) (x : Nat) : Counter := ⟨s.one x,s.two x,s.four x,s.eight x⟩

def szero : Sliced := ⟨fun _ => false, fun _ => false, fun _ => false, fun _ => false⟩

def sadd (s : Sliced) (t : Mask) : Sliced :=
  let carry := fun x => s.one x && t x
  let c2 := fun x => s.two x && carry x
  let c3 := fun x => s.four x && c2 x
  ⟨fun x => s.one x ^^ t x, fun x => s.two x ^^ carry x,
    fun x => s.four x ^^ c2 x, fun x => s.eight x ^^ c3 x⟩

theorem slice_fold (xs : List Mask) (s : Sliced) (x : Nat) :
    slice (xs.foldl sadd s) x = (xs.map (fun m => m x)).foldl add (slice s x) := by
  induction xs generalizing s with
  | nil => rfl
  | cons m xs ih => simp only [List.foldl_cons, List.map_cons, ih]; rfl

theorem sliced_exact (xs : List Mask) (x : Nat) (h : xs.length < 16) :
    value (slice (xs.foldl sadd szero) x) = positives (xs.map (fun m => m x)) := by
  rw [slice_fold]
  exact count_exact _ (by simpa using h)

-- The test at a candidate c uses the truth of B_z(c xor b(z xor v)).
-- This is exactly the partial additive extension, not an independence assumption.
def translated (m : Mask) (k : Nat) : Mask := fun c => m (c ^^^ k)

def predicates (v : Nat) (b : Nat → Nat) (ps : List (Nat × Mask)) : List Mask :=
  ps.map (fun (z,m) => translated m (b (z ^^^ v)))

theorem translated_count_exact (v c : Nat) (b : Nat → Nat)
    (ps : List (Nat × Mask)) (h : ps.length < 16) :
    value (slice ((predicates v b ps).foldl sadd szero) c) =
    positives (ps.map (fun (z,m) => m (c ^^^ b (z ^^^ v)))) := by
  rw [sliced_exact]
  · simp [predicates, translated, List.map_map, Function.comp_def]
  · simpa [predicates] using h

#print axioms add_spec
#print axioms sliced_exact
#print axioms translated_count_exact
end StarCounter10
