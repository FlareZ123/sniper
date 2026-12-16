import Std

namespace EventNewton32

-- Integer Pascal triangle, avoiding any external Mathlib dependency.
def chooseI : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, j+1 => chooseI n j + chooseI n (j+1)

def delta (f : Nat → Int) (n : Nat) : Int := f (n+1)-f n

def diff : Nat → (Nat → Int) → Nat → Int
  | 0, f => f
  | d+1, f => diff d (delta f)

@[simp] theorem choose_zero (n : Nat) : chooseI n 0 = 1 := by cases n <;> rfl
@[simp] theorem choose_at_zero (j : Nat) : chooseI 0 j = if j=0 then 1 else 0 := by
  cases j <;> simp [chooseI]

theorem delta_choose (c j : Nat) :
    delta (fun n => chooseI (n+c) (j+1)) = fun n => chooseI (n+c) j := by
  funext n
  simp only [delta]
  rw [show (n+1)+c = (n+c)+1 by omega, chooseI]
  omega

theorem delta_choose_zero (c : Nat) :
    delta (fun n => chooseI (n+c) 0) = fun _ => 0 := by
  funext n
  simp [delta]

theorem diff_zero (d n : Nat) : diff d (fun _ => 0) n = 0 := by
  induction d with
  | zero => rfl
  | succ d ih =>
    have he : delta (fun _ => 0) = fun _ => 0 := by funext n; simp [delta]
    rw [diff,he,ih]

theorem diff_choose (d j c n : Nat) :
    diff d (fun x => chooseI (x+c) j) n =
      if d≤j then chooseI (n+c) (j-d) else 0 := by
  induction d generalizing j with
  | zero => simp [diff]
  | succ d ih =>
    cases j with
    | zero =>
      rw [diff,delta_choose_zero,diff_zero]
      simp
    | succ j =>
      rw [diff,delta_choose,ih]
      have h : d+1≤j+1 ↔ d≤j := by omega
      simp [h]

-- Newton coefficient extraction at the origin, exactly (not only the top degree).
theorem newton_basis (d j : Nat) :
    diff d (fun n => chooseI n j) 0 = if d=j then 1 else 0 := by
  have h := diff_choose d j 0 0
  simp at h
  rw [h]
  by_cases hj : d≤j
  · simp [hj, show j-d=0 ↔ d=j by omega]
  · have hn : d≠j := by omega
    simp [hj,hn]

-- Zero active gaps have a delta mass at q=0, not a negative-binomial polynomial.
def completion (h q : Nat) : Int :=
  match h with
  | 0 => if q=0 then 1 else 0
  | h+1 => chooseI (q+h) h

def extract (g : Nat) (f : Nat→Int) : Int :=
  match g with
  | 0 => f 0
  | g+1 => diff g (fun n => f (n+1)) 0

-- The triangular property suffices for tensor inversion at a fixed total gap count.
theorem extract_zero_above (g h : Nat) (hlt : h<g) :
    extract g (completion h) = 0 := by
  cases g with
  | zero => omega
  | succ g =>
    cases h with
    | zero =>
      have he : (fun n => completion 0 (n+1)) = fun _ => 0 := by
        funext n; simp [completion]
      rw [extract,he,diff_zero]
    | succ h =>
      have he : (fun n => completion (h+1) (n+1)) = fun n => chooseI (n+(h+1)) h := by
        funext n; change chooseI ((n+1)+h) h = chooseI (n+(h+1)) h; congr 1; omega
      rw [extract,he,diff_choose]
      have hn : ¬ g≤h := by omega
      simp [hn]

theorem extract_diagonal (g : Nat) : extract g (completion g) = 1 := by
  cases g with
  | zero => rfl
  | succ g =>
    have he : (fun n => completion (g+1) (n+1)) = fun n => chooseI (n+(g+1)) g := by
      funext n; change chooseI ((n+1)+g) g = chooseI (n+(g+1)) g; congr 1; omega
    rw [extract,he,diff_choose]
    simp

-- Exact length and maximal-span/component distinction in the saturation claim.
theorem event_length_bound (k s b M : Nat) (hb : 1≤b) (h : M+s+b≤k) :
    2*k-s+M≤3*k-1 := by omega

theorem saturated_components (k b r M g : Nat) (hk : 1≤k) (hr : 1≤r)
    (hrb : r≤b) (hM : M+b≤k) (hg : g+r=2*k+M) :
    g≤3*k-2 ∧ (g=3*k-2 ↔ r=1 ∧ b=1 ∧ M+1=k) := by omega

#print axioms delta_choose
#print axioms diff_choose
#print axioms newton_basis
#print axioms extract_zero_above
#print axioms extract_diagonal
#print axioms event_length_bound
#print axioms saturated_components
end EventNewton32
