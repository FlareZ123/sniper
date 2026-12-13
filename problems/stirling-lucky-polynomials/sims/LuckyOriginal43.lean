
import LuckyBridge43
set_option linter.unusedSimpArgs false
namespace LuckyOriginal43
open LuckyParking43 LuckyStirling43 LuckyComplete43 LuckyInsert43 LuckyGap43
open LuckyCanonical43 LuckyPath43 LuckyGrammar43 LuckyReduction43 LuckyBridge43

theorem mark_count_length (m : Word) : numL m+numX m=m.length := by
  induction m with
  | nil => rfl
  | cons c m ih => cases c <;> simp [numL,numX] <;> omega

theorem admissible_defect {n : Nat} {m : Word} (h : Admissible n m) :
    numL m≤n ∧ ∃ c, Reach c ∧ proj c=m ∧ cntU c=n-numL m := by
  obtain ⟨hl,c,hr,hproj⟩ := (admissible_reach_iff n m).1 h
  have hb := reach_balance hr
  rw [hproj] at hb
  have hc := mark_count_length m
  unfold height at hb
  exact ⟨by omega,c,hr,hproj,by omega⟩

-- Characterization without assuming the input already comes with factors.
theorem complete_original_criterion (n : Nat) (m : Word) (hn : 0<n) :
    Admissible n m ↔ m.length=2*n ∧ numL m≤n ∧
      ∃ f : Factors, (∀ i, Dyck (f i)) ∧
      Supported (n-numL m) (fun i => numL (f i)) ∧
      m=join f 0 (2*(n-numL m)) ∧
      Good (n-numL m) (fun i => numL (f i)) := by
  constructor
  · intro ha
    obtain ⟨hl,c,hr,hproj⟩ := (admissible_reach_iff n m).1 ha
    have hc := mark_count_length m
    have hb := reach_balance hr
    rw [hproj] at hb
    unfold height at hb
    have he : cntU c=n-numL m := by omega
    have hne : c≠[] := by
      intro he'
      subst c
      simp [proj] at hproj
      rw [hproj] at hl
      simp at hl
      omega
    obtain ⟨f,hd,hs,hjoin,hg⟩ := reach_necessary_exists hr hne
    rw [he] at hs hjoin hg
    exact ⟨hl,by omega,f,hd,hs,hproj.symm.trans hjoin,hg⟩
  · intro ⟨hl,hk,f,hd,hs,hjoin,hg⟩
    rw [hjoin] at hl ⊢
    have hne : join f 0 (2*(n-numL m))≠[] := by
      intro he
      simp [he] at hl
      omega
    exact (original_problem_criterion n (n-numL m) f hd hs hne hl).2 hg

-- The canonical coloring is achieved by a genuine word and parking run.
theorem canonical_original_witness {n : Nat} {m : Word} (ha : Admissible n m) :
    ∃ w, LiteralStirling n w ∧ trace n w=paint (n-numL m) m ∧
      Chronological [] (run (2*n) (initial w)) ∧
      literalMask (run (2*n) (initial w))=m := by
  obtain ⟨hk,c,hr,hproj,he⟩ := admissible_defect ha
  obtain ⟨hl,_,_,_⟩ := (admissible_reach_iff n m).1 ha
  have hcan := arbitrary_to_canonical hr
  rw [he,hproj] at hcan
  obtain ⟨k,w,hw,ht⟩ := reach_stirling hcan
  have hm : proj (trace k w)=m := (congrArg proj ht).trans (proj_paint _ _)
  have heq : k=n := by
    have hlen := congrArg List.length hm
    rw [proj_length,trace_length,stirling_length hw,hl] at hlen
    omega
  subst k
  exact ⟨w,(literal_stirling_iff n w).1 hw,ht,literal_parking_exists hw,
    (literal_trace hw).trans hm⟩

-- One-based lucky-position set, so masks count sets without multiplicity.
def LuckySet (m : Word) (i : Nat) : Prop :=
  ∃ j : Nat, i=j+1 ∧ m[j]?=some Mark.L

