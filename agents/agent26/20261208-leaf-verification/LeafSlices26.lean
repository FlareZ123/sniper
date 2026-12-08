import Std

namespace LeafSlices26

abbrev Exp (ι : Type) := ι → Nat
abbrev Pred (ι : Type) := Exp ι → Prop

def leE (a b : Exp ι) : Prop := ∀ i, a i ≤ b i
def addE (a b : Exp ι) : Exp ι := fun i => a i + b i
def zeroE : Exp ι := fun _ => 0

def mono (I : Pred ι) : Prop := ∀ {a b}, leE a b → I a → I b

def incl (I J : Pred ι) : Prop := ∀ a, I a → J a

def prod (I J : Pred ι) : Pred ι := fun v => ∃ a b, I a ∧ J b ∧ leE (addE a b) v

def one : Pred ι := fun _ => True

def pow (I : Pred ι) : Nat → Pred ι
  | 0 => one
  | n+1 => prod I (pow I n)

def sup (I J : Pred ι) : Pred ι := fun v => I v ∨ J v

theorem prod_mono (I J : Pred ι) : mono (prod I J) := by
  intro a b hab h
  rcases h with ⟨x,y,hx,hy,hxy⟩
  exact ⟨x,y,hx,hy,fun i => Nat.le_trans (hxy i) (hab i)⟩

theorem pow_mono (I : Pred ι) (n : Nat) : mono (pow I n) := by
  cases n with
  | zero => intro a b h k; trivial
  | succ n => exact prod_mono _ _

theorem prod_comm (I J : Pred ι) : prod I J = prod J I := by
  funext v; apply propext; constructor <;> intro h
  · rcases h with ⟨a,b,ha,hb,hab⟩
    exact ⟨b,a,hb,ha,fun i => by simpa [addE,Nat.add_comm] using hab i⟩
  · rcases h with ⟨a,b,ha,hb,hab⟩
    exact ⟨b,a,hb,ha,fun i => by simpa [addE,Nat.add_comm] using hab i⟩

theorem prod_assoc (I J K : Pred ι) : prod (prod I J) K = prod I (prod J K) := by
  funext v; apply propext; constructor
  · rintro ⟨u,c,⟨a,b,ha,hb,hab⟩,hc,huc⟩
    refine ⟨a,addE b c,ha,⟨b,c,hb,hc,fun _ => Nat.le_refl _⟩,?_⟩
    intro i; have h1 := hab i; have h2 := huc i
    simp [addE] at h1 h2 ⊢; omega
  · rintro ⟨a,u,ha,⟨b,c,hb,hc,hbc⟩,hau⟩
    refine ⟨addE a b,c,⟨a,b,ha,hb,fun _ => Nat.le_refl _⟩,hc,?_⟩
    intro i; have h1 := hbc i; have h2 := hau i
    simp [addE] at h1 h2 ⊢; omega

theorem prod_one (I : Pred ι) (hI : mono I) : prod I one = I := by
  funext v; apply propext; constructor
  · rintro ⟨a,b,ha,_,hab⟩
    apply hI (a:=a) (b:=v) _ ha
    intro i; have h := hab i; simp [addE] at h; omega
  · intro h; exact ⟨v,zeroE,h,True.intro,fun i => by simp [addE,zeroE]⟩

theorem one_prod (I : Pred ι) (hI : mono I) : prod one I = I := by
  rw [prod_comm,prod_one I hI]

theorem prod_incl {I J K L : Pred ι} (h : incl I J) (g : incl K L) :
    incl (prod I K) (prod J L) := by
  rintro v ⟨a,b,ha,hb,hab⟩
  exact ⟨a,b,h a ha,g b hb,hab⟩

theorem prod_sup (I J K : Pred ι) : prod (sup I J) K = sup (prod I K) (prod J K) := by
  funext v; apply propext; constructor
  · rintro ⟨a,b,ha,hb,hab⟩; rcases ha with ha|ha
    · exact Or.inl ⟨a,b,ha,hb,hab⟩
    · exact Or.inr ⟨a,b,ha,hb,hab⟩
  · rintro (⟨a,b,ha,hb,hab⟩|⟨a,b,ha,hb,hab⟩)
    · exact ⟨a,b,Or.inl ha,hb,hab⟩
    · exact ⟨a,b,Or.inr ha,hb,hab⟩

