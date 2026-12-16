import Std.Tactic

def PairEq (f : Nat → Nat) (a b c d : Nat) : Prop :=
  (f a = f c ∧ f b = f d) ∨ (f a = f d ∧ f b = f c)

theorem adjacentEq (f : Nat → Nat) (i : Nat)
    (h : PairEq f i (i+1) (i+1) (i+2)) : f i = f (i+2) := by
  unfold PairEq at h
  rcases h with h | h <;> omega

theorem restrictedParity (f : Nat → Nat)
    (h2 : PairEq f 2 3 3 4) (h3 : PairEq f 3 4 4 5)
    (h4 : PairEq f 4 5 5 6)
    (first : ∃ j, 2 <= j ∧ j <= 6 ∧ f 1 = f j)
    (nonconst : ¬ (f 1 = f 2 ∧ f 2 = f 3 ∧ f 3 = f 4 ∧ f 4 = f 5 ∧ f 5 = f 6)) :
    f 2 = f 4 ∧ f 3 = f 5 ∧ f 4 = f 6 ∧ f 2 ≠ f 3 := by
  have a : f 2 = f 4 := adjacentEq f 2 h2
  have b : f 3 = f 5 := adjacentEq f 3 h3
  have c : f 4 = f 6 := adjacentEq f 4 h4
  refine ⟨a,b,c,?_⟩
  intro eq23
  obtain ⟨j,hj,hj',heq⟩ := first
  have hj'' : j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 := by omega
  rcases hj'' with rfl | rfl | rfl | rfl | rfl <;> exact nonconst (by omega)

theorem commonCost (f : Nat → Nat) (m n : Nat)
    (hm : 2 <= m ∧ m <= 4) (hn : 2 <= n ∧ n <= 4)
    (parity : f 2 = f 4 ∧ f 3 = f 5 ∧ f 4 = f 6 ∧ f 2 ≠ f 3)
    (ordered : m < n → f m = f (m+1))
    (ordered' : n < m → f n = f (n+1)) : m=n := by
  rcases parity with ⟨a,b,c,neq⟩
  apply Classical.byContradiction
  intro hne
  have hltgt : m < n ∨ n < m := by omega
  rcases hltgt with hlt | hgt
  · have hmn := ordered hlt
    have hm' : m=2 ∨ m=3 := by omega
    rcases hm' with rfl | rfl
    · exact neq hmn
    · exact neq (a.trans hmn.symm)
  · have hnm := ordered' hgt
    have hn' : n=2 ∨ n=3 := by omega
    rcases hn' with rfl | rfl
    · exact neq hnm
    · exact neq (a.trans hnm.symm)

def SinglePair (u e t : Nat) : Prop := (e < u ∧ t=u) ∨ (u<=e ∧ t<=e)

theorem chooseLargerPair (u v w t : Nat)
    (hu : u > max v w → t=u) (ht : t<=max u (max v w)) :
    SinglePair u (max v w) t := by
  unfold SinglePair
  omega

theorem splitUnitBoundary (m m' : Nat) (h : m=4) (h' : m'<=3)
    (hs : m<=m'+1) : m'=3 := by omega

theorem sameResidualMax (u e t : Nat) (h : SinglePair u e t) :
    (u>e → t=u) ∧ (u<=e → t<=e) := by
  unfold SinglePair at h
  omega

theorem fullParity (f : Nat → Nat)
    (a : f 1=f 3) (b : f 2=f 4) (c : f 3=f 5) (d : f 4=f 6)
    (nonconst : ¬ (f 1 = f 2 ∧ f 2 = f 3 ∧ f 3 = f 4 ∧ f 4 = f 5 ∧ f 5 = f 6)) :
    f 1 ≠ f 2 ∧ f 1=f 3 ∧ f 3=f 5 ∧ f 2=f 4 ∧ f 4=f 6 := by
  refine ⟨?_,a,c,b,d⟩
  intro h; exact nonconst (by omega)

#print axioms adjacentEq
#print axioms restrictedParity
#print axioms commonCost
#print axioms chooseLargerPair
#print axioms splitUnitBoundary
#print axioms sameResidualMax
#print axioms fullParity
