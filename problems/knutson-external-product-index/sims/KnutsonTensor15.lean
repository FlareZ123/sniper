import Std

/-! Primitive-target tensor index lemma.  All coordinate arithmetic is
unbounded. The ambient lattices are represented by integer coordinates;
F and G are basis embeddings of the two image lattices, and T is their
injective tensor embedding. The manuscript proves existence of these
embeddings by the standard free-subgroup theorem over Z. -/
namespace KnutsonTensor15

def listGcd : List Nat → Nat
  | [] => 0
  | x :: xs => Nat.gcd x (listGcd xs)

theorem dvd_listGcd_iff (d : Nat) (xs : List Nat) :
    d ∣ listGcd xs ↔ ∀ x ∈ xs, d ∣ x := by
  induction xs with
  | nil => simp [listGcd]
  | cons x xs ih => simp [listGcd, Nat.dvd_gcd_iff, ih]

theorem listGcd_scale (a : Nat) (xs : List Nat) :
    listGcd (xs.map (fun x => a*x)) = a*listGcd xs := by
  induction xs with
  | nil => simp [listGcd]
  | cons x xs ih => simp [listGcd, ih, Nat.gcd_mul_left]

theorem scaled_dvd (d a : Nat) (xs : List Nat) (hg : listGcd xs = 1)
    (h : ∀ x ∈ xs, d ∣ a*x) : d ∣ a := by
  have hh : d ∣ listGcd (xs.map (fun x => a*x)) := by
    apply (dvd_listGcd_iff _ _).mpr
    intro x hx
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
    exact h y hy
  rwa [listGcd_scale, hg, Nat.mul_one] at hh

def content {n : Nat} (u : Fin n → Int) : Nat :=
  listGcd (List.ofFn fun i => (u i).natAbs)

theorem dvd_content_iff {n d : Nat} (u : Fin n → Int) :
    d ∣ content u ↔ ∀ i, (d : Int) ∣ u i := by
  rw [content, dvd_listGcd_iff]
  constructor
  · intro h i
    apply Int.natAbs_dvd_natAbs.mp
    simpa using h (u i).natAbs (List.mem_ofFn.mpr ⟨i, rfl⟩)
  · intro h x hx
    obtain ⟨i, hi⟩ := List.mem_ofFn.mp hx
    rw [← hi]
    simpa using Int.natAbs_dvd_natAbs.mpr (h i)

def scale {I : Type} (a : Int) (u : I → Int) : I → Int :=
  fun i => a*u i

def pure {I J : Type} (u : I → Int) (v : J → Int) : I × J → Int :=
  fun ij => u ij.1 * v ij.2

def homogeneous {I J : Type} (F : (I → Int) → (J → Int)) : Prop :=
  ∀ a u, F (scale a u) = scale a (F u)

-- Given any integral homogeneous map, a target with a coordinate 1,
-- and a least positive integral multiple in its image, EVERY chosen
-- coordinate preimage of that multiple is primitive.
theorem minimum_primitive {a m : Nat}
    (F : (Fin a → Int) → (Fin m → Int)) (hf : homogeneous F)
    (r : Fin m → Int) (j : Fin m) (hr : r j = 1)
    (k : Nat) (hk : 0 < k) (u : Fin a → Int)
    (hu : F u = scale (k : Int) r)
    (hmin : ∀ q : Nat, 0 < q → (∃ w, F w = scale (q : Int) r) → k ≤ q) :
    content u = 1 := by
  let d := content u
  have hd : ∀ i, (d : Int) ∣ u i :=
    (dvd_content_iff u).mp (Nat.dvd_refl d)
  let w : Fin a → Int := fun i => u i / (d : Int)
  have huw : scale (d : Int) w = u := by
    funext i
    exact Int.mul_ediv_cancel' (hd i)
  have he : scale (d : Int) (F w) = scale (k : Int) r := by
    rw [← hf, huw, hu]
  have h0 := congrFun he j
  change (d : Int)*F w j = (k : Int)*r j at h0
  rw [hr, Int.mul_one] at h0
  have hdk : d ∣ k := Int.natCast_dvd_natCast.mp ⟨F w j, h0.symm⟩
  have hdpos : 0 < d := by
    obtain ⟨t, ht⟩ := hdk
    by_cases hz : d = 0
    · simp [hz] at ht
      omega
    · omega
  have hdle : d ≤ k := Nat.le_of_dvd hk hdk
  have hqpos : 0 < k/d := Nat.div_pos hdle hdpos
  have hkd : (d : Int)*((k/d : Nat) : Int) = (k : Int) := by
    rw [← Int.natCast_mul, Nat.mul_comm, Nat.div_mul_cancel hdk]
  have hw : F w = scale ((k/d : Nat) : Int) r := by
    funext i
    apply Int.eq_of_mul_eq_mul_left (a := (d : Int)) (by omega)
    have hi := congrFun he i
    change (d : Int)*F w i = (k : Int)*r i at hi
    change (d : Int)*F w i = (d : Int)*(((k/d : Nat) : Int)*r i)
    rw [hi, ← Int.mul_assoc, hkd]
  have hbound := hmin (k/d) hqpos ⟨w, hw⟩
  change d = 1
  by_cases hdgt : 1 < d
  · have hlt := Nat.div_lt_self hk hdgt
    omega
  · omega

