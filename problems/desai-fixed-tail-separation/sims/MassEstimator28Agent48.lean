import Std

namespace MassEstimatorAgent48

-- All finite checks are exact natural-number arithmetic. No native_decide.
def partitions : Nat → Nat → Nat → List (List Nat)
  | 0, m, _ => if m = 0 then [[]] else []
  | fuel + 1, m, lo =>
    if m = 0 then [[]] else
      (List.range (m + 1)).flatMap fun k =>
        if lo ≤ k then (partitions fuel (m-k) k).map (k :: ·) else []

theorem partitions_complete (xs : List Nat) (fuel lo : Nat)
    (hlo : 0 < lo) (hlen : xs.length ≤ fuel)
    (hmin : ∀ x ∈ xs, lo ≤ x) (hord : xs.Pairwise (· ≤ ·)) :
    xs ∈ partitions fuel xs.sum lo := by
  induction xs generalizing fuel lo with
  | nil => cases fuel <;> simp [partitions]
  | cons x xs ih =>
    have hx : lo ≤ x := hmin x (by simp)
    have hxpos : 0 < x := by omega
    obtain ⟨hhead, htail⟩ := List.pairwise_cons.mp hord
    cases fuel with
    | zero => simp at hlen
    | succ f =>
      have hn : x + xs.sum ≠ 0 := by omega
      change x :: xs ∈ partitions (f+1) (x+xs.sum) lo
      simp only [partitions]
      rw [ite_eq_right hn]
      apply List.mem_flatMap.mpr
      refine ⟨x, List.mem_range.mpr (by omega), ?_⟩
      rw [ite_eq_left hx, Nat.add_sub_cancel_left]
      exact List.mem_map.mpr ⟨xs, ih f x hxpos (by simpa using hlen) hhead htail, rfl⟩

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fact n

def choose (n k : Nat) : Nat := fact n / (fact k * fact (n-k))

def addPoly : List Nat → List Nat → List Nat
  | [], b => b
  | a, [] => a
  | a :: as, b :: bs => (a+b) :: addPoly as bs

def mulPoly : List Nat → List Nat → List Nat
  | [], _ => []
  | a :: as, b => addPoly (b.map (a*·)) (0 :: mulPoly as b)

def factor (l : Nat) : List Nat :=
  (List.range ((l+1)/2)).map fun i => choose l (2*i + if l%2=0 then 1 else 0)

def scaledMoments (xs : List Nat) : Nat × Nat × Nat :=
  let m := xs.sum
  let e := (xs.filter (fun l => l%2=0)).length
  let eps := e%2
  let f := fact (m+3)
  let a := xs.foldl (fun p l => mulPoly p (factor l)) [1]
  let (A,C) := (List.range a.length).foldl (fun (A,C) i =>
    let h := 2*i+e+eps+1
    let v := a.getD i 0
    (A + v*(f/h), C + 2*v*(f/(h*(h+2))))) (0,0)
  (A,C,f*2^(m-xs.length))

-- I0=A/D, I1=C/D; multiply the two half-open rounding bounds by 8*A*C.
def estimatorOK (xs : List Nat) : Bool :=
  let (A,C,D) := scaledMoments xs
  let E := 2*(xs.sum + 2*((xs.filter (fun l => l%2=0)).length%2))*A*C
  decide (0<A ∧ 0<C ∧ 8*A*A+E ≤ 8*D*C+5*A*C ∧ 8*D*C+3*A*C < 8*A*A+E)

def checkMass (m : Nat) : Bool := (partitions (m/2) m 2).all estimatorOK

-- Peel off all 2s and 3s from a sorted list; the remaining enumeration
-- has substantially fewer branches, reducing kernel memory consumption.
theorem peel_min (xs : List Nat) (lo : Nat)
    (hmin : ∀ x ∈ xs, lo ≤ x) (hord : xs.Pairwise (· ≤ ·)) :
    ∃ c ys, xs = List.replicate c lo ++ ys ∧
      (∀ y ∈ ys, lo+1 ≤ y) ∧ ys.Pairwise (· ≤ ·) := by
  induction xs with
  | nil => exact ⟨0, [], rfl, by simp, by simp⟩
  | cons x xs ih =>
    have hx : lo ≤ x := hmin x (by simp)
    obtain ⟨hhead, htail⟩ := List.pairwise_cons.mp hord
    by_cases h : x = lo
    · subst x
      obtain ⟨c, ys, hxs, hys, hyord⟩ := ih hhead htail
      exact ⟨c+1, ys, by rw [List.replicate_succ, List.cons_append, hxs], hys, hyord⟩
    · refine ⟨0, x::xs, rfl, ?_, hord⟩
      intro y hy
      rcases List.mem_cons.mp hy with rfl | hy
      · omega
      · have := hhead y hy
        omega

theorem sum_replicate_nat (n k : Nat) : (List.replicate n k).sum = n*k := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ, List.sum_cons, ih, Nat.succ_mul, Nat.add_comm]

theorem length_mul_le_sum (xs : List Nat) (lo : Nat) (hmin : ∀ x ∈ xs, lo ≤ x) :
    xs.length * lo ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hmin x (by simp)
    have hh := ih (fun y hy => hmin y (List.mem_cons_of_mem _ hy))
    simp only [List.length_cons, List.sum_cons, Nat.succ_mul]
    omega

