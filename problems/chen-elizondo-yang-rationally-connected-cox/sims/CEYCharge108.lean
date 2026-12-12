import Std
namespace CEYCharge108
structure V where
  a : Int
  b : Int
  c : Int
  d : Int
  e : Int
  f : Int
  g : Int
  h : Int
  i : Int
  deriving DecidableEq, Repr, Inhabited

def nn (v : V) : Prop := 0 ≤ v.a ∧ 0 ≤ v.b ∧ 0 ≤ v.c ∧ 0 ≤ v.d ∧ 0 ≤ v.e ∧
  0 ≤ v.f ∧ 0 ≤ v.g ∧ 0 ≤ v.h ∧ 0 ≤ v.i

def le (u v : V) : Prop := u.a ≤ v.a ∧ u.b ≤ v.b ∧ u.c ≤ v.c ∧ u.d ≤ v.d ∧
  u.e ≤ v.e ∧ u.f ≤ v.f ∧ u.g ≤ v.g ∧ u.h ≤ v.h ∧ u.i ≤ v.i

instance (v : V) : Decidable (nn v) := by unfold nn; infer_instance
instance (u v : V) : Decidable (le u v) := by unfold le; infer_instance

def z : V := ⟨0,0,0,0,0,0,0,0,0⟩
def cycle : V := ⟨3,2,4,6,5,4,3,2,1⟩
def scale (t : Int) (v : V) : V := ⟨t*v.a,t*v.b,t*v.c,t*v.d,t*v.e,t*v.f,t*v.g,t*v.h,t*v.i⟩
def add (u v : V) : V := ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.d+v.d,u.e+v.e,u.f+v.f,u.g+v.g,u.h+v.h,u.i+v.i⟩
def neg (u : V) : V := scale (-1) u

def slack (x v : V) : V := ⟨
  x.a - 2*v.a + v.d,
  x.b - 2*v.b + v.c,
  x.c - 2*v.c + v.b + v.d,
  x.d - 2*v.d + v.a + v.c + v.e,
  x.e - 2*v.e + v.d + v.f,
  x.f - 2*v.f + v.e + v.g,
  x.g - 2*v.g + v.f + v.h,
  x.h - 2*v.h + v.g + v.i,
  x.i - 2*v.i + v.h⟩

def wt (v : V) : Int := 3*v.a+2*v.b+4*v.c+6*v.d+5*v.e+4*v.f+3*v.g+2*v.h+v.i

theorem weight_preserved (x v : V) : wt (slack x v) = wt x := by
  rcases v with ⟨a,b,c,d,e,f,g,h,i⟩
  simp [wt, slack]
  omega

def base (s x : V) : V :=
  let r := add s (neg x)
  let h := r.i
  let g := r.h + 2*h
  let f := r.g + 2*g - h
  let e := r.f + 2*f - g
  let d := r.e + 2*e - f
  let a := (d-r.a)/2
  let b := (d-2*r.b-r.c)/3
  let c := r.b + 2*b
  ⟨a,b,c,d,e,f,g,h,0⟩

theorem base_identity (x v : V) : v = add (base (slack x v) x) (scale v.i cycle) := by
  rcases v with ⟨a,b,c,d,e,f,g,h,i⟩
  simp only [base, slack, add, neg, scale, cycle]
  congr 1 <;> omega

-- A feasible normalized base must have exactly the proposed slack.
theorem base_slack (x v : V) : slack x (base (slack x v) x) = slack x v := by
  rcases v with ⟨a,b,c,d,e,f,g,h,i⟩
  simp only [base, slack, add, neg, scale]
  congr 1 <;> omega

def ceilDiv (n k : Int) : Int := (n+k-1)/k

def shift (u : V) : Int :=
  max 0 (max (ceilDiv (-u.a) 3) (max (ceilDiv (-u.b) 2)
    (max (ceilDiv (-u.c) 4) (max (ceilDiv (-u.d) 6)
    (max (ceilDiv (-u.e) 5) (max (ceilDiv (-u.f) 4)
    (max (ceilDiv (-u.g) 3) (ceilDiv (-u.h) 2))))))))

def firstNonzero (u : V) : V := add u (scale (if u=z then 1 else shift u) cycle)

theorem min_shift (u : V) (t : Int) (ht : 0 ≤ t) (hn : nn (add u (scale t cycle))) : shift u ≤ t := by
  simp [nn, add, scale, cycle] at hn
  simp only [shift, ceilDiv]
  omega

theorem first_le (u : V) (t : Int) (ht : 0 ≤ t) (hn : nn (add u (scale t cycle)))
    (hne : add u (scale t cycle) ≠ z) : le (firstNonzero u) (add u (scale t cycle)) := by
  have h := min_shift u t ht hn
  have ht' : (if u=z then 1 else shift u) ≤ t := by
    by_cases hz : u=z
    · simp [hz]
      by_cases h0 : t=0
      · subst t
        exact False.elim (hne (by simp [hz, add, scale, cycle, z]))
      · omega
    · simpa [hz] using h
  simp [firstNonzero, add, scale, cycle, le]
  omega

-- Enumeration of nonnegative weighted compositions. This is a finite
-- proof obligation with total weight at most six, not a bound on v.
def weightList : List Nat → List Nat → Nat
  | a::as, b::bs => a*b + weightList as bs
  | _, _ => 0

def comps : List Nat → Nat → List (List Nat)
  | [], t => if t=0 then [[]] else []
  | w::ws, t => (List.range (t/w+1)).flatMap fun c => (comps ws (t-w*c)).map (c::·)

