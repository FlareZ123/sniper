import Std

/-! Baseline units 1/46: B=13, A=33, alpha=23, debt=11.
    Pure integer budgets; the mathematical slot/rank arguments are in the manuscript. -/
namespace RepairBudget60
set_option maxHeartbeats 250000

def allowance (s : Nat) : Nat := if s=0 then 11 else 0

def pairCost (d s k : Nat) : Nat :=
  if s=1 ∨ (0<k ∧ s≤2*k) then 0
  else if 0<d ∨ 0<k then 23 else 46

abbrev oldHalf (f d t k so : Nat) : Prop :=
  so<k ∨ (f=3 ∧ 2≤d) ∨ (f=2 ∧ d=0 ∧ t=1 ∧ 2≤k) ∨
  (f=3 ∧ d=1 ∧ 1≤k) ∨ (f=3 ∧ d=0 ∧ 3≤k)

abbrev newHalf (t s k : Nat) : Prop := (t=1 ∧ s≤k+2) ∨ (t=2 ∧ s=k+1)

-- Large blocks need no bounded-rank hit.
theorem largeBlock (f d t s k : Nat) (hf : 18≤f)
    (hs : s+2*d+t=f+3) (hk : k=0 ∨ k+1≤s) :
    46+11*k+20*d≤33+13*f := by omega

theorem pairBlock (f d s k : Nat) (hf : 1≤f)
    (hs : s+2*d=f+3) (hk : k=0 ∨ k+1≤s)
    (hf1 : f=1 → d≤1) :
    pairCost d s k+11*k+20*d≤33+13*f+allowance s := by
  unfold pairCost allowance
  split <;> split <;> try omega
  all_goals split <;> omega

theorem connectedOrCyclic (f d t s k : Nat) (hf : 1≤f) (ht : 1≤t)
    (hs : s+2*d+t=f+3) (hk : k=0 ∨ k+1≤s)
    (hp : t+1≤f+d) (hf1 : f=1 → d≤1) (hf2 : f=2 → t≤1) :
    23+11*k+20*d≤33+13*f+allowance s := by
  unfold allowance; split <;> omega

-- A proper seed tree, with u seed variables, v outside variables,
-- po outside pair rows, and inside/outside spare-slot counts ss,so.
theorem properTree (f d t s k u v po ss so : Nat)
    (hf : 1≤f) (ht : 1≤t) (hs : s+2*d+t=f+3)
    (hk : k=0 ∨ k+1≤s) (hp : t+1≤f+d)
    (hf1 : f=1 → d≤1) (hf2 : f=2 → t≤1)
    (hu : 2≤u) (hv : 1≤v) (hq : u+v=f+1)
    (hpo : t+u+po=f+d+1) (hv1 : v=1 → po=0) (hv2 : v=2 → po≤2)
    (hss : ss≤u) (hso : so+2*po+1≤3*v) (hsp : ss+so=s) :
    (if (s=1 ∧ ss=1) ∨ (0<k ∧ s+so≤2*k) then 0
      else if oldHalf f d t k so ∨ newHalf t s k then 23 else 46)
      +11*k+20*d≤33+13*f+allowance s := by
  unfold oldHalf newHalf allowance
  split <;> split <;> try omega
  all_goals split <;> omega

-- Gain-two prefix macro bounds; only the indicated exceptional costs
-- differ from the predecessor's 9/2 proof.
def overlapCost (f k : Nat) : Nat :=
  if (f=5 ∧ k=4) ∨ (f=6 ∧ k=5) then 69
  else if k=0 ∨ 6≤f ∨ (f=5 ∧ k≤4) ∨ (f=4 ∧ k≤2) ∨ (f=3 ∧ k≤1) then 92
  else if f=2 ∧ k=5 then 0
  else if (f=2 ∧ k≤2) ∨ (f=3 ∧ k≤3) ∨ (f=4 ∧ k≤4) ∨ f=5 then 69
  else 46

theorem overlapPrefix (f k : Nat) (hf : 2≤f) (hk : k≤5) :
    overlapCost f k+11*k+26≤92+13*f := by
  unfold overlapCost; split <;> try omega
  split <;> try omega
  split <;> try omega
  split <;> omega

