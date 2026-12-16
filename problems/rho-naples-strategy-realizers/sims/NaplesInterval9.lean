import Std
namespace NaplesInterval9
set_option maxHeartbeats 0

-- All spot/car indices are zero-based. A strategy has r_i <= i in source notation.
-- The street is the half-open interval [l,h), and occupied x=true.
def better (a x y : Nat) : Prop :=
  (x ≤ a ∧ (a < y ∨ y < x)) ∨ (a < x ∧ a < y ∧ x < y)

def choice (l h : Nat) (occ : Nat → Bool) (a r p : Nat) : Prop :=
  l ≤ p ∧ p < h ∧ a-r ≤ p ∧ occ p = false ∧
  ∀ q, l ≤ q → q < h → a-r ≤ q → better a q p → occ q = true

def between (occ : Nat → Bool) (a p : Nat) : Prop :=
  ∀ q, (p < q ∧ q ≤ a) ∨ (a ≤ q ∧ q < p) → occ q = true

theorem better_total (a p q : Nat) (hne : p ≠ q) : better a p q ∨ better a q p := by
  unfold better; omega

theorem choice_unique (l h : Nat) (occ : Nat→Bool) (a r p q : Nat)
    (hp : choice l h occ a r p) (hq : choice l h occ a r q) : p=q := by
  apply Classical.byContradiction
  intro hn
  rcases better_total a p q hn with hb|hb
  · have hh := hq.2.2.2.2 p hp.1 hp.2.1 hp.2.2.1 hb
    simp_all [choice]
  · have hh := hp.2.2.2.2 q hq.1 hq.2.1 hq.2.2.1 hb
    simp_all [choice]

theorem choice_path (l h : Nat) (occ : Nat→Bool) (a r p : Nat)
    (ha : l≤a ∧ a<h) (hp : choice l h occ a r p) : between occ a p := by
  have hpl := hp.1
  have hph := hp.2.1
  have hpe := hp.2.2.1
  intro q hq
  rcases hq with hq|hq
  · apply hp.2.2.2.2 q <;> try omega
    unfold better; omega
  · apply hp.2.2.2.2 q <;> try omega
    unfold better; omega

theorem canonical_choice (l h : Nat) (occ : Nat→Bool) (a p : Nat)
    (ha : l≤a ∧ a<h) (hp : l≤p ∧ p<h) (hf : occ p=false)
    (hb : between occ a p) : choice l h occ a (a-p) p := by
  refine ⟨hp.1,hp.2,by omega,hf,?_⟩
  intro q hq1 hq2 hq3 hq4
  apply hb q
  unfold better at hq4
  omega

theorem normalize_choice (l h : Nat) (occ : Nat→Bool) (a r p : Nat)
    (ha : l≤a ∧ a<h) (hp : choice l h occ a r p) :
    a-p≤r ∧ choice l h occ a (a-p) p := by
  have he := hp.2.2.1
  exact ⟨by omega,canonical_choice l h occ a p ha ⟨hp.1,hp.2.1⟩ hp.2.2.2.1
    (choice_path l h occ a r p ha hp)⟩

-- Exact inverse choice formula from nearest free neighbours. 'prev' and 'next'
-- are optional positions, with absent endpoints interpreted as street walls.
def prevOK (l p : Nat) (occ : Nat→Bool) (prev : Option Nat) : Prop :=
  match prev with
  | none => ∀ q, l≤q → q<p → occ q=true
  | some v => l≤v ∧ v<p ∧ occ v=false ∧ ∀ q, v<q → q<p → occ q=true

def nextOK (p h : Nat) (occ : Nat→Bool) (next : Option Nat) : Prop :=
  match next with
  | none => ∀ q, p<q → q<h → occ q=true
  | some v => p<v ∧ v<h ∧ occ v=false ∧ ∀ q, p<q → q<v → occ q=true

def invLower (l p r : Nat) (prev : Option Nat) : Nat :=
  match prev with | none => l | some v => min p (v+r+1)

