import Std

namespace HampIE37

-- Exact coefficients of (z-1)^s, with coefficients outside degree zero.
def powerCoeff : Nat → Nat → Int
  | 0, k => if k=0 then 1 else 0
  | s+1, 0 => -powerCoeff s 0
  | s+1, k+1 => powerCoeff s k - powerCoeff s (k+1)

-- A list of sizes of all selections from the true entries. Multiplicity matters.
def selections : List Bool → List Nat
  | [] => [0]
  | b::bs => let xs := selections bs
             if b then xs ++ xs.map Nat.succ else xs

def trues : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + trues bs

def coeff (xs : List Nat) (k : Nat) : Int := (xs.map (fun s => powerCoeff s k)).sum

theorem coeff_append (xs ys : List Nat) (k : Nat) :
    coeff (xs++ys) k = coeff xs k + coeff ys k := by
  simp [coeff,List.map_append,List.sum_append]

theorem coeff_succ_zero (xs : List Nat) : coeff (xs.map Nat.succ) 0 = -coeff xs 0 := by
  induction xs with
  | nil => simp [coeff]
  | cons s xs ih =>
    simp only [coeff,List.map_cons,List.sum_cons,powerCoeff] at *
    grind

theorem coeff_succ_next (xs : List Nat) (k : Nat) :
    coeff (xs.map Nat.succ) (k+1) = coeff xs k - coeff xs (k+1) := by
  induction xs with
  | nil => simp [coeff]
  | cons s xs ih =>
    simp only [coeff,List.map_cons,List.sum_cons,powerCoeff] at *
    grind

-- For one actual assignment, summing (z-1)^|J| over every subset of its
-- true absence events gives exactly z^(number of true absence events).
-- This is coefficient-level equality, not merely equality at test points.
theorem selection_identity (bs : List Bool) (k : Nat) :
    coeff (selections bs) k = if k=trues bs then 1 else 0 := by
  induction bs generalizing k with
  | nil => cases k <;> rfl
  | cons b bs ih =>
    cases b
    · simpa [selections,trues] using ih k
    · cases k with
      | zero =>
        simp only [selections,trues,ite_true]
        rw [coeff_append,coeff_succ_zero]
        grind
      | succ k =>
        simp only [selections,trues,ite_true]
        rw [coeff_append,coeff_succ_next]
        have h : k+1 = 1+trues bs ↔ k=trues bs := by omega
        simp only [h,← ih k]
        grind

-- Summing over any finite assignment universe proves the histogram transform.
def histogram : List (List Bool) → Nat → Int
  | [], _ => 0
  | b::bs, k => (if k=trues b then 1 else 0) + histogram bs k

def allTerms : List (List Bool) → List Nat
  | [] => []
  | b::bs => selections b ++ allTerms bs

theorem histogram_transform (bs : List (List Bool)) (k : Nat) :
    coeff (allTerms bs) k = histogram bs k := by
  induction bs with
  | nil => simp [allTerms,histogram,coeff]
  | cons b bs ih =>
    rw [allTerms,coeff_append,selection_identity,ih,histogram]

-- Literal independent path assignments. `forced` true requires occupation;
-- `prev` is the occupation of the immediately preceding site.
def valid : List Bool → Bool → List Bool → Bool
  | [], _, [] => true
  | f::fs, p, x::xs => (!f || x) && (!p || !x) && valid fs x xs
  | _, _, _ => false

def assignments : List Bool → Bool → List (List Bool)
  | [], _ => [[]]
  | f::fs, p =>
    (if f then [] else (assignments fs false).map (fun xs => false::xs)) ++
    (if p then [] else (assignments fs true).map (fun xs => true::xs))

def countPath : List Bool → Bool → Nat
  | [], _ => 1
  | f::fs, p => (if f then 0 else countPath fs false) + (if p then 0 else countPath fs true)

theorem path_count (fs : List Bool) (p : Bool) :
    (assignments fs p).length = countPath fs p := by
  induction fs generalizing p with
  | nil => simp [assignments,countPath]
  | cons f fs ih => cases f <;> cases p <;> simp [assignments,countPath,ih]

theorem path_assignments_literal (fs : List Bool) (p : Bool) (xs : List Bool) :
    xs ∈ assignments fs p ↔ valid fs p xs = true := by
  induction fs generalizing p xs with
  | nil => cases xs <;> simp [assignments,valid]
  | cons f fs ih =>
    cases xs with
    | nil => cases f <;> cases p <;> simp [assignments,valid]
    | cons x xs => cases f <;> cases p <;> cases x <;>
        simp [assignments,valid,ih]

theorem assignments_nodup (fs : List Bool) (p : Bool) : (assignments fs p).Nodup := by
  induction fs generalizing p with
  | nil => simp [assignments]
  | cons f fs ih =>
    cases f <;> cases p <;> simp [assignments,List.pairwise_append,List.Nodup,List.pairwise_map] at * <;> first | exact ih | exact ih.1 | exact ih.2

#print axioms selection_identity
#print axioms histogram_transform
#print axioms path_count
#print axioms path_assignments_literal
#print axioms assignments_nodup
end HampIE37
