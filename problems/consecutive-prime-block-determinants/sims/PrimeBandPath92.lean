import Lean

/-! Full finite five-edge path capacity theorem. A and B have capacities
one and two per direction-minimum, respectively. The analytic reduction
from prime orders to this path is stated separately. -/
namespace PrimeBandPath92

def step (a b : Nat) : Prop := a+1=b ∨ b+1=a

def path : List Nat → Prop
  | [] => True
  | [_] => True
  | a::b::xs => step a b ∧ path (b::xs)

def bounded (l : List Nat) : Prop := ∀ x ∈ l, x ≤ 5

def fstep (t a b : Nat) : Nat := if a=t ∧ b=t+1 then 1 else 0
def bstep (t a b : Nat) : Nat := if a=t+1 ∧ b=t then 1 else 0

def forward (t : Nat) : List Nat → Nat
  | a::b::xs => fstep t a b + forward t (b::xs)
  | _ => 0

def backward (t : Nat) : List Nat → Nat
  | a::b::xs => bstep t a b + backward t (b::xs)
  | _ => 0

def side (t a : Nat) : Int := if a≤t then 0 else 1

def finish : List Nat → Nat
  | [] => 0
  | [a] => a
  | _::b::xs => finish (b::xs)

theorem step_flux (t a b : Nat) (h : step a b) :
    (fstep t a b : Int) - (bstep t a b : Int) = side t b-side t a := by
  unfold fstep bstep side step at *
  split <;> split <;> split <;> split <;> omega

theorem flow (t a : Nat) (xs : List Nat) (hp : path (a::xs)) :
    (forward t (a::xs):Int)-(backward t (a::xs):Int) = side t (finish (a::xs))-side t a := by
  induction xs generalizing a with
  | nil => simp [forward,backward,finish]
  | cons b bs ih =>
    have hp' : step a b ∧ path (b::bs) := hp
    have h := ih b hp'.2
    have hs := step_flux t a b hp'.1
    simp only [forward,backward,finish]
    omega

theorem imbalance (t a : Nat) (xs : List Nat) (hp : path (a::xs)) :
    forward t (a::xs) ≤ backward t (a::xs)+1 ∧ backward t (a::xs) ≤ forward t (a::xs)+1 := by
  have h := flow t a xs hp
  unfold side at h
  split at h <;> split at h <;> omega

theorem closed_balance (t a : Nat) (xs : List Nat) (hp : path (a::xs))
    (hc : finish (a::xs)=a) : forward t (a::xs)=backward t (a::xs) := by
  have h := flow t a xs hp
  rw [hc] at h
  omega

def totals (l : List Nat) : Nat :=
    forward 0 l+backward 0 l+forward 1 l+backward 1 l+
    forward 2 l+backward 2 l+forward 3 l+backward 3 l+
    forward 4 l+backward 4 l

theorem step_total (a b : Nat) (ha : a≤5) (hb : b≤5) (h : step a b) :
    fstep 0 a b+bstep 0 a b+fstep 1 a b+bstep 1 a b+
    fstep 2 a b+bstep 2 a b+fstep 3 a b+bstep 3 a b+
    fstep 4 a b+bstep 4 a b=1 := by
  have ha' : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 := by omega
  have hb' : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 ∨ b=5 := by omega
  rcases ha' with rfl | rfl | rfl | rfl | rfl | rfl <;>
    rcases hb' with rfl | rfl | rfl | rfl | rfl | rfl <;>
    first | decide | simp [step] at h

theorem total_edges (a : Nat) (xs : List Nat) (hp : path (a::xs)) (hb : bounded (a::xs)) :
    xs.length = totals (a::xs) := by
  induction xs generalizing a with
  | nil => simp [totals,forward,backward]
  | cons b bs ih =>
    have hp' : step a b ∧ path (b::bs) := hp
    have ha : a≤5 := hb a (by simp)
    have hb' : b≤5 := hb b (by simp)
    have htail : bounded (b::bs) := by
      intro x hx
      exact hb x (by simp [hx])
    have h := ih b hp'.2 htail
    have hs := step_total a b ha hb' hp'.1
    unfold totals at *
    simp only [List.length_cons,forward,backward]
    omega

def cap (t n : Nat) (l : List Nat) : Prop := forward t l≤n ∨ backward t l≤n

theorem open_cap (t n a : Nat) (xs : List Nat) (hp : path (a::xs))
    (hcap : cap t n (a::xs)) : forward t (a::xs)+backward t (a::xs)≤2*n+1 := by
  have h := imbalance t a xs hp
  unfold cap at hcap
  omega

