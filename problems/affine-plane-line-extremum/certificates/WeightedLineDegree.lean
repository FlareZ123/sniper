import Std

/-! Exact finite arithmetic for the weighted line polynomial-degree proof.
The geometry and expectation calculation are analytic. The certificate below
proves the integer upper bounds for every admissible list of point weights.
No native_decide, sorry, or additional axioms are used. -/
namespace WeightedLineDegree

def scale : Nat := 1000000

def probNum (q c : Nat) : Nat → Nat
  | 0 => c
  | j + 1 => probNum q c j * (q-j) * (q-c)

def probDen (q c : Nat) : Nat → Nat
  | 0 => q*(q-c)+c
  | j + 1 => probDen q c j * ((q-(j+1))*(q-c)+c)

def upperCost (q d c : Nat) : Nat :=
  ((List.range (d+1)).map fun j =>
    let den := probDen q c j
    (d+1-j) * ((scale * probNum q c j + den - 1) / den)).sum

def choose2 (n : Nat) : Nat := n*(n-1)/2
def choose3 (n : Nat) : Nat := n*(n-1)*(n-2)/6

def potential (q d : Nat) : List Nat :=
  (List.range (q+1)).foldl (fun bs s =>
    bs ++ [((List.range (q-1)).foldl (fun best c =>
      if 2 ≤ c && c ≤ s then
        max best (upperCost q d c + bs[s-c]!) else best) 0)]) []

def atBudget (B : List Nat) (s : Nat) : Nat := B[s]!

def guards (q d : Nat) : Bool :=
  let e := d-1
  let r := q-e
  decide (1 ≤ d ∧ d < q ∧ 4 ≤ r ∧ e < r ∧ 2*e < r+3 ∧
    r*choose3 r > 2*choose3 (q-1) ∧
    (q % 2 = 0 → 2*e < r ∧ q+1 < 2*r ∧
       r*choose2 (r-1) > 2*choose2 (2*q-3-r)))

def transitionCheck (q d : Nat) (B : List Nat) : Bool :=
  (List.range (q+1)).all fun s =>
    (List.range (q-1)).all fun c =>
      if 2 ≤ c && c ≤ s then
        decide (upperCost q d c + atBudget B (s-c) ≤ atBudget B s)
      else true

def certificate (q d : Nat) : Bool :=
  let B := potential q d
  guards q d && transitionCheck q d B &&
    decide ((q-1) * atBudget B q < scale * choose3 (d+3))

theorem list_potential_bound (q : Nat) (cost B : Nat → Nat)
    (step : ∀ s c : Nat, s ≤ q → 2 ≤ c → c ≤ q-2 → c ≤ s →
        cost c + B (s-c) ≤ B s)
    (ws : List Nat) (valid : ∀ w ∈ ws, 2 ≤ w ∧ w ≤ q-2)
    (budget : ws.sum ≤ q) : (ws.map cost).sum ≤ B ws.sum := by
  induction ws with
  | nil => simp
  | cons c cs ih =>
    have hc := valid c (by simp)
    have hcs : ∀ w ∈ cs, 2 ≤ w ∧ w ≤ q-2 := by
      intro w hw
      exact valid w (List.mem_cons_of_mem c hw)
    have hs : c + cs.sum ≤ q := by simpa using budget
    have hb : cs.sum ≤ q := by omega
    have h := ih hcs hb
    have hs' := step (c+cs.sum) c hs hc.1 hc.2 (by omega)
    have hsub : c+cs.sum-c = cs.sum := by omega
    rw [hsub] at hs'
    simp only [List.map_cons, List.sum_cons]
    omega

theorem transitions_sound (q d : Nat) (B : List Nat)
    (h : transitionCheck q d B = true) :
    ∀ s c : Nat, s ≤ q → 2 ≤ c → c ≤ q-2 → c ≤ s →
      upperCost q d c + atBudget B (s-c) ≤ atBudget B s := by
  intro s c hs hc hcq hcs
  unfold transitionCheck at h
  have h1 := (List.all_eq_true.mp h) s (List.mem_range.mpr (by omega))
  have h2 := (List.all_eq_true.mp h1) c (List.mem_range.mpr (by omega))
  have hc' : decide (2 ≤ c) = true := decide_eq_true hc
  have hcs' : decide (c ≤ s) = true := decide_eq_true hcs
  simpa [hc, hcs] using h2

-- Individual kernel reductions keep the proof's exact arithmetic transparent.
set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem check7 : certificate 7 3 = true := by decide
theorem check8 : certificate 8 3 = true := by decide
theorem check9 : certificate 9 4 = true := by decide
theorem check11 : certificate 11 4 = true := by decide
theorem check13 : certificate 13 5 = true := by decide
theorem check16 : certificate 16 6 = true := by decide
theorem check17 : certificate 17 7 = true := by decide
theorem check19 : certificate 19 7 = true := by decide
theorem check23 : certificate 23 8 = true := by decide
theorem check25 : certificate 25 9 = true := by decide
theorem check27 : certificate 27 9 = true := by decide
theorem check29 : certificate 29 10 = true := by decide
theorem check31 : certificate 31 10 = true := by decide
theorem check32 : certificate 32 10 = true := by decide

def finiteCases : List (Nat × Nat) :=
  [(7,3),(8,3),(9,4),(11,4),(13,5),(16,6),(17,7),(19,7),
   (23,8),(25,9),(27,9),(29,10),(31,10),(32,10)]

theorem finite_cases_checked : ∀ q d : Nat, (q,d) ∈ finiteCases → certificate q d = true := by
  intro q d h
  simp [finiteCases] at h
  rcases h with h | h | h | h | h | h | h | h | h | h | h | h | h | h
  all_goals rcases h with ⟨rfl,rfl⟩
  all_goals first | exact check7 | exact check8 | exact check9 | exact check11 | exact check13 | exact check16 | exact check17 | exact check19 | exact check23 | exact check25 | exact check27 | exact check29 | exact check31 | exact check32

-- Extract the rank bound and the same graph arithmetic from the finite checks.
theorem every_point_profile (q d : Nat) (hc : (q,d) ∈ finiteCases)
    (ws : List Nat) (valid : ∀ w ∈ ws, 2 ≤ w ∧ w ≤ q-2)
    (sum : ws.sum = q) :
    (q-1) * (ws.map (upperCost q d)).sum < scale * choose3 (d+3) := by
  have h := finite_cases_checked q d hc
  simp only [certificate, Bool.and_eq_true_iff, decide_eq_true_eq] at h
  have ht := h.1.2
  have hr := h.2
  have hbound := list_potential_bound q (upperCost q d) (atBudget (potential q d))
    (transitions_sound q d _ ht) ws valid (by omega)
  rw [sum] at hbound
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left (q-1) hbound) hr

theorem all_graph_guards (q d : Nat) (hc : (q,d) ∈ finiteCases) : guards q d = true := by
  have h := finite_cases_checked q d hc
  simp only [certificate, Bool.and_eq_true_iff, decide_eq_true_eq] at h
  exact h.1.1

#print axioms every_point_profile
#print axioms all_graph_guards
#print axioms list_potential_bound
end WeightedLineDegree
