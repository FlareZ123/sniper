import Std

set_option warningAsError true
namespace Tensor24

/-- A table denotes its attainable states, not multiplicities. -/
def SameStates {S : Type} (x y : List S) : Prop :=
  ∀ s, s ∈ x ↔ s ∈ y

def combine {A B C : Type} (f : A → B → C) (x : List A) (y : List B) : List C :=
  x.flatMap fun a => y.map fun b => f a b

theorem combine_mem {A B C : Type} (f : A → B → C) (x : List A) (y : List B) (z : C) :
    z ∈ combine f x y ↔ ∃ a ∈ x, ∃ b ∈ y, f a b = z := by
  simp [combine, List.mem_flatMap, List.mem_map]

/-- Exact-state deduplication is sound under any subsequent joint operation. -/
theorem combine_congr {A B C : Type} (f : A → B → C)
    {x x' : List A} {y y' : List B} (hx : SameStates x x') (hy : SameStates y y') :
    SameStates (combine f x y) (combine f x' y') := by
  intro z
  simp only [combine_mem]
  constructor
  · rintro ⟨a, ha, b, hb, h⟩
    exact ⟨a, (hx a).mp ha, b, (hy b).mp hb, h⟩
  · rintro ⟨a, ha, b, hb, h⟩
    exact ⟨a, (hx a).mpr ha, b, (hy b).mpr hb, h⟩

/-- Unary elimination and pruning of a state table respect the same quotient. -/
theorem map_congr {A B : Type} (f : A → B) {x x' : List A} (hx : SameStates x x') :
    SameStates (x.map f) (x'.map f) := by
  intro z
  simp only [List.mem_map]
  constructor
  · rintro ⟨a, h, ha⟩; exact ⟨a, (hx a).mp h, ha⟩
  · rintro ⟨a, h, ha⟩; exact ⟨a, (hx a).mpr h, ha⟩

theorem filter_congr {A : Type} (f : A → Bool) {x x' : List A} (hx : SameStates x x') :
    SameStates (x.filter f) (x'.filter f) := by
  intro z
  simp only [List.mem_filter]
  exact and_congr (hx z) Iff.rfl

/-- Streaming chunks may repeat states but do not change the attainable image. -/
theorem chunk_combine {A B C : Type} (f : A → B → C)
    (chunks : List (List A)) (ys : List B) :
    SameStates (combine f chunks.flatten ys)
      (chunks.flatMap fun xs => combine f xs ys) := by
  intro z
  simp only [combine_mem, List.mem_flatMap, List.mem_flatten]
  constructor
  · rintro ⟨a, ⟨xs, hxs, ha⟩, b, hb, h⟩
    exact ⟨xs, hxs, a, ha, b, hb, h⟩
  · rintro ⟨xs, hxs, a, ha, b, hb, h⟩
    exact ⟨a, ⟨xs, hxs, ha⟩, b, hb, h⟩

/-- A chunked table with exactly the same union of states can replace the
    unbounded table in an arbitrary later binary join. -/
theorem chunk_quotient {A B C : Type} (f : A → B → C)
    (xs : List A) (chunks : List (List A)) (ys : List B)
    (h : SameStates xs chunks.flatten) :
    SameStates (combine f xs ys) (chunks.flatMap fun zs => combine f zs ys) := by
  intro z
  exact (combine_congr f h (fun _ => Iff.rfl) z).trans (chunk_combine f chunks ys z)

/-- The state includes the number of underlying sites. -/
abbrev Sized (A : Type) := Nat × A

def joinSized {A B C : Type} (f : A → B → C) (a : Sized A) (b : Sized B) : Sized C :=
  (a.1+b.1, f a.2 b.2)

theorem join_sized_budget {A B C : Type} (f : A → B → C) (a : Sized A) (b : Sized B) :
    (joinSized f a b).1 = a.1+b.1 := rfl

/-- A tensor is evaluated at fixed boundary occupancy; eliminate one bit. -/
def sumBit (f : Bool → Nat) : Nat := f false + f true

theorem pullout (x : Nat) (f : Bool → Nat) :
    sumBit (fun i => x * f i) = x * sumBit f := by
  simp [sumBit, Nat.mul_add]

theorem pullout_right (x : Nat) (f : Bool → Nat) :
    sumBit (fun i => f i * x) = sumBit f * x := by
  simp [sumBit, Nat.add_mul]

/-- Summing over two independent boundary bits commutes. -/
theorem swap_bits (f : Bool → Bool → Nat) :
    sumBit (fun i => sumBit (f i)) = sumBit (fun j => sumBit (fun i => f i j)) := by
  simp only [sumBit]
  ac_rfl

def tensorProduct (xs : List (Bool → Nat)) (b : Bool) : Nat := (xs.map (fun x => x b)).prod

theorem tensorProduct_append (xs ys : List (Bool → Nat)) (b : Bool) :
    tensorProduct (xs ++ ys) b = tensorProduct xs b * tensorProduct ys b := by
  simp [tensorProduct, List.prod_append]

/-- This is the numerical identity used at every factor-elimination step:
    factors independent of the eliminated variable are retained outside. -/
theorem eliminate_factor (xs : List (Bool → Nat)) (outside : Nat) :
    sumBit (fun b => tensorProduct xs b * outside) =
      sumBit (tensorProduct xs) * outside := pullout_right _ _

/-- No future disjoint decoration can repair a deficit exceeding n-alpha. -/
theorem degree_loss_prune (n alpha size degree rest : Nat)
    (_hn : alpha ≤ n) (_hs : size ≤ n) (_hd : degree ≤ size)
    (bad : n-alpha < size-degree) (hr : rest ≤ n-size) :
    degree+rest < alpha := by omega

/-- A minimum-size requirement on untouched factors safely caps the current
    table.  This uses only the additive, disjoint-site interpretation. -/
theorem budget_prune (n current outside required : Nat)
    (h : current+outside ≤ n) (hr : required ≤ outside) :
    current ≤ n-required := by omega

/-- A connected min-degree-three kernel with cycle rank k has at most
    2(k-1) vertices, via 3v ≤ 2e and e=v+k-1. -/
theorem kernel_order_bound (v e k : Nat) (hk : 1 ≤ k)
    (he : e+1=v+k) (hd : 3*v ≤ 2*e) : v ≤ 2*(k-1) := by omega

/-- Positive row rescaling multiplies the cross numerator by a positive
    product and therefore cannot alter the Routh pivot sign. -/
theorem scaled_cross (a0 a1 b0 b1 s t : Int) :
    (t*b0)*(s*a1)-(s*a0)*(t*b1) = (s*t)*(b0*a1-a0*b1) := by
  rw [Int.mul_sub]
  congr 1 <;> ac_rfl

theorem scaled_cross_pos (a0 a1 b0 b1 s t : Int)
    (hs : 0 < s) (ht : 0 < t) (h : 0 < b0*a1-a0*b1) :
    0 < (t*b0)*(s*a1)-(s*a0)*(t*b1) := by
  rw [scaled_cross]
  exact Int.mul_pos (Int.mul_pos hs ht) h

#print axioms combine_mem
#print axioms combine_congr
#print axioms map_congr
#print axioms filter_congr
#print axioms chunk_combine
#print axioms chunk_quotient
#print axioms join_sized_budget
#print axioms pullout
#print axioms pullout_right
#print axioms swap_bits
#print axioms tensorProduct_append
#print axioms eliminate_factor
#print axioms degree_loss_prune
#print axioms budget_prune
#print axioms kernel_order_bound
#print axioms scaled_cross
#print axioms scaled_cross_pos
end Tensor24
