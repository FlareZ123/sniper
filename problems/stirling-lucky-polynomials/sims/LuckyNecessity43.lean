
import LuckyReduction43
namespace LuckyNecessity43
open LuckyReduction43

abbrev Heights := Nat → Int

def NoEvenBetween (s : Sizes) (r j : Nat) : Prop :=
  ∀ i, r<i → i<j → i%2=0 → s i=0

def Threshold (s : Sizes) (h : Heights) : Prop :=
  ∀ r j, s 0=1 → FirstAt s r → r%2=1 → r≤j → j%2=1 →
    0<s j → NoEvenBetween s r j → (r:Int)+2≤h j

def inc (s : Sizes) (a i : Nat) : Nat :=
  if i=a then s i+1 else s i

def split3 (s : Sizes) (a x y z i : Nat) : Nat :=
  if i<a then s i
  else if i=a then x
  else if i=a+1 then y
  else if i=a+2 then z
  else s (i-2)

theorem split3_lt (s : Sizes) (a x y z i : Nat) (h : i<a) :
    split3 s a x y z i=s i := by simp [split3,h]

@[simp] theorem split3_0 (s : Sizes) (a x y z : Nat) :
    split3 s a x y z a=x := by simp [split3]

@[simp] theorem split3_1 (s : Sizes) (a x y z : Nat) :
    split3 s a x y z (a+1)=y := by simp [split3,show ¬a+1<a by omega]

@[simp] theorem split3_2 (s : Sizes) (a x y z : Nat) :
    split3 s a x y z (a+2)=z := by simp [split3,show ¬a+2<a by omega]

theorem split3_gt (s : Sizes) (a x y z i : Nat) (h : a+2<i) :
    split3 s a x y z i=s (i-2) := by
  simp [split3,show ¬i<a by omega,show i≠a by omega,
    show i≠a+1 by omega,show i≠a+2 by omega]

-- Elementary finite least/greatest positive-index principle.
theorem least_aux (P : Nat → Prop) (n : Nat) (hn : P n) :
    ∃ r, r≤n ∧ P r ∧ ∀ i, i<r → ¬P i := by
  classical
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ i, i<n ∧ P i
    · obtain ⟨i,hi,hp⟩ := h
      obtain ⟨r,hr,hpr,hmin⟩ := ih i hi hp
      exact ⟨r,by omega,hpr,hmin⟩
    · exact ⟨n,by omega,hn,fun i hi hp => h ⟨i,hi,hp⟩⟩

theorem greatest_aux (P : Nat → Prop) (n : Nat)
    (hn : ∃ i, i≤n ∧ P i) :
    ∃ q, q≤n ∧ P q ∧ ∀ i, i≤n → P i → i≤q := by
  classical
  induction n with
  | zero =>
    obtain ⟨i,hi,hp⟩ := hn
    have h : i=0 := by omega
    subst i
    exact ⟨0,by omega,hp,fun i hi _ => hi⟩
  | succ n ih =>
    by_cases h : P (n+1)
    · exact ⟨n+1,by omega,h,fun i hi _ => hi⟩
    · obtain ⟨i,hi,hp⟩ := hn
      have hi' : i≤n := by
        by_cases he : i=n+1
        · subst i; contradiction
        · omega
      obtain ⟨q,hq,hp',hmax⟩ := ih ⟨i,hi',hp⟩
      refine ⟨q,by omega,hp',?_⟩
      intro j hj hpj
      by_cases he : j=n+1
      · subst j; contradiction
      · exact hmax j (by omega) hpj

theorem first_at_exists (s : Sizes) {j : Nat} (hj : 0<j) (hp : 0<s j) :
    ∃ r, r≤j ∧ FirstAt s r := by
  obtain ⟨r,hr,⟨hrp,hsr⟩,hmin⟩ :=
    least_aux (fun i => 0<i ∧ 0<s i) j ⟨hj,hp⟩
  refine ⟨r,hr,hrp,hsr,?_⟩
  intro i hi hir
  have hn := hmin i hir
  by_cases hp : 0<s i
  · exact False.elim (hn ⟨hi,hp⟩)
  · omega

theorem first_at_unique {s : Sizes} {r q : Nat}
    (hr : FirstAt s r) (hq : FirstAt s q) : r=q := by
  rcases Nat.lt_trichotomy r q with h|h|h
  · have hz := hq.2.2 r hr.1 h
    have hp := hr.2.1
    omega
  · exact h
  · have hz := hr.2.2 q hq.1 h
    have hp := hq.2.1
    omega