theorem closed_cap (t n a : Nat) (xs : List Nat) (hp : path (a::xs))
    (hc : finish (a::xs)=a) (hcap : cap t n (a::xs)) :
    forward t (a::xs)+backward t (a::xs)≤2*n := by
  have h := closed_balance t a xs hp hc
  unfold cap at hcap
  omega

theorem open_length (a : Nat) (xs : List Nat) (hp : path (a::xs)) (hb : bounded (a::xs))
    (c0 : cap 0 1 (a::xs)) (c1 : cap 1 2 (a::xs)) (c2 : cap 2 1 (a::xs))
    (c3 : cap 3 2 (a::xs)) (c4 : cap 4 1 (a::xs)) : (a::xs).length≤20 := by
  have h := total_edges a xs hp hb
  have h0 := open_cap 0 1 a xs hp c0
  have h1 := open_cap 1 2 a xs hp c1
  have h2 := open_cap 2 1 a xs hp c2
  have h3 := open_cap 3 2 a xs hp c3
  have h4 := open_cap 4 1 a xs hp c4
  unfold totals at h
  simp only [List.length_cons]
  omega

theorem closed_length (a : Nat) (xs : List Nat) (hp : path (a::xs)) (hb : bounded (a::xs))
    (hc : finish (a::xs)=a)
    (c0 : cap 0 1 (a::xs)) (c1 : cap 1 2 (a::xs)) (c2 : cap 2 1 (a::xs))
    (c3 : cap 3 2 (a::xs)) (c4 : cap 4 1 (a::xs)) : xs.length≤14 := by
  have h := total_edges a xs hp hb
  have h0 := closed_cap 0 1 a xs hp hc c0
  have h1 := closed_cap 1 2 a xs hp hc c1
  have h2 := closed_cap 2 1 a xs hp hc c2
  have h3 := closed_cap 3 2 a xs hp hc c3
  have h4 := closed_cap 4 1 a xs hp hc c4
  unfold totals at h
  omega

/-- The extra global group restrictions strengthen the open-walk bound to
    sixteen edges. The duplicated coarse label 2 receives A-targets from
    backward edge 0 and forward edge 4. If that sum is at least two, every
    other A target-label count is at most one. Two separated B target labels
    cannot both have at least three. -/
theorem forward_group_bound (f0 b0 f1 b1 f2 b2 f3 b3 f4 b4 : Nat)
    (h0 : b0≤f0 ∧ f0≤b0+1) (h1 : b1≤f1 ∧ f1≤b1+1)
    (h2 : b2≤f2 ∧ f2≤b2+1) (h3 : b3≤f3 ∧ f3≤b3+1)
    (h4 : b4≤f4 ∧ f4≤b4+1)
    (c0 : b0≤1) (c1 : b1≤2) (c2 : b2≤1) (c3 : b3≤2) (c4 : b4≤1)
    (hc : b0+f4<2 ∨ (f0≤1 ∧ b2≤1 ∧ f2≤1 ∧ b4≤1))
    (hb : f1≤2 ∨ f3≤2) :
    f0+b0+f1+b1+f2+b2+f3+b3+f4+b4≤16 := by omega

theorem backward_group_bound (f0 b0 f1 b1 f2 b2 f3 b3 f4 b4 : Nat)
    (h0 : f0≤b0 ∧ b0≤f0+1) (h1 : f1≤b1 ∧ b1≤f1+1)
    (h2 : f2≤b2 ∧ b2≤f2+1) (h3 : f3≤b3 ∧ b3≤f3+1)
    (h4 : f4≤b4 ∧ b4≤f4+1)
    (c0 : f0≤1) (c1 : f1≤2) (c2 : f2≤1) (c3 : f3≤2) (c4 : f4≤1)
    (hc : b0+f4<2 ∨ (f0≤1 ∧ b2≤1 ∧ f2≤1 ∧ b4≤1))
    (hb : b1≤2 ∨ b3≤2) :
    f0+b0+f1+b1+f2+b2+f3+b3+f4+b4≤16 := by omega

theorem forward_direction (t a : Nat) (xs : List Nat) (hp : path (a::xs))
    (hd : a≤finish (a::xs)) :
    backward t (a::xs)≤forward t (a::xs) ∧ forward t (a::xs)≤backward t (a::xs)+1 := by
  have h := flow t a xs hp
  unfold side at h
  split at h <;> split at h <;> omega

theorem backward_direction (t a : Nat) (xs : List Nat) (hp : path (a::xs))
    (hd : finish (a::xs)≤a) :
    forward t (a::xs)≤backward t (a::xs) ∧ backward t (a::xs)≤forward t (a::xs)+1 := by
  have h := flow t a xs hp
  unfold side at h
  split at h <;> split at h <;> omega