def checkBranch (m c2 c3 : Nat) : Bool :=
  let rem := m - (2*c2 + 3*c3)
  (partitions (rem/4) rem 4).all fun tail =>
    estimatorOK (List.replicate c2 2 ++ List.replicate c3 3 ++ tail)

def checkRange (f : Nat → Bool) : Nat → Bool
  | 0 => true
  | n+1 => f n && checkRange f n

theorem checkRange_at (f : Nat → Bool) (n i : Nat) (h : checkRange f n = true) (hi : i<n) : f i=true := by
  induction n with
  | zero => omega
  | succ n ih =>
    have hh : f n=true ∧ checkRange f n=true := Bool.and_eq_true_iff.mp h
    by_cases hni : i=n
    · simpa [hni] using hh.1
    · exact ih hh.2 (by omega)

def checkRow (m c2 : Nat) : Bool := checkRange (checkBranch m c2) ((m-2*c2)/3+1)
def checkAll (m : Nat) : Bool := checkRange (checkRow m) (m/2+1)

theorem finite_all_from_checks (xs : List Nat)
    (hmin : ∀ x ∈ xs, 2 ≤ x) (hord : xs.Pairwise (· ≤ ·))
    (hm : xs.sum < 28) (hcheck : checkRange checkAll 28 = true) : estimatorOK xs = true := by
  obtain ⟨c2, ys, hxs, hymin, hyord⟩ := peel_min xs 2 hmin hord
  obtain ⟨c3, zs, hys, hzmin, hzord⟩ := peel_min ys 3 hymin hyord
  have hsum : xs.sum = 2*c2 + 3*c3 + zs.sum := by
    rw [hxs, hys, List.sum_append, List.sum_append, sum_replicate_nat, sum_replicate_nat]
    omega
  have hc2 : c2 < xs.sum/2+1 := by omega
  have hc3 : c3 < (xs.sum-2*c2)/3+1 := by omega
  have hrem : xs.sum - (2*c2+3*c3)=zs.sum := by omega
  have hlen : zs.length ≤ zs.sum/4 := by
    apply (Nat.le_div_iff_mul_le (by decide)).mpr
    exact length_mul_le_sum zs 4 hzmin
  have hin := partitions_complete zs (zs.sum/4) 4 (by decide) hlen hzmin hzord
  have ha := checkRange_at checkAll 28 xs.sum hcheck hm
  have hb := checkRange_at (checkRow xs.sum) (xs.sum/2+1) c2 ha hc2
  have hc := checkRange_at (checkBranch xs.sum c2) ((xs.sum-2*c2)/3+1) c3 hb hc3
  unfold checkBranch at hc
  rw [hrem] at hc
  have h := List.all_eq_true.mp hc zs hin
  rw [hxs, hys]
  simpa only [List.append_assoc] using h

