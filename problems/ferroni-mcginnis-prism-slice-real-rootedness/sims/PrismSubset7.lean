import Std

/-! Algebraic kernel checks for signed subset resummation in the joint growing-k theorem.
    We enumerate labeled subsets (including multiplicities) as a list, recording
    capacity sum, cardinality, and signed rational weight. The product identity
    and exact zeroth signed moment do not assume any bound on the capacities.
    The complex analysis, Cauchy estimates, and Ehrhart root theorem are analytic. -/
namespace PrismSubset7

structure Term where
  s : Nat
  j : Nat
  w : Rat
  deriving Repr

def appendChoice (c : Nat) (v : Rat) (t : Term) : Term :=
  { s := c + t.s, j := t.j + 1, w := -v * t.w }

def terms : List (Nat × Rat) → List Term
  | [] => [{s := 0, j := 0, w := 1}]
  | (c,v) :: xs => terms xs ++ (terms xs).map (appendChoice c v)

def evaluate (t : Term) (X Y : Rat) : Rat := t.w * X ^ t.s * Y ^ t.j

def value (ts : List Term) (X Y : Rat) : Rat := (ts.map (fun t => evaluate t X Y)).sum

def product (cs : List (Nat × Rat)) (X Y : Rat) : Rat :=
  (cs.map fun (c,v) => 1 - v * X^c * Y).prod

theorem rat_pow_add (q : Rat) (m n : Nat) : q^(m+n) = q^m*q^n := by
  induction n with
  | zero => simp [Rat.pow_zero, Rat.mul_one]
  | succ n ih =>
    rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ, Rat.mul_assoc]

theorem rat_one_pow (n : Nat) : (1:Rat)^n = 1 := by
  induction n with
  | zero => exact Rat.pow_zero _
  | succ n ih => rw [Rat.pow_succ, ih, Rat.mul_one]

theorem add_choice_evaluation (c : Nat) (v X Y : Rat) (t : Term) :
    evaluate (appendChoice c v t) X Y = (-v * X^c * Y) * evaluate t X Y := by
  simp only [evaluate, appendChoice, rat_pow_add, Rat.pow_succ]
  grind

theorem value_append (ts us : List Term) (X Y : Rat) :
    value (ts ++ us) X Y = value ts X Y + value us X Y := by
  simp [value, List.sum_append]

theorem value_choice (c : Nat) (v X Y : Rat) (ts : List Term) :
    value (ts.map (appendChoice c v)) X Y = (-v * X^c * Y) * value ts X Y := by
  induction ts with
  | nil => simp [value]
  | cons t ts ih =>
    simp only [List.map_cons, value, List.sum_cons] at *
    rw [add_choice_evaluation, ih, Rat.mul_add]

/-- The two-variable signed subset identity in Section 9, with arbitrary
    rational per-item weights v.  Specialize v=u^(c+1), X=exp(x),Y=exp(y)
    in the analytic proof (the latter specialization is over complex numbers). -/
theorem exact_product_identity (cs : List (Nat × Rat)) (X Y : Rat) :
    value (terms cs) X Y = product cs X Y := by
  induction cs with
  | nil => simp [terms, value, evaluate, product, Rat.add_zero, Rat.pow_zero, Rat.mul_one]
  | cons cv cs ih =>
    rcases cv with ⟨c,v⟩
    rw [terms, value_append, value_choice, ih]
    simp only [product, List.map_cons, List.prod_cons]
    grind

/-- Exact number of labeled subset entries, without deduplication. -/
theorem terms_count (cs : List (Nat × Rat)) : (terms cs).length = 2^cs.length := by
  induction cs with
  | nil => decide
  | cons cv cs ih =>
    rcases cv with ⟨c,v⟩
    simp [terms, ih, Nat.pow_succ]
    omega

/-- Positive capacities force cardinality <= total capacity for every term. -/
theorem cardinality_le_capacity (cs : List (Nat × Rat))
    (hc : ∀ cv ∈ cs, 1 ≤ cv.1) (t : Term) (ht : t ∈ terms cs) : t.j ≤ t.s := by
  induction cs generalizing t with
  | nil =>
    simp [terms] at ht
    subst t
    decide
  | cons cv cs ih =>
    rcases cv with ⟨c,v⟩
    have hc1 : 1 ≤ c := hc (c,v) (by simp)
    have hc' : ∀ cv ∈ cs, 1 ≤ cv.1 := by
      intro cv hm
      exact hc cv (by simp [hm])
    simp only [terms, List.mem_append, List.mem_map] at ht
    rcases ht with ht | ⟨t',ht',he⟩
    · exact ih hc' t ht
    · subst t
      have h := ih hc' t' ht'
      simp [appendChoice]
      omega

