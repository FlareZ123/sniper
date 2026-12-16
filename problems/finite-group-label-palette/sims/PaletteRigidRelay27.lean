import Std

namespace PaletteRigidRelay27

-- All local residues are normalized by subtracting the root offset.
-- A message consists of two masks of cavity residues (excluding the
-- edge bit to its parent). Bit zero/one is allowed exactly when some
-- cavity residue does not make the child total equal to the parent.
abbrev Msg := Nat × Nat

def bit (r : Nat) : Nat := 2^(r%4)
def const (u : Nat) : Msg := (bit u, bit u)
def anti (u : Nat) : Msg := (bit u, bit (u+2))
def pair (i : Fin 8) : Msg := if i.val < 4 then const i.val else anti (i.val-4)

def allowed (m r : Nat) : Bool := (m &&& (15 ^^^ bit r)) != 0

def counts : List Msg → Nat → List Nat
  | [], _ => [0]
  | p::ps, r =>
    let t := counts ps r
    (if allowed p.1 r then t else []) ++
    (if allowed p.2 (r+3) then t.map (·+1) else [])

-- The actual literal edge-sum recurrence, with parent contribution b.
def cavity (ps : List Msg) (b : Nat) : Nat :=
  (List.range 4).foldl (fun m z =>
    if (counts ps ((z+b)%4)).any (fun s => s%4 == z) then m ||| bit z else m) 0

def singleton (m : Nat) : Bool := m == 1 || m == 2 || m == 4 || m == 8

def rigid (ps : List Msg) : Bool := singleton (cavity ps 0) && singleton (cavity ps 1)

def bad (ps : List Msg) : Bool := cavity ps 1 == 0

def grow (ps : List Msg) (i : Nat) (b : Bool) (z : Nat) : List Msg :=
  ps.modify i fun m => if b then (m.1,m.2 ||| bit z) else (m.1 ||| bit z,m.2)

-- Leaf, two-child, and four-child cases of the complete rigid-tree grammar.
theorem rigid_two : ∀ i j : Fin 8, rigid [pair i,pair j] = true →
    ((i=4 ∧ j=1 ∨ i=1 ∧ j=4) ∧
       cavity [pair i,pair j] 0 = 2 ∧ cavity [pair i,pair j] 1 = 2) ∨
    (i=1 ∧ j=1 ∧ cavity [pair i,pair j] 0 = 1 ∧ cavity [pair i,pair j] 1 = 4) := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem rigid_four : ∀ i j k l : Fin 8, rigid [pair i,pair j,pair k,pair l] = false := by decide

-- A bad decorated degree-two root has only the displayed one-/three-branch
-- types. No other normalized equal-parity selections can fail b=1.
theorem bad_one : ∀ i : Fin 8, bad [pair i] = true →
    i=1 ∧ cavity [pair i] 0=3 ∧ cavity [pair i] 2=3 := by decide

theorem bad_three : ∀ i j k : Fin 8, bad [pair i,pair j,pair k] = true →
    ((i=5 ∧ j=2 ∧ k=2) ∨ (i=2 ∧ j=5 ∧ k=2) ∨ (i=2 ∧ j=2 ∧ k=5)) ∧
      cavity [pair i,pair j,pair k] 0=7 ∧ cavity [pair i,pair j,pair k] 2=14 := by decide

-- Any genuinely additional allowed child residue breaks the exact
-- singleton/b=1 obstruction. Permuting children leaves counts unchanged.
theorem rigid_growth : ∀ i : Fin 2, ∀ b : Bool, ∀ z : Fin 4,
  let p := [anti 0,const 1]
  let q := [const 1,const 1]
  ((grow p i.val b z.val ≠ p) → rigid (grow p i.val b z.val) = false) ∧
  ((grow q i.val b z.val ≠ q) → rigid (grow q i.val b z.val) = false) := by decide

theorem bad_growth_one : ∀ b : Bool, ∀ z : Fin 4,
  let p := [const 1]
  grow p 0 b z.val ≠ p → bad (grow p 0 b z.val) = false := by decide

theorem bad_growth_three : ∀ i : Fin 3, ∀ b : Bool, ∀ z : Fin 4,
  let p := [anti 1,const 2,const 2]
  grow p i.val b z.val ≠ p → bad (grow p i.val b z.val) = false := by decide

-- Weight in the two-residue balanced-boundary sector.
def weight (g d a : Nat) : Nat :=
  let lo := (g+4-((d/2+(if g=1 || d%2=1 then 1 else 0))%4))%4
  if (a+4-lo)%4 < 2 then 0 else 1