#print axioms partitions_complete
#print axioms finite_all_from_checks

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
theorem row_0_0 : checkRow 0 0 = true := by decide +kernel
theorem mass_0 : checkAll 0 = true := (Bool.and_eq_true_iff.mpr ⟨row_0_0, (rfl : true = true)⟩)
theorem row_1_0 : checkRow 1 0 = true := by decide +kernel
theorem mass_1 : checkAll 1 = true := (Bool.and_eq_true_iff.mpr ⟨row_1_0, (rfl : true = true)⟩)
theorem row_2_0 : checkRow 2 0 = true := by decide +kernel
theorem row_2_1 : checkRow 2 1 = true := by decide +kernel
theorem mass_2 : checkAll 2 = true := (Bool.and_eq_true_iff.mpr ⟨row_2_1, (Bool.and_eq_true_iff.mpr ⟨row_2_0, (rfl : true = true)⟩)⟩)
theorem row_3_0 : checkRow 3 0 = true := by decide +kernel
theorem row_3_1 : checkRow 3 1 = true := by decide +kernel
theorem mass_3 : checkAll 3 = true := (Bool.and_eq_true_iff.mpr ⟨row_3_1, (Bool.and_eq_true_iff.mpr ⟨row_3_0, (rfl : true = true)⟩)⟩)
theorem row_4_0 : checkRow 4 0 = true := by decide +kernel
theorem row_4_1 : checkRow 4 1 = true := by decide +kernel
theorem row_4_2 : checkRow 4 2 = true := by decide +kernel
theorem mass_4 : checkAll 4 = true := (Bool.and_eq_true_iff.mpr ⟨row_4_2, (Bool.and_eq_true_iff.mpr ⟨row_4_1, (Bool.and_eq_true_iff.mpr ⟨row_4_0, (rfl : true = true)⟩)⟩)⟩)
theorem row_5_0 : checkRow 5 0 = true := by decide +kernel
theorem row_5_1 : checkRow 5 1 = true := by decide +kernel
theorem row_5_2 : checkRow 5 2 = true := by decide +kernel
theorem mass_5 : checkAll 5 = true := (Bool.and_eq_true_iff.mpr ⟨row_5_2, (Bool.and_eq_true_iff.mpr ⟨row_5_1, (Bool.and_eq_true_iff.mpr ⟨row_5_0, (rfl : true = true)⟩)⟩)⟩)
theorem row_6_0 : checkRow 6 0 = true := by decide +kernel
theorem row_6_1 : checkRow 6 1 = true := by decide +kernel
theorem row_6_2 : checkRow 6 2 = true := by decide +kernel
theorem row_6_3 : checkRow 6 3 = true := by decide +kernel
theorem mass_6 : checkAll 6 = true := (Bool.and_eq_true_iff.mpr ⟨row_6_3, (Bool.and_eq_true_iff.mpr ⟨row_6_2, (Bool.and_eq_true_iff.mpr ⟨row_6_1, (Bool.and_eq_true_iff.mpr ⟨row_6_0, (rfl : true = true)⟩)⟩)⟩)⟩)
theorem row_7_0 : checkRow 7 0 = true := by decide +kernel
theorem row_7_1 : checkRow 7 1 = true := by decide +kernel
theorem row_7_2 : checkRow 7 2 = true := by decide +kernel
theorem row_7_3 : checkRow 7 3 = true := by decide +kernel
theorem mass_7 : checkAll 7 = true := (Bool.and_eq_true_iff.mpr ⟨row_7_3, (Bool.and_eq_true_iff.mpr ⟨row_7_2, (Bool.and_eq_true_iff.mpr ⟨row_7_1, (Bool.and_eq_true_iff.mpr ⟨row_7_0, (rfl : true = true)⟩)⟩)⟩)⟩)
theorem row_8_0 : checkRow 8 0 = true := by decide +kernel
theorem row_8_1 : checkRow 8 1 = true := by decide +kernel
theorem row_8_2 : checkRow 8 2 = true := by decide +kernel
theorem row_8_3 : checkRow 8 3 = true := by decide +kernel
theorem row_8_4 : checkRow 8 4 = true := by decide +kernel
theorem mass_8 : checkAll 8 = true := (Bool.and_eq_true_iff.mpr ⟨row_8_4, (Bool.and_eq_true_iff.mpr ⟨row_8_3, (Bool.and_eq_true_iff.mpr ⟨row_8_2, (Bool.and_eq_true_iff.mpr ⟨row_8_1, (Bool.and_eq_true_iff.mpr ⟨row_8_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)
theorem row_9_0 : checkRow 9 0 = true := by decide +kernel
theorem row_9_1 : checkRow 9 1 = true := by decide +kernel
theorem row_9_2 : checkRow 9 2 = true := by decide +kernel
theorem row_9_3 : checkRow 9 3 = true := by decide +kernel
theorem row_9_4 : checkRow 9 4 = true := by decide +kernel
theorem mass_9 : checkAll 9 = true := (Bool.and_eq_true_iff.mpr ⟨row_9_4, (Bool.and_eq_true_iff.mpr ⟨row_9_3, (Bool.and_eq_true_iff.mpr ⟨row_9_2, (Bool.and_eq_true_iff.mpr ⟨row_9_1, (Bool.and_eq_true_iff.mpr ⟨row_9_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)
theorem row_10_0 : checkRow 10 0 = true := by decide +kernel
theorem row_10_1 : checkRow 10 1 = true := by decide +kernel
theorem row_10_2 : checkRow 10 2 = true := by decide +kernel
theorem row_10_3 : checkRow 10 3 = true := by decide +kernel
theorem row_10_4 : checkRow 10 4 = true := by decide +kernel
theorem row_10_5 : checkRow 10 5 = true := by decide +kernel
theorem mass_10 : checkAll 10 = true := (Bool.and_eq_true_iff.mpr ⟨row_10_5, (Bool.and_eq_true_iff.mpr ⟨row_10_4, (Bool.and_eq_true_iff.mpr ⟨row_10_3, (Bool.and_eq_true_iff.mpr ⟨row_10_2, (Bool.and_eq_true_iff.mpr ⟨row_10_1, (Bool.and_eq_true_iff.mpr ⟨row_10_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_11_0 : checkRow 11 0 = true := by decide +kernel
theorem row_11_1 : checkRow 11 1 = true := by decide +kernel
theorem row_11_2 : checkRow 11 2 = true := by decide +kernel
theorem row_11_3 : checkRow 11 3 = true := by decide +kernel
theorem row_11_4 : checkRow 11 4 = true := by decide +kernel
theorem row_11_5 : checkRow 11 5 = true := by decide +kernel
theorem mass_11 : checkAll 11 = true := (Bool.and_eq_true_iff.mpr ⟨row_11_5, (Bool.and_eq_true_iff.mpr ⟨row_11_4, (Bool.and_eq_true_iff.mpr ⟨row_11_3, (Bool.and_eq_true_iff.mpr ⟨row_11_2, (Bool.and_eq_true_iff.mpr ⟨row_11_1, (Bool.and_eq_true_iff.mpr ⟨row_11_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_12_0 : checkRow 12 0 = true := by decide +kernel
theorem row_12_1 : checkRow 12 1 = true := by decide +kernel
theorem row_12_2 : checkRow 12 2 = true := by decide +kernel
theorem row_12_3 : checkRow 12 3 = true := by decide +kernel
theorem row_12_4 : checkRow 12 4 = true := by decide +kernel
theorem row_12_5 : checkRow 12 5 = true := by decide +kernel
theorem row_12_6 : checkRow 12 6 = true := by decide +kernel
theorem mass_12 : checkAll 12 = true := (Bool.and_eq_true_iff.mpr ⟨row_12_6, (Bool.and_eq_true_iff.mpr ⟨row_12_5, (Bool.and_eq_true_iff.mpr ⟨row_12_4, (Bool.and_eq_true_iff.mpr ⟨row_12_3, (Bool.and_eq_true_iff.mpr ⟨row_12_2, (Bool.and_eq_true_iff.mpr ⟨row_12_1, (Bool.and_eq_true_iff.mpr ⟨row_12_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_13_0 : checkRow 13 0 = true := by decide +kernel
theorem row_13_1 : checkRow 13 1 = true := by decide +kernel
theorem row_13_2 : checkRow 13 2 = true := by decide +kernel
theorem row_13_3 : checkRow 13 3 = true := by decide +kernel
theorem row_13_4 : checkRow 13 4 = true := by decide +kernel
theorem row_13_5 : checkRow 13 5 = true := by decide +kernel
theorem row_13_6 : checkRow 13 6 = true := by decide +kernel
theorem mass_13 : checkAll 13 = true := (Bool.and_eq_true_iff.mpr ⟨row_13_6, (Bool.and_eq_true_iff.mpr ⟨row_13_5, (Bool.and_eq_true_iff.mpr ⟨row_13_4, (Bool.and_eq_true_iff.mpr ⟨row_13_3, (Bool.and_eq_true_iff.mpr ⟨row_13_2, (Bool.and_eq_true_iff.mpr ⟨row_13_1, (Bool.and_eq_true_iff.mpr ⟨row_13_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_14_0 : checkRow 14 0 = true := by decide +kernel
theorem row_14_1 : checkRow 14 1 = true := by decide +kernel
theorem row_14_2 : checkRow 14 2 = true := by decide +kernel
theorem row_14_3 : checkRow 14 3 = true := by decide +kernel
theorem row_14_4 : checkRow 14 4 = true := by decide +kernel
theorem row_14_5 : checkRow 14 5 = true := by decide +kernel
theorem row_14_6 : checkRow 14 6 = true := by decide +kernel
theorem row_14_7 : checkRow 14 7 = true := by decide +kernel
theorem mass_14 : checkAll 14 = true := (Bool.and_eq_true_iff.mpr ⟨row_14_7, (Bool.and_eq_true_iff.mpr ⟨row_14_6, (Bool.and_eq_true_iff.mpr ⟨row_14_5, (Bool.and_eq_true_iff.mpr ⟨row_14_4, (Bool.and_eq_true_iff.mpr ⟨row_14_3, (Bool.and_eq_true_iff.mpr ⟨row_14_2, (Bool.and_eq_true_iff.mpr ⟨row_14_1, (Bool.and_eq_true_iff.mpr ⟨row_14_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_15_0 : checkRow 15 0 = true := by decide +kernel
theorem row_15_1 : checkRow 15 1 = true := by decide +kernel
theorem row_15_2 : checkRow 15 2 = true := by decide +kernel
theorem row_15_3 : checkRow 15 3 = true := by decide +kernel
theorem row_15_4 : checkRow 15 4 = true := by decide +kernel
theorem row_15_5 : checkRow 15 5 = true := by decide +kernel
theorem row_15_6 : checkRow 15 6 = true := by decide +kernel
theorem row_15_7 : checkRow 15 7 = true := by decide +kernel
theorem mass_15 : checkAll 15 = true := (Bool.and_eq_true_iff.mpr ⟨row_15_7, (Bool.and_eq_true_iff.mpr ⟨row_15_6, (Bool.and_eq_true_iff.mpr ⟨row_15_5, (Bool.and_eq_true_iff.mpr ⟨row_15_4, (Bool.and_eq_true_iff.mpr ⟨row_15_3, (Bool.and_eq_true_iff.mpr ⟨row_15_2, (Bool.and_eq_true_iff.mpr ⟨row_15_1, (Bool.and_eq_true_iff.mpr ⟨row_15_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_16_0 : checkRow 16 0 = true := by decide +kernel
theorem row_16_1 : checkRow 16 1 = true := by decide +kernel
theorem row_16_2 : checkRow 16 2 = true := by decide +kernel
theorem row_16_3 : checkRow 16 3 = true := by decide +kernel
theorem row_16_4 : checkRow 16 4 = true := by decide +kernel
theorem row_16_5 : checkRow 16 5 = true := by decide +kernel
theorem row_16_6 : checkRow 16 6 = true := by decide +kernel
theorem row_16_7 : checkRow 16 7 = true := by decide +kernel
theorem row_16_8 : checkRow 16 8 = true := by decide +kernel
theorem mass_16 : checkAll 16 = true := (Bool.and_eq_true_iff.mpr ⟨row_16_8, (Bool.and_eq_true_iff.mpr ⟨row_16_7, (Bool.and_eq_true_iff.mpr ⟨row_16_6, (Bool.and_eq_true_iff.mpr ⟨row_16_5, (Bool.and_eq_true_iff.mpr ⟨row_16_4, (Bool.and_eq_true_iff.mpr ⟨row_16_3, (Bool.and_eq_true_iff.mpr ⟨row_16_2, (Bool.and_eq_true_iff.mpr ⟨row_16_1, (Bool.and_eq_true_iff.mpr ⟨row_16_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_17_0 : checkRow 17 0 = true := by decide +kernel
theorem row_17_1 : checkRow 17 1 = true := by decide +kernel
theorem row_17_2 : checkRow 17 2 = true := by decide +kernel
theorem row_17_3 : checkRow 17 3 = true := by decide +kernel
theorem row_17_4 : checkRow 17 4 = true := by decide +kernel
theorem row_17_5 : checkRow 17 5 = true := by decide +kernel
theorem row_17_6 : checkRow 17 6 = true := by decide +kernel
theorem row_17_7 : checkRow 17 7 = true := by decide +kernel
theorem row_17_8 : checkRow 17 8 = true := by decide +kernel
theorem mass_17 : checkAll 17 = true := (Bool.and_eq_true_iff.mpr ⟨row_17_8, (Bool.and_eq_true_iff.mpr ⟨row_17_7, (Bool.and_eq_true_iff.mpr ⟨row_17_6, (Bool.and_eq_true_iff.mpr ⟨row_17_5, (Bool.and_eq_true_iff.mpr ⟨row_17_4, (Bool.and_eq_true_iff.mpr ⟨row_17_3, (Bool.and_eq_true_iff.mpr ⟨row_17_2, (Bool.and_eq_true_iff.mpr ⟨row_17_1, (Bool.and_eq_true_iff.mpr ⟨row_17_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_18_0 : checkRow 18 0 = true := by decide +kernel
theorem row_18_1 : checkRow 18 1 = true := by decide +kernel
theorem row_18_2 : checkRow 18 2 = true := by decide +kernel
theorem row_18_3 : checkRow 18 3 = true := by decide +kernel
theorem row_18_4 : checkRow 18 4 = true := by decide +kernel
theorem row_18_5 : checkRow 18 5 = true := by decide +kernel
theorem row_18_6 : checkRow 18 6 = true := by decide +kernel
theorem row_18_7 : checkRow 18 7 = true := by decide +kernel
theorem row_18_8 : checkRow 18 8 = true := by decide +kernel
theorem row_18_9 : checkRow 18 9 = true := by decide +kernel
theorem mass_18 : checkAll 18 = true := (Bool.and_eq_true_iff.mpr ⟨row_18_9, (Bool.and_eq_true_iff.mpr ⟨row_18_8, (Bool.and_eq_true_iff.mpr ⟨row_18_7, (Bool.and_eq_true_iff.mpr ⟨row_18_6, (Bool.and_eq_true_iff.mpr ⟨row_18_5, (Bool.and_eq_true_iff.mpr ⟨row_18_4, (Bool.and_eq_true_iff.mpr ⟨row_18_3, (Bool.and_eq_true_iff.mpr ⟨row_18_2, (Bool.and_eq_true_iff.mpr ⟨row_18_1, (Bool.and_eq_true_iff.mpr ⟨row_18_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_19_0 : checkRow 19 0 = true := by decide +kernel
theorem row_19_1 : checkRow 19 1 = true := by decide +kernel
theorem row_19_2 : checkRow 19 2 = true := by decide +kernel
theorem row_19_3 : checkRow 19 3 = true := by decide +kernel
theorem row_19_4 : checkRow 19 4 = true := by decide +kernel
theorem row_19_5 : checkRow 19 5 = true := by decide +kernel
theorem row_19_6 : checkRow 19 6 = true := by decide +kernel
theorem row_19_7 : checkRow 19 7 = true := by decide +kernel
theorem row_19_8 : checkRow 19 8 = true := by decide +kernel
theorem row_19_9 : checkRow 19 9 = true := by decide +kernel
theorem mass_19 : checkAll 19 = true := (Bool.and_eq_true_iff.mpr ⟨row_19_9, (Bool.and_eq_true_iff.mpr ⟨row_19_8, (Bool.and_eq_true_iff.mpr ⟨row_19_7, (Bool.and_eq_true_iff.mpr ⟨row_19_6, (Bool.and_eq_true_iff.mpr ⟨row_19_5, (Bool.and_eq_true_iff.mpr ⟨row_19_4, (Bool.and_eq_true_iff.mpr ⟨row_19_3, (Bool.and_eq_true_iff.mpr ⟨row_19_2, (Bool.and_eq_true_iff.mpr ⟨row_19_1, (Bool.and_eq_true_iff.mpr ⟨row_19_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_20_0 : checkRow 20 0 = true := by decide +kernel
theorem row_20_1 : checkRow 20 1 = true := by decide +kernel
theorem row_20_2 : checkRow 20 2 = true := by decide +kernel
theorem row_20_3 : checkRow 20 3 = true := by decide +kernel
theorem row_20_4 : checkRow 20 4 = true := by decide +kernel
theorem row_20_5 : checkRow 20 5 = true := by decide +kernel
theorem row_20_6 : checkRow 20 6 = true := by decide +kernel
theorem row_20_7 : checkRow 20 7 = true := by decide +kernel
theorem row_20_8 : checkRow 20 8 = true := by decide +kernel
theorem row_20_9 : checkRow 20 9 = true := by decide +kernel
theorem row_20_10 : checkRow 20 10 = true := by decide +kernel
theorem mass_20 : checkAll 20 = true := (Bool.and_eq_true_iff.mpr ⟨row_20_10, (Bool.and_eq_true_iff.mpr ⟨row_20_9, (Bool.and_eq_true_iff.mpr ⟨row_20_8, (Bool.and_eq_true_iff.mpr ⟨row_20_7, (Bool.and_eq_true_iff.mpr ⟨row_20_6, (Bool.and_eq_true_iff.mpr ⟨row_20_5, (Bool.and_eq_true_iff.mpr ⟨row_20_4, (Bool.and_eq_true_iff.mpr ⟨row_20_3, (Bool.and_eq_true_iff.mpr ⟨row_20_2, (Bool.and_eq_true_iff.mpr ⟨row_20_1, (Bool.and_eq_true_iff.mpr ⟨row_20_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_21_0 : checkRow 21 0 = true := by decide +kernel
theorem row_21_1 : checkRow 21 1 = true := by decide +kernel
theorem row_21_2 : checkRow 21 2 = true := by decide +kernel
theorem row_21_3 : checkRow 21 3 = true := by decide +kernel
theorem row_21_4 : checkRow 21 4 = true := by decide +kernel
theorem row_21_5 : checkRow 21 5 = true := by decide +kernel
theorem row_21_6 : checkRow 21 6 = true := by decide +kernel
theorem row_21_7 : checkRow 21 7 = true := by decide +kernel
theorem row_21_8 : checkRow 21 8 = true := by decide +kernel
theorem row_21_9 : checkRow 21 9 = true := by decide +kernel
theorem row_21_10 : checkRow 21 10 = true := by decide +kernel
theorem mass_21 : checkAll 21 = true := (Bool.and_eq_true_iff.mpr ⟨row_21_10, (Bool.and_eq_true_iff.mpr ⟨row_21_9, (Bool.and_eq_true_iff.mpr ⟨row_21_8, (Bool.and_eq_true_iff.mpr ⟨row_21_7, (Bool.and_eq_true_iff.mpr ⟨row_21_6, (Bool.and_eq_true_iff.mpr ⟨row_21_5, (Bool.and_eq_true_iff.mpr ⟨row_21_4, (Bool.and_eq_true_iff.mpr ⟨row_21_3, (Bool.and_eq_true_iff.mpr ⟨row_21_2, (Bool.and_eq_true_iff.mpr ⟨row_21_1, (Bool.and_eq_true_iff.mpr ⟨row_21_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_22_0 : checkRow 22 0 = true := by decide +kernel
theorem row_22_1 : checkRow 22 1 = true := by decide +kernel
theorem row_22_2 : checkRow 22 2 = true := by decide +kernel
theorem row_22_3 : checkRow 22 3 = true := by decide +kernel
theorem row_22_4 : checkRow 22 4 = true := by decide +kernel
theorem row_22_5 : checkRow 22 5 = true := by decide +kernel
theorem row_22_6 : checkRow 22 6 = true := by decide +kernel
theorem row_22_7 : checkRow 22 7 = true := by decide +kernel
theorem row_22_8 : checkRow 22 8 = true := by decide +kernel
theorem row_22_9 : checkRow 22 9 = true := by decide +kernel
theorem row_22_10 : checkRow 22 10 = true := by decide +kernel
theorem row_22_11 : checkRow 22 11 = true := by decide +kernel
theorem mass_22 : checkAll 22 = true := (Bool.and_eq_true_iff.mpr ⟨row_22_11, (Bool.and_eq_true_iff.mpr ⟨row_22_10, (Bool.and_eq_true_iff.mpr ⟨row_22_9, (Bool.and_eq_true_iff.mpr ⟨row_22_8, (Bool.and_eq_true_iff.mpr ⟨row_22_7, (Bool.and_eq_true_iff.mpr ⟨row_22_6, (Bool.and_eq_true_iff.mpr ⟨row_22_5, (Bool.and_eq_true_iff.mpr ⟨row_22_4, (Bool.and_eq_true_iff.mpr ⟨row_22_3, (Bool.and_eq_true_iff.mpr ⟨row_22_2, (Bool.and_eq_true_iff.mpr ⟨row_22_1, (Bool.and_eq_true_iff.mpr ⟨row_22_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_23_0 : checkRow 23 0 = true := by decide +kernel
theorem row_23_1 : checkRow 23 1 = true := by decide +kernel
theorem row_23_2 : checkRow 23 2 = true := by decide +kernel
theorem row_23_3 : checkRow 23 3 = true := by decide +kernel
theorem row_23_4 : checkRow 23 4 = true := by decide +kernel
theorem row_23_5 : checkRow 23 5 = true := by decide +kernel
theorem row_23_6 : checkRow 23 6 = true := by decide +kernel
theorem row_23_7 : checkRow 23 7 = true := by decide +kernel
theorem row_23_8 : checkRow 23 8 = true := by decide +kernel
theorem row_23_9 : checkRow 23 9 = true := by decide +kernel
theorem row_23_10 : checkRow 23 10 = true := by decide +kernel
theorem row_23_11 : checkRow 23 11 = true := by decide +kernel
theorem mass_23 : checkAll 23 = true := (Bool.and_eq_true_iff.mpr ⟨row_23_11, (Bool.and_eq_true_iff.mpr ⟨row_23_10, (Bool.and_eq_true_iff.mpr ⟨row_23_9, (Bool.and_eq_true_iff.mpr ⟨row_23_8, (Bool.and_eq_true_iff.mpr ⟨row_23_7, (Bool.and_eq_true_iff.mpr ⟨row_23_6, (Bool.and_eq_true_iff.mpr ⟨row_23_5, (Bool.and_eq_true_iff.mpr ⟨row_23_4, (Bool.and_eq_true_iff.mpr ⟨row_23_3, (Bool.and_eq_true_iff.mpr ⟨row_23_2, (Bool.and_eq_true_iff.mpr ⟨row_23_1, (Bool.and_eq_true_iff.mpr ⟨row_23_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_24_0 : checkRow 24 0 = true := by decide +kernel
theorem row_24_1 : checkRow 24 1 = true := by decide +kernel
theorem row_24_2 : checkRow 24 2 = true := by decide +kernel
theorem row_24_3 : checkRow 24 3 = true := by decide +kernel
theorem row_24_4 : checkRow 24 4 = true := by decide +kernel
theorem row_24_5 : checkRow 24 5 = true := by decide +kernel
theorem row_24_6 : checkRow 24 6 = true := by decide +kernel
theorem row_24_7 : checkRow 24 7 = true := by decide +kernel
theorem row_24_8 : checkRow 24 8 = true := by decide +kernel
theorem row_24_9 : checkRow 24 9 = true := by decide +kernel
theorem row_24_10 : checkRow 24 10 = true := by decide +kernel
theorem row_24_11 : checkRow 24 11 = true := by decide +kernel
theorem row_24_12 : checkRow 24 12 = true := by decide +kernel
theorem mass_24 : checkAll 24 = true := (Bool.and_eq_true_iff.mpr ⟨row_24_12, (Bool.and_eq_true_iff.mpr ⟨row_24_11, (Bool.and_eq_true_iff.mpr ⟨row_24_10, (Bool.and_eq_true_iff.mpr ⟨row_24_9, (Bool.and_eq_true_iff.mpr ⟨row_24_8, (Bool.and_eq_true_iff.mpr ⟨row_24_7, (Bool.and_eq_true_iff.mpr ⟨row_24_6, (Bool.and_eq_true_iff.mpr ⟨row_24_5, (Bool.and_eq_true_iff.mpr ⟨row_24_4, (Bool.and_eq_true_iff.mpr ⟨row_24_3, (Bool.and_eq_true_iff.mpr ⟨row_24_2, (Bool.and_eq_true_iff.mpr ⟨row_24_1, (Bool.and_eq_true_iff.mpr ⟨row_24_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_25_0 : checkRow 25 0 = true := by decide +kernel
theorem row_25_1 : checkRow 25 1 = true := by decide +kernel
theorem row_25_2 : checkRow 25 2 = true := by decide +kernel
theorem row_25_3 : checkRow 25 3 = true := by decide +kernel
theorem row_25_4 : checkRow 25 4 = true := by decide +kernel
theorem row_25_5 : checkRow 25 5 = true := by decide +kernel
theorem row_25_6 : checkRow 25 6 = true := by decide +kernel
theorem row_25_7 : checkRow 25 7 = true := by decide +kernel
theorem row_25_8 : checkRow 25 8 = true := by decide +kernel
theorem row_25_9 : checkRow 25 9 = true := by decide +kernel
theorem row_25_10 : checkRow 25 10 = true := by decide +kernel
theorem row_25_11 : checkRow 25 11 = true := by decide +kernel
theorem row_25_12 : checkRow 25 12 = true := by decide +kernel
theorem mass_25 : checkAll 25 = true := (Bool.and_eq_true_iff.mpr ⟨row_25_12, (Bool.and_eq_true_iff.mpr ⟨row_25_11, (Bool.and_eq_true_iff.mpr ⟨row_25_10, (Bool.and_eq_true_iff.mpr ⟨row_25_9, (Bool.and_eq_true_iff.mpr ⟨row_25_8, (Bool.and_eq_true_iff.mpr ⟨row_25_7, (Bool.and_eq_true_iff.mpr ⟨row_25_6, (Bool.and_eq_true_iff.mpr ⟨row_25_5, (Bool.and_eq_true_iff.mpr ⟨row_25_4, (Bool.and_eq_true_iff.mpr ⟨row_25_3, (Bool.and_eq_true_iff.mpr ⟨row_25_2, (Bool.and_eq_true_iff.mpr ⟨row_25_1, (Bool.and_eq_true_iff.mpr ⟨row_25_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_26_0 : checkRow 26 0 = true := by decide +kernel
theorem row_26_1 : checkRow 26 1 = true := by decide +kernel
theorem row_26_2 : checkRow 26 2 = true := by decide +kernel
theorem row_26_3 : checkRow 26 3 = true := by decide +kernel
theorem row_26_4 : checkRow 26 4 = true := by decide +kernel
theorem row_26_5 : checkRow 26 5 = true := by decide +kernel
theorem row_26_6 : checkRow 26 6 = true := by decide +kernel
theorem row_26_7 : checkRow 26 7 = true := by decide +kernel
theorem row_26_8 : checkRow 26 8 = true := by decide +kernel
theorem row_26_9 : checkRow 26 9 = true := by decide +kernel
theorem row_26_10 : checkRow 26 10 = true := by decide +kernel
theorem row_26_11 : checkRow 26 11 = true := by decide +kernel
theorem row_26_12 : checkRow 26 12 = true := by decide +kernel
theorem row_26_13 : checkRow 26 13 = true := by decide +kernel
theorem mass_26 : checkAll 26 = true := (Bool.and_eq_true_iff.mpr ⟨row_26_13, (Bool.and_eq_true_iff.mpr ⟨row_26_12, (Bool.and_eq_true_iff.mpr ⟨row_26_11, (Bool.and_eq_true_iff.mpr ⟨row_26_10, (Bool.and_eq_true_iff.mpr ⟨row_26_9, (Bool.and_eq_true_iff.mpr ⟨row_26_8, (Bool.and_eq_true_iff.mpr ⟨row_26_7, (Bool.and_eq_true_iff.mpr ⟨row_26_6, (Bool.and_eq_true_iff.mpr ⟨row_26_5, (Bool.and_eq_true_iff.mpr ⟨row_26_4, (Bool.and_eq_true_iff.mpr ⟨row_26_3, (Bool.and_eq_true_iff.mpr ⟨row_26_2, (Bool.and_eq_true_iff.mpr ⟨row_26_1, (Bool.and_eq_true_iff.mpr ⟨row_26_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem row_27_0 : checkRow 27 0 = true := by decide +kernel
theorem row_27_1 : checkRow 27 1 = true := by decide +kernel
theorem row_27_2 : checkRow 27 2 = true := by decide +kernel
theorem row_27_3 : checkRow 27 3 = true := by decide +kernel
theorem row_27_4 : checkRow 27 4 = true := by decide +kernel
theorem row_27_5 : checkRow 27 5 = true := by decide +kernel
theorem row_27_6 : checkRow 27 6 = true := by decide +kernel
theorem row_27_7 : checkRow 27 7 = true := by decide +kernel
theorem row_27_8 : checkRow 27 8 = true := by decide +kernel
theorem row_27_9 : checkRow 27 9 = true := by decide +kernel
theorem row_27_10 : checkRow 27 10 = true := by decide +kernel
theorem row_27_11 : checkRow 27 11 = true := by decide +kernel
theorem row_27_12 : checkRow 27 12 = true := by decide +kernel
theorem row_27_13 : checkRow 27 13 = true := by decide +kernel
theorem mass_27 : checkAll 27 = true := (Bool.and_eq_true_iff.mpr ⟨row_27_13, (Bool.and_eq_true_iff.mpr ⟨row_27_12, (Bool.and_eq_true_iff.mpr ⟨row_27_11, (Bool.and_eq_true_iff.mpr ⟨row_27_10, (Bool.and_eq_true_iff.mpr ⟨row_27_9, (Bool.and_eq_true_iff.mpr ⟨row_27_8, (Bool.and_eq_true_iff.mpr ⟨row_27_7, (Bool.and_eq_true_iff.mpr ⟨row_27_6, (Bool.and_eq_true_iff.mpr ⟨row_27_5, (Bool.and_eq_true_iff.mpr ⟨row_27_4, (Bool.and_eq_true_iff.mpr ⟨row_27_3, (Bool.and_eq_true_iff.mpr ⟨row_27_2, (Bool.and_eq_true_iff.mpr ⟨row_27_1, (Bool.and_eq_true_iff.mpr ⟨row_27_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem check_all_28 : checkRange checkAll 28 = true := (Bool.and_eq_true_iff.mpr ⟨mass_27, (Bool.and_eq_true_iff.mpr ⟨mass_26, (Bool.and_eq_true_iff.mpr ⟨mass_25, (Bool.and_eq_true_iff.mpr ⟨mass_24, (Bool.and_eq_true_iff.mpr ⟨mass_23, (Bool.and_eq_true_iff.mpr ⟨mass_22, (Bool.and_eq_true_iff.mpr ⟨mass_21, (Bool.and_eq_true_iff.mpr ⟨mass_20, (Bool.and_eq_true_iff.mpr ⟨mass_19, (Bool.and_eq_true_iff.mpr ⟨mass_18, (Bool.and_eq_true_iff.mpr ⟨mass_17, (Bool.and_eq_true_iff.mpr ⟨mass_16, (Bool.and_eq_true_iff.mpr ⟨mass_15, (Bool.and_eq_true_iff.mpr ⟨mass_14, (Bool.and_eq_true_iff.mpr ⟨mass_13, (Bool.and_eq_true_iff.mpr ⟨mass_12, (Bool.and_eq_true_iff.mpr ⟨mass_11, (Bool.and_eq_true_iff.mpr ⟨mass_10, (Bool.and_eq_true_iff.mpr ⟨mass_9, (Bool.and_eq_true_iff.mpr ⟨mass_8, (Bool.and_eq_true_iff.mpr ⟨mass_7, (Bool.and_eq_true_iff.mpr ⟨mass_6, (Bool.and_eq_true_iff.mpr ⟨mass_5, (Bool.and_eq_true_iff.mpr ⟨mass_4, (Bool.and_eq_true_iff.mpr ⟨mass_3, (Bool.and_eq_true_iff.mpr ⟨mass_2, (Bool.and_eq_true_iff.mpr ⟨mass_1, (Bool.and_eq_true_iff.mpr ⟨mass_0, (rfl : true = true)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
theorem finite_all (xs : List Nat)
    (hmin : ∀ x ∈ xs, 2 ≤ x) (hord : xs.Pairwise (· ≤ ·))
    (hm : xs.sum < 28) : estimatorOK xs = true :=
  finite_all_from_checks xs hmin hord hm check_all_28
#print axioms check_all_28
#print axioms finite_all
end MassEstimatorAgent48
