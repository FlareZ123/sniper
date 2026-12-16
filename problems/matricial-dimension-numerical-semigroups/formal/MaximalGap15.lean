import Lean

namespace MaximalGap15

def apery (r : Nat) : Nat := 40 * (r % 8) + 47 * (r / 8)
def good (n : Nat) : Prop := apery (n % 39) ≤ n
instance (n : Nat) : Decidable (good n) := inferInstanceAs (Decidable (_ ≤ _))
def mem (n : Nat) : Prop := ∃ a b c : Nat, n = 39*a + 40*b + 47*c

theorem table_residue : ∀ r : Fin 39, apery r.val % 39 = r.val := by decide
theorem table_bound : ∀ r : Fin 39, apery r.val ≤ 390+r.val := by decide
theorem table_step40 : ∀ r : Fin 39, apery ((r.val+40)%39) ≤ apery r.val+40 := by decide
theorem table_step47 : ∀ r : Fin 39, apery ((r.val+47)%39) ≤ apery r.val+47 := by decide

theorem step39 (n : Nat) (h : good n) : good (n+39) := by
  have e : (n+39)%39=n%39 := by omega
  unfold good at *
  rw [e]
  omega

theorem step40 (n : Nat) (h : good n) : good (n+40) := by
  have h' := table_step40 ⟨n%39, Nat.mod_lt _ (by decide)⟩
  change apery ((n%39+40)%39) ≤ apery (n%39)+40 at h'
  have e : (n+40)%39=(n%39+40)%39 := by omega
  unfold good at *
  rw [e]
  omega

theorem step47 (n : Nat) (h : good n) : good (n+47) := by
  have h' := table_step47 ⟨n%39, Nat.mod_lt _ (by decide)⟩
  change apery ((n%39+47)%39) ≤ apery (n%39)+47 at h'
  have e : (n+47)%39=(n%39+47)%39 := by omega
  unfold good at *
  rw [e]
  omega

theorem generated_good (a b c : Nat) : good (39*a+40*b+47*c) := by
  induction c with
  | zero =>
    simp only [Nat.mul_zero, Nat.add_zero]
    induction b with
    | zero =>
      simp only [Nat.mul_zero, Nat.add_zero]
      induction a with
      | zero => decide
      | succ a ih =>
        have h := step39 (39*a) ih
        simpa [Nat.mul_succ] using h
    | succ b ih =>
      have h := step40 (39*a+40*b) ih
      simpa [Nat.mul_succ, Nat.add_assoc] using h
  | succ c ih =>
    have h := step47 (39*a+40*b+47*c) ih
    simpa [Nat.mul_succ, Nat.add_assoc] using h

theorem exact_membership (n : Nat) : good n ↔ mem n := by
  constructor
  · intro h
    have h' := table_residue ⟨n%39, Nat.mod_lt _ (by decide)⟩
    change apery (n%39)%39=n%39 at h'
    unfold good at h
    refine ⟨n/39-(apery (n%39))/39, (n%39)%8, (n%39)/8, ?_⟩
    have ha : apery (n%39)=40*((n%39)%8)+47*((n%39)/8) := rfl
    omega
  · rintro ⟨a,b,c,rfl⟩
    exact generated_good a b c

theorem tail (n : Nat) (h : n≥390) : good n := by
  have h' := table_bound ⟨n%39, Nat.mod_lt _ (by decide)⟩
  change apery (n%39) ≤ 390+n%39 at h'
  unfold good
  omega

theorem gap389 : ¬good 389 := by decide
theorem gap382 : ¬good 382 := by decide

def pf (n : Nat) : Bool := !decide (good n) && decide (good (n+39)) && decide (good (n+40)) && decide (good (n+47))
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem pf_list : (List.range 390).filter pf = [382,389] := by decide

theorem consecutive : ∀ j : Fin 31, good (351+j.val) := by decide

def v (n : Nat) : Int := if n%40=0 then 1 else if n%40=32 then -1 else 0

theorem v_shift_mod (n k : Nat) : v (n+k) = v (n%40+k) := by
  have e : (n+k)%40=(n%40+k)%40 := by omega
  unfold v
  rw [e]

theorem v_recurrence_table : ∀ r : Fin 40,
  v (r.val+32)+v (r.val+24)+v (r.val+16)+v (r.val+8)+v (r.val+0)=0 := by decide

theorem v_recurrence (n : Nat) : v (n+32)+v (n+24)+v (n+16)+v (n+8)+v n=0 := by
  have h := v_recurrence_table ⟨n%40, Nat.mod_lt _ (by decide)⟩
  change v (n%40+32)+v (n%40+24)+v (n%40+16)+v (n%40+8)+v (n%40+0)=0 at h
  rw [v_shift_mod n 32, v_shift_mod n 24, v_shift_mod n 16, v_shift_mod n 8]
  have h0 := v_shift_mod n 0
  simp only [Nat.add_zero] at h0 h
  rw [h0]
  exact h

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem v_support : ∀ n : Fin 383, good n.val → v (382-n.val)=0 := by decide

theorem v_at_gap : v 0=1 := by decide

#print axioms table_residue
#print axioms table_bound
#print axioms table_step40
#print axioms table_step47
#print axioms exact_membership
#print axioms tail
#print axioms gap389
#print axioms gap382
#print axioms pf_list
#print axioms consecutive
#print axioms v_recurrence
#print axioms v_support
#print axioms v_at_gap
end MaximalGap15
