import Std

namespace MeteredInterval27

abbrev State := List (Nat × Nat) -- (absolute departure slot, parking site)

def project (b : Nat) (q : State) : State := q.filter (fun z => decide (z.2 < b))
def free (q : State) (x : Nat) : Bool := !(q.any (fun z => z.2 == x))
def restrict (b : Nat) : Option Nat → Option Nat
  | none => none
  | some x => if x < b then some x else none

def scan (f : Nat → Bool) (p : Nat) : Nat → Option Nat
  | 0 => none
  | k+1 => if f p then some p else scan f (p+1) k

theorem scan_ge {f : Nat → Bool} {p k x : Nat} (h : scan f p k = some x) : p ≤ x := by
  induction k generalizing p with
  | zero => simp [scan] at h
  | succ k ih =>
    simp only [scan] at h
    split at h
    · simp_all
    · have h' := ih h
      omega

theorem scan_high (f : Nat → Bool) (p k b : Nat) (h : b ≤ p) :
    restrict b (scan f p k) = none := by
  cases e : scan f p k with
  | none => rfl
  | some x =>
    have hx := scan_ge e
    simp [restrict, show ¬ x < b by omega]

theorem scan_project_congr (f g : Nat → Bool) (p k b : Nat)
    (h : ∀ x, x < b → f x = g x) :
    restrict b (scan f p k) = restrict b (scan g p k) := by
  induction k generalizing p with
  | zero => rfl
  | succ k ih =>
    by_cases hp : p < b
    · simp only [scan, h p hp]
      split
      · rfl
      · exact ih (p+1)
    · rw [scan_high f p (k+1) b (by omega), scan_high g p (k+1) b (by omega)]

theorem any_project (q : State) (x b : Nat) (h : x < b) :
    (project b q).any (fun z => z.2 == x) = q.any (fun z => z.2 == x) := by
  induction q with
  | nil => rfl
  | cons z zs ih =>
    by_cases hz : z.2 < b
    · change ((z::zs).filter (fun a => decide (a.2 < b))).any (fun a => a.2 == x) = _
      simp only [List.filter_cons, decide_eq_true_eq, hz, ite_true, List.any_cons]
      exact congrArg (fun v => (z.2 == x) || v) ih
    · have he : z.2 ≠ x := by omega
      have hb : (z.2 == x) = false := by simp [he]
      change ((z::zs).filter (fun a => decide (a.2 < b))).any (fun a => a.2 == x) = _
      simp only [List.filter_cons, decide_eq_true_eq, hz, ite_false, List.any_cons, hb, Bool.false_or]
      exact ih

theorem free_project_congr (q r : State) (b : Nat) (h : project b q = project b r)
    (x : Nat) (hx : x < b) : free q x = free r x := by
  unfold free
  rw [← any_project q x b hx, ← any_project r x b hx, h]

def choose (n : Nat) (q : State) (p : Option Nat) : Option Nat :=
  match p with
  | none => none
  | some a => scan (free q) a (n+1-a)

theorem choose_project_congr (n b : Nat) (q r : State) (p : Option Nat)
    (h : project b q = project b r) :
    restrict b (choose n q p) = restrict b (choose n r p) := by
  cases p with
  | none => rfl
  | some a => exact scan_project_congr _ _ _ _ _ (free_project_congr q r b h)

def insert (i : Nat) (o : Option Nat) (q : State) : State :=
  match o with
  | none => q
  | some x => (i,x)::q

def evict (i : Nat) (q : State) : State := q.filter (fun z => decide (i < z.1))

def step (n t i : Nat) (q : State) (p : Option Nat) : State :=
  evict i (insert (i+t) (choose n q p) q)

theorem project_insert (b i : Nat) (o : Option Nat) (q : State) :
    project b (insert i o q) = insert i (restrict b o) (project b q) := by
  cases o with
  | none => rfl
  | some x => by_cases h : x < b <;> simp [project, insert, restrict, h]

theorem project_evict (b i : Nat) (q : State) :
    project b (evict i q) = evict i (project b q) := by
  simp only [project, evict, List.filter_filter]
  congr 1
  funext z
  exact Bool.and_comm _ _

theorem step_project (n t i b : Nat) (q r : State) (p : Option Nat)
    (h : project b q = project b r) :
    project b (step n t i q p) = project b (step n t i r p) := by
  simp only [step, project_evict, project_insert, h, choose_project_congr n b q r p h]

theorem step_delete_high (n t i b : Nat) (q r : State) (p : Option Nat)
    (h : project b q = project b r)
    (high : restrict b (choose n q p) = none) :
    project b (step n t i q p) = project b (step n t i r none) := by
  simp only [step, project_evict, project_insert, h, high]
  rfl

