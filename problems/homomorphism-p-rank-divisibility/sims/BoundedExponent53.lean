import Std

/-! Core checks for the bounded-exponent coprime-image construction.
The induced finite-group extensions and counting correspondence are analytic;
this file checks their exponent arithmetic and pairwise independence logic. -/
namespace BoundedExponent53

/-- The order bound on a cyclic obstruction can be replaced by an exponent bound. -/
def kernelDegree (s a b : Nat) : Nat := s - a + b + 1

theorem kernel_degree_bounds {s a b : Nat} (hba : b < a) (has : a <= s) :
    b < kernelDegree s a b /\ kernelDegree s a b <= s /\
      a + (kernelDegree s a b - b) = s + 1 := by
  unfold kernelDegree
  omega

theorem lift_order (q s a b : Nat) (hba : b < a) (has : a <= s) :
    q ^ a * q ^ (kernelDegree s a b - b) = q ^ (s + 1) := by
  rw [<- Nat.pow_add, (kernel_degree_bounds hba has).2.2]

theorem lift_order_too_large (q s a b : Nat) (hq : 1 < q)
    (hba : b < a) (has : a <= s) :
    q ^ s < q ^ a * q ^ (kernelDegree s a b - b) := by
  rw [lift_order q s a b hba has, Nat.pow_succ]
  have hp : 0 < q ^ s := Nat.pow_pos (by omega)
  simpa using Nat.mul_lt_mul_of_pos_left hq hp

/-- The splitting lift of a subgroup of order q^d uses an integral exponent. -/
theorem splitting_exponent (q a b d : Nat) (hdb : d <= b) (hba : b < a) :
    q ^ d * q ^ (a - d) = q ^ a /\
    q ^ d * q ^ (b - d) = q ^ b := by
  constructor <;> rw [<- Nat.pow_add] <;> congr 1 <;> omega

/-- A generator of a cyclic group has a lift whose obstruction exponent
has exactly the prescribed q-power divisibility, expressed without valuations. -/
theorem obstruction_exponent (q a b u v : Nat) (hq : 1 < q)
    (hba : b < a) (hu : Nat.Coprime q u) :
    q ^ b ∣ q ^ b * u + q ^ a * v /\
    ¬ q ^ (b + 1) ∣ q ^ b * u + q ^ a * v := by
  have ha : a = b + (a - b) := by omega
  have hpos : 0 < q ^ b := Nat.pow_pos (by omega)
  have hfactor : q ^ b * u + q ^ a * v = q ^ b * (u + q ^ (a - b) * v) := by
    have hpow : q ^ a = q ^ b * q ^ (a - b) := calc
      q ^ a = q ^ (b + (a - b)) := congrArg (fun x => q ^ x) ha
      _ = q ^ b * q ^ (a - b) := Nat.pow_add ..
    rw [hpow, Nat.mul_add, Nat.mul_assoc]
  constructor
  · rw [hfactor]
    exact Nat.dvd_mul_right _ _
  · intro hd
    rw [hfactor, Nat.pow_succ] at hd
    have hdiv : q ∣ u + q ^ (a - b) * v := Nat.dvd_of_mul_dvd_mul_left hpos hd
    have hqpow : q ∣ q ^ (a - b) := by simpa using Nat.pow_dvd_pow q (show 1 <= a - b by omega)
    have hqv : q ∣ q ^ (a - b) * v := Nat.dvd_trans hqpow (Nat.dvd_mul_right _ _)
    have hqu : q ∣ u := by
      simpa using Nat.dvd_sub hdiv hqv
    have hqone : q ∣ 1 := by
      have hg := Nat.dvd_gcd (Nat.dvd_refl q) hqu
      simpa [Nat.coprime_iff_gcd_eq_one.mp hu] using hg
    have := Nat.dvd_one.mp hqone
    omega

/-- Abstract power-law bridge: an exponent-E quotient and exponent-E kernel
force exponent E^2, without requiring the extension to split. -/
theorem extension_power_bound {H T : Type} (powerH : H -> Nat -> H)
    (powerT : T -> Nat -> T) (oneH : H) (oneT : T) (pi : H -> T) (E : Nat)
    (hmap : ∀ x n, pi (powerH x n) = powerT (pi x) n)
    (hpow : ∀ x n m, powerH (powerH x n) m = powerH x (n*m))
    (hquot : ∀ t, powerT t E = oneT)
    (hker : ∀ x, pi x = oneT -> powerH x E = oneH) :
    ∀ x, powerH x (E*E) = oneH := by
  intro x
  rw [<- hpow]
  apply hker
  rw [hmap, hquot]

/-- Pairwise compatibility exactly means each prime appears in at most one
coordinate support. This statement does not assume that supports are nonempty. -/
theorem pairwise_support_iff {I Q : Type} (support : I -> Q -> Prop) :
    (∀ i j, i ≠ j -> ∀ q, support i q -> ¬ support j q) ↔
    (∀ q i j, support i q -> support j q -> i = j) := by
  constructor
  · intro h q i j hi hj
    exact Classical.byContradiction (fun hn => h i j hn q hi hj)
  · intro h i j hn q hi hj
    exact hn (h q i j hi hj)