def twinCost (f k : Nat) : Nat :=
  if (f=3 ∧ k=4) ∨ (f=4 ∧ k=5) then 69
  else if 4≤f ∨ (f=3 ∧ k≤4) ∨ (f=2 ∧ k≤2) ∨ (f=1 ∧ k≤1) then 92
  else if (f=1 ∧ k=2) ∨ (f=2 ∧ k=3) then 69 else 46

theorem twinPrefix (f k : Nat) (hf : 1≤f) (hk : k≤5) :
    twinCost f k+11*k≤92+13*f := by
  unfold twinCost; split <;> try omega
  split <;> try omega
  split <;> omega

def paschCost (k : Nat) : Nat :=
  if k=0 then 115 else if k≤2 then 92 else if k=5 then 0 else 69

theorem paschPrefix (k : Nat) (hk : k≤5) : paschCost k+11*k≤118 := by
  unfold paschCost; split <;> try omega
  split <;> try omega
  split <;> omega

-- Triangle reserve: d≤1, f≥2, not the Pasch f=2,d=1.
theorem triangleLarge (f d t s k : Nat) (hf : 24≤f) (hd : d≤1)
    (hs : s+2*d+t=f+3) (hk : k=0 ∨ k+1≤s) :
    46+11*k+20*d≤20+13*f := by omega

theorem trianglePair (f d s k : Nat) (hf : 2≤f) (hd : d≤1)
    (hpasch : ¬(f=2 ∧ d=1)) (hs : s+2*d=f+3) (hk : k=0 ∨ k+1≤s) :
    pairCost d s k+11*k+20*d≤20+13*f := by
  unfold pairCost; split <;> try omega
  split <;> omega

theorem triangleConnectedOrCyclic (f d t s k : Nat) (hf : 2≤f) (hd : d≤1)
    (_hpasch : ¬(f=2 ∧ d=1)) (ht : 1≤t) (hp : t+3≤f+d)
    (hs : s+2*d+t=f+3) (hk : k=0 ∨ k+1≤s)
    (hcycle : 1≤d) :
    (if t=1 ∧ k+1=s then 0 else 23)+11*k+20*d≤20+13*f := by
  split <;> omega

abbrev triangleHalf (f d t s k so : Nat) : Prop :=
  so<k ∨ (f=3 ∧ d=0 ∧ t=1 ∧ 2≤k) ∨
  (t=1 ∧ 0<k ∧ s≤2*k) ∨ (t=2 ∧ f≤k+1+d ∧ s≤2*k) ∨
  (f=4 ∧ d=1 ∧ 2≤t ∧ 1≤k) ∨
  (f=5 ∧ d=1 ∧ t=1 ∧ k=2) ∨
  (d=1 ∧ t=2 ∧ (f=5 ∨ f=6) ∧ k+2=s) ∨
  (t=3 ∧ 0<k ∧ k+1=s)

theorem triangleOrdinaryAux (f d t s k : Nat)
    (hf : 2≤f) (hd : d≤1) (hx : ¬(f=2 ∧ d=1)) (hy : ¬(f=3 ∧ d=1))
    (ht : 1≤t) (hp : t+2≤f+d) (hs : s+2*d+t=f+3)
    (hk : k=0 ∨ k+1≤s) (hbound : k=0 ∨ k+2*d+3≤f+2*t)
    (hbad1 : ¬(f=3 ∧ d=0 ∧ t=1 ∧ 2≤k))
    (hbad2 : ¬(t=1 ∧ 0<k ∧ s≤2*k))
    (hbad3 : ¬(t=2 ∧ f≤k+1+d ∧ s≤2*k))
    (hbad4 : ¬(f=4 ∧ d=1 ∧ 2≤t ∧ 1≤k))
    (hbad5 : ¬(f=5 ∧ d=1 ∧ t=1 ∧ k=2))
    (hbad6 : ¬(d=1 ∧ t=2 ∧ (f=5 ∨ f=6) ∧ k+2=s))
    (hbad7 : ¬(t=3 ∧ 0<k ∧ k+1=s))
    (hbad8 : ¬(f=4 ∧ d=1 ∧ t≤1)) :
    46+11*k+20*d≤20+13*f := by
  by_cases hk0 : k=0
  · clear hbad1 hbad2 hbad3 hbad4 hbad5 hbad6 hbad7 hbad8 ht hp hs hk hbound
    omega
  · by_cases ht1 : t=1
    · clear hbad3 hbad4 hbad6 hbad7
      by_cases hd0 : d=0
      · clear hbad5 hbad8 hx hy
        omega
      · clear hbad1
        omega
    · by_cases ht2 : t=2
      · clear hbad1 hbad2 hbad5 hbad7 hbad8
        by_cases hd0 : d=0
        · clear hbad4 hbad6 hx hy
          omega
        · omega
      · by_cases ht3 : t=3
        · clear hbad1 hbad2 hbad3 hbad5 hbad6 hbad8
          omega
        · clear hbad1 hbad2 hbad3 hbad4 hbad5 hbad6 hbad7 hbad8 hx hy hbound
          omega