-- Work with separate old/fresh exponent coordinates using a disjoint sum.
def tensor (I : Pred ι) (B : Pred κ) : Pred (Sum ι κ) :=
  fun v => I (fun i => v (.inl i)) ∧ B (fun j => v (.inr j))

theorem tensor_prod (I J : Pred ι) (B C : Pred κ) :
    prod (tensor I B) (tensor J C) = tensor (prod I J) (prod B C) := by
  funext v; apply propext; constructor
  · rintro ⟨a,b,⟨ha,ha'⟩,⟨hb,hb'⟩,hab⟩
    exact ⟨⟨_,_,ha,hb,fun i => hab (.inl i)⟩,⟨_,_,ha',hb',fun j => hab (.inr j)⟩⟩
  · rintro ⟨⟨a,b,ha,hb,hab⟩,⟨c,d,hc,hd,hcd⟩⟩
    refine ⟨Sum.elim a c,Sum.elim b d,⟨ha,hc⟩,⟨hb,hd⟩,?_⟩
    intro i; cases i with
    | inl i => exact hab i
    | inr j => exact hcd j

-- Mixed term with t unrestricted factors and r restricted factors.
def term (I J : Pred ι) (B : Pred κ) (t r : Nat) : Pred (Sum ι κ) :=
  tensor (prod (pow I t) (pow J r)) (pow B t)

def ext (I J : Pred ι) (B : Pred κ) : Pred (Sum ι κ) := sup (tensor J one) (tensor I B)

theorem pow_succ (I : Pred ι) (n : Nat) : pow I (n+1) = prod I (pow I n) := rfl

theorem term_step_I (I J : Pred ι) (B : Pred κ) (t r : Nat) :
    prod (tensor I B) (term I J B t r) = term I J B (t+1) r := by
  unfold term
  rw [tensor_prod, pow_succ I t, pow_succ B t, prod_assoc]

theorem term_step_J (I J : Pred ι) (B : Pred κ) (t r : Nat) :
    prod (tensor J one) (term I J B t r) = term I J B t (r+1) := by
  unfold term
  rw [tensor_prod, one_prod _ (pow_mono B t), pow_succ J r]
  congr 1
  rw [← prod_assoc, prod_comm J (pow I t), prod_assoc]

-- Every power is precisely the union of all mixed terms t+r=s.
theorem power_terms (I J : Pred ι) (B : Pred κ) (s : Nat) (v : Exp (Sum ι κ)) :
    pow (ext I J B) s v ↔ ∃ t r : Nat, t+r=s ∧ term I J B t r v := by
  induction s generalizing v with
  | zero =>
    constructor
    · intro _
      refine ⟨0,0,rfl,?_⟩
      exact ⟨⟨zeroE,zeroE,True.intro,True.intro,fun i => by simp [addE,zeroE]⟩,True.intro⟩
    · intro _; trivial
  | succ s ih =>
    constructor
    · rintro ⟨a,b,ha,hb,hab⟩
      rcases (ih b).mp hb with ⟨t,r,htr,ht⟩
      rcases ha with hJ|hI
      · refine ⟨t,r+1,by omega,?_⟩
        rw [← term_step_J]
        exact ⟨a,b,hJ,ht,hab⟩
      · refine ⟨t+1,r,by omega,?_⟩
        rw [← term_step_I]
        exact ⟨a,b,hI,ht,hab⟩
    · rintro ⟨t,r,htr,ht⟩
      cases t with
      | zero =>
        cases r with
        | zero => omega
        | succ r =>
          rw [← term_step_J] at ht
          rcases ht with ⟨a,b,ha,hb,hab⟩
          exact ⟨a,b,Or.inl ha,(ih b).mpr ⟨0,r,by omega,hb⟩,hab⟩
      | succ t =>
        rw [← term_step_I] at ht
        rcases ht with ⟨a,b,ha,hb,hab⟩
        exact ⟨a,b,Or.inr ha,(ih b).mpr ⟨t,r,by omega,hb⟩,hab⟩

