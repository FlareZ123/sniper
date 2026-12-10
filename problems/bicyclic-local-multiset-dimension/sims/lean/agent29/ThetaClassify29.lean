import ThetaMetric29
import BicyclicReview29

namespace ThetaClassify29
open ThetaMetric29

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

abbrev PairEq := BicyclicReview29.pairEq
abbrev TripleEq := BicyclicReview29.tripleEq
abbrev PairResolves := BicyclicReview29.pairResolves

def ownD (a l s x : Int) := min (absI (s-x)) (extD a l s l x)

def resolvesPair {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (p q : Point I) : Prop :=
  ∀ i x, 0≤x → x<n i → PairResolves
    (dist a n p (i,x)) (dist a n q (i,x))
    (dist a n p (i,x+1)) (dist a n q (i,x+1))

def resolvesTriple {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (p q r : Point I) : Prop :=
  ∀ i x, 0≤x → x<n i → ¬ TripleEq
    (dist a n p (i,x)) (dist a n q (i,x)) (dist a n r (i,x))
    (dist a n p (i,x+1)) (dist a n q (i,x+1)) (dist a n r (i,x+1))

theorem pair_swap (a b c d : Int) : PairEq a b c d ↔ PairEq b a d c := by
  unfold PairEq BicyclicReview29.pairEq
  omega

theorem edge_reverse (a b c d : Int) : PairEq a b c d ↔ PairEq c d a b := by
  unfold PairEq BicyclicReview29.pairEq
  omega

theorem resolvesPair_swap {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (p q : Point I) :
    resolvesPair a n p q ↔ resolvesPair a n q p := by
  unfold resolvesPair PairResolves BicyclicReview29.pairResolves
  constructor <;> intro h i x hx hx' he <;> apply h i x hx hx' <;> apply (pair_swap _ _ _ _).mp he

theorem d_own {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i : I) (s x : Int) :
    dist a n (i,s) (i,x)=ownD a (n i) s x := by simp [dist, ownD]

theorem d_ext {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i j : I) (s x : Int) (h : i≠j) :
    dist a n (i,s) (j,x)=extD a (n i) s (n j) x := by simp [dist,h]

theorem source_u {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i j : I) (x : Int)
    (ha : 0≤a) (hi : a≤n i) (hj : a≤n j) (hx : 0≤x ∧ x≤n j) :
    dist a n (i,0) (j,x) = tent 0 a (n j) x := by
  by_cases h : i=j
  · subst j
    rw [d_own]
    unfold ownD extD tent alpha beta absI
    omega
  · rw [d_ext _ _ _ _ _ _ h]
    unfold extD tent alpha beta
    omega

theorem source_v {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i j : I) (x : Int)
    (ha : 0≤a) (hi : a≤n i) (hj : a≤n j) (hx : 0≤x ∧ x≤n j) :
    dist a n (i,n i) (j,x) = tent a 0 (n j) x := by
  by_cases h : i=j
  · subst j
    rw [d_own]
    unfold ownD extD tent alpha beta absI
    omega
  · rw [d_ext _ _ _ _ _ _ h]
    unfold extD tent alpha beta
    omega

-- The circle coordinate uses a forward shortest arm and a reverse other arm.
def coord {I : Type} [DecidableEq I] (n : I→Int) (i0 i1 : I) (p : Point I) : Int :=
  if p.1=i0 then p.2 else n i0+n i1-p.2

theorem cycle_agreement {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 i1 : I)
    (h01 : i0≠i1) (ha : 0≤a) (h0 : n i0=a) (h1 : a≤n i1) (p q : Point I)
    (hp : valid n p) (hq : valid n q)
    (hpi : p.1=i0 ∨ p.1=i1) (hqi : q.1=i0 ∨ q.1=i1) :
    dist a n p q = cycleD (a+n i1) (coord n i0 i1 p) (coord n i0 i1 q) := by
  rcases p with ⟨i,s⟩
  rcases q with ⟨j,x⟩
  simp only [Prod.fst, Prod.snd] at hpi hqi
  change 0≤s ∧ s≤n i at hp
  change 0≤x ∧ x≤n j at hq
  rcases hpi with hi | hi <;> rcases hqi with hj | hj <;> subst i <;> subst j
  · rw [d_own]
    simp [coord,h0,ownD,shortest_direct _ _ _ (by omega : 0≤s ∧ s≤a) (by omega : 0≤x ∧ x≤a)]
    unfold cycleD absI
    omega
  · rw [d_ext _ _ _ _ _ _ h01]
    simp [coord,h01,Ne.symm h01,h0]
    rw [from_short_arm a (n i1) s x ha h1 (by omega) hq]
    unfold cycleD absI
    omega
  · rw [d_ext _ _ _ _ _ _ (Ne.symm h01)]
    simp [coord,h01,Ne.symm h01,h0]
    rw [to_short_arm a (n i1) s x ha h1 hp (by omega)]
    unfold cycleD absI
    omega
  · rw [d_own]
    simp [coord,h01,Ne.symm h01,h0,ownD]
    rw [same_cycle a (n i1) s x ha h1 hp hq, cycle_reversal]

theorem cycleD_swap (l s x : Int) : cycleD l s x=cycleD l x s := by
  unfold cycleD absI
  omega

theorem cycleD_end_source (l x : Int) (hx : 0≤x ∧ x≤l) : cycleD l l x=cycleD l 0 x := by
  unfold cycleD absI
  omega

theorem odd_cycle_any (l s t : Int) (hl : 1≤l) (ho : l%2=1)
    (hs : 0≤s ∧ s≤l) (ht : 0≤t ∧ t≤l) :
    ∃ x : Int, 0≤x ∧ x<l ∧ PairEq
      (cycleD l s x) (cycleD l t x) (cycleD l s (x+1)) (cycleD l t (x+1)) := by
  let s' := if s=l then 0 else s
  let t' := if t=l then 0 else t
  have hs' : 0≤s' ∧ s'<l := by dsimp [s']; split <;> omega
  have ht' : 0≤t' ∧ t'<l := by dsimp [t']; split <;> omega
  have heS : ∀ x, 0≤x ∧ x≤l → cycleD l s x=cycleD l s' x := by
    intro x hx
    dsimp [s']; split
    · rename_i h; rw [h]; exact cycleD_end_source l x hx
    · rfl
  have heT : ∀ x, 0≤x ∧ x≤l → cycleD l t x=cycleD l t' x := by
    intro x hx
    dsimp [t']; split
    · rename_i h; rw [h]; exact cycleD_end_source l x hx
    · rfl
  have hh : ∃ x : Int, 0≤x ∧ x<l ∧ PairEq
      (cycleD l s' x) (cycleD l t' x) (cycleD l s' (x+1)) (cycleD l t' (x+1)) := by
    by_cases h : s'≤t'
    · exact odd_cycle_collision l s' t' hl ho (by omega) ht'.2
    · obtain ⟨x,hx,hx',he⟩ := odd_cycle_collision l t' s' hl ho (by omega) hs'.2
      exact ⟨x,hx,hx',(pair_swap _ _ _ _).mp he⟩
  obtain ⟨x,hx,hx',he⟩ := hh
  refine ⟨x,hx,hx',?_⟩
  rw [heS x (by omega), heT x (by omega), heS (x+1) (by omega), heT (x+1) (by omega)]
  exact he

theorem odd_cycle_no_pair {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 i1 : I)
    (h01 : i0≠i1) (ha : 1≤a) (h0 : n i0=a) (h1 : a≤n i1) (ho : (a+n i1)%2=1)
    (p q : Point I) (hp : valid n p) (hq : valid n q)
    (hpi : p.1=i0 ∨ p.1=i1) (hqi : q.1=i0 ∨ q.1=i1) :
    ¬ resolvesPair a n p q := by
  intro hres
  have hcp : 0≤coord n i0 i1 p ∧ coord n i0 i1 p≤a+n i1 := by
    unfold coord
    unfold valid at hp
    rcases hpi with h | h
    · rw [ite_eq_left h]
      rw [h,h0] at hp
      omega
    · rw [ite_eq_right (by intro he; exact h01 (he.symm.trans h))]
      rw [h] at hp
      omega
  have hcq : 0≤coord n i0 i1 q ∧ coord n i0 i1 q≤a+n i1 := by
    unfold coord
    unfold valid at hq
    rcases hqi with h | h
    · rw [ite_eq_left h]
      rw [h,h0] at hq
      omega
    · rw [ite_eq_right (by intro he; exact h01 (he.symm.trans h))]
      rw [h] at hq
      omega
  obtain ⟨z,hz,hz',he⟩ := odd_cycle_any (a+n i1) _ _ (by omega) ho hcp hcq
  by_cases hz0 : z<a
  · apply hres i0 z hz (by omega)
    have he1 := cycle_agreement a n i0 i1 h01 (by omega) h0 h1 p (i0,z) hp (by unfold valid; simp only [Prod.fst, Prod.snd]; omega) hpi (Or.inl rfl)
    have he2 := cycle_agreement a n i0 i1 h01 (by omega) h0 h1 q (i0,z) hq (by unfold valid; simp only [Prod.fst, Prod.snd]; omega) hqi (Or.inl rfl)
    have he3 := cycle_agreement a n i0 i1 h01 (by omega) h0 h1 p (i0,z+1) hp (by unfold valid; simp only [Prod.fst, Prod.snd]; omega) hpi (Or.inl rfl)
    have he4 := cycle_agreement a n i0 i1 h01 (by omega) h0 h1 q (i0,z+1) hq (by unfold valid; simp only [Prod.fst, Prod.snd]; omega) hqi (Or.inl rfl)
    rw [he1,he2,he3,he4]
    simpa [coord] using he
  · let x := a+n i1-z-1
    have hx : 0≤x ∧ x<n i1 := by dsimp [x]; omega
    apply hres i1 x hx.1 hx.2
    have he1 := cycle_agreement a n i0 i1 h01 (by omega) h0 h1 p (i1,x) hp (by unfold valid; simp only [Prod.fst, Prod.snd]; omega) hpi (Or.inr rfl)
    have he2 := cycle_agreement a n i0 i1 h01 (by omega) h0 h1 q (i1,x) hq (by unfold valid; simp only [Prod.fst, Prod.snd]; omega) hqi (Or.inr rfl)
    have he3 := cycle_agreement a n i0 i1 h01 (by omega) h0 h1 p (i1,x+1) hp (by unfold valid; simp only [Prod.fst, Prod.snd]; omega) hpi (Or.inr rfl)
    have he4 := cycle_agreement a n i0 i1 h01 (by omega) h0 h1 q (i1,x+1) hq (by unfold valid; simp only [Prod.fst, Prod.snd]; omega) hqi (Or.inr rfl)
    rw [he1,he2,he3,he4]
    have heX : coord n i0 i1 (i1,x)=z+1 := by simp [coord,Ne.symm h01,h0,x]; omega
    have heY : coord n i0 i1 (i1,x+1)=z := by simp [coord,Ne.symm h01,h0,x]; omega
    rw [heX,heY]
    exact (edge_reverse _ _ _ _).mp he

-- A collision on a marked arm, forced by an odd crossing from its endpoint.
theorem marked_u_swap (ap bp aq bq l t : Int)
    (ha : 0≤ap ∧ ap<aq) (ht : aq≤t ∧ t≤l)
    (hb : 0≤bp ∧ 0≤bq) (hroom : t<bp+l) (ho : (ap+t)%2=1) :
    ∃ x : Int, 0≤x ∧ x<l ∧ PairEq
      (tent ap bp l x) (min (absI (t-x)) (tent aq bq l x))
      (tent ap bp l (x+1)) (min (absI (t-x-1)) (tent aq bq l (x+1))) := by
  let x := (t-ap-1)/2
  have he : 2*x+1=t-ap := by dsimp [x]; omega
  refine ⟨x,by omega,by omega,?_⟩
  unfold PairEq BicyclicReview29.pairEq tent absI
  omega

theorem marked_v_swap (ap bp aq bq l t : Int)
    (hb : 0≤bp ∧ bp<bq) (ht : bq≤l-t ∧ 0≤t)
    (ha : 0≤ap ∧ 0≤aq) (hroom : 0<ap+t) (ho : (bp+l-t)%2=1) :
    ∃ x : Int, 0≤x ∧ x<l ∧ PairEq
      (tent ap bp l x) (min (absI (t-x)) (tent aq bq l x))
      (tent ap bp l (x+1)) (min (absI (t-x-1)) (tent aq bq l (x+1))) := by
  let x := (bp+l+t-1)/2
  have he : 2*x+1=bp+l+t := by dsimp [x]; omega
  refine ⟨x,by omega,by omega,?_⟩
  unfold PairEq BicyclicReview29.pairEq tent absI
  omega

-- Incomparable endpoint distances force a crossing. Two unmarked arms of
-- opposite parity guarantee that one crossing occurs in an edge interior.
theorem external_cross (ap bp aq bq l : Int)
    (ha : ap<aq) (hb : bq<bp) (h1 : aq≤bq+l) (h2 : bp≤ap+l)
    (ho : (bq+l-ap)%2=1) :
    ∃ x : Int, 0≤x ∧ x<l ∧ PairEq
      (tent ap bp l x) (tent aq bq l x)
      (tent ap bp l (x+1)) (tent aq bq l (x+1)) := by
  let x := (bq+l-ap-1)/2
  have he : 2*x+1=bq+l-ap := by dsimp [x]; omega
  refine ⟨x,by omega,by omega,?_⟩
  unfold PairEq BicyclicReview29.pairEq tent
  omega

theorem external_same_peak (ap bp aq bq l : Int)
    (he : bp-ap=bq-aq) (h1 : ap≤bp+l) (h2 : bp≤ap+l)
    (ho : (bp+l-ap)%2=1) :
    ∃ x : Int, 0≤x ∧ x<l ∧ PairEq
      (tent ap bp l x) (tent aq bq l x)
      (tent ap bp l (x+1)) (tent aq bq l (x+1)) := by
  let x := (bp+l-ap-1)/2
  have hx : 2*x+1=bp+l-ap := by dsimp [x]; omega
  refine ⟨x,by omega,by omega,?_⟩
  unfold PairEq BicyclicReview29.pairEq tent
  omega

-- Exact exhaustive linear-arithmetic reduction for two equal-length long
-- arms. Every possible endpoint-distance configuration gives a collision
-- on an unmarked arm (first three options) or a marked arm (last four).
theorem equal_long_alternatives (a l s t : Int) (ha : 1≤a) (hl : a≤l)
    (ho : (a+l)%2=1) (hs : 0≤s ∧ s≤l) (ht : 0≤t ∧ t≤l) :
    let ap:=alpha a l s; let bp:=beta a l s
    let aq:=alpha a l t; let bq:=beta a l t
    (ap<aq ∧ bq<bp) ∨ (aq<ap ∧ bp<bq) ∨ (bp-ap=bq-aq) ∨
    (ap<aq ∧ (ap+t)%2=1) ∨ (bp<bq ∧ (bp+l-t)%2=1) ∨
    (aq<ap ∧ (aq+s)%2=1) ∨ (bq<bp ∧ (bq+l-s)%2=1) := by
  dsimp
  unfold alpha beta
  omega

-- Two distinct opposite-parity arm lengths have a resolving pair at the
-- first central coordinate of the shorter of the two arms.
theorem shorter_marked_resolves (a s x : Int) (ha : 1≤a) (hs : 1≤s)
    (hx : 0≤x ∧ x<a+2*s-1) :
    PairResolves (ownD a (a+2*s-1) s x) (tent s (a+s) (a+2*s-1) x)
      (ownD a (a+2*s-1) s (x+1)) (tent s (a+s) (a+2*s-1) (x+1)) := by
  unfold PairResolves BicyclicReview29.pairResolves BicyclicReview29.pairEq ownD extD tent alpha beta absI
  omega

theorem longer_marked_resolves (a s l x : Int) (ha : 1≤a) (hs : 1≤s)
    (hl : a+2*s+1≤l) (ho : (a+l)%2=1) (hx : 0≤x ∧ x<l) :
    PairResolves (tent s (a+s-1) l x) (ownD a l s x)
      (tent s (a+s-1) l (x+1)) (ownD a l s (x+1)) := by
  unfold PairResolves BicyclicReview29.pairResolves BicyclicReview29.pairEq ownD extD tent alpha beta absI
  omega

theorem equal_far_marked_resolves (a l x : Int) (ha : 1≤a) (hl : a+3≤l)
    (hx : 0≤x ∧ x<l) :
    PairResolves (ownD a l 1 x) (extD a l 1 l x)
      (ownD a l 1 (x+1)) (extD a l 1 l (x+1)) := by
  unfold PairResolves BicyclicReview29.pairResolves BicyclicReview29.pairEq ownD extD tent alpha beta absI
  omega

theorem equal_far_external_resolves (a l k x : Int) (ha : 1≤a) (hl : a+3≤l)
    (he : (a+k)%2=0) (hx : 0≤x ∧ x<k) :
    PairResolves (extD a l 1 k x) (extD a l 1 k x)
      (extD a l 1 k (x+1)) (extD a l 1 k (x+1)) := by
  unfold PairResolves BicyclicReview29.pairResolves BicyclicReview29.pairEq extD tent alpha beta
  omega

-- Resolve a pair on every arm when the two selected opposite-parity lengths
-- are unequal. The theorem quantifies over arbitrarily many other arms.
theorem pair_distinct_long {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i j : I) (s : Int) (ha : 1≤a) (hs : 1≤s)
    (hi : n i=a+2*s-1) (hj : a+2*s+1≤n j) (ho : (a+n j)%2=1) :
    resolvesPair a n (i,s) (j,s) := by
  have hij : i≠j := by intro h; rw [h] at hi; omega
  have hai : alpha a (n i) s=s := by unfold alpha; omega
  have hbi : beta a (n i) s=a+s-1 := by unfold beta; omega
  have haj : alpha a (n j) s=s := by unfold alpha; omega
  have hbj : beta a (n j) s=a+s := by unfold beta; omega
  intro k x hx hx'
  by_cases hk : k=i
  · subst k
    rw [d_own,d_own,d_ext _ _ _ _ _ _ (Ne.symm hij),d_ext _ _ _ _ _ _ (Ne.symm hij)]
    simp only [extD,haj,hbj,hi]
    exact shorter_marked_resolves a s x ha hs (by omega)
  · by_cases hk' : k=j
    · subst k
      rw [d_own,d_own,d_ext _ _ _ _ _ _ hij,d_ext _ _ _ _ _ _ hij]
      simp only [extD,hai,hbi]
      exact longer_marked_resolves a s (n j) x ha hs hj ho (by omega)
    · rw [d_ext _ _ _ _ _ _ (Ne.symm hk),d_ext _ _ _ _ _ _ (Ne.symm hk),
          d_ext _ _ _ _ _ _ (Ne.symm hk'),d_ext _ _ _ _ _ _ (Ne.symm hk')]
      simp only [extD,hai,hbi,haj,hbj]
      exact BicyclicReview29.ordered_tents_resolve s (a+s-1) s (a+s) (n k) x (by omega) (by omega) (by omega)

theorem pair_equal_far {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i j : I) (hij : i≠j) (ha : 1≤a) (hl : a+3≤n i) (he : n i=n j)
    (hrest : ∀ k, k≠i → k≠j → (a+n k)%2=0) :
    resolvesPair a n (i,1) (j,1) := by
  intro k x hx hx'
  by_cases hk : k=i
  · subst k
    rw [d_own,d_own,d_ext _ _ _ _ _ _ (Ne.symm hij),d_ext _ _ _ _ _ _ (Ne.symm hij),←he]
    exact equal_far_marked_resolves a (n i) x ha hl (by omega)
  · by_cases hk' : k=j
    · subst k
      rw [d_own,d_own,d_ext _ _ _ _ _ _ hij,d_ext _ _ _ _ _ _ hij,←he]
      intro h
      exact equal_far_marked_resolves a (n i) x ha hl (by omega) ((pair_swap _ _ _ _).mp h)
    · rw [d_ext _ _ _ _ _ _ (Ne.symm hk),d_ext _ _ _ _ _ _ (Ne.symm hk),
          d_ext _ _ _ _ _ _ (Ne.symm hk'),d_ext _ _ _ _ _ _ (Ne.symm hk'),←he]
      exact equal_far_external_resolves a (n i) (n k) x ha hl (hrest k hk hk') (by omega)

theorem same_parity_marked_resolves (a l x : Int) (ha : 1≤a) (hl : a+2≤l)
    (he : (a+l)%2=0) (hx : 0≤x ∧ x<l) :
    PairResolves (tent 0 a l x) (ownD a l (l-a) x)
      (tent 0 a l (x+1)) (ownD a l (l-a) (x+1)) := by
  unfold PairResolves BicyclicReview29.pairResolves BicyclicReview29.pairEq ownD extD tent alpha beta absI
  omega

theorem pair_same_parity_long {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i0 i : I) (ha : 1≤a) (h0 : n i0=a) (hn : ∀ j, a≤n j)
    (hl : a+2≤n i) (he : (a+n i)%2=0) :
    resolvesPair a n (i0,0) (i,n i-a) := by
  intro k x hx hx'
  rw [source_u a n i0 k x (by omega) (hn i0) (hn k) (by omega),
      source_u a n i0 k (x+1) (by omega) (hn i0) (hn k) (by omega)]
  by_cases hk : k=i
  · subst k
    rw [d_own,d_own]
    exact same_parity_marked_resolves a (n i) x ha hl he (by omega)
  · rw [d_ext _ _ _ _ _ _ (Ne.symm hk),d_ext _ _ _ _ _ _ (Ne.symm hk)]
    have hb : beta a (n i) (n i-a)=a := by unfold beta; omega
    have hα : 0<alpha a (n i) (n i-a) := by unfold alpha; omega
    simp only [extD,hb]
    exact BicyclicReview29.ordered_tents_resolve 0 a (alpha a (n i) (n i-a)) a (n k) x (by omega) (by omega) (by omega)

-- If the two arms both have length a, or both have length a+1, the
-- opposite-parity third arm and a marked-arm crossing exhaust every pair.
theorem two_shortish_no_pair {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i j k : I) (hij : i≠j) (hik : i≠k) (hjk : j≠k)
    (ha : 1≤a) (he : n i=n j) (hl : n i=a ∨ n i=a+1)
    (hk : (n i+n k)%2=1) (s t : Int) (hs : 0<s ∧ s<n i) (ht : 0<t ∧ t<n j)
    (hroom : n i≤n k+1) (hfloor : a≤n k) :
    ¬ resolvesPair a n (i,s) (j,t) := by
  have hai : alpha a (n i) s=s := by unfold alpha; omega
  have hbi : beta a (n i) s=n i-s := by unfold beta; omega
  have haj : alpha a (n j) t=t := by unfold alpha; omega
  have hbj : beta a (n j) t=n j-t := by unfold beta; omega
  intro hres
  by_cases hpar : s%2=t%2
  · by_cases hst : s≤t
    · obtain ⟨x,hx,hx',hcoll⟩ := BicyclicReview29.exceptional_tents (n i+n k) (n k) s t hk hpar hst (by omega) (by omega)
      apply hres k x hx hx'
      rw [d_ext _ _ _ _ _ _ hik,d_ext _ _ _ _ _ _ hik,d_ext _ _ _ _ _ _ hjk,d_ext _ _ _ _ _ _ hjk]
      unfold extD
      rw [hai,haj,hbi,hbj,←he]
      unfold tent BicyclicReview29.tent at *
      have hS : n i+n k-s=n i-s+n k := by omega
      have hT : n i+n k-t=n i-t+n k := by omega
      simpa only [Int.add_zero,hS,hT] using hcoll
    · obtain ⟨x,hx,hx',hcoll⟩ := BicyclicReview29.exceptional_tents (n i+n k) (n k) t s hk hpar.symm (by omega) (by omega) (by omega)
      apply hres k x hx hx'
      rw [d_ext _ _ _ _ _ _ hik,d_ext _ _ _ _ _ _ hik,d_ext _ _ _ _ _ _ hjk,d_ext _ _ _ _ _ _ hjk]
      unfold extD
      rw [hai,haj,hbi,hbj,←he]
      have hc := (pair_swap _ _ _ _).mp hcoll
      unfold tent BicyclicReview29.tent at *
      have hS : n i+n k-s=n i-s+n k := by omega
      have hT : n i+n k-t=n i-t+n k := by omega
      simpa only [Int.add_zero,hS,hT] using hc
  · by_cases hst : s<t
    · obtain ⟨x,hx,hx',hc⟩ := marked_u_swap s (n i-s) t (n j-t) (n j) t (by omega) (by omega) (by omega) (by omega) (by omega)
      apply hres j x hx hx'
      rw [d_own,d_own,d_ext _ _ _ _ _ _ hij,d_ext _ _ _ _ _ _ hij]
      unfold ownD extD
      rw [hai,hbi,haj,hbj]
      have heq : t-(x+1)=t-x-1 := by omega
      rw [heq]
      exact hc
    · obtain ⟨x,hx,hx',hc⟩ := marked_u_swap t (n j-t) s (n i-s) (n i) s (by omega) (by omega) (by omega) (by omega) (by omega)
      apply hres i x hx hx'
      rw [d_own,d_own,d_ext _ _ _ _ _ _ (Ne.symm hij),d_ext _ _ _ _ _ _ (Ne.symm hij)]
      unfold ownD extD
      rw [hai,hbi,haj,hbj]
      have heq : s-(x+1)=s-x-1 := by omega
      rw [heq]
      exact (pair_swap _ _ _ _).mp hc

theorem marked_u_no_pair {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i j : I) (hij : i≠j) (s t : Int) (ha : 0≤a)
    (hs : 0≤s ∧ s≤n i) (ht : 0<t ∧ t<n j)
    (hα : alpha a (n i) s<alpha a (n j) t) (ho : (alpha a (n i) s+t)%2=1) :
    ¬ resolvesPair a n (i,s) (j,t) := by
  have hp := end_bounds a (n i) s ha hs
  have hq := end_bounds a (n j) t ha (by omega)
  obtain ⟨x,hx,hx',hc⟩ := marked_u_swap (alpha a (n i) s) (beta a (n i) s) (alpha a (n j) t) (beta a (n j) t) (n j) t
    (by omega) (by omega) (by omega) (by omega) ho
  intro hres
  apply hres j x hx hx'
  rw [d_own,d_own,d_ext _ _ _ _ _ _ hij,d_ext _ _ _ _ _ _ hij]
  unfold ownD extD
  have heq : t-(x+1)=t-x-1 := by omega
  rw [heq]
  exact hc

theorem marked_v_no_pair {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i j : I) (hij : i≠j) (s t : Int) (ha : 0≤a)
    (hs : 0≤s ∧ s≤n i) (ht : 0<t ∧ t<n j)
    (hβ : beta a (n i) s<beta a (n j) t) (ho : (beta a (n i) s+n j-t)%2=1) :
    ¬ resolvesPair a n (i,s) (j,t) := by
  have hp := end_bounds a (n i) s ha hs
  have hq := end_bounds a (n j) t ha (by omega)
  obtain ⟨x,hx,hx',hc⟩ := marked_v_swap (alpha a (n i) s) (beta a (n i) s) (alpha a (n j) t) (beta a (n j) t) (n j) t
    (by omega) (by omega) (by omega) (by omega) ho
  intro hres
  apply hres j x hx hx'
  rw [d_own,d_own,d_ext _ _ _ _ _ _ hij,d_ext _ _ _ _ _ _ hij]
  unfold ownD extD
  have heq : t-(x+1)=t-x-1 := by omega
  rw [heq]
  exact hc

theorem external_cross_no_pair {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i j k : I) (hik : i≠k) (hjk : j≠k) (s t : Int) (ha : 0≤a) (hk : a≤n k)
    (hs : 0≤s ∧ s≤n i) (ht : 0≤t ∧ t≤n j)
    (hα : alpha a (n i) s<alpha a (n j) t) (hβ : beta a (n j) t<beta a (n i) s)
    (ho : (beta a (n j) t+n k-alpha a (n i) s)%2=1) :
    ¬ resolvesPair a n (i,s) (j,t) := by
  have hp := end_bounds a (n i) s ha hs
  have hq := end_bounds a (n j) t ha ht
  obtain ⟨x,hx,hx',hc⟩ := external_cross (alpha a (n i) s) (beta a (n i) s) (alpha a (n j) t) (beta a (n j) t) (n k)
    hα hβ (by omega) (by omega) ho
  intro hres
  apply hres k x hx hx'
  rw [d_ext _ _ _ _ _ _ hik,d_ext _ _ _ _ _ _ hik,d_ext _ _ _ _ _ _ hjk,d_ext _ _ _ _ _ _ hjk]
  exact hc

theorem external_peak_no_pair {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i j k : I) (hik : i≠k) (hjk : j≠k) (s t : Int) (ha : 0≤a) (hk : a≤n k)
    (hs : 0≤s ∧ s≤n i) (ht : 0≤t ∧ t≤n j)
    (he : beta a (n i) s-alpha a (n i) s=beta a (n j) t-alpha a (n j) t)
    (ho : (beta a (n i) s+n k-alpha a (n i) s)%2=1) :
    ¬ resolvesPair a n (i,s) (j,t) := by
  have hp := end_bounds a (n i) s ha hs
  obtain ⟨x,hx,hx',hc⟩ := external_same_peak (alpha a (n i) s) (beta a (n i) s) (alpha a (n j) t) (beta a (n j) t) (n k)
    he (by omega) (by omega) ho
  intro hres
  apply hres k x hx hx'
  rw [d_ext _ _ _ _ _ _ hik,d_ext _ _ _ _ _ _ hik,d_ext _ _ _ _ _ _ hjk,d_ext _ _ _ _ _ _ hjk]
  exact hc

-- Two distinct equal opposite-parity long arms cannot support a pair
-- if a third such long arm is available, no matter how long the arms are.
theorem three_equal_long_no_pair {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i j k0 k1 : I) (hij : i≠j) (hik0 : i≠k0) (hjk0 : j≠k0) (hik1 : i≠k1) (hjk1 : j≠k1)
    (ha : 1≤a) (h0 : n k0=a) (he : n i=n j) (h1 : n k1=n i) (hl : a≤n i) (ho : (a+n i)%2=1)
    (s t : Int) (hs : 0<s ∧ s<n i) (ht : 0<t ∧ t<n j) :
    ¬ resolvesPair a n (i,s) (j,t) := by
  have h := equal_long_alternatives a (n i) s t ha hl ho (by omega) (by omega)
  dsimp at h
  rw [he] at h
  -- Use the endpoint profiles of each landmark, so all arithmetic is on the
  -- original respective arms; h has n j in both profiles after rewriting.
  have he0 : alpha a (n i) s=alpha a (n j) s := by rw [he]
  have he1 : beta a (n i) s=beta a (n j) s := by rw [he]
  rw [←he0,←he1] at h
  rcases h with h | h | h | h | h | h | h
  · by_cases hp : (beta a (n j) t+n k0-alpha a (n i) s)%2=1
    · exact external_cross_no_pair a n i j k0 hik0 hjk0 s t (by omega) (by omega) (by omega) (by omega) h.1 h.2 hp
    · exact external_cross_no_pair a n i j k1 hik1 hjk1 s t (by omega) (by omega) (by omega) (by omega) h.1 h.2 (by omega)
  · intro hres
    have hsres := (resolvesPair_swap a n (i,s) (j,t)).mp hres
    by_cases hp : (beta a (n i) s+n k0-alpha a (n j) t)%2=1
    · exact external_cross_no_pair a n j i k0 hjk0 hik0 t s (by omega) (by omega) (by omega) (by omega) h.1 h.2 hp hsres
    · exact external_cross_no_pair a n j i k1 hjk1 hik1 t s (by omega) (by omega) (by omega) (by omega) h.1 h.2 (by omega) hsres
  · by_cases hp : (beta a (n i) s+n k0-alpha a (n i) s)%2=1
    · exact external_peak_no_pair a n i j k0 hik0 hjk0 s t (by omega) (by omega) (by omega) (by omega) h hp
    · exact external_peak_no_pair a n i j k1 hik1 hjk1 s t (by omega) (by omega) (by omega) (by omega) h (by omega)
  · exact marked_u_no_pair a n i j hij s t (by omega) (by omega) ht h.1 h.2
  · exact marked_v_no_pair a n i j hij s t (by omega) (by omega) ht h.1 h.2
  · intro hr
    exact marked_u_no_pair a n j i (Ne.symm hij) t s (by omega) (by omega) hs h.1 h.2 ((resolvesPair_swap a n (i,s) (j,t)).mp hr)
  · intro hr
    exact marked_v_no_pair a n j i (Ne.symm hij) t s (by omega) (by omega) hs h.1 (by omega) ((resolvesPair_swap a n (i,s) (j,t)).mp hr)

theorem relocate_endpoint {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i j : I) (s : Int) (hs : s=0 ∨ s=n i) (q : Point I)
    (ha : 0≤a) (hn : ∀ k, a≤n k)
    (hr : resolvesPair a n (i,s) q) :
    resolvesPair a n (j,if s=0 then 0 else n j) q := by
  intro k x hx hx'
  have he := hr k x hx hx'
  rcases hs with hs | hs
  · subst s
    simp only [ite_true]
    rw [source_u a n i k x ha (hn i) (hn k) (by omega),source_u a n i k (x+1) ha (hn i) (hn k) (by omega)] at he
    rw [source_u a n j k x ha (hn j) (hn k) (by omega),source_u a n j k (x+1) ha (hn j) (hn k) (by omega)]
    exact he
  · subst s
    by_cases hz : n i=0
    · rw [hz] at he
      simp only [hz,ite_true]
      rw [source_u a n i k x ha (hn i) (hn k) (by omega),source_u a n i k (x+1) ha (hn i) (hn k) (by omega)] at he
      rw [source_u a n j k x ha (hn j) (hn k) (by omega),source_u a n j k (x+1) ha (hn j) (hn k) (by omega)]
      exact he
    · rw [ite_eq_right hz]
      rw [source_v a n i k x ha (hn i) (hn k) (by omega),source_v a n i k (x+1) ha (hn i) (hn k) (by omega)] at he
      rw [source_v a n j k x ha (hn j) (hn k) (by omega),source_v a n j k (x+1) ha (hn j) (hn k) (by omega)]
      exact he

theorem endpoint_no_pair {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i0 i1 : I) (ha : 1≤a) (h0 : n i0=a) (ho : (a+n i1)%2=1) (hn : ∀ k, a≤n k)
    (i j : I) (s t : Int) (hs : s=0 ∨ s=n i) (ht : 0≤t ∧ t≤n j)
    (hj : n j=a ∨ (a+n j)%2=1) : ¬ resolvesPair a n (i,s) (j,t) := by
  intro hr
  rcases hj with hj | hj
  · have hji : j≠i1 := by intro h; rw [h] at hj; omega
    have hp := relocate_endpoint a n i j s hs (j,t) (by omega) hn hr
    exact odd_cycle_no_pair a n j i1 hji ha hj (hn i1) ho (j,if s=0 then 0 else n j) (j,t)
      (by unfold valid; simp only [Prod.fst,Prod.snd]; split <;> have := hn j <;> omega)
      ht (Or.inl rfl) (Or.inl rfl) hp
  · have hji : i0≠j := by intro h; rw [h] at h0; omega
    have hp := relocate_endpoint a n i i0 s hs (j,t) (by omega) hn hr
    exact odd_cycle_no_pair a n i0 j hji ha h0 (hn j) hj (i0,if s=0 then 0 else n i0) (j,t)
      (by unfold valid; simp only [Prod.fst,Prod.snd]; split <;> omega) ht (Or.inl rfl) (Or.inr rfl) hp

-- All no-pair regimes: the only two lengths are a and l of opposite parity,
-- and there is a unique long arm, or l=a+1, or every pair of long arms has
-- a third long arm. In all cases no two (even coincident) landmarks work.
theorem two_lengths_no_pair {I : Type} [DecidableEq I] (a l : Int) (n : I→Int)
    (i0 i1 : I) (ha : 1≤a) (hl : a≤l) (ho : (a+l)%2=1)
    (h0 : n i0=a) (h1 : n i1=l) (hAll : ∀ i, n i=a ∨ n i=l)
    (hex : (∀ i, n i=l → i=i1) ∨ l=a+1 ∨
      (∀ i j, i≠j → n i=l → n j=l → ∃ k, k≠i ∧ k≠j ∧ n k=l))
    (i j : I) (s t : Int) (hs : 0≤s ∧ s≤n i) (ht : 0≤t ∧ t≤n j) :
    ¬ resolvesPair a n (i,s) (j,t) := by
  have hn : ∀ k, a≤n k := by intro k; rcases hAll k with h | h <;> omega
  by_cases hse : s=0 ∨ s=n i
  · exact endpoint_no_pair a n i0 i1 ha h0 (by omega) hn i j s t hse ht (by rcases hAll j with h | h <;> omega)
  by_cases hte : t=0 ∨ t=n j
  · intro hr
    exact endpoint_no_pair a n i0 i1 ha h0 (by omega) hn j i t s hte hs (by rcases hAll i with h | h <;> omega)
      ((resolvesPair_swap a n (i,s) (j,t)).mp hr)
  have hs' : 0<s ∧ s<n i := by omega
  have ht' : 0<t ∧ t<n j := by omega
  rcases hAll i with hi | hi <;> rcases hAll j with hj | hj
  · by_cases hij : i=j
    · subst j
      have he : i≠i1 := by intro h; rw [h] at hi; omega
      exact odd_cycle_no_pair a n i i1 he ha hi (hn i1) (by omega) (i,s) (i,t) hs ht (Or.inl rfl) (Or.inl rfl)
    · have he1 : i≠i1 := by intro h; rw [h] at hi; omega
      have he2 : j≠i1 := by intro h; rw [h] at hj; omega
      exact two_shortish_no_pair a n i j i1 hij he1 he2 ha (by omega) (Or.inl hi) (by omega) s t hs' ht' (by omega) (by omega)
  · have hij : i≠j := by intro h; rw [h] at hi; omega
    exact odd_cycle_no_pair a n i j hij ha hi (hn j) (by omega) (i,s) (j,t) hs ht (Or.inl rfl) (Or.inr rfl)
  · have hij : j≠i := by intro h; rw [h] at hj; omega
    exact odd_cycle_no_pair a n j i hij ha hj (hn i) (by omega) (i,s) (j,t) hs ht (Or.inr rfl) (Or.inl rfl)
  · by_cases hij : i=j
    · subst j
      have he : i0≠i := by intro h; rw [h] at h0; omega
      exact odd_cycle_no_pair a n i0 i he ha h0 (hn i) (by omega) (i,s) (i,t) hs ht (Or.inr rfl) (Or.inr rfl)
    · have he1 : i≠i0 := by intro h; rw [h] at hi; omega
      have he2 : j≠i0 := by intro h; rw [h] at hj; omega
      rcases hex with hex | hex | hex
      · have h := (hex i hi).trans (hex j hj).symm
        exact False.elim (hij h)
      · exact two_shortish_no_pair a n i j i0 hij he1 he2 ha (by omega) (Or.inr (by omega)) (by omega) s t hs' ht' (by omega) (by omega)
      · obtain ⟨k,hki,hkj,hk⟩ := hex i j hij hi hj
        exact three_equal_long_no_pair a n i j i0 k hij he1 he2 (Ne.symm hki) (Ne.symm hkj) ha h0 (by omega) (by omega)
          (by omega) (by omega) s t hs' ht'

-- Unmarked arms: two equal-coordinate landmarks have identical distances;
-- their peak differs from the endpoint landmark's peak.
theorem triple_external (a b c k x : Int) (h : c-b≠a) :
    ¬ TripleEq (tent 0 a k x) (tent b c k x) (tent b c k x)
      (tent 0 a k (x+1)) (tent b c k (x+1)) (tent b c k (x+1)) := by
  intro he
  have hh := (BicyclicReview29.repeated_eq_iff _ _ _ _).mp he
  have h1 := (BicyclicReview29.tentFlat_iff 0 a k x).mp hh.1
  have h2 := (BicyclicReview29.tentFlat_iff b c k x).mp hh.2
  omega

theorem triple_short_marked (a x : Int) (ha : 2≤a) (hx : 0≤x ∧ x<a) :
    ¬ TripleEq x (ownD a a 1 x) (extD a a 1 a x)
      (x+1) (ownD a a 1 (x+1)) (extD a a 1 a (x+1)) := by
  apply BicyclicReview29.twin_flip_three
  all_goals unfold ownD extD tent alpha beta absI
  all_goals omega

theorem triple_swap_twins (a b c d e f : Int) : TripleEq a b c d e f ↔ TripleEq a c b d f e := by
  constructor
  · intro h
    apply (BicyclicReview29.tripleEq_iff_perm _ _ _ _ _ _).mpr
    exact (List.Perm.cons _ (List.Perm.swap _ _ [])).trans
      (((BicyclicReview29.tripleEq_iff_perm _ _ _ _ _ _).mp h).trans (List.Perm.cons _ (List.Perm.swap _ _ [])))
  · intro h
    apply (BicyclicReview29.tripleEq_iff_perm _ _ _ _ _ _).mpr
    exact (List.Perm.cons _ (List.Perm.swap _ _ [])).trans
      (((BicyclicReview29.tripleEq_iff_perm _ _ _ _ _ _).mp h).trans (List.Perm.cons _ (List.Perm.swap _ _ [])))

theorem triple_shortest {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i j : I) (hij : i≠j) (ha : 2≤a) (hi : n i=a) (hj : n j=a) (hn : ∀ k, a≤n k) :
    resolvesTriple a n (i,0) (i,1) (j,1) := by
  intro k x hx hx'
  rw [source_u a n i k x (by omega) (hn i) (hn k) (by omega),
    source_u a n i k (x+1) (by omega) (hn i) (hn k) (by omega)]
  by_cases hk : k=i
  · subst k
    rw [d_own,d_own,d_ext _ _ _ _ _ _ (Ne.symm hij),d_ext _ _ _ _ _ _ (Ne.symm hij),hi,hj]
    have he : tent 0 a a x=x := by unfold tent; omega
    have he' : tent 0 a a (x+1)=x+1 := by unfold tent; omega
    rw [he,he']
    exact triple_short_marked a x ha (by omega)
  · by_cases hk' : k=j
    · subst k
      rw [d_own,d_own,d_ext _ _ _ _ _ _ hij,d_ext _ _ _ _ _ _ hij,hi,hj]
      have he : tent 0 a a x=x := by unfold tent; omega
      have he' : tent 0 a a (x+1)=x+1 := by unfold tent; omega
      rw [he,he']
      intro h
      exact triple_short_marked a x ha (by omega) ((triple_swap_twins _ _ _ _ _ _).mp h)
    · rw [d_ext _ _ _ _ _ _ (Ne.symm hk),d_ext _ _ _ _ _ _ (Ne.symm hk),
          d_ext _ _ _ _ _ _ (Ne.symm hk'),d_ext _ _ _ _ _ _ (Ne.symm hk'),hi,hj]
      have ha1 : alpha a a 1=1 := by unfold alpha; omega
      have hb1 : beta a a 1=a-1 := by unfold beta; omega
      simp only [extD,ha1,hb1]
      exact triple_external a 1 (a-1) (n k) x (by omega)

-- The central landmark on a long arm l=a+2s-1 has direct own-arm distance;
-- its twin on another such arm has the same parity at every coordinate.
theorem triple_long_marked (a s x : Int) (ha : 1≤a) (hs : 1≤s) (hx : 0≤x ∧ x<a+2*s-1) :
    ¬ TripleEq (tent 0 a (a+2*s-1) x) (ownD a (a+2*s-1) s x) (extD a (a+2*s-1) s (a+2*s-1) x)
      (tent 0 a (a+2*s-1) (x+1)) (ownD a (a+2*s-1) s (x+1)) (extD a (a+2*s-1) s (a+2*s-1) (x+1)) := by
  apply BicyclicReview29.twin_flip_three
  all_goals unfold ownD extD tent alpha beta absI
  all_goals omega

theorem triple_equal_long {I : Type} [DecidableEq I] (a : Int) (n : I→Int)
    (i0 i j : I) (hij : i≠j) (ha : 1≤a) (hn : ∀ k, a≤n k)
    (s : Int) (hs : 1≤s) (hi : n i=a+2*s-1) (hj : n j=a+2*s-1) :
    resolvesTriple a n (i0,0) (i,s) (j,s) := by
  intro k x hx hx'
  rw [source_u a n i0 k x (by omega) (hn i0) (hn k) (by omega),
    source_u a n i0 k (x+1) (by omega) (hn i0) (hn k) (by omega)]
  by_cases hk : k=i
  · subst k
    rw [d_own,d_own,d_ext _ _ _ _ _ _ (Ne.symm hij),d_ext _ _ _ _ _ _ (Ne.symm hij),hi,hj]
    exact triple_long_marked a s x ha hs (by omega)
  · by_cases hk' : k=j
    · subst k
      rw [d_own,d_own,d_ext _ _ _ _ _ _ hij,d_ext _ _ _ _ _ _ hij,hi,hj]
      intro h
      exact triple_long_marked a s x ha hs (by omega) ((triple_swap_twins _ _ _ _ _ _).mp h)
    · rw [d_ext _ _ _ _ _ _ (Ne.symm hk),d_ext _ _ _ _ _ _ (Ne.symm hk),
          d_ext _ _ _ _ _ _ (Ne.symm hk'),d_ext _ _ _ _ _ _ (Ne.symm hk'),hi,hj]
      have ha1 : alpha a (a+2*s-1) s=s := by unfold alpha; omega
      have hb1 : beta a (a+2*s-1) s=a+s-1 := by unfold beta; omega
      simp only [extD,ha1,hb1]
      exact triple_external a s (a+s-1) (n k) x (by omega)

-- Endpoints are represented on the chosen shortest arm, all other arms use
-- only their internal vertices. This is a genuine vertex set (no aliases).
def canonical {I : Type} (n : I→Int) (i0 : I) (p : Point I) : Prop :=
  valid n p ∧ (p.1=i0 ∨ (0<p.2 ∧ p.2<n p.1))

def hasPair {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 : I) : Prop :=
  ∃ p q : Point I, canonical n i0 p ∧ canonical n i0 q ∧ p≠q ∧ resolvesPair a n p q

def hasTriple {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 : I) : Prop :=
  ∃ p q r : Point I, canonical n i0 p ∧ canonical n i0 q ∧ canonical n i0 r ∧
    p≠q ∧ p≠r ∧ q≠r ∧ resolvesTriple a n p q r

-- Exactly the three positive cases for a nonbipartite multi-theta core.
def pairCondition {I : Type} (a : Int) (n : I→Int) : Prop :=
  (∃ i, a<n i ∧ (a+n i)%2=0) ∨
  (∃ i j, (a+n i)%2=1 ∧ (a+n j)%2=1 ∧ n i<n j) ∨
  (∃ i j, i≠j ∧ n i=n j ∧ a+3≤n i ∧ (a+n i)%2=1 ∧
    ∀ k, k≠i → k≠j → (a+n k)%2=0)

theorem pair_positive {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 : I)
    (ha : 1≤a) (h0 : n i0=a) (hn : ∀ i, a≤n i) (h : pairCondition a n) : hasPair a n i0 := by
  rcases h with ⟨i,hi,he⟩ | ⟨i,j,hi,hj,hij⟩ | ⟨i,j,hij,he,hl,ho,hr⟩
  · refine ⟨(i0,0),(i,n i-a),?_,?_,?_,pair_same_parity_long a n i0 i ha h0 hn (by omega) he⟩
    · exact ⟨by unfold valid; simp only [Prod.fst,Prod.snd]; omega,Or.inl rfl⟩
    · unfold canonical valid
      simp only [Prod.fst,Prod.snd]
      exact ⟨by omega,Or.inr (by omega)⟩
    · intro h; have hh := congrArg Prod.snd h; simp only [Prod.snd] at hh; omega
  · let s := (n i-a+1)/2
    have hs : 1≤s := by dsimp [s]; have := hn i; omega
    have he : n i=a+2*s-1 := by dsimp [s]; omega
    have hj' : a+2*s+1≤n j := by omega
    refine ⟨(i,s),(j,s),?_,?_,?_,pair_distinct_long a n i j s ha hs he hj' hj⟩
    · unfold canonical valid; simp only [Prod.fst,Prod.snd]; exact ⟨by omega,Or.inr (by omega)⟩
    · unfold canonical valid; simp only [Prod.fst,Prod.snd]; exact ⟨by omega,Or.inr (by omega)⟩
    · intro h; have hh := congrArg Prod.fst h; simp only [Prod.fst] at hh; rw [hh] at hij; omega
  · refine ⟨(i,1),(j,1),?_,?_,?_,pair_equal_far a n i j hij ha hl he hr⟩
    · unfold canonical valid; simp only [Prod.fst,Prod.snd]; exact ⟨by omega,Or.inr (by omega)⟩
    · unfold canonical valid; simp only [Prod.fst,Prod.snd]; exact ⟨by omega,Or.inr (by omega)⟩
    · intro h; exact hij (congrArg Prod.fst h)

theorem no_condition_lengths {I : Type} (a : Int) (n : I→Int) (i1 : I)
    (ha : 1≤a) (hn : ∀ i, a≤n i) (ho : (a+n i1)%2=1) (hc : ¬ pairCondition a n) :
    (∀ i, n i=a ∨ n i=n i1) ∧
    (n i1=a+1 ∨ ∀ i j, i≠j → n i=n i1 → n j=n i1 → ∃ k,k≠i ∧ k≠j ∧ n k=n i1) := by
  classical
  have hall : ∀ i, n i=a ∨ n i=n i1 := by
    intro i
    by_cases h : (a+n i)%2=0
    · left
      by_cases he : n i=a
      · exact he
      · exact False.elim (hc (Or.inl ⟨i,by have := hn i; omega,h⟩))
    · right
      by_cases he : n i=n i1
      · exact he
      · by_cases hlt : n i<n i1
        · exact False.elim (hc (Or.inr (Or.inl ⟨i,i1,by omega,ho,hlt⟩)))
        · exact False.elim (hc (Or.inr (Or.inl ⟨i1,i,ho,by omega,by omega⟩)))
  refine ⟨hall,?_⟩
  by_cases hclose : n i1=a+1
  · exact Or.inl hclose
  · right
    intro i j hij hi hj
    by_cases hex : ∃ k,k≠i ∧ k≠j ∧ n k=n i1
    · exact hex
    · exfalso
      apply hc
      right; right
      refine ⟨i,j,hij,by omega,by have := hn i1; omega,by omega,?_⟩
      intro k hki hkj
      rcases hall k with hk | hk
      · omega
      · exact False.elim (hex ⟨k,hki,hkj,hk⟩)

theorem pair_iff_condition {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 : I)
    (ha : 1≤a) (h0 : n i0=a) (hn : ∀ i, a≤n i) (hodd : ∃ i,(a+n i)%2=1) :
    hasPair a n i0 ↔ pairCondition a n := by
  classical
  constructor
  · intro hp
    by_cases hc : pairCondition a n
    · exact hc
    · obtain ⟨i1,ho⟩ := hodd
      have hh := no_condition_lengths a n i1 ha hn ho hc
      obtain ⟨⟨i,s⟩,⟨j,t⟩,hpi,hqi,_,hr⟩ := hp
      exact False.elim (two_lengths_no_pair a (n i1) n i0 i1 ha (hn i1) ho h0 rfl hh.1
        (Or.inr hh.2) i j s t hpi.1 hqi.1 hr)
  · exact pair_positive a n i0 ha h0 hn

-- If the graph has at least three arms and is simple (at most one arm of
-- length 1), a three-set exists in every no-pair regime.
theorem triple_if_no_condition {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 : I)
    (ha : 1≤a) (h0 : n i0=a) (hn : ∀ i, a≤n i) (hodd : ∃ i,(a+n i)%2=1)
    (hthree : ∃ i j, i≠i0 ∧ j≠i0 ∧ i≠j)
    (hsimple : ∀ i j, n i=1 → n j=1 → i=j) (hc : ¬ pairCondition a n) : hasTriple a n i0 := by
  classical
  obtain ⟨i1,ho⟩ := hodd
  have hall := (no_condition_lengths a n i1 ha hn ho hc).1
  by_cases hshort : ∃ j,j≠i0 ∧ n j=a
  · obtain ⟨j,hji,hj⟩ := hshort
    have ha2 : 2≤a := by
      by_cases h : a=1
      · exact False.elim (hji (hsimple j i0 (by omega) (by omega)))
      · omega
    refine ⟨(i0,0),(i0,1),(j,1),?_,?_,?_,?_,?_,?_,triple_shortest a n i0 j (Ne.symm hji) ha2 h0 hj hn⟩
    · exact ⟨by unfold valid; simp only [Prod.fst,Prod.snd]; omega,Or.inl rfl⟩
    · exact ⟨by unfold valid; simp only [Prod.fst,Prod.snd]; omega,Or.inl rfl⟩
    · unfold canonical valid; simp only [Prod.fst,Prod.snd]; exact ⟨by omega,Or.inr (by omega)⟩
    · intro h; have hh := congrArg Prod.snd h; simp at hh
    · intro h; have hh := congrArg Prod.snd h; simp at hh
    · intro h; exact hji (congrArg Prod.fst h).symm
  · obtain ⟨i,j,hi0,hj0,hij⟩ := hthree
    have hi : n i=n i1 := by rcases hall i with hi | hi; exact False.elim (hshort ⟨i,hi0,hi⟩); exact hi
    have hj : n j=n i1 := by rcases hall j with hj | hj; exact False.elim (hshort ⟨j,hj0,hj⟩); exact hj
    let s := (n i1-a+1)/2
    have hs : 1≤s := by dsimp [s]; have := hn i1; omega
    have he : n i1=a+2*s-1 := by dsimp [s]; omega
    refine ⟨(i0,0),(i,s),(j,s),?_,?_,?_,?_,?_,?_,triple_equal_long a n i0 i j hij ha hn s hs (by omega) (by omega)⟩
    · exact ⟨by unfold valid; simp only [Prod.fst,Prod.snd]; omega,Or.inl rfl⟩
    · unfold canonical valid; simp only [Prod.fst,Prod.snd]; exact ⟨by omega,Or.inr (by omega)⟩
    · unfold canonical valid; simp only [Prod.fst,Prod.snd]; exact ⟨by omega,Or.inr (by omega)⟩
    · intro h; exact hi0 (congrArg Prod.fst h).symm
    · intro h; exact hj0 (congrArg Prod.fst h).symm
    · intro h; exact hij (congrArg Prod.fst h)

#print axioms pair_iff_condition
#print axioms triple_if_no_condition
#print axioms triple_shortest
#print axioms triple_equal_long
#print axioms two_lengths_no_pair
#print axioms three_equal_long_no_pair
#print axioms pair_distinct_long
#print axioms pair_equal_far
#print axioms pair_same_parity_long
#print axioms two_shortish_no_pair
#print axioms marked_u_swap
#print axioms marked_v_swap
#print axioms external_cross
#print axioms external_same_peak
#print axioms equal_long_alternatives
#print axioms shorter_marked_resolves
#print axioms longer_marked_resolves
#print axioms equal_far_marked_resolves
#print axioms equal_far_external_resolves
#print axioms cycle_agreement
#print axioms odd_cycle_no_pair

def resolvesSingle {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (p : Point I) : Prop :=
  ∀ i x, 0≤x → x<n i → dist a n p (i,x) ≠ dist a n p (i,x+1)

def hasSingle {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 : I) : Prop :=
  ∃ p, canonical n i0 p ∧ resolvesSingle a n p

theorem parity_chain (f : Int→Int) (l : Int) (hl : 0≤l)
    (h : ∀ x,0≤x → x<l → f (x+1)%2=(f x+1)%2) : f l%2=(f 0+l)%2 := by
  have hn : ∀ k : Nat, (k:Int)≤l → f (k:Int)%2=(f 0+(k:Int))%2 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      intro hk
      have hk' : (k:Int)<l := by omega
      have e := h (k:Int) (by omega) hk'
      have e' := ih (by omega)
      push_cast at hk ⊢
      omega
  have hN := hn l.toNat (by rw [Int.toNat_of_nonneg hl]; omega)
  rw [Int.toNat_of_nonneg hl] at hN
  exact hN

theorem single_iff_parity {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 : I)
    (ha : 1≤a) (h0 : n i0=a) (hn : ∀ i,a≤n i) :
    hasSingle a n i0 ↔ ∀ i,(a+n i)%2=0 := by
  constructor
  · rintro ⟨p,hp,hr⟩
    have he : ∀ i, beta a (n p.1) p.2 %2=(alpha a (n p.1) p.2+n i)%2 := by
      intro i
      have h := parity_chain (fun x => dist a n p (i,x)) (n i) (by have := hn i; omega) (by
        intro x hx hx'
        have h1 := segment_bound a n p (by omega) hp.1 hn (Segment.arm i x (x+1) (by omega) (by omega))
        have h2 := segment_bound a n p (by omega) hp.1 hn (Segment.arm i (x+1) x (by omega) (by omega))
        have hd := hr i x hx hx'
        simp [absI] at h1 h2
        omega)
      simpa only [dist_u a n p i (by omega) hp.1 (hn i), dist_v a n p i (by omega) hp.1 (hn i)] using h
    intro i
    have e0 := he i0
    have ei := he i
    omega
  · intro h
    refine ⟨(i0,0),⟨by unfold valid; simp [h0]; omega,Or.inl rfl⟩,?_⟩
    intro i x hx hx' he
    rw [source_u a n i0 i x (by omega) (hn i0) (hn i) (by omega),
      source_u a n i0 i (x+1) (by omega) (hn i0) (hn i) (by omega)] at he
    have hi := h i
    unfold tent at he
    omega

-- The three alternatives are exhaustive and are statements about actual
-- unordered distance lists on the unit edges of the compressed-walk graph.
theorem multi_theta_classification {I : Type} [DecidableEq I] (a : Int) (n : I→Int) (i0 : I)
    (ha : 1≤a) (h0 : n i0=a) (hn : ∀ i,a≤n i)
    (hthree : ∃ i j,i≠i0 ∧ j≠i0 ∧ i≠j)
    (hsimple : ∀ i j,n i=1 → n j=1 → i=j) :
    (hasSingle a n i0 ∧ (∀ i,(a+n i)%2=0)) ∨
    (¬hasSingle a n i0 ∧ hasPair a n i0 ∧ pairCondition a n) ∨
    (¬hasSingle a n i0 ∧ ¬hasPair a n i0 ∧ hasTriple a n i0 ∧ ¬pairCondition a n) := by
  classical
  by_cases h : ∀ i,(a+n i)%2=0
  · exact Or.inl ⟨(single_iff_parity a n i0 ha h0 hn).mpr h,h⟩
  · have hs : ¬hasSingle a n i0 := fun h1 => h ((single_iff_parity a n i0 ha h0 hn).mp h1)
    have ho : ∃ i,(a+n i)%2=1 := by
      obtain ⟨i,hi⟩ := Classical.not_forall.mp h
      exact ⟨i,by omega⟩
    by_cases hc : pairCondition a n
    · exact Or.inr (Or.inl ⟨hs,(pair_iff_condition a n i0 ha h0 hn ho).mpr hc,hc⟩)
    · exact Or.inr (Or.inr ⟨hs,fun hp => hc ((pair_iff_condition a n i0 ha h0 hn ho).mp hp),
         triple_if_no_condition a n i0 ha h0 hn ho hthree hsimple hc,hc⟩)

#print axioms single_iff_parity
#print axioms multi_theta_classification

end ThetaClassify29
