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
    (hm : xs.sum < 40) (hcheck : checkRange checkAll 40 = true) : estimatorOK xs = true := by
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
  have ha := checkRange_at checkAll 40 xs.sum hcheck hm
  have hb := checkRange_at (checkRow xs.sum) (xs.sum/2+1) c2 ha hc2
  have hc := checkRange_at (checkBranch xs.sum c2) ((xs.sum-2*c2)/3+1) c3 hb hc3
  unfold checkBranch at hc
  rw [hrem] at hc
  have h := List.all_eq_true.mp hc zs hin
  rw [hxs, hys]
  simpa only [List.append_assoc] using h

#print axioms partitions_complete
#print axioms finite_all_from_checks

end MassEstimatorAgent48