theorem weight_bridge : ∀ g : Fin 2, ∀ a : Fin 4,
    weight g.val 3 a.val = weight g.val 1 ((a.val+1)%4) ∧
    weight g.val 5 a.val = weight g.val 3 ((a.val+1)%4) := by decide

-- Two alternate balanced offsets of a rigid root-leaf pair yield three
-- available final residues at either equal core-bit choice.
def pairMask (a : Nat) : Nat := bit a ||| bit (a+1)
def altEven (a : Nat) : Nat := if a%2=0 then (a+1)%4 else (a+3)%4

theorem paired_relay : ∀ a : Fin 4, ∀ x : Fin 2, ∀ r s : Fin 4,
  ∃ u : Fin 4, u ≠ r ∧ u ≠ s ∧
    ((pairMask (a.val+2*x.val) ||| pairMask (altEven a.val+2*x.val)) &&& bit u.val ≠ 0) := by decide

-- At odd ambient parity and lower (nonexceptional) offsets, the rigid
-- one-branch type is anchored at an odd residue, and the three-branch
-- type contains the pair anchored one step after its even root offset.
theorem odd_lower_relay : ∀ a : Fin 4, ∀ x : Fin 2,
  (a.val%2=1 → (pairMask (a.val+2*x.val) = pairMask ((a.val+2*x.val)%4))) ∧
  (a.val%2=0 → (pairMask (a.val+1+2*x.val) &&&
      (if x=0 then (bit a.val ||| bit (a.val+1) ||| bit (a.val+2))
       else (bit a.val ||| bit (a.val+1) ||| bit (a.val+3)))) =
       pairMask (a.val+1+2*x.val)) := by decide

-- All terminal metadata are periodic with degree modulo eight.
theorem weight_period (g d a : Nat) : weight g (d+8) a = weight g d a := by
  have hp : (d+8)%2=d%2 := by omega
  have hq : (d+8)/2=d/2+4 := by omega
  unfold weight
  rw [hp,hq]
  split <;> dsimp <;>
    first | rw [show (d/2+4+1)%4=(d/2+1)%4 by omega] | rw [show (d/2+4+0)%4=d/2%4 by omega]

def Fill : List (Fin 4 → Prop) → Fin 4 → Fin 4 → Prop
  | [], r, s => r ≠ s
  | P::ps, r, s => ∃ u, P u ∧ u ≠ r ∧ Fill ps u s

def AvoidTwo (P : Fin 4 → Prop) : Prop :=
  ∀ r s : Fin 4, ∃ u, P u ∧ u ≠ r ∧ u ≠ s

-- A nonempty path of free relays can satisfy arbitrary endpoint totals.
-- Each relay has at least three available residues at its fixed bit.
theorem fill_free (P : Fin 4 → Prop) (ps : List (Fin 4 → Prop))
    (h : ∀ Q ∈ P::ps, AvoidTwo Q) (r s : Fin 4) : Fill (P::ps) r s := by
  induction ps generalizing P r with
  | nil =>
    obtain ⟨u,hu,hr,hs⟩ := h P (by simp) r s
    exact ⟨u,hu,hr,hs⟩
  | cons Q qs ih =>
    obtain ⟨u,hu,hr,_⟩ := h P (by simp) r s
    exact ⟨u,hu,hr,ih Q (fun R hR => h R (by simp [hR])) u⟩

-- A deterministic finite-state aggregate recurrence repeats forever
-- once two levels agree. This is the unbounded justification of the
-- eight-step fold, not an assertion about a finite graph-size cutoff.
theorem fold_forever {A : Type} (step : A → A) (S : Nat → A)
    (hstep : ∀ k, S (k+1)=step (S k)) (k period : Nat)
    (hfold : S (k+period)=S k) (t : Nat) :
    S (k+period+t)=S (k+t) := by
  induction t with
  | zero => simpa using hfold
  | succ t ih =>
    rw [show k+period+(t+1) = k+period+t+1 by omega,
        show k+(t+1)=k+t+1 by omega,hstep,hstep,ih]

#print axioms weight_period
#print axioms fill_free
#print axioms fold_forever
#print axioms rigid_two
#print axioms rigid_four
#print axioms bad_one
#print axioms bad_three
#print axioms rigid_growth
#print axioms bad_growth_one
#print axioms bad_growth_three
#print axioms weight_bridge
#print axioms paired_relay
#print axioms odd_lower_relay

end PaletteRigidRelay27