def invUpper (h p r : Nat) (next : Option Nat) : Nat :=
  match next with | none => min (h-1) (p+r) | some v => min (v-1) (p+r)

theorem inverse_choice (l h : Nat) (occ : Nat→Bool) (a r p : Nat)
    (prev next : Option Nat) (ha : l≤a ∧ a<h) (hp : l≤p ∧ p<h)
    (hf : occ p=false) (hprev : prevOK l p occ prev) (hnext : nextOK p h occ next) :
    choice l h occ a r p ↔ invLower l p r prev ≤ a ∧ a ≤ invUpper h p r next := by
  cases prev with
  | none =>
    simp only [prevOK] at hprev
    cases next with
    | none =>
      simp only [nextOK] at hnext
      simp only [invLower,invUpper,choice]
      constructor
      · intro hc; omega
      · intro hc
        refine ⟨hp.1,hp.2,by omega,hf,?_⟩
        intro q hq1 hq2 hq3 hb
        unfold better at hb
        by_cases hqp : q<p
        · exact hprev q hq1 hqp
        · exact hnext q (by omega) hq2
    | some v =>
      simp only [nextOK] at hnext
      obtain ⟨hvp,hvh,hvf,hgap⟩ := hnext
      simp only [invLower,invUpper,choice]
      constructor
      · intro hc
        have hav : a<v := by
          apply Classical.byContradiction
          intro hh
          have hv := hc.2.2.2.2 v (by omega) hvh (by omega) (by unfold better; omega)
          simp_all
        omega
      · intro hc
        refine ⟨hp.1,hp.2,by omega,hf,?_⟩
        intro q hq1 hq2 hq3 hb
        unfold better at hb
        by_cases hqp : q<p
        · exact hprev q hq1 hqp
        · exact hgap q (by omega) (by omega)
  | some u =>
    simp only [prevOK] at hprev
    obtain ⟨hul,hup,huf,hgapL⟩ := hprev
    cases next with
    | none =>
      simp only [nextOK] at hnext
      simp only [invLower,invUpper,choice]
      constructor
      · intro hc
        have hlo : min p (u+r+1)≤a := by
          apply Classical.byContradiction
          intro hh
          have hu := hc.2.2.2.2 u hul (by omega) (by omega) (by unfold better; omega)
          simp_all
        omega
      · intro hc
        refine ⟨hp.1,hp.2,by omega,hf,?_⟩
        intro q hq1 hq2 hq3 hb
        unfold better at hb
        by_cases hqp : q<p
        · exact hgapL q (by omega) hqp
        · exact hnext q (by omega) hq2
    | some v =>
      simp only [nextOK] at hnext
      obtain ⟨hvp,hvh,hvf,hgapR⟩ := hnext
      simp only [invLower,invUpper,choice]
      constructor
      · intro hc
        have hlo : min p (u+r+1)≤a := by
          apply Classical.byContradiction
          intro hh
          have hu := hc.2.2.2.2 u hul (by omega) (by omega) (by unfold better; omega)
          simp_all
        have hav : a<v := by
          apply Classical.byContradiction
          intro hh
          have hv := hc.2.2.2.2 v (by omega) hvh (by omega) (by unfold better; omega)
          simp_all
        omega
      · intro hc
        refine ⟨hp.1,hp.2,by omega,hf,?_⟩
        intro q hq1 hq2 hq3 hb
        unfold better at hb
        by_cases hqp : q<p
        · exact hgapL q (by omega) hqp
        · exact hgapR q (by omega) (by omega)

def noChoice (l h : Nat) (occ : Nat→Bool) (a r : Nat) : Prop :=
  ∀ q, l≤q → q<h → a-r≤q → occ q=true

