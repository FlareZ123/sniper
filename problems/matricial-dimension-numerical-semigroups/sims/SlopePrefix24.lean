import Lean

namespace SlopePrefix24

def apery (r : Nat) : Nat := 40 * (r % 8) + 47 * (r / 8)
def good (n : Nat) : Prop := apery (n % 39) ≤ n
instance (n : Nat) : Decidable (good n) := inferInstanceAs (Decidable (_ ≤ _))
def mem (n : Nat) : Prop := ∃ a b c : Nat, n = 39*a + 40*b + 47*c

theorem table_residue : ∀ r : Fin 39, apery r.val % 39 = r.val := by decide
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

-- The exact three support blocks used by the generalized sparse normal form.
def support (i : Nat) : List Nat :=
  (List.range 39).filter (fun j => !decide (good (389 - 39*i - j)))

theorem block1 : support 1 = [0,1,7,8,15] := by decide
theorem block2 : support 2 = [0,1,2,7,8,9,15,16,23] := by decide
theorem block3 : support 3 = [0,1,2,3,7,8,9,10,15,16,17,23,24,31] := by decide
theorem consecutive : ∀ j : Fin 31, good (351+j.val) := by decide

theorem initial_cutoff (k r : Nat) (hk : 24 ≤ k) (hkr : k+r ≤ 36) :
  369 ≤ 381-r ∧ 7+r+k ≤ 43 ∧ k+15 ≤ 51 := by omega
theorem short_prefix (k l r : Nat) (hk : 24 ≤ k) (hr : 7 ≤ r)
    (h : k+l+r ≤ 36) : l ≤ 5 := by omega

-- Integer polynomial coefficients, constant term first; these are finite
-- exact arithmetic checks, not a formalization of the field argument.
def coeff (a : List Int) (n : Nat) : Int := a[n]?.getD 0

def conv (a b : List Int) (n : Nat) : Int :=
  ((List.range (n+1)).map (fun i => coeff a i * coeff b (n-i))).foldl (· + ·) 0

def f : List Int := [8,-48,90,-55]
def g : List Int := [-6,0,160,-400,275]
def u : List Int := [250,615,-5000,4950]
def v : List Int := [331,-1180,990]

theorem bezout14 : ∀ n : Fin 7,
  conv u f n.val + conv v g n.val = if n.val=0 then 14 else 0 := by decide

theorem bezout7 : ∀ n : Fin 6,
  (conv [-1,3,2] f n.val + conv [-1,-1] g n.val - coeff [-2,1] n.val) % 7 = 0 := by decide

theorem fmod2 : ∀ n : Fin 4,
  (coeff f n.val - coeff [0,0,0,1] n.val) % 2 = 0 := by decide

theorem fmod3 : ∀ n : Fin 4,
  (coeff f n.val - coeff [2,0,0,-1] n.val) % 3 = 0 := by decide

#print axioms exact_membership
#print axioms block1
#print axioms block2
#print axioms block3
#print axioms consecutive
#print axioms initial_cutoff
#print axioms short_prefix
#print axioms bezout14
#print axioms bezout7
#print axioms fmod2
#print axioms fmod3
end SlopePrefix24