structure Slot where
  time : Nat
  life : Nat
  pref : Option Nat
  erase : Bool

def run (n : Nat) (erasing : Bool) (q : State) : List Slot → State
  | [] => q
  | s::ss => run n erasing (step n s.life s.time q (if erasing && s.erase then none else s.pref)) ss

def safeErase (n b : Nat) (q : State) : List Slot → Prop
  | [] => True
  | s::ss => (s.erase = true → restrict b (choose n q s.pref) = none) ∧
      safeErase n b (step n s.life s.time q s.pref) ss

theorem projected_run_delete (n b : Nat) (q r : State) (slots : List Slot)
    (h : project b q = project b r) (safe : safeErase n b q slots) :
    project b (run n false q slots) = project b (run n true r slots) := by
  induction slots generalizing q r with
  | nil => exact h
  | cons s ss ih =>
    simp only [safeErase] at safe
    simp only [run, Bool.false_and, Bool.true_and, Bool.false_eq_true, ite_false]
    by_cases he : s.erase = true
    · rw [ite_eq_left he]
      exact ih _ _ (step_delete_high n s.life s.time b q r s.pref h (safe.1 he)) safe.2
    · rw [ite_eq_right he]
      exact ih _ _ (step_project n s.life s.time b q r s.pref h) safe.2

-- Exact scalar subcertificates for the analytic generating-function proof.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def chooseNat (n k : Nat) : Nat := if k > n then 0 else fact n / (fact k * fact (n-k))
def p (l : Nat) : Nat := (l+1)^(l-1)

def coeffs : Nat → List Nat
  | 0 => [1]
  | n+1 => let old := coeffs n
           old ++ [2*p (n+1) + ((List.range n).map (fun i => chooseNat (n+1) (i+1) * p (i+1) * old[n-i]!)).foldl (·+·) 0]

theorem finite_coeffs : ((List.range 5).all (fun i => decide (6*(coeffs 5)[i+1]! ≤ 5*3^(i+1)*fact (i+1)))) = true := by decide

theorem coeff_tail : 24*7^5 < 720*3^6 := by decide

theorem log_supersolution_third : 2*30*(3*9*29^2+9^3) > 19*3*29^3 := by decide

theorem log_supersolution_sixth : 2*1080*(3*41*401^2+41^3) > 221*3*401^3 := by decide

abbrev Poly := List Int
def addP (a b : Poly) : Poly := (List.range (max a.length b.length)).map (fun i => a[i]?.getD 0 + b[i]?.getD 0)
def mulP (a b : Poly) : Poly := (List.range (a.length+b.length-1)).map (fun k =>
  ((List.range (k+1)).map (fun i => a[i]?.getD 0 * b[k-i]?.getD 0)).foldl (·+·) 0)
def scaleP (c : Int) (a : Poly) : Poly := a.map (c*·)
def onePlus (j : Nat) : Poly := (List.range (j+1)).map (fun i => (chooseNat j i : Int))
def shiftP (j : Nat) (a : Poly) : Poly := List.replicate j 0 ++ a

def numH : Poly := mulP [1,-3] [0,5,11]
def denH : Poly := mulP [1,-3,-3] [5,-15,-15,-33]
def numL (c j m : Nat) : Poly := ((List.range j).map (fun i =>
  shiftP (i+1) (scaleP ((m/(i+2)*c^(i+1) : Nat) : Int) (onePlus (j-i-1))))).foldl addP []
def comparison (c j m : Nat) : Poly :=
  addP (mulP denH (numL c j m)) (scaleP (- (m : Int)) (mulP (onePlus j) numH))
def transformed (d : Nat) (a : Poly) : Poly :=
  let deg := a.length-1
  (List.range (deg+1)).map (fun i => ((List.range (i+1)).map (fun k =>
    a[k]! * ((d^(deg-k)*chooseNat (deg-k) (i-k) : Nat) : Int))).foldl (·+·) 0)
def cert (c d j m : Nat) : Bool :=
  let a := comparison c j m
  a.head! == 0 && (transformed d a.tail!).all (fun x => decide (x > 0))

theorem separated_5_6 : cert 5 6 6 420 = true := by decide
theorem separated_4_8 : cert 4 8 3 12 = true := by decide
theorem separated_3_13 : cert 3 13 3 12 = true := by decide

#print axioms projected_run_delete
#print axioms step_delete_high
#print axioms scan_project_congr
#print axioms finite_coeffs
#print axioms coeff_tail
#print axioms log_supersolution_third
#print axioms log_supersolution_sixth
#print axioms separated_5_6
#print axioms separated_4_8
#print axioms separated_3_13

end MeteredInterval27