-- In primitive coordinates, no scalar product can hide any factor of
-- the product index. This is valid for signed integer coefficients.
theorem tensor_divides {a b : Nat} (u : Fin a → Int) (v : Fin b → Int)
    (hu : content u = 1) (hv : content v = 1) (d n : Nat)
    (h : ∀ i j, (d : Int) ∣ (n : Int)*u i*v j) : d ∣ n := by
  have h1 : ∀ i, d ∣ n*(u i).natAbs := by
    intro i
    apply scaled_dvd d (n*(u i).natAbs) (List.ofFn fun j => (v j).natAbs) hv
    intro x hx
    obtain ⟨j, hj⟩ := List.mem_ofFn.mp hx
    rw [← hj]
    simpa [Int.natAbs_mul] using Int.natAbs_dvd_natAbs.mpr (h i j)
  apply scaled_dvd d n (List.ofFn fun i => (u i).natAbs) hu
  intro x hx
  obtain ⟨i, hi⟩ := List.mem_ofFn.mp hx
  rw [← hi]
  exact h1 i

-- Full abstract lattice-coordinate theorem: the positive feasible
-- multipliers of the tensor image are exactly multiples of k*l.
theorem exact_tensor_index {a b m n : Nat}
    (F : (Fin a → Int) → (Fin m → Int))
    (G : (Fin b → Int) → (Fin n → Int))
    (T : (Fin a × Fin b → Int) → (Fin m × Fin n → Int))
    (hf : homogeneous F) (hg : homogeneous G) (ht : homogeneous T)
    (hinj : Function.Injective T)
    (hpure : ∀ u v, T (pure u v) = pure (F u) (G v))
    (r : Fin m → Int) (s : Fin n → Int)
    (i0 : Fin m) (j0 : Fin n) (hr : r i0 = 1) (hs : s j0 = 1)
    (k l : Nat) (hk : 0 < k) (hl : 0 < l)
    (u : Fin a → Int) (v : Fin b → Int)
    (hu : F u = scale (k : Int) r) (hv : G v = scale (l : Int) s)
    (hminF : ∀ q : Nat, 0 < q → (∃ w, F w = scale (q : Int) r) → k ≤ q)
    (hminG : ∀ q : Nat, 0 < q → (∃ w, G w = scale (q : Int) s) → l ≤ q)
    (q : Nat) :
    (∃ z, T z = scale (q : Int) (pure r s)) ↔ k*l ∣ q := by
  have hbase : T (pure u v) = scale ((k*l : Nat) : Int) (pure r s) := by
    rw [hpure, hu, hv]
    funext ij
    simp [pure, scale, Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
  constructor
  · intro ⟨z, hz⟩
    have he : scale ((k*l : Nat) : Int) z = scale (q : Int) (pure u v) := by
      apply hinj
      rw [ht, ht, hz, hbase]
      funext ij
      simp [scale, Int.mul_comm, Int.mul_left_comm, Int.mul_assoc]
    apply tensor_divides u v (minimum_primitive F hf r i0 hr k hk u hu hminF)
      (minimum_primitive G hg s j0 hs l hl v hv hminG) (k*l) q
    intro i j
    have hij := congrFun he (i,j)
    change ((k*l : Nat) : Int)*z (i,j) = (q : Int)*(u i*v j) at hij
    exact ⟨z (i,j), by simpa [Int.mul_assoc] using hij.symm⟩
  · intro ⟨c, hc⟩
    refine ⟨scale (c : Int) (pure u v), ?_⟩
    rw [ht, hbase, hc]
    funext ij
    simp [scale, Int.mul_comm, Int.mul_assoc]

#print axioms dvd_listGcd_iff
#print axioms listGcd_scale
#print axioms scaled_dvd
#print axioms dvd_content_iff
#print axioms minimum_primitive
#print axioms tensor_divides
#print axioms exact_tensor_index
end KnutsonTensor15
