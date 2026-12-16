import Std

namespace PackedSpread74

-- A finite nonnegative mass list with a mass cap s per h-block.
def capped (p : List Rat) (s : Rat) : Prop := ∀ x ∈ p, 0 ≤ x ∧ x ≤ s

def tailMean : List Rat → Rat
  | [] => 0
  | _::xs => tailMean xs + xs.sum

/-- tailMean p equals the sum of index times mass (index starts at zero).
    The recursion is the finite tail-sum representation. -/
theorem sum_nonneg (p : List Rat) (h : ∀ x ∈ p, 0≤x) : 0≤p.sum := by
  induction p with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy=>h y (by simp [hy]))
    simp [List.sum_cons]
    grind

theorem mean_nonneg (p : List Rat) (h : ∀ x ∈ p, 0≤x) : 0≤tailMean p := by
  induction p with
  | nil => simp [tailMean]
  | cons x xs ih =>
    have ht : ∀ y ∈ xs, 0≤y := fun y hy=>h y (by simp [hy])
    have hm := ih ht
    have hs := sum_nonneg xs ht
    simp [tailMean]
    grind

/-- The mass bound s times the number of blocks. -/
theorem total_cap (p : List Rat) (s : Rat) (h : capped p s) :
    p.sum ≤ (p.length : Rat)*s := by
  induction p with
  | nil => simp
  | cons x xs ih =>
    have hx := (h x (by simp)).2
    have ht := ih (fun y hy=>h y (by simp [hy]))
    simp only [List.sum_cons,List.length_cons,Rat.natCast_add]
    grind

/-- For every integer m, the packed-mass lower bound on the mean.
    No restriction m < length is needed. This is the exact triangular
    lower bound underlying the finite-support optimization. -/
theorem mean_lower (p : List Rat) (m : Nat) (s : Rat)
    (hs : 0≤s) (hp : capped p s) :
    (m:Rat)*p.sum - s*(m:Rat)*((m:Rat)+1)/2 ≤ tailMean p := by
  induction m generalizing p with
  | zero =>
    have hn := mean_nonneg p (fun x hx=>(hp x hx).1)
    grind
  | succ m ih =>
    cases p with
    | nil =>
      have hn : 0 ≤ (m:Rat)+1 := by grind
      have hn2 : 0 ≤ (m:Rat)+2 := by grind
      have hh := Rat.mul_nonneg (Rat.mul_nonneg hs hn) hn2
      simp [tailMean,Rat.natCast_add]
      grind
    | cons x xs =>
      have hx := (hp x (by simp)).2
      have ht := ih xs (fun y hy=>hp y (by simp [hy]))
      have hn : 0≤(m:Rat)+1 := by grind
      have hh := Rat.mul_nonneg hn (show 0≤s-x by grind)
      simp only [List.sum_cons,tailMean,Rat.natCast_add]
      grind

/-- Any sliding-window cap implies the disjoint-prefix mass cap. -/
theorem prefix_block_cap (p : List Rat) (h j : Nat) (s : Rat)
    (hw : ∀ i : Nat, ((p.drop i).take h).sum ≤ s) :
    (p.take (j*h)).sum ≤ (j:Rat)*s := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Nat.succ_mul,List.take_add,List.sum_append]
    have hx := hw (j*h)
    simp only [Rat.natCast_add]
    grind

/-- Closed-form constraint: after scaling the mean by h, the triangular
    lower bound is equivalent to the corresponding linear inequality. -/
theorem triangular_constraint (s delta m : Rat) :
    m-s*m*(m+1)/2 ≤ delta ↔ 2*(m-delta) ≤ s*m*(m+1) := by grind

theorem replicate_sum (m : Nat) (s : Rat) :
    (List.replicate m s).sum = (m:Rat)*s := by
  induction m with
  | zero => simp
  | succ m ih =>
    simp only [List.replicate_succ,List.sum_cons,ih,Rat.natCast_add]
    grind

/-- Exact mean of a full packed block sequence plus one remainder. -/
theorem packed_full_tail (m : Nat) (s r : Rat) :
    tailMean (List.replicate m s ++ [r]) =
      s*(m:Rat)*((m:Rat)-1)/2+(m:Rat)*r := by
  induction m with
  | zero => simp [tailMean]; grind
  | succ m ih =>
    simp only [List.replicate_succ,List.cons_append,tailMean,ih,List.sum_append,replicate_sum,List.sum_cons,List.sum_nil,Rat.natCast_add]
    grind

/-- A packed vector with remainder 1-m*s attains the triangular lower
    bound exactly. -/
theorem packed_attains (m : Nat) (s : Rat) :
    tailMean (List.replicate m s ++ [1-(m:Rat)*s]) =
      (m:Rat)-s*(m:Rat)*((m:Rat)+1)/2 := by
  rw [packed_full_tail]
  grind

/-- Convex mixing preserves a window cap for two vectors. -/
theorem mix_cap (a b s theta : Rat) (ha : a≤s) (hb : b≤s)
    (ht0 : 0≤theta) (ht1 : theta≤1) : theta*a+(1-theta)*b≤s := by
  have h1 := Rat.mul_nonneg ht0 (show 0≤s-a by grind)
  have h2 := Rat.mul_nonneg (show 0≤1-theta by grind) (show 0≤s-b by grind)
  grind

#print axioms sum_nonneg
#print axioms mean_nonneg
#print axioms total_cap
#print axioms mean_lower
#print axioms prefix_block_cap
#print axioms triangular_constraint
#print axioms replicate_sum
#print axioms packed_full_tail
#print axioms packed_attains
#print axioms mix_cap
end PackedSpread74
