import Std
open Lean.Grind
namespace LPP57Residues
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false

variable {K : Type} [Field K]

-- Extension-field internal residue transfer, p >= 5. The first
-- component is the j=1 antisymmetric sum, the second is j=2.
def pairStep (v : K × K) : K × K := (v.1+4*v.2,-4*v.2)
def pairState : Nat → K × K
  | 0 => (0,1)
  | n+1 => pairStep (pairState n)
def score (v : K × K) : K := -(v.1+2*v.2)

theorem pair_second (n : Nat) : (pairState (K:=K) n).2=(-4:K)^n := by
  induction n with
  | zero => rw [Semiring.pow_zero]; rfl
  | succ n ih => simp only [pairState,pairStep,ih,Semiring.pow_succ]; grind

theorem pair_invariant (n : Nat) : 5*(pairState (K:=K) n).1+4*(pairState (K:=K) n).2=4 := by
  induction n with
  | zero => change 5*(0:K)+4*1=4; grind
  | succ n ih => simp only [pairState,pairStep]; grind

theorem ext_failure (n : Nat) (h2 : (2:K)≠0) (h5 : (5:K)≠0) :
    score (pairState (K:=K) n)=0 ↔ (2:K)+3*(-4)^n=0 := by
  have h := pair_invariant (K:=K) n
  have hs := pair_second (K:=K) n
  have hmul : 5*score (pairState (K:=K) n)= -2*(2+3*(-4:K)^n) := by unfold score; grind
  constructor
  · intro h0
    rw [h0] at hmul
    have H : (2:K)*(2+3*(-4)^n)=0 := by grind
    exact (Field.of_mul_eq_zero H).resolve_left h2
  · intro h0
    rw [h0] at hmul
    have H : (5:K)*score (pairState (K:=K) n)=0 := by grind
    exact (Field.of_mul_eq_zero H).resolve_left h5

theorem five_pair (h5 : (5:K)=0) (n : Nat) :
    (pairState (K:=K) n).1=4*(OfNat.ofNat n : K) ∧ (pairState (K:=K) n).2=1 := by
  induction n with
  | zero => change (0:K)=4*0 ∧ (1:K)=1; constructor <;> grind
  | succ n ih =>
    simp only [pairState,pairStep,ih.1,ih.2]
    rw [Semiring.ofNat_succ n]
    constructor <;> grind

-- For the three single-defect distributions at prefix arity four,
-- their D and S vectors span the first three residue-pair coordinates.
-- The first coordinate of the future score form is always 1; these
-- identities certify that at least one of the three defects survives.
theorem D_witness (b c : K) (h2 : (2:K)≠0) (h3 : (3:K)≠0) :
    (18-27*c : K)≠0 ∨ (6-4*b : K)≠0 ∨ (6*b-12*c : K)≠0 := by
  classical
  apply Classical.byContradiction
  intro h
  have h1 : (18-27*c : K)=0 := by
    apply Classical.byContradiction; intro hn; exact h (Or.inl hn)
  have h2' : (6-4*b : K)=0 := by
    apply Classical.byContradiction; intro hn; exact h (Or.inr (Or.inl hn))
  have h3' : (6*b-12*c : K)=0 := by
    apply Classical.byContradiction; intro hn; exact h (Or.inr (Or.inr hn))
  have hh : (2:K)*(3*3)=0 := by grind
  rcases Field.of_mul_eq_zero hh with h0 | h0
  · exact h2 h0
  · rcases Field.of_mul_eq_zero h0 with h0 | h0 <;> exact h3 h0

