import Lean

namespace NineVariableRadicals41

/-- The six possible nonempty allowed sets of a three-vertex block. -/
def CanCover (a b c N : Nat) : Prop :=
  ∃ ab ac bc sa sb sc : Nat,
    a ≤ ab+ac+sa ∧ b ≤ ab+bc+sb ∧ c ≤ ac+bc+sc ∧
      ab+ac+bc+sa+sb+sc ≤ N

/-- Exact integer demand covering by pairs and singletons. -/
theorem canCover_iff (a b c N : Nat) : CanCover a b c N ↔
    a ≤ N ∧ b ≤ N ∧ c ≤ N ∧ a+b+c ≤ 2*N := by
  constructor
  · rintro ⟨ab,ac,bc,sa,sb,sc,ha,hb,hc,hn⟩
    omega
  · rintro ⟨ha,hb,hc,hs⟩
    by_cases hA : b+c ≤ a
    · exact ⟨b,c,0,a-b-c,0,0,by omega,by omega,by omega,by omega⟩
    by_cases hB : a+c ≤ b
    · exact ⟨a,0,c,0,b-a-c,0,by omega,by omega,by omega,by omega⟩
    by_cases hC : a+b ≤ c
    · exact ⟨0,a,b,0,0,c-a-b,by omega,by omega,by omega,by omega⟩
    by_cases hEven : (a+b+c)%2 = 0
    · exact ⟨(a+b-c)/2,(a+c-b)/2,(b+c-a)/2,0,0,0,
        by omega,by omega,by omega,by omega⟩
    · exact ⟨(a-1+b-c)/2,(a-1+c-b)/2,(b+c-(a-1))/2,1,0,0,
        by omega,by omega,by omega,by omega⟩

def pairCost (a b c : Nat) : Nat := max (max a (max b c)) ((a+b+c+1)/2)

theorem cost_iff (a b c N : Nat) : CanCover a b c N ↔ pairCost a b c ≤ N := by
  rw [canCover_iff]
  unfold pairCost
  omega

theorem costBound (a b c M : Nat) (ha : a ≤ M) (hb : b ≤ M) (hc : c ≤ M) :
    2*pairCost a b c ≤ 3*M+1 := by
  unfold pairCost
  omega

theorem saturationUniform (a b c M : Nat) (ha : a ≤ M) (hb : b ≤ M) (hc : c ≤ M)
    (h : 2*pairCost a b c = 3*M+1) : a=M ∧ b=M ∧ c=M ∧ M%2=1 := by
  unfold pairCost at h
  omega

/-- Three positive singleton budgets and the three negative two-full tests. -/
theorem tripleRigidity (s m0 m1 m2 f0 f1 f2 : Nat)
    (hP : m0+m1+m2 ≤ s)
    (h0 : s < f1+f2) (h1 : s < f0+f2) (h2 : s < f0+f1)
    (hb0 : 2*f0 ≤ 3*m0+1) (hb1 : 2*f1 ≤ 3*m1+1) (hb2 : 2*f2 ≤ 3*m2+1) :
    s=m0+m1+m2 ∧ m0=m1 ∧ m1=m2 ∧ m0%2=1 ∧
      2*f0=3*m0+1 ∧ 2*f1=3*m1+1 ∧ 2*f2=3*m2+1 := by
  omega

theorem uniformFullCost (d : Nat) (ho : d%2=1) :
    2*pairCost d d d = 3*d+1 := by
  unfold pairCost
  omega

/-- All full/nonempty-proper/empty subset-type tests are constant for
    positive odd d after clearing the factor of two. -/
theorem patternStable (d f e : Nat) (hd : 0<d) (hfe : f+e≤3) :
    d*(3*f+2*e)+f≤6*d ↔ 3*f+2*e<6 ∨ (3*f+2*e=6 ∧ f=0) := by
  have hf : f=0 ∨ f=1 ∨ f=2 ∨ f=3 := by omega
  have he : e=0 ∨ e=1 ∨ e=2 ∨ e=3 := by omega
  rcases hf with rfl|rfl|rfl|rfl <;> rcases he with rfl|rfl|rfl|rfl <;> omega

/-- The five-block constant gadget: three full and two empty. -/
theorem constantDemand (d : Nat) (hd : d%2=1) (hn : 4*d < 3*(d+1)) : d=1 := by omega

def digitValue : List Nat → Nat
  | [] => 0
  | c::cs => c+3*digitValue cs

def baseValue : Nat → Nat
  | 0 => 0
  | k+1 => 3+3*baseValue k

theorem baseValueFormula (k : Nat) : 2*baseValue k = 3*(3^k-1) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have hp : 0 < 3^k := Nat.pow_pos (by decide)
    simp only [baseValue, Nat.pow_succ]
    omega

theorem digitRange (k a : Nat) (ha : a < 3^k) :
    ∃ cs : List Nat, cs.length=k ∧ (∀ c ∈ cs, 3≤c ∧ c≤5) ∧
      digitValue cs=baseValue k+a := by
  induction k generalizing a with
  | zero =>
    have hz : a=0 := by simp at ha; omega
    subst a
    exact ⟨[],rfl,by simp,by simp [digitValue,baseValue]⟩
  | succ k ih =>
    have hq : a/3 < 3^k := by rw [Nat.pow_succ] at ha; omega
    obtain ⟨cs,hlen,hall,hval⟩ := ih (a/3) hq
    refine ⟨(3+a%3)::cs,by simp [hlen],?_,?_⟩
    · intro c hc
      simp only [List.mem_cons] at hc
      rcases hc with h|h
      · subst c; omega
      · exact hall c h
    · simp only [digitValue,baseValue,hval]
      omega

#print axioms canCover_iff
#print axioms cost_iff
#print axioms costBound
#print axioms saturationUniform
#print axioms tripleRigidity
#print axioms uniformFullCost
#print axioms patternStable
#print axioms constantDemand
#print axioms baseValueFormula
#print axioms digitRange

end NineVariableRadicals41
