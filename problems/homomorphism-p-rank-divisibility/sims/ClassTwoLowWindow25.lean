import Std

namespace ClassTwoLowWindow25

/-! Arithmetic and finite incidence core for the class-two low-window theorem.
The finite group classification and geometric incidence bijections are proved in
its companion manuscript; no claim that these are formalized here. -/

def weight (p : Int) : Nat → Int
  | 0 => 1
  | k+1 => -(p^k * weight p k)

def span (p X : Int) : Nat → Int
  | 0 => 1
  | k+1 => (X-p^k) * span p X k

def cong (X a b : Int) : Prop := ∃ t : Int, a = b + X*t

theorem span_constant (p X : Int) (k : Nat) : cong X (span p X k) (weight p k) := by
  induction k with
  | zero => exact ⟨0, by simp [span, weight]⟩
  | succ k ih =>
    obtain ⟨t, ht⟩ := ih
    refine ⟨weight p k + (X-p^k)*t, ?_⟩
    simp only [span, weight]
    rw [ht]
    grind

theorem sum_constant (p X : Int) (ks : List Nat) :
    cong X ((ks.map (span p X)).sum) ((ks.map (weight p)).sum) := by
  induction ks with
  | nil => exact ⟨0, by simp⟩
  | cons k ks ih =>
    obtain ⟨t, ht⟩ := span_constant p X k
    obtain ⟨u, hu⟩ := ih
    refine ⟨t+u, ?_⟩
    simp only [List.map_cons, List.sum_cons]
    rw [ht, hu]
    grind

