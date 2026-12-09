import Std

/-! Integral partition coefficient for the wreath-filter construction.
The list `partitions n` records the block count of each set partition
of n labelled elements, with its exact multiplicity.  When adding the
next element, there are k existing-block choices and one new block. -/
namespace WreathSpectrum39

def nu : Nat → Int
  | 0 => 1
  | k+1 => -(Int.ofNat (k+1)) * nu k

def extend (k : Nat) : List Nat := List.replicate k k ++ [k+1]

def total (ks : List Nat) : Int := (ks.map nu).sum

theorem replicate_sum (n : Nat) (a : Int) :
    (List.replicate n a).sum = (Int.ofNat n)*a := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, List.sum_cons, ih]
    grind

theorem extend_total (k : Nat) : total (extend k) = -(nu k) := by
  unfold total extend
  rw [List.map_append, List.sum_append, List.map_replicate, replicate_sum]
  simp [nu]
  grind

theorem step_total (ks : List Nat) :
    total (ks.flatMap extend) = -(total ks) := by
  induction ks with
  | nil => simp [total]
  | cons k ks ih =>
    unfold total
    rw [List.flatMap_cons, List.map_append, List.sum_append]
    change total (extend k) + total (ks.flatMap extend) = -total (k::ks)
    rw [extend_total, ih]
    simp [total]
    omega

def partitions : Nat → List Nat
  | 0 => [0]
  | n+1 => (partitions n).flatMap extend

theorem alternating_partition_sum (n : Nat) :
    total (partitions n) = (-1 : Int)^n := by
  induction n with
  | zero => simp [partitions,total,nu]
  | succ n ih =>
    rw [partitions, step_total, ih, Int.pow_succ]
    grind

theorem wreath_coefficient (n : Nat) (b c : Int) :
    c * b^n * total (partitions n) = c * (-b)^n := by
  rw [alternating_partition_sum]
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Int.pow_succ b, Int.pow_succ (-1), Int.pow_succ (-b)]
    grind

def ModUnit (M a : Int) : Prop := ∃ inv : Int, M ∣ a*inv-1

theorem modUnit_one (M : Int) : ModUnit M 1 := by
  exact ⟨1,0,by simp⟩

theorem modUnit_mul (M a b : Int) (ha : ModUnit M a)
    (hb : ModUnit M b) : ModUnit M (a*b) := by
  rcases ha with ⟨u,k,hk⟩
  rcases hb with ⟨v,l,hl⟩
  refine ⟨u*v,k+l+M*k*l,?_⟩
  calc
    a*b*(u*v)-1 = (a*u-1)+(b*v-1)+(a*u-1)*(b*v-1) := by grind
    _ = M*(k+l+M*k*l) := by rw [hk,hl]; grind

theorem modUnit_neg (M a : Int) (ha : ModUnit M a) : ModUnit M (-a) := by
  rcases ha with ⟨u,k,hk⟩
  exact ⟨-u,k,by grind⟩

theorem modUnit_pow (M a : Int) (ha : ModUnit M a) (n : Nat) :
    ModUnit M (a^n) := by
  induction n with
  | zero => simpa using modUnit_one M
  | succ n ih =>
    rw [Int.pow_succ]
    exact modUnit_mul M _ _ ih ha

theorem wreath_coefficient_unit (M b a : Int) (n e : Nat)
    (hb : ModUnit M b) (ha : ModUnit M a) :
    ModUnit M (a^e * b^n * total (partitions n)) := by
  rw [wreath_coefficient]
  exact modUnit_mul M _ _ (modUnit_pow M a ha e)
    (modUnit_pow M (-b) (modUnit_neg M b hb) n)

/- The regular-action obstruction, abstracted from the group theory:
a unique coordinate carrying a prime cannot be permuted without
violating invariance; a fixed-point-free permutation forbids it. -/
theorem unique_support_obstruction {α : Type} (P : α → Prop)
    (σ : α → α) (huniq : ∀ x y, P x → P y → x=y)
    (hinv : ∀ x, P x → P (σ x)) (hfree : ∀ x, σ x≠x) :
    ¬ ∃ x, P x := by
  rintro ⟨x,hx⟩
  exact hfree x (huniq (σ x) x (hinv x hx) hx)

#print axioms replicate_sum
#print axioms extend_total
#print axioms step_total
#print axioms alternating_partition_sum
#print axioms wreath_coefficient
#print axioms modUnit_one
#print axioms modUnit_mul
#print axioms modUnit_neg
#print axioms modUnit_pow
#print axioms wreath_coefficient_unit
#print axioms unique_support_obstruction
end WreathSpectrum39
