import Std

/- Local exact residue and all-order XOR recurrence lemmas for the corrected
   decorated-cycle proof. Graph compression and the selection of defects are
   proved in the manuscript, not formalized here. -/
namespace CompressedCycle140

abbrev Bit := Fin 2
abbrev Res := Fin 4

def bx (a b : Bit) : Bit := (a.val + b.val) % 2 |> Fin.ofNat 2

def lo (a : Res) : Nat := a.val % 2
def hi (a : Res) : Nat := a.val / 2
abbrev flex (t : Res) : Prop := t.val % 2 = 1
abbrev legal (t u : Res) : Prop :=
  if t.val % 2 = 1 then u.val % 2 = 1 else u = t

def rA (a q p : Bit) (L : Res) : Res := Fin.ofNat 4 (1+a.val+q.val+p.val+L.val)
def rB (b q p delta : Bit) (R : Res) : Res :=
  Fin.ofNat 4 (1+b.val+q.val+(bx p delta).val+R.val)

def pairLowDiff (a b delta : Bit) (L R : Res) : Nat :=
  (a.val+b.val+delta.val+L.val+R.val)%2

abbrev special (delta : Bit) (L R : Res) : Prop :=
  delta.val=1 ∨ flex L ∨ flex R ∨ L.val/2 ≠ R.val/2

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem special_pair : ∀ (a b delta : Bit) (L R : Res) (eta : Bit),
    pairLowDiff a b delta L R=0 → special delta L R →
    ∃ (q p : Bit) (u v : Res), legal L u ∧ legal R v ∧
      lo (rA a q p u)=eta.val ∧ lo (rB b q p delta v)=eta.val ∧
      rA a q p u ≠ rB b q p delta v := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ordinary_pair : ∀ (a b delta : Bit) (L R : Res) (eta : Bit),
    pairLowDiff a b delta L R=1 →
    ∃ (q p : Bit), lo (rA a q p L)=eta.val ∧
      lo (rB b q p delta R)=1-eta.val ∧
      rA a q p L ≠ rB b q p delta R := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ordinary_left_high : ∀ (a b delta : Bit) (L R : Res) (eta h : Bit),
    pairLowDiff a b delta L R=1 → eta.val=(1+a.val+L.val)%2 →
    ∃ (q p : Bit), lo (rA a q p L)=eta.val ∧ hi (rA a q p L)=h.val ∧
      lo (rB b q p delta R)=1-eta.val ∧
      rA a q p L ≠ rB b q p delta R := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ordinary_right_high : ∀ (a b delta : Bit) (L R : Res) (eta h : Bit),
    pairLowDiff a b delta L R=1 → eta.val=(1+b.val+R.val)%2 →
    ∃ (q p : Bit), lo (rB b q p delta R)=eta.val ∧ hi (rB b q p delta R)=h.val ∧
      lo (rA a q p L)=1-eta.val ∧
      rA a q p L ≠ rB b q p delta R := by decide

-- A constant odd relay list is either {1,2} or {3,0}.
abbrev inPair (z : Bit) (r : Res) : Prop :=
  r.val=(1+2*z.val)%4 ∨ r.val=(2+2*z.val)%4

abbrev allowedRow (ellOdd : Bit) (z : Bit) (x y : Res) : Prop :=
  ¬ (inPair z x ∧ inPair z y ∧ (if ellOdd.val=1 then x≠y else x=y))

set_option maxHeartbeats 0 in
theorem odd_relay_phase_or_high : ∀ (ellOdd z : Bit) (x y : Res),
    (lo x+lo y)%2=1-ellOdd.val ∨ (hi x+hi y)%2=1-ellOdd.val →
    allowedRow ellOdd z x y := by decide

-- Even direct edge: the common edge bit cancels from the difference.
def evenRes (a e : Bit) (L : Res) : Res := Fin.ofNat 4 (1+a.val+e.val+L.val)

set_option maxHeartbeats 0 in
theorem even_middle_relation : ∀ (a e b : Bit) (L R : Res),
    ((lo (evenRes a e L)+lo (evenRes e b R))%2=1) ↔
    ((a.val+b.val+L.val+R.val)%2=1) := by decide

set_option maxHeartbeats 0 in
theorem even_rigid_opposite : ∀ (a e b : Bit) (L R : Res),
    L.val%2=0 → R.val%2=0 → L≠R → evenRes a e L≠evenRes e b R := by decide

-- Two discarded middle constraints at one flexible vertex: the neighbors
-- can be made equal by flipping one parity orbit, represented by a or b.
set_option maxHeartbeats 0 in
theorem two_neighbor_equal_criterion : ∀ (a b nu mu : Bit),
    (Fin.ofNat 4 (1+a.val+b.val+2*nu.val) =
      Fin.ofNat 4 (3-a.val-b.val+2*mu.val)) ↔
    ((a.val+b.val)%2 = (1+nu.val+mu.val)%2) := by decide

-- An all-order recurrence certificate. A transition sequence is closed iff
-- the XOR of its increments is zero, independently of the starting bit.
def xorList : List Bool → Bool
  | [] => false
  | d::ds => Bool.xor d (xorList ds)

def finish (x : Bool) : List Bool → Bool
  | [] => x
  | d::ds => finish (Bool.xor x d) ds

theorem finish_xor (x : Bool) (ds : List Bool) :
    finish x ds = Bool.xor x (xorList ds) := by
  induction ds generalizing x with
  | nil => cases x <;> rfl
  | cons d ds ih =>
    simp only [finish, xorList, ih]
    cases x <;> cases d <;> cases xorList ds <;> rfl

theorem closes_iff (x : Bool) (ds : List Bool) :
    finish x ds = x ↔ xorList ds = false := by
  rw [finish_xor]
  cases x <;> cases xorList ds <;> decide

inductive Realizes : Bool → List Bool → List Bool → Bool → Prop where
  | nil (x : Bool) : Realizes x [] [] x
  | cons (x d : Bool) (ds bits : List Bool) (y : Bool) :
      Realizes (Bool.xor x d) ds bits y →
      Realizes x (d::ds) ((Bool.xor x d)::bits) y

theorem recurrence_realized (x : Bool) (ds : List Bool) :
    ∃ bits, Realizes x ds bits (finish x ds) := by
  induction ds generalizing x with
  | nil => exact ⟨[], Realizes.nil x⟩
  | cons d ds ih =>
    obtain ⟨bits, hb⟩ := ih (Bool.xor x d)
    exact ⟨(Bool.xor x d)::bits, Realizes.cons x d ds bits (finish (Bool.xor x d) ds) hb⟩

theorem cyclic_realized (x : Bool) (ds : List Bool) (h : xorList ds = false) :
    ∃ bits, Realizes x ds bits x := by
  obtain ⟨bits, hb⟩ := recurrence_realized x ds
  have hh : finish x ds = x := (closes_iff x ds).2 h
  rw [hh] at hb
  exact ⟨bits,hb⟩

#print axioms special_pair
#print axioms ordinary_pair
#print axioms ordinary_left_high
#print axioms ordinary_right_high
#print axioms odd_relay_phase_or_high
#print axioms even_middle_relation
#print axioms even_rigid_opposite
#print axioms two_neighbor_equal_criterion
#print axioms finish_xor
#print axioms closes_iff
#print axioms recurrence_realized
#print axioms cyclic_realized
end CompressedCycle140