theorem sum_append (f : Nat → Int) (xs ys : List Nat) :
    ((xs ++ ys).map f).sum = (xs.map f).sum + (ys.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [Int.add_assoc]

theorem sum_replicate (f : Nat → Int) (n k : Nat) :
    ((List.replicate n k).map f).sum = (n : Int) * f k := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [List.replicate_succ, List.map_cons, List.sum_cons, ih, Int.natCast_succ]
    grind

theorem sum_perm (f : Nat → Int) {xs ys : List Nat} (h : xs.Perm ys) :
    (xs.map f).sum = (ys.map f).sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp [Int.add_left_comm]
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

/-- The subspaces over a fixed quotient subspace have ranks k+1 and k,
with the latter occurring p^k times. Their total weight vanishes. -/
def inside (p : Nat) (k : Nat) : List Nat := (k+1) :: List.replicate (p^k) k

theorem inside_zero (p k : Nat) :
    (((inside p k).map (weight (p:Int))).sum) = 0 := by
  simp only [inside, List.map_cons, List.sum_cons, weight]
  rw [sum_replicate]
  simp
  grind

theorem inside_all_zero (p : Nat) (ks : List Nat) :
    (((ks.flatMap (inside p)).map (weight (p:Int))).sum) = 0 := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
    rw [List.flatMap_cons, sum_append, inside_zero, ih]
    simp

/-- Distribute a rank-(k+1) weight over p^k marked lines, each carrying
minus the rank-k weight. This is the external-line incidence cancellation. -/
theorem marked_weight (p k : Nat) :
    weight (p:Int) (k+1) = ((List.replicate (p^k) k).map (fun i => -weight (p:Int) i)).sum := by
  rw [sum_replicate]
  simp [weight, Int.mul_neg]

theorem shifted_marks (p : Nat) (ks : List Nat) :
    ((ks.map (fun k => weight (p:Int) (k+1))).sum) =
      (((ks.flatMap (fun k => List.replicate (p^k) k)).map (fun k => -weight (p:Int) k)).sum) := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
    simp only [List.map_cons, List.sum_cons, List.flatMap_cons]
    rw [sum_append, ← marked_weight, ← ih]

theorem sum_neg (f : Nat → Int) (ks : List Nat) :
    ((ks.map (fun k => -f k)).sum) = -((ks.map f).sum) := by
  induction ks with
  | nil => simp
  | cons k ks ih => simp [ih]; grind

theorem repeated_lists (f : Nat → Int) (n : Nat) (ks : List Nat) :
    ((((List.replicate n ks).flatten).map f).sum) = (n:Int)*(ks.map f).sum := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [List.replicate_succ, List.flatten_cons]
    rw [sum_append, ih]
    simp only [Int.natCast_succ]
    grind

/-- Full finite incidence recurrence, stated on lists of dimensions. The two
permutations encode the geometric partitions in the proof. -/
theorem incidence_recurrence (p N : Nat) (all int ext base internalBase : List Nat)
    (hpart : all.Perm (int ++ ext.map Nat.succ))
    (hint : int.Perm (internalBase.flatMap (inside p)))
    (hext : (ext.flatMap (fun k => List.replicate (p^k) k)).Perm
      ((List.replicate N base).flatten)) :
    (all.map (weight (p:Int))).sum = -(N:Int)*(base.map (weight (p:Int))).sum := by
  rw [sum_perm _ hpart, sum_append, sum_perm _ hint, inside_all_zero]
  simp only [Int.zero_add, List.map_map, Function.comp_def]
  rw [shifted_marks, sum_perm _ hext, sum_neg, repeated_lists]
  grind

def symC (p : Int) (m : Nat) : Int := (-1)^m * p^(m*m)

def quadC (m : Nat) (eps : Int) : Int := (-1)^m * eps * (2:Int)^(m*(m-1))

theorem symC_step (p : Int) (m : Nat) :
    symC p (m+1) = -p^(2*m+1)*symC p m := by
  have h : (m+1)*(m+1) = m*m+(2*m+1) := by grind
  simp only [symC, h, Int.pow_add, Int.pow_succ]
  grind

theorem quadC_step (m : Nat) (eps : Int) (hm : 1 ≤ m) :
    quadC (m+1) eps = -(2:Int)^(2*m)*quadC m eps := by
  have h : (m+1)*((m+1)-1) = m*(m-1)+2*m := by
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hm
    simp
    grind
  simp only [quadC, h, Int.pow_add, Int.pow_succ]
  grind

theorem sym_closed (p : Int) (f : Nat → Int) (h0 : f 0 = 1)
    (hs : ∀ m, f (m+1) = -p^(2*m+1)*f m) : ∀ m, f m = symC p m := by
  intro m
  induction m with
  | zero => simpa [symC] using h0
  | succ m ih => rw [hs, ih, symC_step]

theorem quad_closed (eps : Int) (f : Nat → Int) (h1 : f 1 = -eps)
    (hs : ∀ m, 1 ≤ m → f (m+1) = -(2:Int)^(2*m)*f m) :
    ∀ n, f (n+1) = quadC (n+1) eps := by
  intro n
  induction n with
  | zero => simpa [quadC] using h1
  | succ n ih =>
    calc
      f (n+1+1) = -(2:Int)^(2*(n+1))*f (n+1) := hs (n+1) (by omega)
      _ = -(2:Int)^(2*(n+1))*quadC (n+1) eps := by rw [ih]
      _ = quadC (n+1+1) eps := (quadC_step (n+1) eps (by omega)).symm

/-- Exact valuation below a congruence cutoff, including the central factor. -/
theorem exact_from_unit (p : Int) (s j cutoff : Nat) (u F t : Int)
    (hp : 0 < p) (hj : j < cutoff) (hu : ¬ p ∣ u)
    (hF : F = p^j*u + p^cutoff*t) :
    p^(s+j) ∣ p^s*F ∧ ¬ p^(s+j+1) ∣ p^s*F := by
  have hcut : cutoff = j+(cutoff-j) := by omega
  have hdiff : cutoff-j = 1+(cutoff-j-1) := by omega
  have hpow : p^cutoff = p^j*p^(cutoff-j) := by
    calc
      p^cutoff = p^(j+(cutoff-j)) := congrArg (fun n : Nat => p^n) hcut
      _ = _ := Int.pow_add ..
  have hf : p^s*F = p^(s+j)*(u + p^(cutoff-j)*t) := by
    calc
      p^s*F = p^s*(p^j*u+p^cutoff*t) := by rw [hF]
      _ = p^s*(p^j*u+(p^j*p^(cutoff-j))*t) := by rw [hpow]
      _ = p^(s+j)*(u+p^(cutoff-j)*t) := by rw [Int.pow_add]; grind
  rw [hf]
  constructor
  · exact ⟨_, rfl⟩
  · intro hd
    have hpos : p^(s+j) ≠ 0 := Int.ne_of_gt (Int.pow_pos hp)
    rw [Int.pow_succ, Int.mul_dvd_mul_iff_left hpos] at hd
    have hd2 : p ∣ p^(cutoff-j)*t := by
      refine ⟨p^(cutoff-j-1)*t, ?_⟩
      have hh : p^(cutoff-j) = p^1*p^(cutoff-j-1) := by
        calc
          p^(cutoff-j) = p^(1+(cutoff-j-1)) := congrArg (fun n : Nat => p^n) hdiff
          _ = _ := Int.pow_add ..
      rw [hh]
      simp [Int.pow_succ, Int.mul_assoc]
    obtain ⟨a, ha⟩ := hd
    obtain ⟨b, hb⟩ := hd2
    exact hu ⟨a-b, by grind⟩

theorem radical_dimension (m r rK : Nat) (h1 : r ≤ rK) (h2 : rK ≤ 2*m-r) :
    r ≤ m := by omega

theorem inactive_cutoff (d q k : Nat) (hq : k ≤ q) : d-q ≤ d-k := by omega

/-- First-active coefficient sum: before the first active entry coefficients
have p^(a-1) choices and after it have p^a choices. -/
def activeSum (p : Int) (a : Nat) : Nat → Int
  | 0 => 0
  | n+1 => p^a*activeSum p a n + (p^(a-1))^n

theorem active_geometric (p : Int) (a n : Nat) (ha : 1 ≤ a) :
    (p-1)*activeSum p a (n+1) = p^((a-1)*n)*(p^(n+1)-1) := by
  induction n with
  | zero => simp [activeSum, Int.pow_succ]
  | succ n ih =>
    have he : a+(a-1)*n = (a-1)*(n+1)+1 := by
      obtain ⟨b,rfl⟩ := Nat.exists_eq_add_of_le ha
      simp
      grind
    have hp : p^a*p^((a-1)*n) = p^((a-1)*(n+1))*p := by
      rw [← Int.pow_add, he, Int.pow_succ]
    simp only [activeSum]
    calc
      (p-1)*(p^a*activeSum p a (n+1)+(p^(a-1))^(n+1)) =
          p^a*((p-1)*activeSum p a (n+1))+(p-1)*(p^(a-1))^(n+1) := by grind
      _ = p^((a-1)*(n+1))*(p^(n+1+1)-1) := by
        rw [ih, ← Int.pow_mul, ← Int.mul_assoc, hp, Int.pow_succ p (n+1)]
        grind

/-- The carry-free active exponent expressed in plane count. -/
theorem active_offset (q a m K L : Nat) (ha : 2 ≤ a) (hK : 1 ≤ K) :
    q+(2*a+2*m-1+L+(a-1)*(K-1))+m*m =
      q+(m+1)*(m+1)+(a-1)*(K+1)+L := by
  obtain ⟨b,rfl⟩ := Nat.exists_eq_add_of_le ha
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hK
  simp
  grind

#print axioms span_constant
#print axioms sum_constant
#print axioms incidence_recurrence
#print axioms sym_closed
#print axioms quad_closed
#print axioms exact_from_unit
#print axioms radical_dimension
#print axioms inactive_cutoff
#print axioms active_geometric
#print axioms active_offset

end ClassTwoLowWindow25