/-- Pairwise lifts can be chosen independently, because the pullback only
requires agreement of each lift with a prescribed base tuple. -/
theorem pair_lift_choice {I : Type} (L : I -> I -> Type)
    (Good : ∀ i j, L i j -> Prop) :
    (∀ i j, i ≠ j -> ∃ l, Good i j l) ↔
    (∃ f : ∀ i j, i ≠ j -> L i j, ∀ i j h, Good i j (f i j h)) := by
  constructor
  · intro h
    exact ⟨fun i j hij => Classical.choose (h i j hij),
      fun i j hij => Classical.choose_spec (h i j hij)⟩
  · rintro ⟨f, hf⟩ i j hij
    exact ⟨f i j hij, hf i j hij⟩

/-- For q-group targets, the coprime-image condition leaves the all-trivial
choice plus one nontrivial coordinate. Counts include the trivial choice. -/
def oneActiveCount : List Nat -> Nat
  | [] => 1
  | h :: hs => (h - 1) + oneActiveCount hs

theorem one_active_count (hs : List Nat) :
    oneActiveCount hs = 1 + (hs.map fun h => h - 1).sum := by
  induction hs with
  | nil => rfl
  | cons h hs ih => simp [oneActiveCount, ih, Nat.add_left_comm]

theorem one_active_repeated (h n : Nat) :
    oneActiveCount (List.replicate n h) = 1 + n * (h - 1) := by
  induction n with
  | zero => simp [oneActiveCount]
  | succ n ih =>
    rw [List.replicate_succ, oneActiveCount, ih, Nat.succ_mul]
    omega

/-- Direct powers of a fixed Frobenius kernel do not enlarge its exponent;
this is the corresponding exact count polynomial. -/
theorem fixed_kernel_count (m b r n : Nat) :
    1 + b * (m ^ r) ^ n = 1 + b * m ^ (r*n) := by rw [Nat.pow_mul]

/-- Pointwise sum in an integer vector space; use any coordinate type. -/
def vectorSum {I : Type} (xs : List (I -> Int)) : I -> Int :=
  fun i => (xs.map (fun v => v i)).sum

theorem vector_sum_closed {I : Type} (C : (I -> Int) -> Prop)
    (hzero : C (fun _ => 0))
    (hadd : ∀ v w, C v -> C w -> C (fun i => v i + w i))
    (xs : List (I -> Int)) (hxs : ∀ v, v ∈ xs -> C v) : C (vectorSum xs) := by
  induction xs with
  | nil => exact hzero
  | cons v vs ih =>
    have hv : C v := hxs v (by simp)
    have hvs : C (vectorSum vs) := ih (fun w hw => hxs w (by simp [hw]))
    exact hadd v (vectorSum vs) hv hvs

/-- Triangular inversion for simultaneous hom-count offsets: an additive
subgroup containing all hom offsets contains every epimorphism vector.
The list of proper images may repeat a type, so multiplicities are retained. -/
theorem triangular_vector_generation {I T : Type}
    (size : T -> Nat) (epi hom : T -> I -> Int) (proper : T -> List T)
    (C : (I -> Int) -> Prop)
    (hzero : C (fun _ => 0))
    (hadd : ∀ v w, C v -> C w -> C (fun i => v i + w i))
    (hsub : ∀ v w, C v -> C w -> C (fun i => v i - w i))
    (hsize : ∀ t u, u ∈ proper t -> size u < size t)
    (hhom : ∀ t, C (hom t))
    (hdec : ∀ t i, hom t i = epi t i + vectorSum ((proper t).map epi) i) :
    ∀ t, C (epi t) := by
  have key : ∀ n, ∀ t, size t = n -> C (epi t) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro t ht
      have hp : C (vectorSum ((proper t).map epi)) := by
        apply vector_sum_closed C hzero hadd
        intro v hv
        obtain ⟨u, hu, he⟩ := List.mem_map.mp hv
        rw [<- he]
        exact ih (size u) (by rw [<- ht]; exact hsize t u hu) u rfl
      have h := hsub (hom t) (vectorSum ((proper t).map epi)) (hhom t) hp
      have heq : (fun i => hom t i - vectorSum ((proper t).map epi) i) = epi t := by
        funext i
        rw [hdec t i, Int.add_sub_cancel]
      rwa [heq] at h
  intro t
  exact key (size t) t rfl

#print axioms kernel_degree_bounds
#print axioms lift_order
#print axioms lift_order_too_large
#print axioms splitting_exponent
#print axioms obstruction_exponent
#print axioms extension_power_bound
#print axioms pairwise_support_iff
#print axioms pair_lift_choice
#print axioms one_active_count
#print axioms one_active_repeated
#print axioms fixed_kernel_count
#print axioms vector_sum_closed
#print axioms triangular_vector_generation

end BoundedExponent53