theorem inverse_failure (l h : Nat) (occ : Nat→Bool) (a r m : Nat)
    (hm : l≤m ∧ m<h) (hf : occ m=false)
    (hmax : ∀ q, m<q → q<h → occ q=true) :
    noChoice l h occ a r ↔ m+r+1≤a := by
  unfold noChoice
  constructor
  · intro hn
    apply Classical.byContradiction
    intro hc
    have hh := hn m hm.1 hm.2 (by omega)
    simp_all
  · intro hn q hq1 hq2 hq3
    exact hmax q (by omega) hq2

-- Prefix occupancy counts and one-step stochastic dominance.
def pc (occ : Nat→Bool) : Nat→Nat
  | 0 => 0
  | k+1 => pc occ k + (if occ k then 1 else 0)

def fill (occ : Nat→Bool) (p : Nat) : Nat→Bool := fun q => if q=p then true else occ q

theorem pc_fill (occ : Nat→Bool) (p k : Nat) (hf : occ p=false) :
    pc (fill occ p) k = pc occ k + (if p<k then 1 else 0) := by
  induction k with
  | zero => simp [pc]
  | succ k ih =>
    simp only [pc,ih,fill]
    by_cases hkp : k=p
    · subst k; simp [hf]
    · simp [hkp]; split <;> split <;> split <;> omega

theorem pc_bound (occ : Nat→Bool) (l h : Nat) (hlh : l≤h) :
    pc occ h≤pc occ l+(h-l) := by
  induction h with
  | zero =>
    have he : l=0 := by omega
    subst l
    simp [pc]
  | succ h ih =>
    by_cases hh : l≤h
    · have h' := ih hh
      simp only [pc]; split <;> omega
    · have he : l=h+1 := by omega
      subst l
      simp

theorem pc_full (occ : Nat→Bool) (l h : Nat) (hlh : l≤h)
    (hall : ∀ q, l≤q → q<h → occ q=true) :
    pc occ h=pc occ l+(h-l) := by
  induction h with
  | zero =>
    have he : l=0 := by omega
    subst l
    simp [pc]
  | succ h ih =>
    by_cases hh : l≤h
    · have h' := ih hh (fun q hq1 hq2 => hall q hq1 (by omega))
      simp only [pc,hall h hh (by omega),ite_true]; omega
    · have he : l=h+1 := by omega
      subst l
      simp

theorem pc_hole (occ : Nat→Bool) (l h q : Nat) (hq : l≤q ∧ q<h)
    (hf : occ q=false) : pc occ h<pc occ l+(h-l) := by
  have h1 := pc_bound occ l q hq.1
  have h2 := pc_bound occ (q+1) h (by omega)
  have he : pc occ (q+1)=pc occ q := by simp [pc,hf]
  omega

theorem pc_full_of_eq (occ : Nat→Bool) (l h : Nat)
    (he : pc occ h=pc occ l+(h-l)) :
    ∀ q, l≤q → q<h → occ q=true := by
  intro q hq1 hq2
  cases hq : occ q
  · have hh := pc_hole occ l h q ⟨hq1,hq2⟩ hq
    omega
  · rfl

theorem stronger_has_free (n : Nat) (S T : Nat→Bool) (a r s x : Nat)
    (hrs : r≤s) (hdom : ∀ k, k≤n → pc S k≤pc T k) (htot : pc S n=pc T n)
    (hx : choice 0 n S a r x) : ∃ q, q<n ∧ a-s≤q ∧ T q=false := by
  apply Classical.byContradiction
  intro hn
  have hfull : ∀ q, a-s≤q → q<n → T q=true := by
    intro q hq1 hq2
    cases hq : T q
    · exact False.elim (hn ⟨q,hq2,hq1,hq⟩)
    · rfl
  have hxe := hx.2.2.1
  have hxn := hx.2.1
  have hl : a-s≤x := by omega
  have h1 := pc_full T (a-s) n (by omega) hfull
  have h2 := pc_hole S (a-s) n x ⟨hl,hx.2.1⟩ hx.2.2.2.1
  have h3 := hdom (a-s) (by omega)
  omega