/-- The zeroth signed moment, after specializing the two evaluation variables
    to one. This is the strictly positive product used to dominate errors. -/
theorem signed_zeroth_moment (cs : List (Nat × Rat)) :
    ((terms cs).map Term.w).sum = (cs.map (fun cv => 1 - cv.2)).prod := by
  have h := exact_product_identity cs 1 1
  simpa [value, evaluate, product, rat_one_pow, Rat.mul_one] using h

/-- The exact rational zeroth moment lower bound for weights at most a<1. -/
theorem product_lower_bound (cs : List (Nat × Rat)) (a : Rat)
    (ha : a < 1) (hw : ∀ cv ∈ cs, cv.2 ≤ a) :
    (1-a)^cs.length ≤ (cs.map (fun cv => 1-cv.2)).prod := by
  induction cs with
  | nil => simp [Rat.pow_zero]
  | cons cv cs ih =>
    have h1 : cv.2 ≤ a := hw cv (by simp)
    have h2 : ∀ x ∈ cs, x.2 ≤ a := by
      intro x hx
      exact hw x (by simp [hx])
    have hpos : 0 < 1-a := by grind
    have hpos2 : 0 ≤ 1-cv.2 := by grind
    have hp : 0 ≤ (1-a)^cs.length := Rat.le_of_lt (Rat.pow_pos hpos)
    simp only [List.length_cons, List.map_cons, List.prod_cons, Rat.pow_succ]
    rw [Rat.mul_comm ((1-a)^cs.length) (1-a)]
    have hleft := Rat.mul_le_mul_of_nonneg_right (a := 1-a) (b := 1-cv.2)
        (c := (1-a)^cs.length) (by grind) hp
    have hright := Rat.mul_le_mul_of_nonneg_left (ih h2) hpos2
    exact Rat.le_trans hleft hright

theorem signed_zeroth_positive (cs : List (Nat × Rat)) (a : Rat)
    (ha : a < 1) (hw : ∀ cv ∈ cs, cv.2 ≤ a) :
    0 < ((terms cs).map Term.w).sum := by
  rw [signed_zeroth_moment]
  have hp : 0 < (1-a)^cs.length := Rat.pow_pos (by grind)
  have hb := product_lower_bound cs a ha hw
  grind

/-- Integer interior coordinates of the dilated box slice, encoded recursively.
    Interior cs m t holds iff positive integral x_i with x_i+1<=m*c_i
    sum to t; constructor indices record the coordinate sum exactly. -/
inductive Interior (m : Nat) : List Nat → Nat → Prop where
  | nil : Interior m [] 0
  | cons (c x : Nat) (cs : List Nat) (t : Nat)
      (hx : 1 ≤ x) (hcap : x+1 ≤ m*c) (ht : Interior m cs t) :
      Interior m (c::cs) (x+t)

theorem dilated_sum_bound (m : Nat) (cs : List Nat)
    (hc : ∀ c ∈ cs, 2 ≤ m*c) : 2*cs.length ≤ m*cs.sum := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have hc1 := hc c (by simp)
    have hc' : ∀ a ∈ cs, 2 ≤ m*a := by
      intro a ha
      exact hc a (by simp [ha])
    have hs := ih hc'
    simp only [List.length_cons, List.sum_cons, Nat.mul_add]
    omega

