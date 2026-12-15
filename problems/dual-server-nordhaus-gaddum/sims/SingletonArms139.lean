import Std
namespace SingletonArms139
variable {V : Type} (G : V → V → Prop)
def Comp (a b : V) : Prop := a ≠ b ∧ ¬ G a b
def Serves (E : V → V → Prop) (R B : List V) : Prop :=
  R ≠ [] ∧ B ≠ [] ∧ (∀ a, a ∈ R → a ∉ B) ∧
  ∀ a, a ∉ R → a ∉ B →
    (∃ r, r ∈ R ∧ E a r) ∧ (∃ b, b ∈ B ∧ E a b)
def Sole (a b x : V) : Prop := ∀ z, G z a ∧ G z b ↔ z = x
def Arm (a b c x z : V) : Prop :=
  G z a ∧ G z x ∧ z ≠ a ∧ z ≠ b ∧ z ≠ c ∧ z ≠ x
theorem outside_arm (a b c x y : V)
    (hab : a ≠ b) (hac : a ≠ c) (_hax : a ≠ x) (_hay : a ≠ y)
    (hbc : b ≠ c) (hbx : b ≠ x) (hby : b ≠ y)
    (hcx : c ≠ x) (hcy : c ≠ y) (_hxy : x ≠ y)
    (hsole : Sole G b c x)
    (noFive : ∀ R B : List V, R.length + B.length ≤ 5 → ¬ Serves (Comp G) R B) :
    ∃ z, Arm G a b c x z ∧ G z y := by
  classical
  by_cases hn : ∃ z, Arm G a b c x z ∧ G z y
  · exact hn
  exfalso
  apply noFive [b,c] [a,x,y] (by simp)
  refine ⟨by simp, by simp, ?_, ?_⟩
  · intro z hz
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz ⊢
    rcases hz with rfl | rfl
    · exact fun h => h.elim hab.symm (fun h => h.elim hbx hby)
    · exact fun h => h.elim hac.symm (fun h => h.elim hcx hcy)
  · intro z hzR hzB
    simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at hzR hzB
    constructor
    · by_cases hb : G z b
      · have hc : ¬ G z c := fun hc => hzB.2.1 ((hsole z).mp ⟨hb,hc⟩)
        exact ⟨c, by simp, hzR.2, hc⟩
      · exact ⟨b, by simp, hzR.1, hb⟩
    · by_cases ha : G z a
      · by_cases hx : G z x
        · have hy : ¬ G z y := fun hy => hn ⟨z, ⟨ha,hx,hzB.1,hzR.1,hzR.2,hzB.2.1⟩, hy⟩
          exact ⟨y, by simp, hzB.2.2, hy⟩
        · exact ⟨x, by simp, hzB.2.1, hx⟩
      · exact ⟨a, by simp, hzB.1, ha⟩
theorem arms_disjoint (a b c x z : V) (hsole : Sole G a b x)
    (ha : Arm G a b c x z) (hb : Arm G b a c x z) : False := by
  exact ha.2.2.2.2.2 ((hsole z).mp ⟨ha.1,hb.1⟩)
theorem two_arm_colouring (a b c x : V) (L K : List V)
    (sym : ∀ {v w}, G v w → G w v)
    (hsole : Sole G a b x)
    (memL : ∀ z, z ∈ L ↔ Arm G a b c x z)
    (memK : ∀ z, z ∈ K ↔ Arm G b a c x z)
    (neL : L ≠ []) (neK : K ≠ [])
    (coversL : ∀ y, y ≠ a → y ≠ b → y ≠ c → y ≠ x →
       ∃ z, Arm G a b c x z ∧ G z y)
    (coversK : ∀ y, y ≠ a → y ≠ b → y ≠ c → y ≠ x →
       ∃ z, Arm G b a c x z ∧ G z y) :
    Serves G (a :: b :: c :: L) K := by
  refine ⟨by simp, neK, ?_, ?_⟩
  · intro z hz hk
    have hb := (memK z).mp hk
    simp only [List.mem_cons] at hz
    rcases hz with h | h | h | h
    · exact hb.2.2.2.1 h
    · exact hb.2.2.1 h
    · exact hb.2.2.2.2.1 h
    · exact arms_disjoint G a b c x z hsole ((memL z).mp h) hb
  · intro y hyR _hyB
    simp only [List.mem_cons, not_or] at hyR
    by_cases h : y = x
    · subst y
      cases L with
      | nil => exact False.elim (neL rfl)
      | cons v L' =>
        cases K with
        | nil => exact False.elim (neK rfl)
        | cons w K' =>
          exact ⟨⟨v, by simp, sym ((memL v).mp (by simp)).2.1⟩,
                 ⟨w, by simp, sym ((memK w).mp (by simp)).2.1⟩⟩
    · obtain ⟨r, hr, hG⟩ := coversL y hyR.1 hyR.2.1 hyR.2.2.1 h
      obtain ⟨b', hb, hG'⟩ := coversK y hyR.1 hyR.2.1 hyR.2.2.1 h
      exact ⟨⟨r, List.mem_cons.mpr (Or.inr (List.mem_cons.mpr (Or.inr (List.mem_cons.mpr (Or.inr ((memL r).mpr hr)))))), sym hG⟩,
             ⟨b', (memK b').mpr hb, sym hG'⟩⟩
theorem two_arm_budget (A : Nat) (a b c : V) (L K : List V)
    (hcol : Serves G (a :: b :: c :: L) K)
    (noBudget : ∀ R B : List V, R.length + B.length ≤ A → ¬ Serves G R B) :
    A-2 ≤ L.length+K.length := by
  have h : ¬ (a :: b :: c :: L).length + K.length ≤ A :=
    fun h => noBudget _ _ h hcol
  simp only [List.length_cons] at h
  omega
theorem weak_center_full (d q h j : Nat)
    (hdeg : h ≤ d-1) (hd : 1 ≤ d) (hq : 1 ≤ q)
    (hj : j ≤ q-1) (hpair : d+q-2 ≤ h+j) : h = d-1 := by omega
theorem triangle_global_degree (A a b c D : Nat)
    (hA : 2 ≤ A) (hab : A-2 ≤ a+b) (hac : A-2 ≤ a+c)
    (hbc : A-2 ≤ b+c) (hD : 3+a+b+c ≤ D) : 3*A ≤ 2*D := by omega
theorem minimal_T_center (d q h j K L J : Nat)
    (hd : 2 ≤ d) (hq : 1 ≤ q) (hh : h ≤ d-1) (hj : j ≤ q)
    (hpos : 1 ≤ h) (hK : K ≤ j) (hpair : d+q-2 ≤ h-1+K)
    (hpair2 : d+q-2 ≤ h-1+L) (hJ : K+L+1 ≤ J) :
    h = d-1 ∧ q ≤ K ∧ q ≤ L ∧ 2*q+1 ≤ J := by omega
#print axioms outside_arm
#print axioms arms_disjoint
#print axioms two_arm_colouring
#print axioms two_arm_budget
#print axioms weak_center_full
#print axioms triangle_global_degree
#print axioms minimal_T_center
end SingletonArms139
