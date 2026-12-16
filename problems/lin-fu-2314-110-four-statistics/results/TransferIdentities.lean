import Std

/-! Core-only Lean 4 verification of the transfer-operator identities in
Agent 92's Lin--Fu candidate proof. All matrix indices start at zero
(index i corresponds to root degree i+1). The coefficient parameter
z ranges over arbitrary integers; row weights are multiplied by z to
avoid a Laurent monomial. No computational enumeration or axioms. -/
namespace LinFuTransfer

abbrev Vec := Nat → Int

def total : Nat → Vec → Int
  | 0, _ => 0
  | n+1, a => total n a + a n

theorem total_add (n : Nat) (a b : Vec) :
    total n (fun i => a i + b i) = total n a + total n b := by
  induction n with
  | zero => simp [total]
  | succ n ih => simp only [total, ih]; omega

theorem total_smul (n : Nat) (c : Int) (a : Vec) :
    total n (fun i => c * a i) = c * total n a := by
  induction n with
  | zero => simp [total]
  | succ n ih => simp only [total, ih]; grind

theorem total_congr (n : Nat) (a b : Vec)
    (h : ∀ i, i < n → a i = b i) : total n a = total n b := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [total]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem total_zero (n : Nat) : total n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [total, ih]

theorem total_delta (n j : Nat) (v : Int) :
    total n (fun i => if i = j then v else 0) = if j < n then v else 0 := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    simp only [total, ih]
    by_cases h : j < n
    · have h1 : n ≠ j := by omega
      have h2 : j < n+1 := by omega
      simp [h, h1, h2]
    · by_cases h1 : n = j
      · subst j; simp
      · have h2 : ¬ j < n+1 := by omega
        simp [h, h1, h2]

-- Index 0 is degree 1.
def me (z : Int) (j k : Nat) : Int :=
  if j < k then (Int.ofNat j + 1) * z
  else if j = k then Int.ofNat k + 1 else 0

def ne (z : Int) (j k : Nat) : Int :=
  if j < k then (Int.ofNat j + 1) * z
  else if j = k then Int.ofNat k + z else 0

def he (z : Int) (j k : Nat) : Int :=
  if j < k then z
  else if j = k then (if k = 0 then z else 1) else 0

theorem ne_me (z : Int) (j k : Nat) :
    ne z j k = me z j k + (if k = j then z - 1 else 0) := by
  by_cases h : j < k
  · have h1 : k ≠ j := by omega
    simp [ne, me, h, h1]
  · by_cases h1 : j = k
    · subst k; simp [ne, me]; omega
    · have h2 : k ≠ j := Ne.symm h1
      simp [ne, me, h, h1, h2]

theorem ne_first (z : Int) (k : Nat) : ne z 0 k = z := by
  cases k with
  | zero => simp [ne]
  | succ k => simp [ne]

-- Entrywise form of (N-H)F=FN; F is a shift times the leaf variable.
theorem shift_entry (z : Int) (j k : Nat) :
    ne z (j+1) (k+1) - he z (j+1) (k+1) = ne z j k := by
  by_cases h : j < k
  · have hh : j+1 < k+1 := by omega
    simp [ne, he, h, hh]; grind
  · by_cases h1 : j = k
    · subst k; simp [ne, he]; omega
    · have hh : ¬ j+1 < k+1 := by omega
      have hh1 : j+1 ≠ k+1 := by omega
      simp [ne, he, h, h1, hh]

theorem shift_first_row (z : Int) (k : Nat) :
    ne z 0 (k+1) - he z 0 (k+1) = 0 := by
  simp [ne, he]

def mat (K : Nat) (e : Nat → Nat → Int) (a : Vec) : Vec :=
  fun j => total K (fun k => e j k * a k)

def M (K : Nat) (z : Int) := mat K (me z)
def N (K : Nat) (z : Int) := mat K (ne z)

theorem mat_add (K : Nat) (e : Nat → Nat → Int) (a b : Vec) (j : Nat) :
    mat K e (fun i => a i+b i) j = mat K e a j + mat K e b j := by
  unfold mat
  rw [← total_add]
  apply total_congr
  intro i hi
  grind

theorem mat_smul (K : Nat) (e : Nat → Nat → Int) (a : Vec) (c : Int) (j : Nat) :
    mat K e (fun i => c*a i) j = c*mat K e a j := by
  unfold mat
  rw [← total_smul]
  apply total_congr
  intro i hi
  grind