-- Increasing t by converting a restricted factor into an unrestricted one.
theorem mixed_step (I J : Pred ι) (hJI : incl J I) (t r : Nat) :
    incl (prod (pow I t) (pow J (r+1))) (prod (pow I (t+1)) (pow J r)) := by
  have hleft : prod (pow I t) (pow J (r+1)) = prod J (prod (pow I t) (pow J r)) := by
    rw [pow_succ J r,← prod_assoc,prod_comm (pow I t) J,prod_assoc]
  have hright : prod (pow I (t+1)) (pow J r) = prod I (prod (pow I t) (pow J r)) := by
    rw [pow_succ I t,prod_assoc]
  rw [hleft,hright]
  exact prod_incl hJI (fun _ h => h)

-- Iterating the conversion with fixed total number of factors.
theorem mixed_incl (I J : Pred ι) (hJI : incl J I) (t k s : Nat)
    (htk : t ≤ k) (hks : k ≤ s) :
    incl (prod (pow I t) (pow J (s-t))) (prod (pow I k) (pow J (s-k))) := by
  induction k with
  | zero =>
    have ht : t=0 := by omega
    subst t
    exact fun _ h => h
  | succ k ih =>
    by_cases h : t=k+1
    · subst t; exact fun _ h => h
    · have htk' : t ≤ k := by omega
      have hk : k ≤ s := by omega
      have hr : s-k = (s-(k+1))+1 := by omega
      intro v hv
      have hm := ih htk' hk v hv
      rw [hr] at hm
      exact mixed_step I J hJI k (s-(k+1)) v hm

-- Exact slice when k is the largest B-power not exceeding s at fresh exponent b.
theorem exact_slice (I J : Pred ι) (B : Pred κ) (hJI : incl J I)
    (a : Exp ι) (b : Exp κ) (s k : Nat) (hks : k ≤ s)
    (hb : pow B k b) (hmax : ∀ t, t ≤ s → pow B t b → t ≤ k) :
    pow (ext I J B) s (Sum.elim a b) ↔ prod (pow I k) (pow J (s-k)) a := by
  rw [power_terms]
  constructor
  · rintro ⟨t,r,htr,ht⟩
    change prod (pow I t) (pow J r) a ∧ pow B t b at ht
    have ht' : t ≤ s := by omega
    have htk := hmax t ht' ht.2
    have hr : r = s-t := by omega
    rw [hr] at ht
    exact mixed_incl I J hJI t k s htk hks a ht.1
  · intro h
    exact ⟨k,s-k,by omega,⟨h,hb⟩⟩


-- Exponent-vector colon witnesses for monomial prime supports.
def hits (P : ι → Prop) (a : Exp ι) : Prop := ∃ i, P i ∧ 0 < a i

def assoc (I : Pred ι) (P : ι → Prop) : Prop :=
  ∃ a, ∀ u, I (addE a u) ↔ hits P u

def assocDiff (L U : Pred ι) (P : ι → Prop) : Prop :=
  ∃ a, U a ∧ ∀ u, L (addE a u) ↔ hits P u

def mixed (I J : Pred ι) (s t : Nat) : Pred ι := prod (pow I t) (pow J (s-t))

theorem pow_down_one (B : Pred κ) (n : Nat) : incl (pow B (n+1)) (pow B n) := by
  rintro v ⟨a,b,ha,hb,hab⟩
  apply pow_mono B n (a:=b) (b:=v) _ hb
  intro i; have h := hab i; simp [addE] at h; omega

theorem pow_down (B : Pred κ) (m n : Nat) (hmn : m ≤ n) : incl (pow B n) (pow B m) := by
  induction n with
  | zero => have hm : m=0 := by omega
            subst m; exact fun _ h => h
  | succ n ih =>
    by_cases h : m=n+1
    · subst m; exact fun _ h => h
    · intro v hv; exact ih (by omega) v (pow_down_one B n v hv)

