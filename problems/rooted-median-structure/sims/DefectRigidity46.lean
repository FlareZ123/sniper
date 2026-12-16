import Std

namespace DefectRigidity46

/-- The nonnegative slack form of the exact local port and activation costs.
`H` is high-weight lattice surplus, `Z` is weight-two lattice surplus,
`I` is the number of inactive weight-two edges, `V` the selected virtual
rank-two tags, and `X` mixed skeleton surplus. No truncated subtraction. -/
theorem local_defect (P X H Z I V L D A S T : Nat)
    (hP : 6 ≤ P) (hV : V ≤ H) (hI : I ≤ Z)
    (port : L + X + 3*V = A + S)
    (activation : A + 6*I = D + T) :
    ∃ delta : Nat,
      delta = S + T + 3*(H-V) + 6*(Z-I) ∧
      P*(X+H+Z) + L = D +
        (P-1)*X + (P-3)*H + (P-6)*Z + delta := by
  refine ⟨S+T+3*(H-V)+6*(Z-I), rfl, ?_⟩
  have h1 : P*X = (P-1)*X + X := by
    have e : P = (P-1)+1 := by omega
    calc P*X = ((P-1)+1)*X := congrArg (fun n => n*X) e
      _ = (P-1)*X+X := by simp [Nat.add_mul]
  have h3 : P*H = (P-3)*H + 3*H := by
    have e : P = (P-3)+3 := by omega
    calc P*H = ((P-3)+3)*H := congrArg (fun n => n*H) e
      _ = (P-3)*H+3*H := by simp [Nat.add_mul]
  have h6 : P*Z = (P-6)*Z + 6*Z := by
    have e : P = (P-6)+6 := by omega
    calc P*Z = ((P-6)+6)*Z := congrArg (fun n => n*Z) e
      _ = (P-6)*Z+6*Z := by simp [Nat.add_mul]
  simp only [Nat.mul_add]
  omega

structure Profile where
  B : Nat
  s : Nat
  L : Nat
  D : Nat
  deriving Repr

def base : List Profile → Nat
  | [] => 1
  | p::ps => p.B * base ps

def sizes : List Profile → Nat
  | [] => 1
  | p::ps => (p.B+p.s) * sizes ps

def linear : List Profile → Nat
  | [] => 0
  | p::ps => p.s * base ps + p.B * linear ps

def mixed : List Profile → Nat
  | [] => 0
  | p::ps => p.B * mixed ps + p.s * (linear ps + mixed ps)

/-- Exact expansion, including every higher-order mixed term. -/
theorem expansion (ps : List Profile) : sizes ps = base ps + linear ps + mixed ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [sizes, base, linear, mixed, ih, Nat.add_mul, Nat.mul_add]
    omega

/-- The pref-aware linear term assigns the product of all *other* bases
to the surplus in each coordinate. -/
def weighted (pref : Nat) : List Profile → Nat
  | [] => 0
  | p::ps => (pref * base ps)*p.s + weighted (pref*p.B) ps

theorem weighted_eq (ps : List Profile) (pre : Nat) : weighted pre ps = pre * linear ps := by
  induction ps generalizing pre with
  | nil => simp [weighted, linear]
  | cons p ps ih =>
    simp only [weighted, linear, ih, Nat.mul_add, Nat.mul_assoc]
    rw [Nat.mul_comm (base ps) p.s]

def localCost (pref : Nat) : List Profile → Nat
  | [] => 0
  | p::ps => (pref * base ps)*p.s + p.L + localCost (pref*p.B) ps

def sumL : List Profile → Nat
  | [] => 0
  | p::ps => p.L + sumL ps

def sumD : List Profile → Nat
  | [] => 0
  | p::ps => p.D + sumD ps

def sumS : List Profile → Nat
  | [] => 0
  | p::ps => p.s + sumS ps

def LocalBound (margin pref : Nat) : List Profile → Prop
  | [] => True
  | p::ps => p.D + margin*p.s ≤ (pref * base ps)*p.s + p.L ∧
      LocalBound margin (pref*p.B) ps

theorem localCost_eq (ps : List Profile) (pre : Nat) :
    localCost pre ps = weighted pre ps + sumL ps := by
  induction ps generalizing pre with
  | nil => rfl
  | cons p ps ih =>
    simp only [localCost, weighted, sumL, ih]
    omega

theorem localCost_lower (ps : List Profile) (margin pre : Nat)
    (h : LocalBound margin pre ps) :
    sumD ps + margin*sumS ps ≤ localCost pre ps := by
  induction ps generalizing pre with
  | nil => simp [sumD, sumS, localCost]
  | cons p ps ih =>
    have hp := h.1
    have ht := ih (pre*p.B) h.2
    simp only [sumD, sumS, localCost, Nat.mul_add]
    omega

/-- Quantitative near-optimal stability of the product bound, from the
pointwise local margin. Includes the exact nonnegative mixed term. -/
theorem global_defect (ps : List Profile) (margin N : Nat)
    (h : LocalBound margin 1 ps)
    (graph : sizes ps + sumL ps ≤ N) :
    base ps + sumD ps + margin*sumS ps + mixed ps ≤ N := by
  have h1 := localCost_lower ps margin 1 h
  rw [localCost_eq, weighted_eq, Nat.one_mul] at h1
  rw [expansion] at graph
  omega

end DefectRigidity46

#print axioms DefectRigidity46.local_defect
#print axioms DefectRigidity46.expansion
#print axioms DefectRigidity46.weighted_eq
#print axioms DefectRigidity46.localCost_eq
#print axioms DefectRigidity46.localCost_lower
#print axioms DefectRigidity46.global_defect
