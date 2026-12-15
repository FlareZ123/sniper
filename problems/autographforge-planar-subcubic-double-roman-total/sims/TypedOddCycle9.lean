import Std

namespace TypedOddCycle9

-- Counts are defined independently of graph representation.
def intervalSum (f : Nat → Nat) (s : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => intervalSum f s k + f (s+k)

theorem intervalAppend (f : Nat → Nat) (s a b : Nat) :
    intervalSum f s (a+b) = intervalSum f s a + intervalSum f (s+a) b := by
  induction b with
  | zero => simp [intervalSum]
  | succ b ih =>
    rw [show a+(b+1)=a+b+1 by omega, intervalSum, ih, intervalSum]
    rw [show s+(a+b)=s+a+b by omega]
    omega

theorem rotateSum (f : Nat → Nat) (n : Nat)
    (period : ∀ j, f (j+n) = f j) (s : Nat) :
    intervalSum f s n = intervalSum f 0 n := by
  induction s with
  | zero => rfl
  | succ s ih =>
    have h1 := intervalAppend f s 1 n
    have h2 := intervalAppend f s n 1
    have h3 : intervalSum f s (1+n) = intervalSum f s (n+1) := by rw [Nat.add_comm 1 n]
    rw [h1,h2] at h3
    simp only [intervalSum,Nat.add_zero, Nat.zero_add, period s] at h3
    omega

theorem pairSum (f : Nat → Nat) (s m : Nat)
    (h : ∀ k, k < m → 1 ≤ f (s+2*k) + f (s+2*k+1)) :
    m ≤ intervalSum f s (2*m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have ha := ih (fun k hk => h k (by omega))
    have hb := h m (by omega)
    rw [show 2*(m+1)=2*m+1+1 by omega, intervalSum, intervalSum]
    rw [show s+(2*m+1)=s+2*m+1 by omega]
    omega

theorem threeSum (f g h : Nat → Nat) (s n : Nat)
    (p : ∀ j, f j + g j + h j ≤ 1) :
    intervalSum f s n + intervalSum g s n + intervalSum h s n ≤ n := by
  induction n with
  | zero => simp [intervalSum]
  | succ n ih =>
    simp only [intervalSum]
    have hp := p (s+n)
    omega

-- The exact two local graph hypotheses: triangles are forbidden and any
-- vertex disjoint in J from both endpoints of a J-edge has an endpoint type.
variable {V T : Type}
def TriangleFree (J : V → V → Prop) : Prop :=
  ∀ x y z, J x y → J y z → J z x → False

def TypeRule (J : V → V → Prop) (typ : V → T) : Prop :=
  ∀ u v w, u ≠ w → v ≠ w → J u v → ¬ J w u → ¬ J w v →
    typ w = typ u ∨ typ w = typ v

-- A periodically indexed induced cycle. The displacement formulation is
-- equivalent to the usual cyclic adjacency and injectivity conditions.
structure InducedCycle (J : V → V → Prop) (v : Nat → V) (n : Nat) : Prop where
  period : ∀ i, v (i+n) = v i
  edges : ∀ i, J (v i) (v (i+1))
  separated : ∀ i d, 0 < d → d < n → v i ≠ v (i+d)
  nonedges : ∀ i d, 2 ≤ d → d+2 ≤ n → ¬ J (v i) (v (i+d))

-- If a type occurs anywhere in an induced odd cycle of length 2m+3,
-- at least m+1 positions in a period have that type.  No cardinality
-- assumptions on types, vertices or witness multiplicities are imposed.
theorem occurrenceBound [DecidableEq T] (J : V → V → Prop) (typ : V → T)
    (tr : TypeRule J typ) (v : Nat → V) (m : Nat)
    (cyc : InducedCycle J v (2*m+3)) (t : T) (i : Nat)
    (hit : typ (v i) = t) :
    m+1 ≤ intervalSum (fun j => if typ (v j) = t then 1 else 0) 0 (2*m+3) := by
  let f : Nat → Nat := fun j => if typ (v j) = t then 1 else 0
  have hp : ∀ j, f (j+(2*m+3)) = f j := by
    intro j; simp [f,cyc.period j]
  have hs : f i = 1 := by simp [f,hit]
  have pair : ∀ k, k < m → 1 ≤ f (i+2+2*k) + f (i+2+2*k+1) := by
    intro k hk
    let d := 2+2*k
    have hu : v (i+d) ≠ v i := (cyc.separated i d (by dsimp [d]; omega) (by dsimp [d]; omega)).symm
    have hv : v (i+d+1) ≠ v i := by
      rw [show i+d+1=i+(d+1) by omega]
      exact (cyc.separated i (d+1) (by dsimp [d]; omega) (by dsimp [d]; omega)).symm
    have hnu := cyc.nonedges i d (by dsimp [d]; omega) (by dsimp [d]; omega)
    have hnv : ¬ J (v i) (v (i+d+1)) := by
      rw [show i+d+1=i+(d+1) by omega]
      exact cyc.nonedges i (d+1) (by dsimp [d]; omega) (by dsimp [d]; omega)
    rcases tr (v (i+d)) (v (i+d+1)) (v i) hu hv (cyc.edges (i+d)) hnu hnv with e | e
    · have h : typ (v (i+2+2*k)) = t := by
        rw [show i+2+2*k=i+d by dsimp [d]; omega]
        exact e.symm.trans hit
      simp [f,h]
    · have h : typ (v (i+2+2*k+1)) = t := by
        rw [show i+2+2*k+1=i+d+1 by dsimp [d]; omega]
        exact e.symm.trans hit
      simp [f,h]
  have hmid := pairSum f (i+2) m pair
  have hwhole : intervalSum f i (2*m+3) = intervalSum f i 2 + intervalSum f (i+2) (2*m) + f (i+2*m+2) := by
    rw [show 2*m+3=(2+2*m)+1 by omega, intervalSum, intervalAppend]
    rw [show i+(2+2*m)=i+2*m+2 by omega]
  have hstart : 1 ≤ intervalSum f i 2 := by
    simp only [intervalSum, Nat.add_zero, Nat.zero_add, hs]
    omega
  have hr := rotateSum f (2*m+3) hp i
  change m+1 ≤ intervalSum f 0 (2*m+3)
  omega

-- A type absent from the cycle would give a vertex whose adjacency
-- alternates along every cycle edge. Symmetry is explicit, rather than
-- implicit in the triangle-free relation.
theorem everyTypeOccurs (J : V → V → Prop) (typ : V → T)
    (sym : ∀ x y, J x y → J y x) (tf : TriangleFree J)
    (tr : TypeRule J typ) (v : Nat → V) (m : Nat)
    (cyc : InducedCycle J v (2*m+3)) (y : V) :
    ∃ i, typ (v i) = typ y := by
  classical
  apply Classical.byContradiction
  intro hnone
  have hn : ∀ i, typ (v i) ≠ typ y := by
    intro i hi; exact hnone ⟨i,hi⟩
  have hx : ∀ i, v i ≠ y := by
    intro i e; exact hn i (congrArg typ e)
  have step : ∀ i, J y (v (i+1)) ↔ ¬ J y (v i) := by
    intro i
    constructor
    · intro hy1 hy0
      exact tf y (v i) (v (i+1)) hy0 (cyc.edges i) (sym _ _ hy1)
    · intro hy0
      apply Classical.byContradiction
      intro hy1
      rcases tr (v i) (v (i+1)) y (hx i) (hx (i+1)) (cyc.edges i) hy0 hy1 with e | e
      · exact hn i e.symm
      · exact hn (i+1) e.symm
  have parity : ∀ i, J y (v i) ↔ (if i%2=0 then J y (v 0) else ¬ J y (v 0)) := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      rw [step i,ih]
      by_cases he : i%2=0
      · have ho : (i+1)%2 ≠ 0 := by omega
        simp [he,ho]
      · have ho : (i+1)%2 = 0 := by omega
        simp [he,ho]
  have H := parity (2*m+3)
  have ho : (2*m+3)%2 ≠ 0 := by omega
  rw [ite_eq_right ho] at H
  have hc : v (2*m+3) = v 0 := by simpa using cyc.period 0
  rw [hc] at H
  exact (fun h => H.mp h h) (H.mpr (fun h => H.mp h h))

-- Main checked theorem: under exactly the two local rules, three
-- distinct actual types exclude every induced odd cycle of length >=5.
theorem noTypedOddCycle [DecidableEq T] (J : V → V → Prop) (typ : V → T)
    (sym : ∀ x y, J x y → J y x) (tf : TriangleFree J)
    (tr : TypeRule J typ) (v : Nat → V) (m : Nat) (hm : 1 ≤ m)
    (cyc : InducedCycle J v (2*m+3)) (a b c : V)
    (hab : typ a ≠ typ b) (hac : typ a ≠ typ c) (hbc : typ b ≠ typ c) : False := by
  obtain ⟨i,hi⟩ := everyTypeOccurs J typ sym tf tr v m cyc a
  obtain ⟨j,hj⟩ := everyTypeOccurs J typ sym tf tr v m cyc b
  obtain ⟨k,hk⟩ := everyTypeOccurs J typ sym tf tr v m cyc c
  let f : Nat → Nat := fun z => if typ (v z) = typ a then 1 else 0
  let g : Nat → Nat := fun z => if typ (v z) = typ b then 1 else 0
  let h : Nat → Nat := fun z => if typ (v z) = typ c then 1 else 0
  have hf : m+1 ≤ intervalSum f 0 (2*m+3) := occurrenceBound J typ tr v m cyc _ i hi
  have hg : m+1 ≤ intervalSum g 0 (2*m+3) := occurrenceBound J typ tr v m cyc _ j hj
  have hh : m+1 ≤ intervalSum h 0 (2*m+3) := occurrenceBound J typ tr v m cyc _ k hk
  have hd : ∀ z, f z + g z + h z ≤ 1 := by
    intro z
    by_cases h1 : typ (v z) = typ a
    · have h2 : typ (v z) ≠ typ b := fun e => hab (h1.symm.trans e)
      have h3 : typ (v z) ≠ typ c := fun e => hac (h1.symm.trans e)
      simp only [f,g,h,ite_eq_left h1,ite_eq_right h2,ite_eq_right h3]; omega
    · by_cases h2 : typ (v z) = typ b
      · have h3 : typ (v z) ≠ typ c := fun e => hbc (h2.symm.trans e)
        simp only [f,g,h,ite_eq_right h1,ite_eq_left h2,ite_eq_right h3]; omega
      · simp [f,g,h,h1,h2]; split <;> omega
  have H := threeSum f g h 0 (2*m+3) hd
  omega

-- A closed walk is not assumed to be injective. This is the literal
-- graph-theoretic route from the induced-cycle result to bipartiteness.
def ClosedWalk (J : V → V → Prop) (v : Nat → V) (n : Nat) : Prop :=
  v n = v 0 ∧ ∀ i, i < n → J (v i) (v (i+1))

theorem periodicWalk (J : V → V → Prop) (v : Nat → V) (n : Nat)
    (hn : 0 < n) (hw : ClosedWalk J v n) :
    ∀ i, J (v (i%n)) (v ((i+1)%n)) := by
  intro i
  have hlt := Nat.mod_lt i hn
  have he := hw.2 (i%n) hlt
  have hmod : (i+1)%n = (i%n+1)%n := (Nat.mod_add_mod i n 1).symm
  rw [hmod]
  by_cases h : i%n+1 < n
  · rwa [Nat.mod_eq_of_lt h]
  · have h' : i%n+1 = n := by omega
    rw [h', Nat.mod_self]
    rw [h',hw.1] at he
    exact he

theorem closeByChord (J : V → V → Prop) (v : Nat → V)
    (edges : ∀ i, J (v i) (v (i+1))) (s d : Nat)
    (chord : J (v (s+d)) (v s)) :
    ∃ w, ClosedWalk J w (d+1) := by
  let w := fun i => if i ≤ d then v (s+i) else v s
  refine ⟨w, ?_, ?_⟩
  · simp [w,show ¬d+1≤d by omega]
  · intro i hi
    by_cases h : i < d
    · have h1 : i≤d := by omega
      have h2 : i+1≤d := by omega
      simp only [w,ite_eq_left h1,ite_eq_left h2]
      simpa [Nat.add_assoc] using edges (s+i)
    · have eq : i=d := by omega
      subst i
      simp [w,show ¬d+1≤d by omega,chord]

theorem noOddClosedWalk [DecidableEq T] (J : V → V → Prop) (typ : V → T)
    (sym : ∀ x y, J x y → J y x) (loop : ∀ x, ¬ J x x)
    (tf : TriangleFree J) (tr : TypeRule J typ)
    (a b c : V) (hab : typ a ≠ typ b) (hac : typ a ≠ typ c) (hbc : typ b ≠ typ c) :
    ∀ n, n%2=1 → ∀ v, ¬ ClosedWalk J v n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro odd v hw
    have hn : 0<n := by omega
    let w : Nat → V := fun i => v (i%n)
    have wp : ∀ i, w (i+n)=w i := by intro i; simp [w,Nat.add_mod_right]
    have we : ∀ i, J (w i) (w (i+1)) := periodicWalk J v n hn hw
    by_cases hone : n=1
    · have h := we 0
      have hc : w 1=w 0 := by simpa [hone] using wp 0
      rw [hc] at h
      exact loop _ h
    by_cases hthree : n=3
    · have h0 := we 0
      have h1 := we 1
      have h2 := we 2
      have hc : w 3=w 0 := by simpa [hthree] using wp 0
      change J (w 0) (w 1) at h0
      change J (w 1) (w 2) at h1
      change J (w 2) (w 3) at h2
      rw [hc] at h2
      exact tf _ _ _ h0 h1 h2
    have sep : ∀ i d, 0<d → d<n → w i ≠ w (i+d) := by
      intro i d hd hd' heq
      by_cases ho : d%2=1
      · apply ih d hd' ho (fun j => w (i+j))
        refine ⟨?_,?_⟩
        · simpa using heq.symm
        · intro j _
          simpa [Nat.add_assoc] using we (i+j)
      · apply ih (n-d) (by omega) (by omega) (fun j => w (i+d+j))
        refine ⟨?_,?_⟩
        · change w (i+d+(n-d)) = w (i+d+0)
          rw [show i+d+(n-d)=i+n by omega,wp]
          simpa using heq
        · intro j _
          simpa [Nat.add_assoc] using we (i+d+j)
    have non : ∀ i d, 2≤d → d+2≤n → ¬ J (w i) (w (i+d)) := by
      intro i d hd hd' hJ
      by_cases ho : d%2=0
      · obtain ⟨z,hz⟩ := closeByChord J w we i d (sym _ _ hJ)
        exact ih (d+1) (by omega) (by omega) z hz
      · have hJ' : J (w (i+d+(n-d))) (w (i+d)) := by
          rw [show i+d+(n-d)=i+n by omega,wp]
          exact hJ
        obtain ⟨z,hz⟩ := closeByChord J w we (i+d) (n-d) hJ'
        exact ih (n-d+1) (by omega) (by omega) z hz
    have hlen : n=2*((n-3)/2)+3 := by omega
    have hm : 1≤(n-3)/2 := by omega
    have cyc : InducedCycle J w n := ⟨wp,we,sep,non⟩
    rw [hlen] at cyc
    exact noTypedOddCycle J typ sym tf tr w ((n-3)/2) hm cyc a b c hab hac hbc

-- Literal walk endpoints, concatenation and reversal: no graph-theory
-- axioms are added to the kernel proof.
def Walk (J : V → V → Prop) (a b : V) (n : Nat) : Prop :=
  ∃ v : Nat → V, v 0=a ∧ v n=b ∧ ∀ i, i<n → J (v i) (v (i+1))

theorem walkZero (J : V → V → Prop) (a : V) : Walk J a a 0 :=
  ⟨fun _ => a,rfl,rfl,by omega⟩

theorem walkOne (J : V → V → Prop) {a b : V} (e : J a b) : Walk J a b 1 := by
  refine ⟨fun i => if i=0 then a else b, by simp, by simp, ?_⟩
  intro i hi
  have h : i=0 := by omega
  subst i; simpa using e

theorem walkAppend (J : V → V → Prop) {a b c : V} {n m : Nat}
    (h1 : Walk J a b n) (h2 : Walk J b c m) : Walk J a c (n+m) := by
  obtain ⟨u,hu0,hun,hue⟩ := h1
  obtain ⟨v,hv0,hvm,hve⟩ := h2
  let w := fun i => if i<n then u i else v (i-n)
  have w0 : w 0=a := by
    by_cases hn : 0<n
    · simpa [w,hn] using hu0
    · have h : n=0 := by omega
      have ab : a=b := by rw [←hu0,←hun,h]
      simp [w,h,ab,hv0]
  have wend : w (n+m)=c := by
    simp [w,show ¬n+m<n by omega,hvm]
  refine ⟨w,w0,wend,?_⟩
  intro i hi
  by_cases h : i<n
  · by_cases h' : i+1<n
    · simpa [w,h,h'] using hue i h
    · have hi1 : i+1=n := by omega
      have edge := hue i h
      rw [hi1,hun] at edge
      simp [w,h,hi1,hv0,edge]
  · have h' : ¬ i+1<n := by omega
    have hi' : i-n<m := by omega
    simpa [w,h,h',show i+1-n=i-n+1 by omega] using hve (i-n) hi'

theorem walkReverse (J : V → V → Prop) (sym : ∀ x y, J x y → J y x)
    {a b : V} {n : Nat} (h : Walk J a b n) : Walk J b a n := by
  obtain ⟨v,hv0,hvn,hve⟩ := h
  refine ⟨fun i => v (n-i), by simpa, by simpa, ?_⟩
  intro i hi
  have hlt : n-(i+1)<n := by omega
  have e := sym _ _ (hve (n-(i+1)) hlt)
  simpa [show n-(i+1)+1=n-i by omega] using e

def Reach (J : V → V → Prop) (a b : V) : Prop := ∃ n, Walk J a b n

theorem adjacentReachEqual (J : V → V → Prop) (sym : ∀ x y, J x y → J y x)
    {a b : V} (e : J a b) : Reach J a = Reach J b := by
  funext x
  apply propext
  constructor
  · intro h
    obtain ⟨n,hw⟩ := h
    exact ⟨1+n,walkAppend J (walkOne J (sym _ _ e)) hw⟩
  · intro h
    obtain ⟨n,hw⟩ := h
    exact ⟨1+n,walkAppend J (walkOne J e) hw⟩

-- Root choice is a function of the reachable-set predicate, not of its
-- presentation. Adjacent vertices therefore have the identical root.
noncomputable def componentRoot (J : V → V → Prop) (a : V) : V :=
  Classical.choose (show ∃ b, Reach J a b from ⟨a,0,walkZero J a⟩)

theorem componentRootReach (J : V → V → Prop) (a : V) :
    Reach J a (componentRoot J a) :=
  Classical.choose_spec (show ∃ b, Reach J a b from ⟨a,0,walkZero J a⟩)

theorem componentRootEqual (J : V → V → Prop) (sym : ∀ x y, J x y → J y x)
    {a b : V} (e : J a b) : componentRoot J a = componentRoot J b := by
  unfold componentRoot
  have h := adjacentReachEqual J sym e
  congr 1

theorem evenWalkColoring (J : V → V → Prop) (sym : ∀ x y, J x y → J y x)
    (noOdd : ∀ n, n%2=1 → ∀ v, ¬ ClosedWalk J v n) :
    ∃ C : V → Prop, ∀ a b, J a b → (C a ↔ ¬ C b) := by
  classical
  let C := fun a => ∃ n, n%2=0 ∧ Walk J (componentRoot J a) a n
  refine ⟨C,?_⟩
  intro a b e
  have root := componentRootEqual J sym e
  constructor
  · intro ha hb
    obtain ⟨n,hn,hw1⟩ := ha
    obtain ⟨m,hm,hw2⟩ := hb
    rw [←root] at hw2
    have hwalk := walkAppend J (walkAppend J hw1 (walkOne J e)) (walkReverse J sym hw2)
    obtain ⟨v,v0,vn,ve⟩ := hwalk
    exact noOdd (n+1+m) (by omega) v ⟨vn.trans v0.symm,ve⟩
  · intro hb
    obtain ⟨n,hw⟩ := componentRootReach J a
    have hw' := walkReverse J sym hw
    by_cases hn : n%2=0
    · exact ⟨n,hn,hw'⟩
    · exfalso
      apply hb
      refine ⟨n+1,by omega,?_⟩
      rw [←root]
      exact walkAppend J hw' (walkOne J e)

theorem typedBipartition [DecidableEq T] (J : V → V → Prop) (typ : V → T)
    (sym : ∀ x y, J x y → J y x) (loop : ∀ x, ¬ J x x)
    (tf : TriangleFree J) (tr : TypeRule J typ)
    (a b c : V) (hab : typ a ≠ typ b) (hac : typ a ≠ typ c) (hbc : typ b ≠ typ c) :
    ∃ C : V → Prop, ∀ x y, J x y → (C x ↔ ¬ C y) :=
  evenWalkColoring J sym (noOddClosedWalk J typ sym loop tf tr a b c hab hac hbc)

-- Connect the abstract typed graph to actual claw-free adjacency. W indexes
-- distinct physical witnesses, allowing any number with the same other core.
def ClawFree (E : V → V → Prop) : Prop :=
  ∀ c a b d, E c a → E c b → E c d → a≠b → a≠d → b≠d →
    E a b ∨ E a d ∨ E b d

theorem literalTwoCliques {W : Type} [DecidableEq V]
    (E : V → V → Prop) (sym : ∀ x y, E x y → E y x)
    (claw : ClawFree E) (x : V) (w other : W → V)
    (inj : ∀ a b, w a=w b → a=b)
    (atCore : ∀ a, E x (w a))
    (atOther : ∀ a, E (w a) (other a))
    (disjoint : ∀ a b, w a≠other b)
    (exactOther : ∀ a b, E (w a) (other b) → other a=other b)
    (a b c : W) (hab : other a≠other b) (hac : other a≠other c) (hbc : other b≠other c) :
    ∃ C : W → Prop, ∀ u v, u≠v → (C u ↔ C v) → E (w u) (w v) := by
  classical
  let J : W → W → Prop := fun u v => u≠v ∧ ¬ E (w u) (w v)
  have jsym : ∀ u v, J u v → J v u := by
    intro u v h
    exact ⟨h.1.symm,fun e => h.2 (sym _ _ e)⟩
  have loop : ∀ u, ¬ J u u := fun u h => h.1 rfl
  have tf : TriangleFree J := by
    intro u v z huv hvz hzu
    have duv : w u≠w v := fun h => huv.1 (inj _ _ h)
    have duz : w u≠w z := fun h => hzu.1 (inj _ _ h.symm)
    have dvz : w v≠w z := fun h => hvz.1 (inj _ _ h)
    rcases claw x (w u) (w v) (w z) (atCore u) (atCore v) (atCore z) duv duz dvz with h|h|h
    · exact huv.2 h
    · exact hzu.2 (sym _ _ h)
    · exact hvz.2 h
  have tr : TypeRule J other := by
    intro u v z du dv huv hzu hzv
    have ezu : E (w z) (w u) := Classical.byContradiction (fun h => hzu ⟨du.symm,h⟩)
    have ezv : E (w z) (w v) := Classical.byContradiction (fun h => hzv ⟨dv.symm,h⟩)
    have duv : w u≠w v := fun h => huv.1 (inj _ _ h)
    rcases claw (w z) (w u) (w v) (other z) ezu ezv (atOther z) duv (disjoint u z) (disjoint v z) with h|h|h
    · exact False.elim (huv.2 h)
    · exact Or.inl (exactOther u z h).symm
    · exact Or.inr (exactOther v z h).symm
  obtain ⟨C,hC⟩ := typedBipartition J other jsym loop tf tr a b c hab hac hbc
  refine ⟨C,?_⟩
  intro u v hne heq
  apply Classical.byContradiction
  intro hnon
  have H := hC u v ⟨hne,hnon⟩
  by_cases h : C u
  · exact H.mp h (heq.mp h)
  · exact h (H.mpr (fun e => h (heq.mpr e)))

end TypedOddCycle9
#print axioms TypedOddCycle9.intervalAppend
#print axioms TypedOddCycle9.rotateSum
#print axioms TypedOddCycle9.pairSum
#print axioms TypedOddCycle9.threeSum
#print axioms TypedOddCycle9.occurrenceBound
#print axioms TypedOddCycle9.everyTypeOccurs
#print axioms TypedOddCycle9.noTypedOddCycle

#print axioms TypedOddCycle9.periodicWalk
#print axioms TypedOddCycle9.closeByChord
#print axioms TypedOddCycle9.noOddClosedWalk
#print axioms TypedOddCycle9.walkZero
#print axioms TypedOddCycle9.walkOne
#print axioms TypedOddCycle9.walkAppend
#print axioms TypedOddCycle9.walkReverse
#print axioms TypedOddCycle9.adjacentReachEqual
#print axioms TypedOddCycle9.componentRootReach
#print axioms TypedOddCycle9.componentRootEqual
#print axioms TypedOddCycle9.evenWalkColoring
#print axioms TypedOddCycle9.typedBipartition
#print axioms TypedOddCycle9.literalTwoCliques