theorem pc_step_dominance (n : Nat) (S T : Nat→Bool) (a r s x y : Nat)
    (ha : a<n) (hrs : r≤s) (hdom : ∀ k, k≤n → pc S k≤pc T k)
    (hx : choice 0 n S a r x) (hy : choice 0 n T a s y) :
    ∀ k, k≤n → pc (fill S x) k≤pc (fill T y) k := by
  have hxe := hx.2.2.1
  have hxn := hx.2.1
  have hye := hy.2.2.1
  have hyn := hy.2.1
  intro k hk
  rw [pc_fill S x k hx.2.2.2.1,pc_fill T y k hy.2.2.2.1]
  have hdk := hdom k hk
  by_cases hxk : x<k
  · simp only [hxk,ite_true]
    by_cases hyk : y<k
    · simp [hyk]; omega
    · simp only [hyk,ite_false,Nat.add_zero]
      apply Classical.byContradiction
      intro hc
      have he : pc S k=pc T k := by omega
      have hky : k≤y := by omega
      have hys : a<y := by
        apply Classical.byContradiction
        intro hny
        have hka : k≤a := by omega
        have hallS : ∀ q, k≤q → q<a+1 → S q=true := by
          intro q hq1 hq2
          apply hx.2.2.2.2 q <;> try omega
          unfold better; omega
        have h1 := pc_full S k (a+1) (by omega) hallS
        have h2 := pc_bound T k (a+1) (by omega)
        have h3 := hdom (a+1) (by omega)
        have h4 : pc T (a+1)=pc T k+(a+1-k) := by omega
        have hf := pc_full_of_eq T k (a+1) h4 y hky (by omega)
        simp_all [choice]
      have hallT : ∀ q, a-s≤q → q<k → T q=true := by
        intro q hq1 hq2
        apply hy.2.2.2.2 q <;> try omega
        unfold better; omega
      have hl : a-s≤x := by omega
      have h1 := pc_full T (a-s) k (by omega) hallT
      have h2 := pc_hole S (a-s) k x ⟨hl,hxk⟩ hx.2.2.2.1
      have h3 := hdom (a-s) (by omega)
      omega
  · simp only [hxk,ite_false,Nat.add_zero]
    split <;> omega

-- Last empty spot: an all-but-one prefix occupancy determines it; stronger
-- backtracking moves the last hole weakly to the right.
theorem last_hole_monotone (n : Nat) (S T : Nat→Bool) (x y : Nat)
    (hx : x<n) (hy : y<n) (hS : ∀ q, q<n → S q = !(q=x))
    (hT : ∀ q, q<n → T q = !(q=y))
    (hdom : ∀ k, k≤n → pc S k≤pc T k) : x≤y := by
  apply Classical.byContradiction
  intro hc
  have hfullS : ∀ q, 0≤q → q<x → S q=true := by
    intro q hq1 hq2; rw [hS q (by omega)]; simp [show q≠x by omega]
  have h1 := pc_full S 0 x (by omega) hfullS
  have hf : T y=false := by rw [hT y hy]; simp
  have h2 := pc_hole T 0 x y ⟨by omega,by omega⟩ hf
  have h3 := hdom x (by omega)
  simp [pc] at h1 h2
  omega

-- If both candidate canonical vectors are successful and one dominates the
-- other, their last pivots are equal or are both forward of the preference.
theorem cross_pivot (a p q : Nat) (hq : q≤p) (hr : a-q≤a-p) :
    p=q ∨ (a≤q ∧ q<p) := by omega

-- Barrier lemma in an outcome permutation: if pivot p is later than car i,
-- the occupied path condition forces preference and target onto same side.
theorem barrier (a x p : Nat) (hpx : p≠x) (ha : p≠a)
    (hnot : ¬((x<p ∧ p≤a) ∨ (a≤p ∧ p<x))) :
    (x<p ∧ a<p) ∨ (p<x ∧ p<a) := by omega