theorem interior_iff (m : Nat) (cs : List Nat) (t : Nat) :
    Interior m cs t ↔ (∀ c ∈ cs, 2 ≤ m*c) ∧
      cs.length ≤ t ∧ t+cs.length ≤ m*cs.sum := by
  induction cs generalizing t with
  | nil =>
    constructor
    · intro h
      cases h
      simp
    · intro h
      simp at h
      subst t
      exact Interior.nil
  | cons c cs ih =>
    constructor
    · intro h
      cases h with
      | cons _ x _ s hx hcap ht =>
        obtain ⟨hb, hl, hu⟩ := (ih s).mp ht
        simp only [List.length_cons, List.sum_cons, Nat.mul_add]
        refine ⟨?_, ?_, ?_⟩
        · intro a ha
          rcases List.mem_cons.mp ha with rfl | ha
          · omega
          · exact hb a ha
        · omega
        · omega
    · intro h
      obtain ⟨hb, hl, hu⟩ := h
      have hc : 2 ≤ m*c := hb c (by simp)
      have hb' : ∀ a ∈ cs, 2 ≤ m*a := by
        intro a ha
        exact hb a (by simp [ha])
      have hl' : cs.length+1 ≤ t := by simpa using hl
      have hu' : t+cs.length+1 ≤ m*c+m*cs.sum := by
        simp only [List.length_cons, List.sum_cons, Nat.mul_add] at hu
        omega
      let x := min (m*c-1) (t-cs.length)
      have hx : 1 ≤ x := by dsimp [x]; omega
      have hxcap : x+1 ≤ m*c := by dsimp [x]; omega
      have hxt : x ≤ t := by dsimp [x]; omega
      have hrl : cs.length ≤ t-x := by dsimp [x]; omega
      have hru : t-x+cs.length ≤ m*cs.sum := by
        have hs := dilated_sum_bound m cs hb'
        dsimp [x]
        omega
      have hrest := (ih (t-x)).mpr ⟨hb', hrl, hru⟩
      have hnew := Interior.cons c x cs (t-x) hx hxcap hrest
      have heq : x+(t-x)=t := by omega
      rwa [heq] at hnew

theorem positive_capacities_sum (cs : List Nat) (hc : ∀ c ∈ cs, 1 ≤ c) :
    cs.length ≤ cs.sum := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    have hc1 := hc c (by simp)
    have hc' : ∀ a ∈ cs, 1 ≤ a := by
      intro a ha
      exact hc a (by simp [ha])
    have hs := ih hc'
    simp only [List.length_cons, List.sum_cons]
    omega

/-- Exact codegree criterion in the n>=2k regime of the theorem. -/
theorem rank_interior_iff (cs : List Nat) (m k : Nat)
    (hk : 0 < k) (hn : 2*k ≤ cs.length) (hc : ∀ c ∈ cs, 1 ≤ c) :
    Interior m cs (m*k) ↔ cs.length ≤ m*k := by
  rw [interior_iff]
  constructor
  · intro h
    exact h.2.1
  · intro h
    have hm : 2 ≤ m := by
      by_cases hm2 : 2 ≤ m
      · exact hm2
      · have hm1 : m ≤ 1 := by omega
        have hmk := Nat.mul_le_mul_right k hm1
        simp at hmk
        omega
    have hsum := positive_capacities_sum cs hc
    refine ⟨?_, h, ?_⟩
    · intro c hmem
      have hc1 := hc c hmem
      have hmc := Nat.mul_le_mul_left m hc1
      simp at hmc
      omega
    · have h2 : 2*k ≤ cs.sum := by omega
      have hms := Nat.mul_le_mul_left m h2
      rw [Nat.mul_comm 2 k, ← Nat.mul_assoc] at hms
      rw [Nat.mul_comm (m*k) 2] at hms
      omega

theorem codegree_ceiling (cs : List Nat) (m k : Nat)
    (hk : 0 < k) (hn : 2*k ≤ cs.length) (hc : ∀ c ∈ cs, 1 ≤ c) :
    Interior m cs (m*k) ↔ (cs.length+k-1)/k ≤ m := by
  rw [rank_interior_iff cs m k hk hn hc, Nat.div_le_iff_le_mul hk]
  omega

#print axioms rat_pow_add
#print axioms rat_one_pow
#print axioms add_choice_evaluation
#print axioms value_append
#print axioms value_choice
#print axioms exact_product_identity
#print axioms terms_count
#print axioms cardinality_le_capacity
#print axioms signed_zeroth_moment
#print axioms product_lower_bound
#print axioms signed_zeroth_positive
#print axioms dilated_sum_bound
#print axioms interior_iff
#print axioms positive_capacities_sum
#print axioms rank_interior_iff
#print axioms codegree_ceiling
end PrismSubset7