theorem comps_complete (ws ss : List Nat) (hl : ss.length = ws.length)
    (hw : ∀ w ∈ ws, 0<w) : ss ∈ comps ws (weightList ws ss) := by
  induction ws generalizing ss with
  | nil => cases ss <;> simp_all [comps, weightList]
  | cons w ws ih =>
    cases ss with
    | nil => simp at hl
    | cons s ss =>
      have hw0 := hw w (by simp)
      have hs : s ≤ (w*s+weightList ws ss)/w := by
        apply (Nat.le_div_iff_mul_le hw0).mpr
        rw [Nat.mul_comm s w]
        omega
      have hm : s ∈ List.range ((w*s+weightList ws ss)/w+1) := by
        simp; omega
      have heq : w*s+weightList ws ss-w*s=weightList ws ss := by omega
      simp only [comps, weightList, List.mem_flatMap]
      refine ⟨s, hm, ?_⟩
      rw [heq]
      apply List.mem_map.mpr
      exact ⟨ss, ih ss (by simpa using hl) (fun v hv => hw v (by simp [hv])), rfl⟩

def weights : List Nat := [3,2,4,6,5,4,3,2,1]
def toList (v : V) : List Nat := [v.a.toNat,v.b.toNat,v.c.toNat,v.d.toNat,v.e.toNat,v.f.toNat,v.g.toNat,v.h.toNat,v.i.toNat]
def fromList (l : List Nat) : V := ⟨l[0]!,l[1]!,l[2]!,l[3]!,l[4]!,l[5]!,l[6]!,l[7]!,l[8]!⟩

theorem from_to (v : V) (h : nn v) : fromList (toList v) = v := by
  rcases v with ⟨a,b,c,d,e,f,g,h,i⟩
  simp [nn] at *
  simp [fromList, toList]
  congr 1 <;> omega

theorem weight_toList (v : V) (h : nn v) : (weightList weights (toList v) : Int) = wt v := by
  rcases v with ⟨a,b,c,d,e,f,g,h,i⟩
  simp [nn] at *
  simp [weightList, weights, toList, wt]
  omega

def xs : List V := [⟨1,0,0,0,0,0,0,0,0⟩,⟨0,1,0,0,0,0,0,0,0⟩,⟨0,0,1,0,0,0,0,0,0⟩,
  ⟨0,0,0,1,0,0,0,0,0⟩,⟨0,0,0,0,1,0,0,0,0⟩,⟨0,0,0,0,0,1,0,0,0⟩,
  ⟨0,0,0,0,0,0,1,0,0⟩,⟨0,0,0,0,0,0,0,1,0⟩,⟨0,0,0,0,0,0,0,0,1⟩]

def extra : V → List V := fun x =>
  if x=xs[0]! then [⟨2,1,2,3,2,1,0,0,0⟩] else
  if x=xs[1]! then [⟨2,2,3,4,3,2,1,0,0⟩] else
  if x=xs[2]! then [⟨1,1,2,2,1,0,0,0,0⟩] else
  if x=xs[3]! then [⟨1,0,1,2,1,0,0,0,0⟩] else
  if x=xs[4]! then [⟨1,0,1,2,2,1,0,0,0⟩] else
  if x=xs[5]! then [⟨1,0,1,2,2,2,1,0,0⟩] else
  if x=xs[6]! then [⟨1,0,1,2,2,2,2,1,0⟩] else
  if x=xs[7]! then [⟨1,0,1,2,2,2,2,2,1⟩,⟨3,2,4,6,5,4,3,2,0⟩] else []

def checks (x : V) (s : List Nat) : Bool :=
  let u := base (fromList s) x
  if slack x u ≠ fromList s then true else
  (cycle :: extra x).any (fun c => decide (le c (firstNonzero u)))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_check : xs.all (fun x => (comps weights (wt x).toNat).all (checks x)) = true := by decide

theorem le_trans (a b c : V) (hab : le a b) (hbc : le b c) : le a c := by
  simp [le] at *; omega

/-- For arbitrary nonnegative integer multiplicities on the affine E8
subtree, a single unit charge suffices only if one of the explicit
finite minimal witness patterns is contained. -/
theorem one_charge (x v : V) (hx : x ∈ xs) (hv : nn v) (hne : v ≠ z)
    (hs : nn (slack x v)) : ∃ c ∈ cycle :: extra x, le c v := by
  have hm := comps_complete weights (toList (slack x v)) (by simp [toList, weights]) (by decide)
  have hw := weight_toList (slack x v) hs
  rw [weight_preserved] at hw
  have hw' : weightList weights (toList (slack x v)) = (wt x).toNat := by omega
  rw [hw'] at hm
  have hcheck := List.all_eq_true.mp finite_check x hx
  have hp := List.all_eq_true.mp hcheck (toList (slack x v)) hm
  simp only [checks, from_to (slack x v) hs, base_slack, ne_eq, not_true_eq_false, ite_false] at hp
  obtain ⟨c,hc,hcl⟩ := List.any_eq_true.mp hp
  have hle : le c (firstNonzero (base (slack x v) x)) := of_decide_eq_true hcl
  have hvb := base_identity x v
  have hti : 0 ≤ v.i := by exact hv.2.2.2.2.2.2.2.2
  have hbnn : nn (add (base (slack x v) x) (scale v.i cycle)) := by rw [← hvb]; exact hv
  have hbne : add (base (slack x v) x) (scale v.i cycle) ≠ z := by rw [← hvb]; exact hne
  have hfin := first_le _ _ hti hbnn hbne
  rw [← hvb] at hfin
  exact ⟨c,hc,le_trans _ _ _ hle hfin⟩

#print axioms weight_preserved
#print axioms base_identity
#print axioms base_slack
#print axioms min_shift
#print axioms first_le
#print axioms comps_complete
#print axioms from_to
#print axioms weight_toList
#print axioms finite_check
#print axioms one_charge
end CEYCharge108