theorem S_witness (b c : K) (h2 : (2:K)≠0) (h3 : (3:K)≠0) :
    (-48+27*c : K)≠0 ∨ (6-4*b : K)≠0 ∨ (-12-6*b+12*c : K)≠0 := by
  classical
  apply Classical.byContradiction
  intro h
  have h1 : (-48+27*c : K)=0 := by
    apply Classical.byContradiction; intro hn; exact h (Or.inl hn)
  have h2' : (6-4*b : K)=0 := by
    apply Classical.byContradiction; intro hn; exact h (Or.inr (Or.inl hn))
  have h3' : (-12-6*b+12*c : K)=0 := by
    apply Classical.byContradiction; intro hn; exact h (Or.inr (Or.inr hn))
  have hh : (2:K)*3=0 := by grind
  rcases Field.of_mul_eq_zero hh with h0 | h0
  · exact h2 h0
  · exact h3 h0

theorem D5_witness : ∀ b : Fin 5, (3+2*b : Fin 5)≠0 ∨ (1+b : Fin 5)≠0 := by decide

theorem S5_witness : ∀ b : Fin 5, (2+2*b : Fin 5)≠0 ∨ (3+b : Fin 5)≠0 := by decide

-- Future score forms for extension fields p>=7. The vector transfer
-- is (D,S) -> (J S,H D), and L=J H is the two-step D transfer.
abbrev V3 (K : Type) := K × K × K

def J (v : V3 K) : V3 K := (v.1,2*v.2.1,3*v.2.2)
def H (v : V3 K) : V3 K := (v.1+4*v.2.1+6*v.2.2,-2*v.2.1,-3*v.2.2)
def step (s : V3 K × V3 K) : V3 K × V3 K := (J s.2,H s.1)
def run : Nat → (V3 K × V3 K) → (V3 K × V3 K)
  | 0,s => s
  | n+1,s => run n (step s)
def total (v : V3 K) : K := v.1+2*v.2.1+3*v.2.2

theorem score_form (n : Nat) : ∃ b c : K,
    ∀ D S : V3 K, total (run (K:=K) n (D,S)).1 =
      (if n%2=0 then D.1+b*D.2.1+c*D.2.2 else S.1+b*S.2.1+c*S.2.2) := by
  induction n with
  | zero => exact ⟨2,3,by intro D S; rfl⟩
  | succ n ih =>
    obtain ⟨b,c,h⟩ := ih
    by_cases hn : n%2=0
    · refine ⟨2*b,3*c,?_⟩
      intro D S
      have hs : (n+1)%2≠0 := by omega
      simp only [run,step,h,hn,hs,ite_eq_left,ite_eq_right,J]
      grind
    · refine ⟨4-2*b,6-3*c,?_⟩
      intro D S
      have hs : (n+1)%2=0 := by omega
      simp only [run,step,h,hn,hs,ite_eq_left,ite_eq_right,H]
      grind

def d1 : V3 K := (18,0,-27)
def d3 : V3 K := (6,-4,0)
def d4 : V3 K := (0,6,-12)
def s1 : V3 K := (-48,0,27)
def s3 : V3 K := (6,-4,0)
def s4 : V3 K := (-12,-6,12)

theorem three_defects_survive (n : Nat) (h2 : (2:K)≠0) (h3 : (3:K)≠0) :
    total (run (K:=K) n (d1,s1)).1≠0 ∨
    total (run (K:=K) n (d3,s3)).1≠0 ∨
    total (run (K:=K) n (d4,s4)).1≠0 := by
  obtain ⟨b,c,h⟩ := score_form (K:=K) n
  by_cases hn : n%2=0
  · simp only [h,hn,ite_eq_left,d1,d3,d4]
    have hd := D_witness b c h2 h3
    rcases hd with hd | hd | hd
    · left; intro hz; exact hd (by grind)
    · right; left; intro hz; exact hd (by grind)
    · right; right; intro hz; exact hd (by grind)
  · simp only [h,hn,ite_eq_right,s1,s3,s4]
    have hd := S_witness b c h2 h3
    rcases hd with hd | hd | hd
    · left; intro hz; exact hd (by grind)
    · right; left; intro hz; exact hd (by grind)
    · right; right; intro hz; exact hd (by grind)

#print axioms ext_failure
#print axioms five_pair
#print axioms three_defects_survive
#print axioms D5_witness
#print axioms S5_witness
end LPP57Residues
