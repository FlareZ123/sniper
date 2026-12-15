import Std
namespace DistanceEvenBlocks62
structure Lead where
  c0 : Bool
  c1 : Bool
  c2 : Bool
  c3 : Bool
  deriving DecidableEq, Repr
def one : Lead := ⟨true,false,false,false⟩
def plus (a b : Lead) : Lead := ⟨xor a.c0 b.c0,xor a.c1 b.c1,xor a.c2 b.c2,xor a.c3 b.c3⟩
def shift (a : Lead) : Lead := ⟨false,a.c0,a.c1,a.c2⟩
def shift2 (a : Lead) : Lead := shift (shift a)
def path : Nat → Lead
  | 0 => one
  | 1 => one
  | n+2 => plus (path (n+1)) (shift2 (path n))
def binomial : Nat → Lead
  | 0 => one
  | n+1 => plus (binomial n) (shift (binomial n))
def loop (n : Nat) : Lead := plus (path n) (shift (path (n-1)))
theorem path_heads (n : Nat) :
    ((path n).c0 = true ∧ (path n).c1 = false) ∧
    ((path (n+1)).c0 = true ∧ (path (n+1)).c1 = false) := by
  induction n with
  | zero => decide
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    rw [path]
    simp [plus,shift2,shift,ih.2.1,ih.2.2]
theorem path_lead : ∀ n : Nat, path (n+1) = ⟨true,false,(n%2==1),false⟩ := by
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
    have hh := (path_heads n).1
    rw [path,ih]
    simp [plus,shift2,shift,hh.1,hh.2]
    congr 1
    by_cases h : n%2=1
    · have h' : (n+1)%2=0 := by omega
      simp [h,h']
    · have h' : (n+1)%2=1 := by omega
      simp [h,h']
def binResidue (n : Nat) : Lead :=
  if n%4=0 then ⟨true,false,false,false⟩
  else if n%4=1 then ⟨true,true,false,false⟩
  else if n%4=2 then ⟨true,false,true,false⟩
  else ⟨true,true,true,true⟩
theorem binomial_lead (n : Nat) : binomial n = binResidue n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [binomial,ih]
    have h : n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 := by omega
    rcases h with h|h|h|h
    · have hn : (n+1)%4=1 := by omega
      simp [binResidue,h,hn,plus,shift]
    · have hn : (n+1)%4=2 := by omega
      simp [binResidue,h,hn,plus,shift]
    · have hn : (n+1)%4=3 := by omega
      simp [binResidue,h,hn,plus,shift]
    · have hn : (n+1)%4=0 := by omega
      simp [binResidue,h,hn,plus,shift]
theorem loop_nonsplit (n : Nat) : loop (n+2) ≠ binomial (n+2) := by
  rw [loop,binomial_lead]
  have he : n+2-1=n+1 := by omega
  rw [he,path_lead (n+1),path_lead n]
  have h : (n+2)%4=0 ∨ (n+2)%4=1 ∨ (n+2)%4=2 ∨ (n+2)%4=3 := by omega
  rcases h with h|h|h|h
  · have h0 : n%2=0 := by omega
    have h1 : (n+1)%2=1 := by omega
    simp [plus,shift,binResidue,h,h0,h1]
  · have h0 : n%2=1 := by omega
    have h1 : (n+1)%2=0 := by omega
    simp [plus,shift,binResidue,h,h0,h1]
  · have h0 : n%2=0 := by omega
    have h1 : (n+1)%2=1 := by omega
    simp [plus,shift,binResidue,h,h0,h1]
  · have h0 : n%2=1 := by omega
    have h1 : (n+1)%2=0 := by omega
    simp [plus,shift,binResidue,h,h0,h1]
theorem valuation_obstruction (i j p w : Nat)
    (hw : w=i+j)
    (hs : (i<j → p=i) ∧ (j<i → p=j) ∧ (i=j → p>i)) :
    2*p<w ∨ (w%2=0 ∧ 2*p>w) := by
  by_cases h : i<j
  · have h' := hs.1 h
    omega
  by_cases h' : j<i
  · have h'' := hs.2.1 h'
    omega
  have he : i=j := by omega
  have hp := hs.2.2 he
  omega
theorem even_branch_contradiction (m w : Nat)
    (hw : w+1=2*m) (hlo : w≥2*m) : False := by omega
theorem odd_branch_bound (m r w : Nat) (hr : r≤m)
    (hw : w≥2*r+3*(m-r)) : w+r≥3*m := by omega
#print axioms path_heads
#print axioms path_lead
#print axioms binomial_lead
#print axioms loop_nonsplit
#print axioms valuation_obstruction
#print axioms even_branch_contradiction
#print axioms odd_branch_bound
end DistanceEvenBlocks62