-- A-insertion only increments one factor. Old start heights do not
-- decrease; if the chosen factor is later, its prefix is H-free.
theorem threshold_A {s : Sizes} {h h' : Heights} {a : Nat}
    (hs0 : 0<s 0) (ht : Threshold s h)
    (hmon : ∀ i, h i≤h' i) (hnew : 0<a → (a:Int)+2≤h' a) :
    Threshold (inc s a) h' := by
  intro r j h0 hr hro hrj hjo hj hne
  have ha0 : a≠0 := by
    intro he
    subst a
    simp [inc] at h0
    omega
  have hs01 : s 0=1 := by simpa [inc,Ne.symm ha0] using h0
  by_cases hja : j=a
  · subst j
    have hh := hnew (by omega)
    omega
  · have hjold : 0<s j := by simpa [inc,hja] using hj
    by_cases hra : r=a
    · obtain ⟨t,htj,htfirst⟩ := first_at_exists s (by omega : 0<j) hjold
      have hrt : r≤t := by
        by_cases hlt : t<r
        · have hz := hr.2.2 t htfirst.1 hlt
          have hta : t≠a := by omega
          simp [inc,hta] at hz
          have hp := htfirst.2.1
          omega
        · omega
      have hto : t%2=1 := by
        by_cases he : t%2=0
        · have hrt' : r<t := by omega
          have htj' : t<j := by omega
          have hz := hne t hrt' htj' he
          have hta : t≠a := by omega
          simp [inc,hta] at hz
          have hp := htfirst.2.1
          omega
        · omega
      have hne' : NoEvenBetween s t j := by
        intro i hi hij hie
        have hz := hne i (by omega) hij hie
        simpa [inc,show i≠a by omega] using hz
      have hh := ht t j hs01 htfirst hto htj hjo hjold hne'
      have hm := hmon j
      omega
    · have hrold : FirstAt s r := by
        refine ⟨hr.1,by simpa [inc,hra] using hr.2.1,?_⟩
        intro i hi hir
        have hz := hr.2.2 i hi hir
        by_cases he : i=a
        · subst i
          simp [inc] at hz
        · simpa [inc,he] using hz
      have hne' : NoEvenBetween s r j := by
        intro i hi hij hie
        have hz := hne i hi hij hie
        by_cases he : i=a
        · subst i
          simp [inc] at hz
        · simpa [inc,he] using hz
      have hh := ht r j hs01 hrold hro hrj hjo hjold hne'
      exact Int.le_trans hh (hmon j)

-- The word-level leading-gap lemma supplies this hypothesis for a B step:
-- a new even leading gap with two L's was not enlarged by B.
def FirstOddStable (s t : Sizes) : Prop :=
  ∀ r, t 0=1 → FirstAt t r → r%2=1 →
    s 0=1 ∧ FirstAt s r

-- Every old positive even factor survives as some positive even
-- factor when the B split satisfies x=0 -> y=0.
theorem even_survives {s : Sizes} {a x y z t : Nat}
    (hsum : x+y+z=s a) (hshape : x=0 → y=0)
    (ht : 0<s t) (hte : t%2=0) :
    ∃ u, t≤u ∧ u≤t+2 ∧ u%2=0 ∧ 0<split3 s a x y z u := by
  rcases Nat.lt_trichotomy t a with h|h|h
  · exact ⟨t,by omega,by omega,hte,by rwa [split3_lt _ _ _ _ _ _ h]⟩
  · subst t
    by_cases hp : 0<x
    · exact ⟨a,by omega,by omega,hte,by simpa using hp⟩
    · have hx : x=0 := by omega
      have hy := hshape hx
      exact ⟨a+2,by omega,by omega,by omega,by simp; omega⟩
  · exact ⟨t+2,by omega,by omega,by omega,by
      rw [split3_gt _ _ _ _ _ _ (by omega)]
      simpa using ht⟩

-- B-split: x,y,z are the three new Dyck factor sizes. Weighted
-- start heights dominate the corresponding old factor starts.
theorem threshold_B {s : Sizes} {h h' : Heights} {a x y z : Nat}
    (ht : Threshold s h)
    (hsum : x+y+z=s a) (hshape : x=0 → y=0)
    (hfirst : FirstOddStable s (split3 s a x y z))
    (hleft : ∀ i, i≤a → h i≤h' i)
    (hright : ∀ i, a+2≤i → h (i-2)≤h' i) :
    Threshold (split3 s a x y z) h' := by
  intro r j h0 hr hro hrj hjo hj hne
  obtain ⟨hs01,hrold⟩ := hfirst r h0 hr hro
  by_cases hja : j≤a
  · have hjold : 0<s j := by
      by_cases he : j=a
      · subst j
        simp at hj
        omega
      · rw [split3_lt _ _ _ _ _ _ (by omega)] at hj
        exact hj
    have hne' : NoEvenBetween s r j := by
      intro i hi hij hie
      have hz := hne i hi hij hie
      rwa [split3_lt _ _ _ _ _ _ (by omega)] at hz
    exact Int.le_trans (ht r j hs01 hrold hro hrj hjo hjold hne') (hleft j hja)
  · by_cases he : j=a+1
    · subst j
      simp at hj
      have hx : 0<x := by
        by_cases hz : x=0
        · have hy := hshape hz
          omega
        · omega
      have haeven : a%2=0 := by omega
      have hap : 0<a := by
        by_cases hzero : a=0
        · subst a
          simp at h0
          omega
        · omega
      have hra : r<a := by
        by_cases h : r=a+1
        · have hz := hrold.2.2 a hap (by omega)
          omega
        · omega
      have hz := hne a hra (by omega) haeven
      simp at hz
      omega
    · have hj2 : a+2≤j := by omega
      have hjold : 0<s (j-2) := by
        by_cases h : j=a+2
        · subst j
          simp at hj ⊢
          omega
        · rwa [split3_gt _ _ _ _ _ _ (by omega)] at hj
      have hjodd : (j-2)%2=1 := by omega
      have hrj' : r≤j-2 := by
        by_cases h : j-2<r
        · have hz := hrold.2.2 (j-2) (by omega) h
          omega
        · omega
      have hne' : NoEvenBetween s r (j-2) := by
        intro i hi hij hie
        by_cases hip : 0<s i
        · obtain ⟨u,hiu,hu2,hue,hup⟩ := even_survives hsum hshape hip hie
          have hz := hne u (by omega) (by omega) hue
          omega
        · omega
      exact Int.le_trans (ht r (j-2) hs01 hrold hro hrj' hjodd hjold hne') (hright j hj2)

-- Recover the manuscript's exact support criterion from the height invariant.
theorem threshold_good {e : Nat} {s : Sizes} {h : Heights}
    (hs : Supported e s) (h0 : 0<s 0) (ht : Threshold s h)
    (hupper : ∀ j, j≤2*e → h j≤2*(e:Int)-(j:Int)) :
    Good e s := by
  classical
  by_cases hbig : 2≤s 0
  · exact Or.inl hbig
  · have hs01 : s 0=1 := by omega
    refine Or.inr ⟨hs01,?_⟩
    by_cases ha : AfterEven s 0
    · exact Or.inl ha
    · have hbad : ∃ j, 0<j ∧ j%2=1 ∧ 0<s j ∧
          ∀ i, 0<i → i<j → i%2=0 → s i=0 := by
        by_cases hn : ∃ j, 0<j ∧ j%2=1 ∧ 0<s j ∧
          ∀ i, 0<i → i<j → i%2=0 → s i=0
        · exact hn
        · exfalso
          apply ha
          intro j hj hjo hjp
          by_cases h : ∃ i, 0<i ∧ i<j ∧ i%2=0 ∧ 0<s i
          · exact h
          · exfalso
            apply hn
            refine ⟨j,hj,hjo,hjp,?_⟩
            intro i hi hij hie
            by_cases hip : 0<s i
            · exact False.elim (h ⟨i,hi,hij,hie,hip⟩)
            · omega
      obtain ⟨j,hj,hjo,hjp,hne⟩ := hbad
      obtain ⟨r,hrj,hr⟩ := first_at_exists s hj hjp
      have hro : r%2=1 := by
        by_cases he : r%2=0
        · have hz := hne r hr.1 (by omega) he
          have hp := hr.2.1
          omega
        · omega
      let P := fun i : Nat => r≤i ∧ i%2=1 ∧ 0<s i ∧ NoEvenBetween s r i
      have hrbound : r≤2*e := by
        by_cases h : 2*e<r
        · have hz := hs r h
          have hp := hr.2.1
          omega
        · omega
      have hrP : P r := ⟨by omega,hro,hr.2.1,fun i hi hir _ => False.elim (by omega)⟩
      obtain ⟨q,hqbound,hqP,hmax⟩ := greatest_aux P (2*e) ⟨r,hrbound,hrP⟩
      rcases hqP with ⟨hrq,hqo,hqp,hneq⟩
      have haq : AfterEven s q := by
        intro i hqi hio hip
        by_cases hh : ∃ t, q<t ∧ t<i ∧ t%2=0 ∧ 0<s t
        · exact hh
        · have hiBound : i≤2*e := by
            by_cases h : 2*e<i
            · have hz := hs i h
              omega
            · omega
          have hn : NoEvenBetween s r i := by
            intro t hrt hti hte
            by_cases hlt : t<q
            · exact hneq t hrt hlt hte
            · have hqt : q<t := by omega
              by_cases hp : 0<s t
              · exact False.elim (hh ⟨t,hqt,hti,hte,hp⟩)
              · omega
          have h := hmax i hiBound ⟨by omega,hio,hip,hn⟩
          omega
      have hlow := ht r q hs01 hr hro hrq hqo hqp hneq
      have hu := hupper q hqbound
      exact Or.inr ⟨r,q,⟨hr,hro,hrq,hqo,hqp,hneq,haq⟩,by omega⟩

#print axioms threshold_A
#print axioms threshold_B
#print axioms threshold_good
end LuckyNecessity43