theorem triangleTree (f d t s k u v po ss so : Nat)
    (hf : 2≤f) (hd : d≤1) (hpasch : ¬(f=2 ∧ d=1))
    (ht : 1≤t) (hs : s+2*d+t=f+3) (hk : k=0 ∨ k+1≤s)
    (hp : t+2≤f+d) (hu : 3≤u) (hv : 1≤v) (hq : u+v=f+1)
    (hpo : t+u+po=f+d+1) (hv1 : v=1 → po=0) (hv2 : v=2 → po≤1)
    (hss : ss≤u) (hso : so+2*po+1≤3*v) (hsp : ss+so=s)
    (hx : ¬(f=3 ∧ d=1)) (hy : ¬(f=4 ∧ d=1 ∧ t≤1))
    (hz : f=4 → d=1 → t=2 → so≤1) :
    (if (s=1 ∧ ss=1) ∨ (0<k ∧ s+so≤2*k) then 0
      else if triangleHalf f d t s k so then 23 else 46)
      +11*k+20*d≤20+13*f := by
  split
  · omega
  · rename_i hzero
    split
    · rename_i hh
      clear hh
      omega
    · rename_i hnh
      have hkso : k≤so := by
        by_cases h : k≤so
        · exact h
        · exact False.elim (hnh (Or.inl (by omega)))
      have hbad1 : ¬(f=3 ∧ d=0 ∧ t=1 ∧ 2≤k) := fun h => hnh (Or.inr (Or.inl h))
      have hbad2 : ¬(t=1 ∧ 0<k ∧ s≤2*k) := fun h => hnh (Or.inr (Or.inr (Or.inl h)))
      have hbad3 : ¬(t=2 ∧ f≤k+1+d ∧ s≤2*k) := fun h => hnh (Or.inr (Or.inr (Or.inr (Or.inl h))))
      have hbad4 : ¬(f=4 ∧ d=1 ∧ 2≤t ∧ 1≤k) := fun h => hnh (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
      have hbad5 : ¬(f=5 ∧ d=1 ∧ t=1 ∧ k=2) := fun h => hnh (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))
      have hbad6 : ¬(d=1 ∧ t=2 ∧ (f=5 ∨ f=6) ∧ k+2=s) := fun h => hnh (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))
      have hbad7 : ¬(t=3 ∧ 0<k ∧ k+1=s) := fun h => hnh (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h)))))))
      clear hnh
      have hb : k=0 ∨ k+2*d+3≤f+2*t := by
        clear hbad1 hbad2 hbad3 hbad4 hbad5 hbad6 hbad7 hzero hx hy hz hpasch hv1 hv2 hk
        omega
      exact triangleOrdinaryAux f d t s k hf hd hpasch hx ht hp hs hk hb hbad1 hbad2 hbad3 hbad4 hbad5 hbad6 hbad7 hy

end RepairBudget60
#print axioms RepairBudget60.largeBlock
#print axioms RepairBudget60.pairBlock
#print axioms RepairBudget60.connectedOrCyclic
#print axioms RepairBudget60.properTree
#print axioms RepairBudget60.overlapPrefix
#print axioms RepairBudget60.twinPrefix
#print axioms RepairBudget60.paschPrefix
#print axioms RepairBudget60.triangleLarge
#print axioms RepairBudget60.trianglePair
#print axioms RepairBudget60.triangleConnectedOrCyclic
#print axioms RepairBudget60.triangleTree