theorem open_group_length (a : Nat) (xs : List Nat) (hp : path (a::xs)) (hb : bounded (a::xs))
    (_c0 : cap 0 1 (a::xs)) (c1 : cap 1 2 (a::xs)) (c2 : cap 2 1 (a::xs))
    (c3 : cap 3 2 (a::xs)) (c4 : cap 4 1 (a::xs))
    (hc : backward 0 (a::xs)+forward 4 (a::xs)<2 ∨
      (forward 0 (a::xs)≤1 ∧ backward 2 (a::xs)≤1 ∧ forward 2 (a::xs)≤1 ∧ backward 4 (a::xs)≤1))
    (hf : forward 1 (a::xs)≤2 ∨ forward 3 (a::xs)≤2)
    (hr : backward 1 (a::xs)≤2 ∨ backward 3 (a::xs)≤2) : (a::xs).length≤17 := by
  have ht := total_edges a xs hp hb
  unfold totals at ht
  unfold cap at _c0 c1 c2 c3 c4
  by_cases hd : a≤finish (a::xs)
  · have h0 := forward_direction 0 a xs hp hd
    have h1 := forward_direction 1 a xs hp hd
    have h2 := forward_direction 2 a xs hp hd
    have h3 := forward_direction 3 a xs hp hd
    have h4 := forward_direction 4 a xs hp hd
    have h := forward_group_bound (forward 0 (a::xs)) (backward 0 (a::xs))
      (forward 1 (a::xs)) (backward 1 (a::xs)) (forward 2 (a::xs)) (backward 2 (a::xs))
      (forward 3 (a::xs)) (backward 3 (a::xs)) (forward 4 (a::xs)) (backward 4 (a::xs))
      h0 h1 h2 h3 h4 (by omega) (by omega) (by omega) (by omega) (by omega) hc hf
    simp only [List.length_cons]
    omega
  · have hd' : finish (a::xs)≤a := by omega
    have h0 := backward_direction 0 a xs hp hd'
    have h1 := backward_direction 1 a xs hp hd'
    have h2 := backward_direction 2 a xs hp hd'
    have h3 := backward_direction 3 a xs hp hd'
    have h4 := backward_direction 4 a xs hp hd'
    have h := backward_group_bound (forward 0 (a::xs)) (backward 0 (a::xs))
      (forward 1 (a::xs)) (backward 1 (a::xs)) (forward 2 (a::xs)) (backward 2 (a::xs))
      (forward 3 (a::xs)) (backward 3 (a::xs)) (forward 4 (a::xs)) (backward 4 (a::xs))
      h0 h1 h2 h3 h4 (by omega) (by omega) (by omega) (by omega) (by omega) hc hr
    simp only [List.length_cons]
    omega

theorem global_group_bound (n k : Nat) (hk : k≤6) (hn : n≤18*k) : n≤108 := by omega

/-- Coarse labels 0..4 have edges of length 2 or 3. The only internal
    label with neighbors on opposite sides is 2. At 2 a sign-alternating
    walk must turn back. -/
def coarseStep (a b : Nat) : Prop := a+2=b ∨ b+2=a ∨ a+3=b ∨ b+3=a

theorem central_turn (a b : Nat) (ha : a≤4) (hb : b≤4)
    (h1 : coarseStep a 2) (h2 : coarseStep 2 b)
    (halt : (a<2 ∧ b<2) ∨ (2<a ∧ 2<b)) : a=b := by
  unfold coarseStep at *
  omega

def lift (a neighbor : Nat) : Nat :=
  if a=2 then (if neighbor=4 then 0 else 5)
  else if a=4 then 1 else if a=1 then 2 else if a=3 then 3 else 4

theorem lift_edge (a b : Nat) (ha : a≤4) (hb : b≤4) (h : coarseStep a b) :
    step (lift a b) (lift b a) ∧ lift a b≤5 ∧ lift b a≤5 ∧
    ((a+2=b ∨ b+2=a) ↔ (min (lift a b) (lift b a))%2=0) := by
  have ha' : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 := by omega
  have hb' : b=0 ∨ b=1 ∨ b=2 ∨ b=3 ∨ b=4 := by omega
  rcases ha' with rfl | rfl | rfl | rfl | rfl <;>
    rcases hb' with rfl | rfl | rfl | rfl | rfl <;>
    first | (simp [lift,step]; done) | simp [coarseStep] at h

#print axioms step_flux
#print axioms flow
#print axioms total_edges
#print axioms open_length
#print axioms closed_length
#print axioms forward_group_bound
#print axioms backward_group_bound
#print axioms open_group_length
#print axioms global_group_bound
#print axioms central_turn
#print axioms lift_edge
end PrimeBandPath92
