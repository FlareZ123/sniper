import Std
namespace TriangularFiber64

/-- Downward closure transfers a coordinatewise-smaller index into the same ideal. -/
theorem downset_transfer (I : Nat -> Nat -> Prop)
    (down : forall a b c e, I a b -> c <= a -> e <= b -> I c e)
    {a b c e : Nat} (h : I a b) (hc : c <= a) (he : e <= b) : I c e :=
  down a b c e h hc he

/-- If row lengths are nonincreasing, activated rows form a prefix. -/
theorem active_prefix (m : Nat -> Nat) (dec : forall i j, i <= j -> m j <= m i)
    (threshold i j : Nat) (hij : i <= j) (ha : threshold <= m j) :
    threshold <= m i := Nat.le_trans ha (dec i j hij)

/-- Suffix combinations in the triangular basis cannot enlarge a nested fiber. -/
theorem suffix_fiber (m : Nat -> Nat) (dec : forall i j, i <= j -> m j <= m i)
    {i j k : Nat} (hij : i <= j) (hk : k <= m j) : k <= m i :=
  Nat.le_trans hk (dec i j hij)

/-- Each activated row pays the activation threshold from its actual length. -/
theorem activated_count (ms : List Nat) (r : Nat) :
    (ms.filter (fun m => r <= m)).length * r <= ms.sum := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    by_cases h : r <= m
    · simp [h, Nat.add_mul]
      omega
    · simp [h]
      omega

/-- In a planar local slice, large active rank pays the whole transverse interval. -/
theorem planar_volume (k R M : Nat) (hk : k <= R*R) (hm : R*R <= M) : k <= M :=
  Nat.le_trans hk hm

/-- Low-band planar budget R^2 <= kappa. -/
theorem planar_low (N R kappa : Nat) (h : R*R <= kappa) :
    N * (R*R) <= N*kappa := Nat.mul_le_mul_left N h

/-- High-band charge N R is bounded by the sharp N kappa budget. -/
theorem high_charge (N R kappa : Nat) (h : R <= kappa) :
    N*R <= N*kappa := Nat.mul_le_mul_left N h

#print axioms downset_transfer
#print axioms active_prefix
#print axioms suffix_fiber
#print axioms activated_count
#print axioms planar_volume
#print axioms planar_low
#print axioms high_charge
end TriangularFiber64