theorem pivot_never_preferred (occ : Nat→Bool) (a x p : Nat)
    (hpath : between occ a x) (hfree : occ p=false) (hpx : p≠x) : a≠p := by
  intro hap; subst a
  have ht := hpath p (by omega)
  simp_all

theorem barrier_from_path (occ : Nat→Bool) (a x p : Nat)
    (hpath : between occ a x) (hfree : occ p=false) (hpx : p≠x) :
    (x<p ∧ a<p) ∨ (p<x ∧ p<a) := by
  have ha := pivot_never_preferred occ a x p hpath hfree hpx
  apply barrier a x p hpx (Ne.symm ha)
  intro hh
  have ht := hpath p hh
  simp_all

-- A parking trace is the sequential closure of the exact one-car relation.
-- It records every state including those before the last car.
inductive trace (n : Nat) : (Nat→Bool) → List (Nat×Nat) → List Nat → (Nat→Bool) → Prop where
  | nil (S : Nat→Bool) : trace n S [] [] S
  | cons {S U : Nat→Bool} {a r p : Nat} {ar : List (Nat×Nat)} {out : List Nat} :
      choice 0 n S a r p → trace n (fill S p) ar out U →
      trace n S ((a,r)::ar) (p::out) U

def canonicalInputs : List (Nat×Nat) → List Nat → List (Nat×Nat)
  | (a,_)::ar, p::out => (a,a-p)::canonicalInputs ar out
  | _,_ => []

theorem trace_normalize (n : Nat) (S U : Nat→Bool) (ar : List (Nat×Nat)) (out : List Nat)
    (ht : trace n S ar out U) (ha : ∀ v ∈ ar, v.1<n) :
    trace n S (canonicalInputs ar out) out U := by
  induction ht with
  | nil => exact trace.nil _
  | @cons S U a r p ar out hc ht ih =>
    have hp : a<n := ha (a,r) (by simp)
    simp only [canonicalInputs]
    apply trace.cons (normalize_choice 0 n S a r p ⟨by omega,hp⟩ hc).2
    exact ih (fun v hv => ha v (by simp [hv]))

theorem trace_unique (n : Nat) (S U V : Nat→Bool) (ar : List (Nat×Nat)) (out out' : List Nat)
    (ht : trace n S ar out U) (ht' : trace n S ar out' V) : out=out' ∧ U=V := by
  induction ht generalizing V out' with
  | nil => cases ht'; simp
  | @cons S U a r p ar out hc ht ih =>
    cases ht' with
    | @cons _ _ _ _ q _ out' hc' ht' =>
      have he := choice_unique 0 n S a r p q hc hc'
      subst q
      obtain ⟨ho,hu⟩ := ih _ _ ht'
      simp [ho,hu]

-- Helly for finite integer intervals. Given a maximizer of the lower
-- endpoints (exists for every nonempty finite family), pairwise compatibility
-- implies that single endpoint lies in every interval.
theorem interval_helly {I : Type} (L U : I→Nat) (i0 : I)
    (hmax : ∀ i, L i≤L i0) (hcompat : ∀ i j, L i≤U j) :
    ∃ a : Nat, ∀ i, L i≤a ∧ a≤U i := by
  exact ⟨L i0, fun i => ⟨hmax i,hcompat i0 i⟩⟩

#print axioms choice_unique
#print axioms choice_path
#print axioms canonical_choice
#print axioms normalize_choice
#print axioms inverse_choice
#print axioms inverse_failure
#print axioms pc_fill
#print axioms pc_bound
#print axioms pc_full
#print axioms pc_hole
#print axioms pc_full_of_eq
#print axioms stronger_has_free
#print axioms pc_step_dominance
#print axioms last_hole_monotone
#print axioms cross_pivot
#print axioms barrier
#print axioms pivot_never_preferred
#print axioms barrier_from_path
#print axioms trace_normalize
#print axioms trace_unique
#print axioms interval_helly
end NaplesInterval9
