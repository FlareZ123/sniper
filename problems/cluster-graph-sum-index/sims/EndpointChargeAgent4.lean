import Std

/-! Arithmetic kernel for the split-chain endpoint obstruction.
The mathematical manuscript supplies all hypotheses from finite/cofinite sumsets.
This file verifies the unbounded integer implication; no finite search or solver axiom. -/

theorem weak_pair_impossible
    (h m δ n v l r q p A x : Int)
    (hh : 1 ≤ h) (hn : 2 ≤ n)
    (hδ : δ = 0 ∨ δ = 1)
    (weak : (m = 0 ∧ A ≤ -1) ∨
            (m = 1 ∧ δ = 0 ∧ A ≤ 0) ∨
            (m = 1 ∧ δ = 1 ∧ A ≤ -1))
    (hnv : v ≤ n) (hv : h + m + δ ≤ 2*v)
    (hl : l ≤ h+1) (hr : 0 ≤ r) (hq : 0 ≤ q)
    (hsplit : r+q = n) (hA : A = p-r)
    (hbase : h+m+1-δ ≤ 2*p+l)
    (hcapacity : 1 ≤ r → x ≤ v+A)
    (hLL : 2 ≤ r → 2*r ≤ x-m+2 ∨ h+m+1-δ ≤ 2*A)
    (hMixed : 1 ≤ r → 1 ≤ q →
       r+n+m-1 ≤ x ∨ v-A+m+1-δ ≤ x ∨ v-δ-A < r) : False := by
  omega

-- All fields are the necessary conditions of one unshifted/shifted pair.
structure PairData (h m δ n ch v x : Int) where
  l : Int
  q : Int
  r : Int
  p : Int
  A : Int
  hl : 0 ≤ l ∧ l ≤ h+1
  hq : 0 ≤ q ∧ q ≤ l
  hr : 0 ≤ r ∧ r+q=n
  hp : p=ch-l
  hA : A=p-r
  hbase : h+m+1-δ ≤ 2*p+l
  hcapacity : 1 ≤ r → x ≤ v+A
  hLL : 2 ≤ r → 2*r ≤ x-m+2 ∨ h+m+1-δ ≤ 2*A
  hMixed : 1 ≤ r → 1 ≤ q →
    r+n+m-1 ≤ x ∨ v-A+m+1-δ ≤ x ∨ v-δ-A < r

theorem endpoint_charge_impossible
    (h m e g a b f o x : Int)
    (hh : 1 ≤ h) (he : 2 ≤ e) (hg : 2 ≤ g)
    (hf : f=g+b) (ho : o=e+a)
    (norm : (m=0 ∧ b=0 ∧ a≤ -1) ∨ (m=1 ∧ a=0 ∧ b≤0))
    (P : PairData h m 0 e f o x)
    (Q : PairData h m 1 g o f x) : False := by
  have pbound : h+m+1 ≤ 2*f := by
    have := P.hbase
    have := P.hp
    have := P.hl.1
    omega
  have qbound : h+m ≤ 2*o := by
    have := Q.hbase
    have := Q.hp
    have := Q.hl.1
    omega
  have ps : P.A ≤ f-e := by
    have := P.hA
    have := P.hp
    have := P.hq.2
    have := P.hr.2
    omega
  have qs : Q.A ≤ o-g := by
    have := Q.hA
    have := Q.hp
    have := Q.hq.2
    have := Q.hr.2
    omega
  have hf' : f ≤ g := by omega
  have ho' : o ≤ e := by omega
  have weakP (w : (m=0 ∧ P.A≤ -1) ∨ (m=1 ∧ 0=0 ∧ P.A≤0) ∨
      (m=1 ∧ 0=1 ∧ P.A≤ -1)) : False :=
    weak_pair_impossible h m 0 e o P.l P.r P.q P.p P.A x hh he (Or.inl rfl)
      w ho' (by omega) P.hl.2 P.hr.1 P.hq.1 P.hr.2 P.hA P.hbase
      P.hcapacity P.hLL P.hMixed
  have weakQ (w : (m=0 ∧ Q.A≤ -1) ∨ (m=1 ∧ 1=0 ∧ Q.A≤0) ∨
      (m=1 ∧ 1=1 ∧ Q.A≤ -1)) : False :=
    weak_pair_impossible h m 1 g f Q.l Q.r Q.q Q.p Q.A x hh hg (Or.inr rfl)
      w hf' (by omega) Q.hl.2 Q.hr.1 Q.hq.1 Q.hr.2 Q.hA Q.hbase
      Q.hcapacity Q.hLL Q.hMixed
  rcases norm with ⟨hm,hb,ha⟩ | ⟨hm,ha,hb⟩
  · by_cases hP : P.A ≤ -1
    · exact weakP (Or.inl ⟨hm,hP⟩)
    · exact weakQ (Or.inl ⟨hm,by omega⟩)
  · by_cases hP : P.A ≤ 0
    · exact weakP (Or.inr (Or.inl ⟨hm,rfl,hP⟩))
    · exact weakQ (Or.inr (Or.inr ⟨hm,rfl,by omega⟩))

#print axioms weak_pair_impossible
#print axioms endpoint_charge_impossible
