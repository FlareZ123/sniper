import Std

namespace TwoTerminal46

-- Vertex i is the cut interval [c i,c (i+1)].
-- Leftward departure distance is c (j+1)-c(i+1); rightward is c i-c j.
def Hit (c : Nat → Nat) (r j i : Nat) : Prop :=
  (i ≤ j → c (j+1) ≤ c (i+1)+r) ∧ (j ≤ i → c i ≤ c j+r)

def TwoCover (c : Nat → Nat) (n a b : Nat) : Prop :=
  ∃ u v, u < n ∧ v < n ∧ ∀ i, i < n → Hit c a u i ∨ Hit c b v i

theorem firstIndex {P : Nat → Prop} (n : Nat)
    (h : ∃ i, i < n ∧ P i) : ∃ j, j < n ∧ P j ∧ ∀ i, i < j → ¬ P i := by
  classical
  induction n with
  | zero => obtain ⟨i, hi, _⟩ := h; omega
  | succ n ih =>
      by_cases h' : ∃ i, i < n ∧ P i
      · obtain ⟨j,hj,hP,hmin⟩ := ih h'
        exact ⟨j, by omega, hP, hmin⟩
      · obtain ⟨j,hj,hP⟩ := h
        have he : j = n := by
          by_cases hn : j = n
          · exact hn
          · exact False.elim (h' ⟨j,by omega,hP⟩)
        subst j
        exact ⟨n,by omega,hP,fun i hi hp => h' ⟨i,hi,hp⟩⟩

theorem hitSelf (c : Nat → Nat) (r i : Nat) : Hit c r i i := by
  constructor <;> intro _ <;> omega

theorem hitFirst (c : Nat → Nat) (r i : Nat) (h0 : c 0 = 0)
    (h : c i ≤ r) : Hit c r 0 i := by
  constructor
  · intro hi
    have he : i=0 := by omega
    subst i
    omega
  · intro _
    omega

-- Complete two-slot upper theorem, for every monotone finite cut sequence.
-- No finite enumeration or assumption on the intermediate delay sizes.
theorem twoTerminal (c : Nat → Nat) (n a b : Nat)
    (hn : 0 < n) (h0 : c 0 = 0)
    (hm : ∀ i j, i ≤ j → j ≤ n → c i ≤ c j)
    (hM1 : c (n-1) ≤ 2*b+1) (hM2 : c (n-1) ≤ b+2*a+2) :
    TwoCover c n a b := by
  classical
  let M := c (n-1)
  have hM1' : M ≤ 2*b+1 := hM1
  have hM2' : M ≤ b+2*a+2 := hM2
  have hlast : ∀ i, i < n → c i ≤ M := by
    intro i hi
    exact hm i (n-1) (by omega) (by omega)
  by_cases hp : ∃ i, i < n ∧ a < c i
  · obtain ⟨p,hpn,hpa,hpmin⟩ := firstIndex n hp
    have htE : ∃ i, i < n ∧ M ≤ c i+b := by
      refine ⟨n-1,by omega,?_⟩
      dsimp [M]
      omega
    obtain ⟨t,htn,htb,htmin⟩ := firstIndex n htE
    by_cases hterm : t = n-1
    · refine ⟨n-1,0,by omega,hn,?_⟩
      intro i hi
      by_cases he : i = n-1
      · subst i; exact Or.inl (hitSelf c a _)
      · have hb : c i + b < M := by
          have h := htmin i (by omega)
          omega
        exact Or.inr (hitFirst c b i h0 (by omega))
    · have htm : c (t+1) ≤ M := hm (t+1) (n-1) (by omega) (by omega)
      by_cases hgood : c (t+1) ≤ c (p+1)+b
      · refine ⟨0,t,hn,htn,?_⟩
        intro i hi
        by_cases hip : i < p
        · have h := hpmin i hip
          exact Or.inl (hitFirst c a i h0 (by omega))
        · right
          constructor
          · intro _
            have h := hm (p+1) (i+1) (by omega) (by omega)
            omega
          · intro _
            have h := hlast i hi
            omega
      · have hpb : c (p+1) ≤ b := by omega
        have hitP : ∀ i, i < n → c i ≤ c p+b → Hit c b p i := by
          intro i _ h
          exact ⟨fun _ => by omega,fun _ => h⟩
        by_cases hq : ∃ i, i < n ∧ c p+b < c i
        · obtain ⟨q,hqn,hqb,hqmin⟩ := firstIndex n hq
          have hqa : M ≤ c q+a := by omega
          refine ⟨q,p,hqn,hpn,?_⟩
          intro i hi
          by_cases hiq : i < q
          · have h := hqmin i hiq
            exact Or.inr (hitP i hi (by omega))
          · left
            constructor
            · intro hle
              have he : i=q := by omega
              subst i
              omega
            · intro _
              have h := hlast i hi
              omega
        · refine ⟨0,p,hn,hpn,?_⟩
          intro i hi
          exact Or.inr (hitP i hi (by
            by_cases hh : c i ≤ c p+b
            · exact hh
            · exact False.elim (hq ⟨i,hi,by omega⟩)))
  · refine ⟨0,0,hn,hn,?_⟩
    intro i hi
    exact Or.inl (hitFirst c a i h0 (by
      by_cases hh : c i ≤ a
      · exact hh
      · exact False.elim (hp ⟨i,hi,by omega⟩)))

-- Sharpness witness 1: every departure weight exceeds b, hence both balls singleton.
def heavyCuts (b i : Nat) := (b+1)*i

theorem heavyWitness (a b : Nat) (hab : a ≤ b) :
    ¬ TwoCover (heavyCuts b) 3 a b := by
  intro h
  obtain ⟨u,v,hu,hv,hcov⟩ := h
  have hs : ∀ r j i, r ≤ b → j < 3 → i < 3 → Hit (heavyCuts b) r j i → i=j := by
    intro r j i hr hj hi hh
    obtain ⟨hl,hr'⟩ := hh
    have hjc : j=0 ∨ j=1 ∨ j=2 := by omega
    have hic : i=0 ∨ i=1 ∨ i=2 := by omega
    rcases hjc with h|h|h <;> rcases hic with g|g|g <;> subst j <;> subst i <;>
      simp [heavyCuts] at * <;> omega
  have h0 := hcov 0 (by omega)
  have h1 := hcov 1 (by omega)
  have h2 := hcov 2 (by omega)
  rcases h0 with h|h <;> rcases h1 with g|g <;> rcases h2 with f|f
  all_goals
    first | have e0 := hs a u 0 hab hu (by omega) h | have e0 := hs b v 0 (by omega) hv (by omega) h
    first | have e1 := hs a u 1 hab hu (by omega) g | have e1 := hs b v 1 (by omega) hv (by omega) g
    first | have e2 := hs a u 2 hab hu (by omega) f | have e2 := hs b v 2 (by omega) hv (by omega) f
    omega

-- Sharpness witness 2: four preceding weights a+1,a+1,b-a,a+1,
-- with terminal b+1. The inner two departure weights sum to b+1 in either four-vertex interval.
def skewCuts (a b i : Nat) : Nat :=
  match i with
  | 0 => 0
  | 1 => a+1
  | 2 => 2*a+2
  | 3 => b+a+2
  | 4 => b+2*a+3
  | _ => 2*b+2*a+4

theorem skewMass (a b : Nat) : skewCuts a b 4 = b+2*a+3 := rfl

theorem skewSingleton (a b j i : Nat) (hab : 2*a+1 ≤ b) (hj : j<5) (hi : i<5)
    (h : Hit (skewCuts a b) a j i) : i=j := by
  obtain ⟨hl,hr⟩ := h
  have hjc : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  have hic : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  rcases hjc with h|h|h|h|h <;> rcases hic with g|g|g|g|g <;> subst j <;> subst i <;>
    simp [skewCuts] at * <;> omega

-- A b-ball cannot hit both endpoints of either of the two consecutive four-vertex intervals.
theorem skewFour (a b j : Nat) (hab : 2*a+1 ≤ b) (hj : j<5) :
    (¬ (Hit (skewCuts a b) b j 0 ∧ Hit (skewCuts a b) b j 3)) ∧
    (¬ (Hit (skewCuts a b) b j 1 ∧ Hit (skewCuts a b) b j 4)) := by
  have hjc : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hjc with h|h|h|h|h <;> subst j <;> constructor <;> intro h <;>
    rcases h with ⟨⟨h0,h1⟩,⟨h2,h3⟩⟩ <;> simp [skewCuts] at * <;> omega

theorem skewWitness (a b : Nat) (hab : 2*a+1 ≤ b) :
    ¬ TwoCover (skewCuts a b) 5 a b := by
  intro h
  obtain ⟨u,v,hu,hv,hcov⟩ := h
  have hs : ∀ i, i<5 → i≠u → Hit (skewCuts a b) b v i := by
    intro i hi hne
    rcases hcov i hi with h|h
    · exact False.elim (hne (skewSingleton a b u i hab hu hi h))
    · exact h
  obtain ⟨h03,h14⟩ := skewFour a b v hab hv
  by_cases h0 : u=0 ∨ u=3
  · exact h14 ⟨hs 1 (by omega) (by omega),hs 4 (by omega) (by omega)⟩
  · exact h03 ⟨hs 0 (by omega) (by omega),hs 3 (by omega) (by omega)⟩

#print axioms twoTerminal
#print axioms heavyWitness
#print axioms skewMass
#print axioms skewWitness

end TwoTerminal46