theorem N_eq_M (K : Nat) (z : Int) (a : Vec) (j : Nat) (hj : j < K) :
    N K z a j = M K z a j + (z-1)*a j := by
  unfold N M mat
  have h : total K (fun k => ne z j k*a k) =
      total K (fun k => me z j k*a k + (if k=j then (z-1)*a j else 0)) := by
    apply total_congr
    intro k hk
    rw [ne_me]
    by_cases h1 : k=j
    · subst k; simp; grind
    · simp [h1]
  rw [h, total_add, total_delta]
  simp [hj]

theorem N_row0 (K : Nat) (z : Int) (a : Vec) :
    N K z a 0 = z*total K a := by
  unfold N mat
  simp only [ne_first]
  exact total_smul K z a

theorem N_total (K : Nat) (z : Int) (a : Vec) :
    total K (N K z a) = total K (M K z a) + (z-1)*total K a := by
  calc
    total K (N K z a) = total K (fun j => M K z a j + (z-1)*a j) := by
      apply total_congr
      exact fun j hj => N_eq_M K z a j hj
    _ = _ := by rw [total_add, total_smul]

-- This row is z*s^T from the manuscript: coefficient 1 at index 0,
-- coefficient z at positive indices.  Multiplication by z avoids division.
def rowS (K : Nat) (z : Int) (a : Vec) : Int :=
  z * total K a + (1-z) * a 0

theorem row_identity (K : Nat) (z : Int) (a : Vec) :
    rowS K z (N K z a) = z*total K (M K z a) := by
  unfold rowS
  rw [N_total, N_row0]
  grind

-- Only indices < K matter: matrices are K-by-K.
def Agree (K : Nat) (a b : Vec) := ∀ j, j < K → a j = b j

theorem mat_congr (K : Nat) (e : Nat → Nat → Int) (a b : Vec)
    (h : Agree K a b) : Agree K (mat K e a) (mat K e b) := by
  intro j hj
  unfold mat
  apply total_congr
  intro i hi
  rw [h i hi]

theorem commute_N_M (K : Nat) (z : Int) (a : Vec) :
    Agree K (M K z (N K z a)) (N K z (M K z a)) := by
  intro j hj
  have hh : Agree K (N K z a) (fun i => M K z a i + (z-1)*a i) :=
    fun i hi => N_eq_M K z a i hi
  calc
    M K z (N K z a) j = M K z (fun i => M K z a i + (z-1)*a i) j :=
      mat_congr K (me z) _ _ hh j hj
    _ = M K z (M K z a) j + (z-1)*M K z a j := by
      unfold M
      rw [mat_add, mat_smul]
    _ = N K z (M K z a) j := (N_eq_M K z (M K z a) j hj).symm

def iterM (K : Nat) (z : Int) : Nat → Vec → Vec
  | 0, a => a
  | r+1, a => M K z (iterM K z r a)

theorem commute_iter (K : Nat) (z : Int) (r : Nat) (a : Vec) :
    Agree K (iterM K z r (N K z a)) (N K z (iterM K z r a)) := by
  induction r with
  | zero => intro j hj; rfl
  | succ r ih =>
    intro j hj
    simp only [iterM]
    calc
      M K z (iterM K z r (N K z a)) j =
          M K z (N K z (iterM K z r a)) j := mat_congr K (me z) _ _ ih j hj
      _ = N K z (M K z (iterM K z r a)) j := commute_N_M K z _ j hj

theorem row_congr (K : Nat) (z : Int) (a b : Vec) (hK : 0 < K)
    (h : Agree K a b) : rowS K z a = rowS K z b := by
  unfold rowS
  rw [total_congr K a b h, h 0 hK]

-- Exactly the truncated first-path identity, with r here one less
-- than the cutoff in the paper, and the entire row multiplied by z.
theorem truncated_transfer (K : Nat) (z : Int) (r : Nat) (a : Vec)
    (hK : 0 < K) :
    rowS K z (iterM K z r (N K z a)) = z*total K (iterM K z (r+1) a) := by
  calc
    rowS K z (iterM K z r (N K z a)) = rowS K z (N K z (iterM K z r a)) :=
      row_congr K z _ _ hK (commute_iter K z r a)
    _ = _ := row_identity K z _

end LinFuTransfer
