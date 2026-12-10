import Gaps43

namespace InfiniteCut43
open Gaps43

def runStart (n p : Nat) : Prop := pref n p ∧ (p=0 ∨ ¬ pref n (p-1))
def runEnd (n p : Nat) : Prop := pref n p ∧ ¬ pref n (p+1)

theorem no_block1_at_start (n p : Nat) (h : runStart n p) : ¬ pref (n+1) (4*p+1) := by
  intro hp
  obtain ⟨hp0,hpred⟩ := (prefix_block1 n p).1 hp
  rcases h.2 with he|hn
  · omega
  · exact hn hpred

theorem start_central (n p : Nat) (h : runStart n p) : runStart (n+1) (4*p+2) := by
  refine ⟨(prefix_block2 n p).2 h.1,Or.inr ?_⟩
  have he : 4*p+2-1=4*p+1 := by omega
  rw [he]
  exact no_block1_at_start n p h

theorem start_right (n p : Nat) (h : runEnd n p) : runStart (n+1) (4*p+5) := by
  refine ⟨⟨p,h.1,Or.inr (Or.inr (Or.inr rfl))⟩,Or.inr ?_⟩
  have he : 4*p+5-1=4*(p+1) := by omega
  rw [he,prefix_block0]
  exact h.2

theorem end_left (n p : Nat) (h : runStart n p) : runEnd (n+1) (4*p) := by
  exact ⟨(prefix_block0 n p).2 h.1,no_block1_at_start n p h⟩

theorem left_gap (n p : Nat) (h : runStart n p) : 4*p ∈ gapStarts (n+1) := by
  apply (gapStarts_mem _ _).2
  exact ⟨(prefix_block0 n p).2 h.1,no_block1_at_start n p h,(prefix_block2 n p).2 h.1⟩

theorem right_gap (n p : Nat) (h : runEnd n p) : 4*p+3 ∈ gapStarts (n+1) := by
  apply (gapStarts_mem _ _).2
  refine ⟨(prefix_block3 n p).2 h.1,?_,⟨p,h.1,Or.inr (Or.inr (Or.inr (by omega)))⟩⟩
  have he : 4*p+3+1=4*(p+1) := by omega
  rw [he,prefix_block0]
  exact h.2

theorem zero_pref (n : Nat) : pref n 0 := by
  induction n with
  | zero => rfl
  | succ n ih => exact ⟨0,ih,Or.inl rfl⟩

theorem one_absent (n : Nat) : ¬ pref (n+1) 1 := by
  intro h
  have hh := (prefix_block1 n 0).1 h
  omega

theorem base_pair (j : Nat) : runStart (j+1) 2 ∧ runEnd (j+1) 0 := by
  exact ⟨⟨(prefix_block2 j 0).2 (zero_pref j),Or.inr (one_absent j)⟩,⟨zero_pref (j+1),one_absent j⟩⟩

def li : Nat → Nat
  | 0 => 2
  | k+1 => 16*li k+10

def ri : Nat → Nat
  | 0 => 0
  | k+1 => 16*ri k+20

theorem run_pair (j k : Nat) :
    runStart (j+1+2*k) (li k) ∧ runEnd (j+1+2*k) (ri k) := by
  induction k with
  | zero => exact base_pair j
  | succ k ih =>
    have hl := start_central _ _ (start_central _ _ ih.1)
    have hr := end_left _ _ (start_right _ _ ih.2)
    have he : j+1+2*(k+1)=(j+1+2*k)+1+1 := by omega
    have hl' : li (k+1)=4*(4*li k+2)+2 := by simp [li]; omega
    have hr' : ri (k+1)=4*(4*ri k+5) := by simp [ri]; omega
    rw [he,hl',hr']
    exact ⟨hl,hr⟩

theorem difference (k : Nat) : 3*li k = 3*ri k+4*16^k+2 := by
  induction k with
  | zero => decide
  | succ k ih => simp only [li,ri,Nat.pow_succ]; omega

-- At level n=j+2+2k, these are genuine gap starts, not just points
-- of an approximant that might be filled by additional prefix digits.
theorem opposed_gap_starts (j k : Nat) :
    4*li k ∈ gapStarts (j+2+2*k) ∧
    4*ri k+3 ∈ gapStarts (j+2+2*k) := by
  have h := run_pair j k
  have he : j+2+2*k=(j+1+2*k)+1 := by omega
  rw [he]
  exact ⟨left_gap _ _ h.1,right_gap _ _ h.2⟩

def bnum (k : Nat) : Nat := 4*li k+2
def anum (k : Nat) : Nat := 4*ri k+3

theorem scaled_alignment (k : Nat) : 3*bnum k = 3*anum k+5+16^(k+1) := by
  have h := difference k
  simp only [bnum,anum,Nat.pow_succ]
  omega

theorem growing_numerators (k : Nat) : bnum (k+1)=16*bnum k+10 := by
  simp only [bnum,li]
  omega

theorem growing_denominators (j k : Nat) :
    4^(j+2+2*(k+1))=16*4^(j+2+2*k) := by
  have he : j+2+2*(k+1)=j+2+2*k+2 := by omega
  rw [he,Nat.pow_add]
  omega

theorem scale_factor (j k : Nat) :
    4^(j+2+2*k)=4^j*16^(k+1) := by
  induction k with
  | zero => simp [Nat.pow_add]
  | succ k ih =>
    rw [growing_denominators,ih,Nat.pow_succ 16 (k+1)]
    ac_rfl

#print axioms start_central
#print axioms start_right
#print axioms end_left
#print axioms left_gap
#print axioms right_gap
#print axioms run_pair
#print axioms opposed_gap_starts
#print axioms scaled_alignment
#print axioms growing_numerators
#print axioms growing_denominators
#print axioms scale_factor

end InfiniteCut43