def CarLuckySet (xs : List Car) (i : Nat) : Prop :=
  ∃ j : Nat, ∃ c : Car, i=j+1 ∧ xs[j]?=some c ∧ c.slot=some c.pref

theorem literal_set_correspondence (xs : List Car) (i : Nat) :
    LuckySet (literalMask xs) i ↔ CarLuckySet xs i := by
  simp only [LuckySet,CarLuckySet,literalMask,List.getElem?_map]
  constructor
  · intro ⟨j,hj,h⟩
    cases hc : xs[j]? with
    | none => simp [hc] at h
    | some c =>
      by_cases hl : c.slot=some c.pref
      · exact ⟨j,c,hj,hc,hl⟩
      · simp [hc,hl] at h
  · intro ⟨j,c,hj,hc,hl⟩
    exact ⟨j,hj,by simp [hc,hl]⟩

theorem lucky_set_injective (m m' : Word) (hl : m.length=m'.length)
    (he : ∀ i,LuckySet m i ↔ LuckySet m' i) : m=m' := by
  apply List.ext_getElem?
  intro i
  by_cases hi : i<m.length
  · have hi' : i<m'.length := by omega
    rw [List.getElem?_eq_getElem hi,List.getElem?_eq_getElem hi']
    have hh := he (i+1)
    have hmark : m[i]=Mark.L ↔ m'[i]=Mark.L := by
      constructor
      · intro h
        obtain ⟨j,hj,hm⟩ := hh.mp ⟨i,rfl,by rw [List.getElem?_eq_getElem hi,h]⟩
        have hji : j=i := by omega
        subst j
        simpa [List.getElem?_eq_getElem hi'] using hm
      · intro h
        obtain ⟨j,hj,hm⟩ := hh.mpr ⟨i,rfl,by rw [List.getElem?_eq_getElem hi',h]⟩
        have hji : j=i := by omega
        subst j
        simpa [List.getElem?_eq_getElem hi] using hm
    cases hm : m[i] <;> cases hn : m'[i] <;> simp_all
  · rw [List.getElem?_eq_none (by omega),List.getElem?_eq_none (by omega)]

def AdmissibleSet (n : Nat) (S : Nat → Prop) : Prop :=
  ∃ w xs, LiteralStirling n w ∧ xs.map Car.pref=w ∧ Chronological [] xs ∧
    ∀ i, S i ↔ CarLuckySet xs i

theorem admissible_set_iff (n : Nat) (S : Nat → Prop) :
    AdmissibleSet n S ↔ ∃ m, Admissible n m ∧ ∀ i,S i ↔ LuckySet m i := by
  constructor
  · intro ⟨w,xs,hw,hpref,hchron,he⟩
    exact ⟨literalMask xs,⟨w,xs,hw,hpref,hchron,rfl⟩,
      fun i => (he i).trans (literal_set_correspondence xs i).symm⟩
  · intro ⟨m,⟨w,xs,hw,hpref,hchron,hm⟩,he⟩
    subst m
    exact ⟨w,xs,hw,hpref,hchron,fun i => (he i).trans (literal_set_correspondence xs i)⟩

theorem unique_mask_for_set {n : Nat} {S : Nat → Prop} {m m' : Word}
    (hm : Admissible n m) (hm' : Admissible n m')
    (hS : ∀ i,S i ↔ LuckySet m i) (hS' : ∀ i,S i ↔ LuckySet m' i) : m=m' := by
  have hl := ((admissible_reach_iff n m).1 hm).1
  have hl' := ((admissible_reach_iff n m').1 hm').1
  exact lucky_set_injective m m' (hl.trans hl'.symm)
    (fun i => (hS i).symm.trans (hS' i))

#print axioms complete_original_criterion
#print axioms canonical_original_witness
#print axioms admissible_set_iff
#print axioms unique_mask_for_set
end LuckyOriginal43