theorem max_index (B : Pred κ) (b : Exp κ) (s : Nat) :
    ∃ k, k ≤ s ∧ pow B k b ∧ ∀ t, t ≤ s → pow B t b → t ≤ k := by
  induction s with
  | zero => exact ⟨0,by omega,True.intro,fun t h _ => by omega⟩
  | succ s ih =>
    classical
    by_cases h : pow B (s+1) b
    · exact ⟨s+1,by omega,h,fun _ h _ => h⟩
    · rcases ih with ⟨k,hk,hb,hm⟩
      refine ⟨k,by omega,hb,?_⟩
      intro t ht hb'
      by_cases ht' : t=s+1
      · subst t; contradiction
      · exact hm t (by omega) hb'

def unitE [DecidableEq κ] (j : κ) : Exp κ := fun i => if i=j then 1 else 0

def subE (a b : Exp κ) : Exp κ := fun i => a i - b i

-- A single variable cannot increase ordinary B-adic monomial order by >1.
theorem drop_unit [DecidableEq κ] (B : Pred κ) (n : Nat) (b : Exp κ) (j : κ) :
    pow B (n+1) (addE b (unitE j)) → pow B n b := by
  induction n generalizing b with
  | zero => intro _; trivial
  | succ n ih =>
    rintro ⟨a,c,ha,hc,hac⟩
    by_cases haj : 0 < a j
    · apply pow_mono B (n+1) (a:=c) (b:=b) _ hc
      intro i; have h := hac i
      by_cases hij : i=j
      · subst i; simp [addE,unitE] at h; omega
      · simp [addE,unitE,hij] at h; omega
    · have hle : leE a b := by
        intro i; have h := hac i
        by_cases hij : i=j
        · subst i; omega
        · simp [addE,unitE,hij] at h; omega
      have hc' : leE c (addE (subE b a) (unitE j)) := by
        intro i; have h := hac i; have h' := hle i
        simp [addE,subE] at h ⊢; omega
      refine ⟨a,subE b a,ha,ih (subE b a) (pow_mono B (n+1) hc' hc),?_⟩
      intro i; have h := hle i; simp [addE,subE]; omega

theorem hits_zero (P : ι → Prop) : ¬ hits P zeroE := by
  rintro ⟨i,_,h⟩; exact Nat.lt_irrefl 0 h

theorem hits_unit [DecidableEq κ] (P : κ → Prop) (j : κ) : hits P (unitE j) ↔ P j := by
  constructor
  · rintro ⟨i,hi,h⟩
    by_cases e : i=j
    · simpa [e] using hi
    · simp [unitE,e] at h
  · intro h; exact ⟨j,h,by simp [unitE]⟩

theorem hits_pair (P : ι → Prop) (Q : κ → Prop) (u : Exp ι) (w : Exp κ) :
    hits (Sum.elim P Q) (Sum.elim u w) ↔ hits P u ∨ hits Q w := by
  constructor
  · rintro ⟨i,hi,h⟩
    cases i with
    | inl i => exact Or.inl ⟨i,hi,h⟩
    | inr j => exact Or.inr ⟨j,hi,h⟩
  · rintro (⟨i,hi,h⟩|⟨j,hj,h⟩)
    · exact ⟨Sum.inl i,hi,h⟩
    · exact ⟨Sum.inr j,hj,h⟩

theorem add_pair (a u : Exp ι) (b w : Exp κ) :
    addE (Sum.elim a b) (Sum.elim u w) = Sum.elim (addE a u) (addE b w) := by
  funext i; cases i <;> rfl

theorem sum_split (v : Exp (Sum ι κ)) : Sum.elim (fun i => v (.inl i)) (fun j => v (.inr j)) = v := by
  funext i; cases i <;> rfl

theorem add_zero (a : Exp ι) : addE a zeroE = a := by
  funext i; simp [addE,zeroE]

theorem le_add (a u : Exp ι) : leE a (addE a u) := fun _ => Nat.le_add_right _ _

theorem mixed_mono (I J : Pred ι) (s t : Nat) : mono (mixed I J s t) := prod_mono _ _

theorem mixed_end (I J : Pred ι) (s : Nat) : mixed I J s s = pow I s := by
  unfold mixed; rw [Nat.sub_self]; exact prod_one _ (pow_mono I s)

-- If the fresh order is t and the old witness is already in the next slice,
-- the full colon is the union of the two separate colons, exactly.
theorem colon_split (I J : Pred ι) (B : Pred κ) (hJI : incl J I)
    (a u : Exp ι) (b w : Exp κ) (s t : Nat) (ht : t < s)
    (ha : mixed I J s (t+1) a) (hb : pow B t b) :
    pow (ext I J B) s (Sum.elim (addE a u) (addE b w)) ↔
    mixed I J s t (addE a u) ∨ pow B (t+1) (addE b w) := by
  rw [power_terms]
  constructor
  · rintro ⟨k,r,hkr,hk⟩
    change prod (pow I k) (pow J r) (addE a u) ∧ pow B k (addE b w) at hk
    by_cases hkt : k ≤ t
    · left
      have hr : r=s-k := by omega
      rw [hr] at hk
      exact mixed_incl I J hJI k t s hkt (by omega) _ hk.1
    · exact Or.inr (pow_down B (t+1) k (by omega) _ hk.2)
  · rintro (h|h)
    · exact ⟨t,s-t,by omega,⟨h,pow_mono B t (le_add b w) hb⟩⟩
    · exact ⟨t+1,s-(t+1),by omega,⟨mixed_mono I J s (t+1) (le_add a u) ha,h⟩⟩

-- A general colon can be read from its restriction to separate blocks.
theorem pair_witness (I : Pred (Sum ι κ)) (P : ι → Prop) (Q : κ → Prop) :
    assoc I (Sum.elim P Q) ↔ ∃ a b, ∀ u w,
    I (Sum.elim (addE a u) (addE b w)) ↔ hits P u ∨ hits Q w := by
  constructor
  · rintro ⟨v,hv⟩
    refine ⟨fun i => v (.inl i),fun j => v (.inr j),?_⟩
    intro u w
    rw [← add_pair,sum_split, hv,hits_pair]
  · rintro ⟨a,b,hab⟩
    refine ⟨Sum.elim a b,?_⟩
    intro w
    have h := hab (fun i => w (.inl i)) (fun j => w (.inr j))
    rw [← add_pair,sum_split,← hits_pair,sum_split] at h
    exact h

theorem pow_nonempty (B : Pred κ) (hB : ∃ b, B b) (n : Nat) : ∃ b, pow B n b := by
  induction n with
  | zero => exact ⟨zeroE,True.intro⟩
  | succ n ih =>
    rcases hB with ⟨a,ha⟩; rcases ih with ⟨b,hb⟩
    exact ⟨addE a b,⟨a,b,ha,hb,fun _ => Nat.le_refl _⟩⟩

-- Main theorem. Nonzero B ensures the no-fresh-variable component can reach
-- the stable old slice I^s. We explicitly keep the nonempty-support condition.
theorem assoc_extension [DecidableEq κ] (I J : Pred ι) (B : Pred κ)
    (hJI : incl J I) (hB : ∃ b, B b) (s : Nat) (P : ι → Prop) (Q : κ → Prop) :
    assoc (pow (ext I J B) s) (Sum.elim P Q) ↔
      ((∀ j, ¬ Q j) ∧ assoc (pow I s) P) ∨
      (∃ t, t < s ∧ (∃ j, Q j) ∧ assocDiff (mixed I J s t) (mixed I J s (t+1)) P ∧ assoc (pow B (t+1)) Q) := by
  rw [pair_witness]
  constructor
  · rintro ⟨a,b,hab⟩
    classical
    by_cases hQ : ∃ j, Q j
    · right
      rcases hQ with ⟨j,hj⟩
      rcases max_index B b s with ⟨t,hts,hbt,hmax⟩
      have hold : ¬ mixed I J s t a := by
        intro h
        have hs := (exact_slice I J B hJI a b s t hts hbt hmax).mpr h
        have hz := (hab zeroE zeroE).mp (by simpa only [add_zero] using hs)
        exact hz.elim (hits_zero P) (hits_zero Q)
      have hnext : pow (ext I J B) s (Sum.elim a (addE b (unitE j))) := by
        have h := (hab zeroE (unitE j)).mpr (Or.inr ((hits_unit Q j).mpr hj))
        simpa only [add_zero] using h
      rcases (power_terms I J B s _).mp hnext with ⟨k,r,hkr,hk⟩
      change prod (pow I k) (pow J r) a ∧ pow B k (addE b (unitE j)) at hk
      have hr : r=s-k := by omega
      rw [hr] at hk
      have htk : t<k := by
        by_cases hkt : k ≤ t
        · exact False.elim (hold (mixed_incl I J hJI k t s hkt hts _ hk.1))
        · omega
      have hdrop := drop_unit B (k-1) b j
      have hkn : k-1+1=k := by omega
      rw [hkn] at hdrop
      have hkb := hdrop hk.2
      have hkm := hmax (k-1) (by omega) hkb
      have hke : k=t+1 := by omega
      subst k
      have ht : t<s := by omega
      have hbn : ¬ pow B (t+1) b := fun h => by have hm := hmax (t+1) (by omega) h; omega
      refine ⟨t,ht,⟨j,hj⟩,⟨a,hk.1,?_⟩,⟨b,?_⟩⟩
      · intro u
        have h := (colon_split I J B hJI a u b zeroE s t ht hk.1 hbt).symm.trans (hab u zeroE)
        simp only [add_zero] at h
        exact (by simpa [hbn,hits_zero Q] using h)
      · intro w
        have h := (colon_split I J B hJI a zeroE b w s t ht hk.1 hbt).symm.trans (hab zeroE w)
        simp only [add_zero] at h
        exact (by simpa [hold,hits_zero P] using h)
    · left
      have hn : ∀ j, ¬ Q j := fun j hj => hQ ⟨j,hj⟩
      refine ⟨hn,a,?_⟩
      rcases pow_nonempty B hB s with ⟨w,hw⟩
      intro u
      have hb := pow_mono B s (a:=w) (b:=addE b w) (fun i => Nat.le_add_left _ _) hw
      have h := (exact_slice I J B hJI (addE a u) (addE b w) s s (by omega) hb (fun _ h _ => h)).symm.trans (hab u w)
      rw [← mixed_end I J s] 
      have hnone : ¬ hits Q w := by rintro ⟨j,hj,_⟩; exact hn j hj
      exact (by simpa only [mixed,hnone,or_false] using h)
  · rintro (⟨hQ,⟨a,ha⟩⟩|⟨t,ht,⟨j,hj⟩,⟨a,han,ha⟩,⟨b,hb⟩⟩)
    · rcases pow_nonempty B hB s with ⟨b,hb⟩
      refine ⟨a,b,?_⟩
      intro u w
      have hb' := pow_mono B s (le_add b w) hb
      have hs := (exact_slice I J B hJI (addE a u) (addE b w) s s (by omega) hb' (fun _ h _ => h))
      change _ ↔ mixed I J s s (addE a u) at hs
      rw [mixed_end] at hs
      have hnone : ¬ hits Q w := by rintro ⟨j,hj,_⟩; exact hQ j hj
      simpa [hnone] using hs.trans (ha u)
    · have hb' : pow B t b := drop_unit B t b j ((hb (unitE j)).mpr ((hits_unit Q j).mpr hj))
      refine ⟨a,b,?_⟩
      intro u w
      rw [colon_split I J B hJI a u b w s t ht han hb',ha u,hb w]

#print axioms power_terms
#print axioms mixed_incl
#print axioms exact_slice
#print axioms drop_unit
#print axioms colon_split
#print axioms assoc_extension
end LeafSlices26
