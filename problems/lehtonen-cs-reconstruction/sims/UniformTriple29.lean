import Std

/-! Kernel-checkable literal card constraints for the two smallest triple-block
binary cases (n=9,10,t=2). A bitmask P lists all block classes followed by
singleton classes, and a mark bitmask selects the t quotient variables of
weight 3. No externally asserted SAT result is used. -/
namespace UniformTriple29
set_option maxRecDepth 8192
set_option maxHeartbeats 0

abbrev Fact := Nat × Bool
abbrev Card := List Nat

def pop (n S : Nat) : Nat := (List.range n).countP (Nat.testBit S)
def validCard (n b t : Nat) (P : Card) : Bool :=
  decide (P.length = n-(b-1)*t) &&
  (List.range P.length).all (fun i =>
    let x := P[i]?.getD 0
    decide (x < 2^n) && decide (pop n x = if i<t then b else 1)) &&
  (List.range P.length).all (fun i => (List.range i).all (fun j =>
    P[i]?.getD 0 &&& P[j]?.getD 0 == 0)) &&
  P.foldl (· ||| ·) 0 == 2^n-1

def marks (t : Nat) (P : Card) : List Nat :=
  (List.range (2^P.length)).filter (fun M => pop P.length M == t)

def compatible (P : Card) (S : Nat) : Bool := P.all (fun B => S &&& B == 0 || S &&& B == B)

def value (b F : Nat) (P : Card) (M S : Nat) : Bool :=
  F.testBit (((List.range P.length).filter (fun i => (S &&& P[i]?.getD 0) != 0)).map
    (fun i => if M.testBit i then b else 1)).sum

def Model (n b t F : Nat) (G : Nat → Bool) : Prop :=
  ∀ P : Card, validCard n b t P = true → ∃ M ∈ marks t P,
    ∀ S : Nat, compatible P S = true → S < 2^n → G S = value b F P M S

def physical (P : Card) (Q : Nat) : Nat :=
  ((List.range P.length).filter (Nat.testBit Q)).foldl
    (fun a i => a ||| P[i]?.getD 0) 0

def cardFacts (n b F : Nat) (P : Card) (M : Nat) : List Fact :=
  ((List.range (2^P.length)).map (physical P)).filterMap (fun S =>
    if compatible P S && decide (S < 2^n) then some (S,value b F P M S) else none)

def trueFacts (G : Nat → Bool) (fs : List Fact) : Prop :=
  ∀ x ∈ fs, G x.1 = x.2

theorem cardFacts_sound (n b F : Nat) (P : Card) (M : Nat) (G : Nat → Bool)
    (h : ∀ S : Nat, compatible P S = true → S < 2^n → G S = value b F P M S) :
    trueFacts G (cardFacts n b F P M) := by
  intro x hx
  simp only [cardFacts,List.mem_filterMap] at hx
  obtain ⟨S,_,hs⟩ := hx
  split at hs
  next hc =>
    have hc' := Bool.and_eq_true_iff.mp hc
    have he := Option.some.inj hs
    rw [← he]
    exact h S hc'.1 (of_decide_eq_true hc'.2)
  next => contradiction

structure Step where
  P : Card
  target : Option Fact
  premises : List Fact
  deriving Repr

def checkedFact (n : Nat) (P : Card) (x : Fact) : Bool :=
  compatible P x.1 && decide (x.1 < 2^n)

def satisfies (b F : Nat) (P : Card) (M : Nat) (fs : List Fact) : Bool :=
  fs.all (fun x => value b F P M x.1 == x.2)

def checkStep (n b t F : Nat) (known : List Fact) (s : Step) : Bool :=
  validCard n b t s.P &&
  s.premises.all (fun x => known.contains x && checkedFact n s.P x) &&
  (match s.target with
  | none => (marks t s.P).all (fun M => !(satisfies b F s.P M s.premises))
  | some x => checkedFact n s.P x && (marks t s.P).all (fun M =>
      !(satisfies b F s.P M s.premises) || (value b F s.P M x.1 == x.2)))

def checkTrace (n b t F : Nat) : List Fact → List Step → Bool
  | _, [] => false
  | known, s::ss => checkStep n b t F known s &&
      match s.target with
      | none => true
      | some x => checkTrace n b t F (x::known) ss

theorem step_sound (n b t F : Nat) (G : Nat → Bool) (model : Model n b t F G)
    (known : List Fact) (s : Step) (hk : trueFacts G known)
    (hc : checkStep n b t F known s = true) :
    match s.target with
    | none => False
    | some x => G x.1 = x.2 := by
  unfold checkStep at hc
  have h0 := Bool.and_eq_true_iff.mp hc
  have h1 := Bool.and_eq_true_iff.mp h0.1
  have hp := h1.1
  have hpre := List.all_eq_true.mp h1.2
  obtain ⟨M,hM,hval⟩ := model s.P hp
  have hs : satisfies b F s.P M s.premises = true := by
    apply List.all_eq_true.mpr
    intro x hx
    have h := Bool.and_eq_true_iff.mp (hpre x hx)
    have hmem : x ∈ known := List.contains_iff_mem.mp h.1
    have hcheck := Bool.and_eq_true_iff.mp h.2
    exact beq_iff_eq.mpr ((hval x.1 hcheck.1 (of_decide_eq_true hcheck.2)).symm.trans (hk x hmem))
  cases ht : s.target with
  | none =>
    simp only [ht] at h0
    have hbad := List.all_eq_true.mp h0.2 M hM
    simp [hs] at hbad
  | some x =>
    simp only [ht] at h0
    have hh := Bool.and_eq_true_iff.mp h0.2
    have hcheck := Bool.and_eq_true_iff.mp hh.1
    have htarget := List.all_eq_true.mp hh.2 M hM
    simp [hs] at htarget
    exact (hval x.1 hcheck.1 (of_decide_eq_true hcheck.2)).trans htarget

theorem trace_sound (n b t F : Nat) (G : Nat → Bool) (model : Model n b t F G)
    (known : List Fact) (ss : List Step) (hk : trueFacts G known)
    (hc : checkTrace n b t F known ss = true) : False := by
  induction ss generalizing known with
  | nil => simp [checkTrace] at hc
  | cons s ss ih =>
    simp only [checkTrace,Bool.and_eq_true] at hc
    have hh := step_sound n b t F G model known s hk hc.1
    cases ht : s.target with
    | none => simp [ht] at hh
    | some x =>
      simp only [ht] at hh hc
      apply ih (x::known) (fun y hy => ?_) hc.2
      simp only [List.mem_cons] at hy
      rcases hy with rfl | hy
      · exact hh
      · exact hk y hy

-- All certificates start with the canonical two disjoint triples.
def rootCard (n : Nat) : Card := [7,56] ++ (List.range (n-6)).map (fun i => 2^(6+i))

def Root (n F M : Nat) (G : Nat → Bool) : Prop :=
  ∀ S : Nat, compatible (rootCard n) S = true → S < 2^n → G S = value 3 F (rootCard n) M S

structure Branch where
  M : Nat
  trace : List Step
  deriving Repr

inductive ProofData where
  | direct (trace : List Step)
  | split (P : Card) (branches : List Branch)
  deriving Repr

def checkProof (n F M : Nat) (data : ProofData) : Bool :=
  let fs := cardFacts n 3 F (rootCard n) M
  match data with
  | .direct ss => checkTrace n 3 2 F fs ss
  | .split P bs => validCard n 3 2 P && (marks 2 P).all (fun M' =>
      bs.any (fun br => br.M == M' && checkTrace n 3 2 F (fs ++ cardFacts n 3 F P M') br.trace))

theorem proof_sound (n F M : Nat) (data : ProofData) (G : Nat → Bool)
    (hm : Model n 3 2 F G) (hr : Root n F M G) (hc : checkProof n F M data = true) : False := by
  have hk := cardFacts_sound n 3 F (rootCard n) M G hr
  cases data with
  | direct ss => exact trace_sound n 3 2 F G hm _ ss hk hc
  | split P bs =>
    simp only [checkProof,Bool.and_eq_true] at hc
    obtain ⟨M',hM',hval⟩ := hm P hc.1
    have h := List.all_eq_true.mp hc.2 M' hM'
    obtain ⟨br,_,hb⟩ := List.any_eq_true.mp h
    have htrace := (Bool.and_eq_true_iff.mp hb).2
    have hk' := cardFacts_sound n 3 F P M' G hval
    exact trace_sound n 3 2 F G hm _ br.trace (fun x hx =>
      (List.mem_append.mp hx).elim (hk x) (hk' x)) htrace

-- Literal adjacent joint-diagonal subset sums. The merged class has weights
-- 2+2a and 2+2a'; the other joint classes are (3,1),(1,3),(3,3),(1,1).
def overlapTypes (n t : Nat) : List (List (Nat × Nat)) :=
  (List.range 3).flatMap (fun a => (List.range (a+1)).flatMap (fun a' =>
    if a ≤ t then (List.range (t-a+1)).filterMap (fun q =>
      if (a' < a || 0 < q) && 3*t+2+q ≤ n+a' then
        some ((2+2*a,2+2*a') ::
          List.replicate q (3,1) ++ List.replicate (q+a-a') (1,3) ++
          List.replicate (t-a-q) (3,3) ++ List.replicate (n+a'-3*t-2-q) (1,1))
      else none)
    else []))

def edgeSums : List (Nat × Nat) → List (Nat × Nat)
  | [] => [(0,0)]
  | p::ps => let L := edgeSums ps; L ++ L.map (fun q => (q.1+p.1,q.2+p.2))

def localEqual (F : Nat) (pairs : List (Nat × Nat)) : Bool :=
  (edgeSums pairs).all (fun p => F.testBit p.1 == F.testBit p.2)

def normalized (F : Nat) : Bool := !(F.testBit 0 || F.testBit 1 || F.testBit 2)
def possiblePattern (n F : Nat) : Bool :=
  normalized F && (overlapTypes n 2).any (localEqual F)

def allowed9 : List Nat := [0,128,160,320,336,464,480]
def allowed10 : List Nat := [0,272,320]

theorem classify9 (F : Nat) (hF : F < 2^9) (hp : possiblePattern 9 F = true) :
    F ∈ allowed9 := by
  have h : (List.range (2^9)).all (fun x => !(possiblePattern 9 x) || allowed9.contains x) = true := by decide
  have h' := List.all_eq_true.mp h F (List.mem_range.mpr hF)
  simp [hp] at h'
  exact h'

theorem classify10 (F : Nat) (hF : F < 2^10) (hp : possiblePattern 10 F = true) :
    F ∈ allowed10 := by
  have h : (List.range (2^10)).all (fun x => !(possiblePattern 10 x) || allowed10.contains x) = true := by decide
  have h' := List.all_eq_true.mp h F (List.mem_range.mpr hF)
  simp [hp] at h'
  exact h'

-- All-size equality propagation from finite core overlap graphs.
def sumFor : List (Nat × Nat) → Nat → Nat × Nat
  | [], _ => (0,0)
  | p::ps, m => let q := sumFor ps (m/2)
    if m%2=1 then (q.1+p.1,q.2+p.2) else q

theorem sumFor_mem (L : List (Nat × Nat)) (m : Nat) : sumFor L m ∈ edgeSums L := by
  induction L generalizing m with
  | nil => simp [sumFor,edgeSums]
  | cons p ps ih =>
    unfold sumFor edgeSums
    split
    · apply List.mem_append.mpr
      right
      exact List.mem_map.mpr ⟨sumFor ps (m/2),ih _,rfl⟩
    · exact List.mem_append.mpr (Or.inl (ih _))

def oriented (L : List (Nat × Nat)) (code : Nat) : Nat × Nat :=
  let p := sumFor L (code/2)
  if code%2=0 then p else (p.2,p.1)

def representative (mod4 : Bool) (x : Nat) : Nat :=
  if x%2=1 then 1 else if mod4 && x%4==0 then 4 else 2

def seeds (mod4 : Bool) : List Nat := if mod4 then [1,2,4] else [1,2]

def checkForest (n : Nat) (mod4 : Bool) (L : List (Nat × Nat)) : List Nat → List Nat → Bool
  | known, [] => (List.range (n-1)).all (fun x => known.contains (x+1))
  | known, code::cs =>
    let (a,b) := oriented L code
    known.contains a && decide (0<b ∧ b<n) &&
      (representative mod4 a == representative mod4 b) && checkForest n mod4 L (b::known) cs

theorem oriented_eq {β : Type} (F : Nat → β) (L : List (Nat × Nat))
    (he : ∀ p ∈ edgeSums L, F p.1 = F p.2) (code : Nat) :
    F (oriented L code).1 = F (oriented L code).2 := by
  unfold oriented
  split
  · exact he _ (sumFor_mem L _)
  · exact (he _ (sumFor_mem L _)).symm

theorem forest_sound {β : Type} (F : Nat → β) (n : Nat) (mod4 : Bool)
    (L : List (Nat × Nat)) (he : ∀ p ∈ edgeSums L, F p.1 = F p.2)
    (known cs : List Nat) (hk : ∀ x ∈ known, F x = F (representative mod4 x))
    (hc : checkForest n mod4 L known cs = true) :
    ∀ x, 0<x → x<n → F x = F (representative mod4 x) := by
  induction cs generalizing known with
  | nil =>
    intro x hx hn
    have hh := List.all_eq_true.mp hc (x-1) (List.mem_range.mpr (by omega))
    have heq : x-1+1=x := by omega
    rw [heq] at hh
    exact hk x (List.contains_iff_mem.mp hh)
  | cons code cs ih =>
    simp only [checkForest,Bool.and_eq_true] at hc
    have hka := hk _ (List.contains_iff_mem.mp hc.1.1.1)
    have hab := oriented_eq F L he code
    have hr := beq_iff_eq.mp hc.1.2
    apply ih ((oriented L code).2::known) (fun x hx => ?_) hc.2
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hab.symm.trans (hka.trans (congrArg F hr))
    · exact hk x hx

theorem seed_sound {β : Type} (F : Nat → β) (m : Bool) :
    ∀ x ∈ seeds m, F x = F (representative m x) := by
  cases m <;> simp [seeds,representative] <;> intro x h <;>
    rcases h with rfl | h <;> simp_all [representative]

def isExtreme (n t : Nat) (L : List (Nat × Nat)) : Bool :=
  (n == 4*t+2) && (L == ((2,2)::List.replicate t (3,1) ++ List.replicate t (1,3)))
def highSkip (n t : Nat) (L : List (Nat × Nat)) : Bool :=
  (t == 3) && (n == 13 || n == 14) && (L.head? == some (6,6))

def checkBase (n t : Nat) (forests : List (List Nat)) : Bool :=
  let types := overlapTypes n t
  (types.length == forests.length) && (List.range types.length).all (fun i =>
    let L := types[i]?.getD []
    highSkip n t L || checkForest n (isExtreme n t L) L (seeds (isExtreme n t L)) (forests[i]?.getD []))

theorem base_sound {β : Type} (F : Nat → β) (n t : Nat) (forests : List (List Nat))
    (hc : checkBase n t forests = true) (L : List (Nat × Nat)) (hL : L ∈ overlapTypes n t)
    (hs : highSkip n t L = false) (he : ∀ p ∈ edgeSums L, F p.1 = F p.2) :
    ∀ x, 0<x → x<n → F x = F (representative (isExtreme n t L) x) := by
  obtain ⟨i,hi,hLi⟩ := List.mem_iff_getElem.mp hL
  have hh := List.all_eq_true.mp (Bool.and_eq_true_iff.mp hc).2 i (List.mem_range.mpr hi)
  simp only [List.getElem?_eq_getElem hi,hLi,Option.getD_some,hs,Bool.false_or] at hh
  exact forest_sound F n (isExtreme n t L) L he _ _ (seed_sound F _) hh

-- Adding a neutral group (possibly made from two opposite unequal classes)
-- supplies both the old equality graph and its common translate.
theorem zero_edge (R : List (Nat × Nat)) : (0,0) ∈ edgeSums R := by
  induction R with
  | nil => simp [edgeSums]
  | cons p R ih => exact List.mem_append.mpr (Or.inl ih)

def totalPair (R : List (Nat × Nat)) : Nat × Nat :=
  ((R.map Prod.fst).sum,(R.map Prod.snd).sum)

theorem total_edge (R : List (Nat × Nat)) : totalPair R ∈ edgeSums R := by
  induction R with
  | nil => simp [totalPair,edgeSums]
  | cons p R ih =>
    unfold edgeSums
    apply List.mem_append.mpr
    right
    apply List.mem_map.mpr
    refine ⟨totalPair R,ih,?_⟩
    simp [totalPair,Nat.add_comm]

theorem combine_edge (L R : List (Nat × Nat)) (p q : Nat × Nat)
    (hp : p ∈ edgeSums L) (hq : q ∈ edgeSums R) :
    (p.1+q.1,p.2+q.2) ∈ edgeSums (L++R) := by
  induction L generalizing p with
  | nil =>
    simp [edgeSums] at hp
    subst p
    simpa using hq
  | cons a L ih =>
    simp only [edgeSums,List.mem_append,List.mem_map] at hp
    simp only [List.cons_append,edgeSums,List.mem_append,List.mem_map]
    rcases hp with hp | ⟨p',hp',rfl⟩
    · exact Or.inl (ih p hp)
    · right
      refine ⟨(p'.1+q.1,p'.2+q.2),ih p' hp',?_⟩
      simp [Nat.add_comm,Nat.add_left_comm]

theorem extend_edges {β : Type} (F : Nat → β) (L R : List (Nat × Nat)) (w : Nat)
    (hw : totalPair R=(w,w)) (he : ∀ p ∈ edgeSums (L++R), F p.1=F p.2) :
    (∀ p ∈ edgeSums L, F p.1=F p.2) ∧
    (∀ p ∈ edgeSums L, F (p.1+w)=F (p.2+w)) := by
  constructor
  · intro p hp
    have h := he _ (combine_edge L R p (0,0) hp (zero_edge R))
    simpa using h
  · intro p hp
    have hR := total_edge R
    rw [hw] at hR
    exact he _ (combine_edge L R p (w,w) hp hR)

def ParityOn {β : Type} (n : Nat) (F : Nat → β) : Prop :=
  ∀ x y, 0<x → x<n → 0<y → y<n → x%2=y%2 → F x=F y

theorem stitchParity {β : Type} (F : Nat → β) (n w : Nat)
    (hn : w+3 ≤ n) (h1 : ParityOn n F) (h2 : ParityOn n (fun x => F (x+w))) :
    ParityOn (n+w) F := by
  intro x y hx hxn hy hyn hxy
  let z := if (w+1)%2=x%2 then w+1 else w+2
  have hz : w<z ∧ z<n ∧ z%2=x%2 := by
    dsimp [z]
    split <;> omega
  have bridge (u : Nat) (hu : 0<u) (hun : u<n+w) (hur : u%2=x%2) : F u=F z := by
    by_cases h : u<n
    · exact h1 u z hu h (by omega) hz.2.1 (hur.trans hz.2.2.symm)
    · have hp : (u-w)%2=(z-w)%2 := by omega
      have he := h2 (u-w) (z-w) (by omega) (by omega) (by omega) (by omega) hp
      simpa only [Nat.sub_add_cancel (show w≤u by omega),Nat.sub_add_cancel (show w≤z by omega)] using he
  exact (bridge x hx hxn rfl).trans (bridge y hy hyn hxy.symm).symm

theorem stitchExceptional {β : Type} (F : Nat → β) (n : Nat) (hn : 9≤n)
    (h1 : ∀ x, 0<x → x<n → F x=F (representative true x))
    (h2 : ∀ x, 0<x → x<n → F (x+4)=F (representative true x+4)) :
    ∀ x, 0<x → x<n+4 → F x=F (representative true x) := by
  intro x hx hxn
  by_cases hh : x<n
  · exact h1 x hx hh
  · have hr : representative true (x-4)=representative true x := by
      unfold representative
      have hpar : (x-4)%2=x%2 := by omega
      have hmod : (x-4)%4=x%4 := by omega
      rw [hpar,hmod]
    have he := h2 (x-4) (by omega) (by omega)
    rw [Nat.sub_add_cancel (show 4≤x by omega),hr] at he
    have hbound : 0<representative true x+4 ∧ representative true x+4<n := by
      unfold representative
      split
      · omega
      · split <;> omega
    have he' := h1 _ hbound.1 hbound.2
    have hid : representative true (representative true x+4)=representative true x := by
      unfold representative
      split <;> simp <;> try split <;> decide
    rw [hid] at he'
    exact he.trans he'

def forests11 : List (List Nat) := [[5,37,7,21,53,23,55,119],[5,13,69,7,77,93,79,95],[4,3,19,12,11,27,59,123],[5,3,24,7,35,39,47,111],[5,21,53,117,7,23,55,119],[4,3,20,19,52,23,55,119],[4,12,28,3,11,27,59,123]]
theorem base11 {β : Type} (F : Nat → β) (L : List (Nat × Nat))
    (hL : L ∈ overlapTypes 11 2) (hs : highSkip 11 2 L = false)
    (he : ∀ p ∈ edgeSums L, F p.1 = F p.2) :
    ∀ x, 0<x → x<11 → F x = F (representative (isExtreme 11 2 L) x) :=
  base_sound F 11 2 forests11 (by decide) L hL hs he

def forests13 : List (List Nat) := [[5,69,7,21,85,23,53,117,55,119],[5,13,7,68,71,29,77,93,79,95],[4,3,35,12,11,43,28,27,59,123],[5,3,24,7,67,71,39,79,103,111],[5,3,13,7,112,15,23,28,31,63],[5,37,101,21,7,39,103,23,55,119],[5,13,69,77,15,71,6,79,95,30],[4,3,36,35,100,39,51,103,115,119],[5,3,69,7,67,15,75,31,10,95],[4,20,52,3,19,51,11,27,59,123],[5,24,37,56,101,39,60,103,124,111],[]]
theorem base13 {β : Type} (F : Nat → β) (L : List (Nat × Nat))
    (hL : L ∈ overlapTypes 13 3) (hs : highSkip 13 3 L = false)
    (he : ∀ p ∈ edgeSums L, F p.1 = F p.2) :
    ∀ x, 0<x → x<13 → F x = F (representative (isExtreme 13 3 L) x) :=
  base_sound F 13 3 forests13 (by decide) L hL hs he

def forests14 : List (List Nat) := [[5,69,7,21,85,23,53,117,55,119,247],[5,13,133,7,141,71,205,77,79,207,223],[5,13,15,7,29,61,63,31,45,127],[4,3,35,12,11,43,28,27,59,123,251],[5,3,24,7,67,71,39,79,103,231,239],[5,3,13,7,112,131,15,135,31,63,191],[5,37,101,21,7,39,103,23,55,119,247],[5,13,69,77,197,15,71,79,199,95,223],[4,3,36,35,100,39,51,103,115,243,247],[5,3,69,7,67,197,15,75,31,95,223],[4,20,52,3,19,51,11,27,59,123,251],[5,24,37,56,101,39,60,103,124,111,239],[]]
theorem base14 {β : Type} (F : Nat → β) (L : List (Nat × Nat))
    (hL : L ∈ overlapTypes 14 3) (hs : highSkip 14 3 L = false)
    (he : ∀ p ∈ edgeSums L, F p.1 = F p.2) :
    ∀ x, 0<x → x<14 → F x = F (representative (isExtreme 14 3 L) x) :=
  base_sound F 14 3 forests14 (by decide) L hL hs he

def forests15 : List (List Nat) := [[5,69,7,21,85,23,53,117,55,119,247,503],[5,13,133,7,141,71,205,77,79,207,463,479],[5,13,261,7,29,269,61,287,301,31,319,383],[4,3,35,12,11,43,28,27,59,123,251,507],[5,3,24,7,67,71,39,79,103,231,487,495],[5,3,13,7,112,131,15,135,399,31,415,447],[5,37,101,21,7,39,103,23,55,119,247,503],[5,13,69,77,197,15,71,79,199,95,223,479],[4,3,36,35,100,39,51,103,115,243,499,503],[5,3,69,7,67,197,15,75,455,31,463,479],[4,20,52,3,19,51,11,27,59,123,251,507],[5,24,37,56,101,39,60,103,124,111,239,495],[5,21,53,117,245,501,7,23,55,119,247,503]]
theorem base15 {β : Type} (F : Nat → β) (L : List (Nat × Nat))
    (hL : L ∈ overlapTypes 15 3) (hs : highSkip 15 3 L = false)
    (he : ∀ p ∈ edgeSums L, F p.1 = F p.2) :
    ∀ x, 0<x → x<15 → F x = F (representative (isExtreme 15 3 L) x) :=
  base_sound F 15 3 forests15 (by decide) L hL hs he

def forests17 : List (List Nat) := [[5,133,7,21,149,23,53,181,55,117,245,119,247,503],[5,13,261,7,269,71,333,77,79,205,207,461,463,479],[5,13,7,29,61,260,263,285,31,45,317,287,319,383],[4,3,67,12,11,75,28,27,91,60,59,123,251,507],[5,3,24,7,131,135,39,101,167,120,231,103,487,495],[5,3,13,7,112,259,15,263,240,31,143,159,415,447],[5,3,13,7,29,15,480,39,44,47,484,492,127,255],[5,69,197,21,7,71,53,23,87,215,55,119,247,503],[5,13,133,141,389,15,135,143,391,159,207,415,463,479],[5,13,261,29,269,15,263,47,6,31,63,303,319,383],[4,3,68,67,196,71,83,52,211,51,243,115,499,503],[5,3,133,7,131,389,15,71,139,31,79,207,463,479],[5,3,261,7,259,23,275,15,55,18,31,63,319,383],[4,36,100,3,35,99,11,43,107,27,59,123,251,507],[5,24,69,88,197,71,92,35,199,207,231,103,487,495],[5,13,133,112,141,389,15,116,157,31,124,63,191,447],[5,37,101,21,53,117,7,39,103,23,55,119,247,503],[5,13,69,77,197,93,7,15,71,79,199,95,223,479]]
theorem base17 {β : Type} (F : Nat → β) (L : List (Nat × Nat))
    (hL : L ∈ overlapTypes 17 4) (hs : highSkip 17 4 L = false)
    (he : ∀ p ∈ edgeSums L, F p.1 = F p.2) :
    ∀ x, 0<x → x<17 → F x = F (representative (isExtreme 17 4 L) x) :=
  base_sound F 17 4 forests17 (by decide) L hL hs he

def forests18 : List (List Nat) := [[5,133,7,21,149,23,53,181,55,117,245,119,247,503,1015],[5,13,261,7,269,71,333,77,79,205,207,461,463,975,991],[5,13,517,7,29,525,61,263,285,31,317,799,829,831,895],[5,13,15,61,7,29,63,93,255,31,77,127,223,511],[4,3,67,12,11,75,28,27,91,60,59,123,251,507,1019],[5,3,24,7,131,135,39,101,167,120,231,103,487,999,1007],[5,3,13,7,112,259,15,263,240,31,143,911,159,927,959],[5,3,13,7,29,515,15,480,519,543,47,484,575,639,767],[5,69,197,21,7,71,53,23,87,215,55,119,247,503,1015],[5,13,133,141,389,15,135,143,391,159,207,415,463,975,991],[5,13,261,29,269,773,15,263,47,799,31,63,303,895,383],[4,3,68,67,196,71,83,52,211,51,243,115,499,1011,1015],[5,3,133,7,131,389,15,71,139,31,79,967,207,975,991],[5,3,261,7,259,773,23,275,783,15,55,799,31,383,895],[4,36,100,3,35,99,11,43,107,27,59,123,251,507,1019],[5,24,69,88,197,71,92,35,199,207,231,103,487,999,1007],[5,13,133,112,141,389,15,116,157,31,124,911,63,927,959],[5,37,101,21,53,117,7,39,103,23,55,119,247,503,1015],[5,13,69,77,197,93,973,7,15,207,79,199,975,223,991]]
theorem base18 {β : Type} (F : Nat → β) (L : List (Nat × Nat))
    (hL : L ∈ overlapTypes 18 4) (hs : highSkip 18 4 L = false)
    (he : ∀ p ∈ edgeSums L, F p.1 = F p.2) :
    ∀ x, 0<x → x<18 → F x = F (representative (isExtreme 18 4 L) x) :=
  base_sound F 18 4 forests18 (by decide) L hL hs he

def forests19 : List (List Nat) := [[5,133,7,21,149,23,53,181,55,117,245,119,247,503,1015,2039],[5,13,261,7,269,71,333,77,79,205,207,461,463,975,1999,2015],[5,13,517,7,29,525,61,263,285,31,317,799,829,1823,1855,1919],[5,13,1029,7,29,1037,63,93,1055,1101,31,1085,127,1533,1279,1535],[4,3,67,12,11,75,28,27,91,60,59,123,251,507,1019,2043],[5,3,24,7,131,135,39,101,167,120,231,103,487,999,2023,2031],[5,3,13,7,112,259,15,263,240,31,143,911,159,1935,1951,1983],[5,3,13,7,29,515,15,480,519,543,47,484,1567,1599,1663,1791],[5,69,197,21,7,71,53,23,87,215,55,119,247,503,1015,2039],[5,13,133,141,389,15,135,143,391,159,207,415,463,975,1999,2015],[5,13,261,29,269,773,15,263,1821,47,799,1807,63,1823,895,1919],[4,3,68,67,196,71,83,52,211,51,243,115,499,1011,2035,2039],[5,3,133,7,131,389,15,71,139,31,79,967,207,1991,1999,2015],[5,3,261,7,259,773,23,275,783,1799,55,799,1815,1823,895,1919],[4,36,100,3,35,99,11,43,107,27,59,123,251,507,1019,2043],[5,24,69,88,197,71,92,35,199,207,231,103,487,999,2023,2031],[5,13,133,112,141,389,15,116,157,31,124,911,63,927,1951,1983],[5,37,101,21,53,117,7,39,103,23,55,119,247,503,1015,2039],[5,13,69,77,197,93,973,7,1997,15,207,79,463,975,1999,2015]]
theorem base19 {β : Type} (F : Nat → β) (L : List (Nat × Nat))
    (hL : L ∈ overlapTypes 19 4) (hs : highSkip 19 4 L = false)
    (he : ∀ p ∈ edgeSums L, F p.1 = F p.2) :
    ∀ x, 0<x → x<19 → F x = F (representative (isExtreme 19 4 L) x) :=
  base_sound F 19 4 forests19 (by decide) L hL hs he

-- Explicit certificates follow. Each step is an actual valid packing, a list
-- of previously established truth values, and either a forced fact or conflict.
def cert0 : ProofData := .direct [⟨[56,448,1,2,4],none,[(448,true)]⟩]
theorem small0 (G : Nat → Bool) (hm : Model 9 3 2 128 G) (hr : Root 9 128 12 G) : False :=
  proof_sound _ _ _ cert0 G hm hr (by decide)

def cert1 : ProofData := .direct [⟨[131,324,8,16,32],some (324,false),[]⟩,⟨[67,56,4,128,256],some (251,false),[(327,true)]⟩,⟨[131,56,4,64,256],none,[(199,true),(191,false),(251,false),(324,false)]⟩]
theorem small1 (G : Nat → Bool) (hm : Model 9 3 2 128 G) (hr : Root 9 128 5 G) : False :=
  proof_sound _ _ _ cert1 G hm hr (by decide)

def cert2 : ProofData := .direct [⟨[56,448,1,2,4],none,[(448,true)]⟩]
theorem small2 (G : Nat → Bool) (hm : Model 9 3 2 160 G) (hr : Root 9 160 12 G) : False :=
  proof_sound _ _ _ cert2 G hm hr (by decide)

def cert3 : ProofData := .direct [⟨[56,448,1,2,4],none,[(448,true)]⟩]
theorem small3 (G : Nat → Bool) (hm : Model 9 3 2 160 G) (hr : Root 9 160 5 G) : False :=
  proof_sound _ _ _ cert3 G hm hr (by decide)

def cert4 : ProofData := .direct [⟨[7,448,8,16,32],none,[(63,false)]⟩]
theorem small4 (G : Nat → Bool) (hm : Model 9 3 2 320 G) (hr : Root 9 320 12 G) : False :=
  proof_sound _ _ _ cert4 G hm hr (by decide)

def cert5 : ProofData := .direct [⟨[7,448,8,16,32],none,[(63,false)]⟩]
theorem small5 (G : Nat → Bool) (hm : Model 9 3 2 320 G) (hr : Root 9 320 5 G) : False :=
  proof_sound _ _ _ cert5 G hm hr (by decide)

def cert6 : ProofData := .direct [⟨[7,448,8,16,32],none,[(63,false)]⟩]
theorem small6 (G : Nat → Bool) (hm : Model 9 3 2 336 G) (hr : Root 9 336 12 G) : False :=
  proof_sound _ _ _ cert6 G hm hr (by decide)

def cert7 : ProofData := .direct [⟨[324,56,1,2,128],some (187,true),[]⟩,⟨[67,56,4,128,256],some (60,true),[(384,false)]⟩,⟨[131,56,4,64,256],none,[(312,false),(187,true),(60,true),(120,true)]⟩]
theorem small7 (G : Nat → Bool) (hm : Model 9 3 2 336 G) (hr : Root 9 336 5 G) : False :=
  proof_sound _ _ _ cert7 G hm hr (by decide)

def cert8 : ProofData := .direct [⟨[56,448,1,2,4],none,[(448,true)]⟩]
theorem small8 (G : Nat → Bool) (hm : Model 9 3 2 464 G) (hr : Root 9 464 12 G) : False :=
  proof_sound _ _ _ cert8 G hm hr (by decide)

def cert9 : ProofData := .direct [⟨[131,324,8,16,32],some (187,true),[]⟩,⟨[67,28,32,128,256],some (60,true),[(127,true)]⟩,⟨[131,56,4,64,256],none,[(199,true),(187,true),(60,true),(191,false)]⟩]
theorem small9 (G : Nat → Bool) (hm : Model 9 3 2 464 G) (hr : Root 9 464 5 G) : False :=
  proof_sound _ _ _ cert9 G hm hr (by decide)

def cert10 : ProofData := .direct [⟨[56,448,1,2,4],none,[(448,true)]⟩]
theorem small10 (G : Nat → Bool) (hm : Model 9 3 2 480 G) (hr : Root 9 480 12 G) : False :=
  proof_sound _ _ _ cert10 G hm hr (by decide)

def cert11 : ProofData := .direct [⟨[56,448,1,2,4],none,[(448,true)]⟩]
theorem small11 (G : Nat → Bool) (hm : Model 9 3 2 480 G) (hr : Root 9 480 5 G) : False :=
  proof_sound _ _ _ cert11 G hm hr (by decide)

def cert12 : ProofData := .split [7,88,32,128,256,512] [⟨3,[⟨[7,88,32,128,256,512],none,[(263,true),(263,false)]⟩]⟩,⟨5,[⟨[7,88,32,128,256,512],none,[(263,true),(263,false)]⟩]⟩,⟨9,[⟨[7,88,32,128,256,512],none,[(120,false),(120,true)]⟩]⟩,⟨17,[⟨[7,88,32,128,256,512],none,[(120,false),(120,true)]⟩]⟩,⟨33,[⟨[7,88,32,128,256,512],none,[(120,false),(120,true)]⟩]⟩,⟨6,[⟨[7,88,32,128,256,512],none,[(120,false),(120,true)]⟩]⟩,⟨10,[⟨[7,200,16,32,256,512],some (495,false),[(216,false),(39,false),(263,false)]⟩,⟨[7,200,16,32,256,512],some (311,false),[(216,false),(495,false)]⟩,⟨[7,208,8,32,256,512],some (215,true),[(216,false),(39,false),(263,false)]⟩,⟨[7,208,8,32,256,512],some (15,true),[(216,false),(215,true)]⟩,⟨[7,304,8,64,128,512],none,[(311,false),(312,false),(15,true)]⟩]⟩,⟨18,[⟨[7,88,32,128,256,512],none,[(135,false),(135,true)]⟩]⟩,⟨34,[⟨[7,88,32,128,256,512],none,[(135,false),(135,true)]⟩]⟩,⟨12,[⟨[7,416,8,16,64,512],some (480,false),[(423,true),(71,true)]⟩,⟨[259,536,4,32,64,128],some (795,true),[(263,false),(568,false),(600,false)]⟩,⟨[259,536,4,32,64,128],some (228,false),[(795,true)]⟩,⟨[261,536,2,32,64,128],some (797,true),[(263,false),(568,false),(600,false)]⟩,⟨[261,536,2,32,64,128],some (226,false),[(797,true)]⟩,⟨[11,100,16,128,256,512],some (27,false),[(228,false),(255,true)]⟩,⟨[25,224,2,4,256,512],some (249,true),[(27,false),(228,false),(480,false)]⟩,⟨[25,224,2,4,256,512],none,[(27,false),(226,false),(249,true)]⟩]⟩,⟨20,[⟨[7,88,32,128,256,512],none,[(135,false),(135,true)]⟩]⟩,⟨36,[⟨[7,88,32,128,256,512],none,[(135,false),(135,true)]⟩]⟩,⟨24,[⟨[7,88,32,128,256,512],none,[(120,false),(120,true)]⟩]⟩,⟨40,[⟨[7,88,32,128,256,512],none,[(120,false),(120,true)]⟩]⟩,⟨48,[⟨[7,88,32,128,256,512],none,[(120,false),(120,true)]⟩]⟩]
theorem small12 (G : Nat → Bool) (hm : Model 10 3 2 272 G) (hr : Root 10 272 12 G) : False :=
  proof_sound _ _ _ cert12 G hm hr (by decide)

def cert13 : ProofData := .direct [⟨[67,56,4,128,256,512],some (123,true),[(71,false),(184,false),(312,false)]⟩,⟨[67,56,4,128,256,512],some (900,false),[(123,true)]⟩,⟨[69,56,2,128,256,512],some (125,true),[(71,false),(184,false),(312,false)]⟩,⟨[70,56,1,128,256,512],some (126,true),[(71,false),(184,false),(312,false)]⟩,⟨[70,56,1,128,256,512],some (57,true),[(71,false),(126,true)]⟩,⟨[11,896,4,16,32,64],some (955,true),[(900,false),(63,true)]⟩,⟨[11,896,4,16,32,64],some (68,false),[(955,true)]⟩,⟨[25,386,4,32,64,512],none,[(68,false),(125,true),(57,true)]⟩]
theorem small13 (G : Nat → Bool) (hm : Model 10 3 2 272 G) (hr : Root 10 272 5 G) : False :=
  proof_sound _ _ _ cert13 G hm hr (by decide)

def cert14 : ProofData := .direct [⟨[7,448,8,16,32,512],none,[(455,true),(63,false)]⟩]
theorem small14 (G : Nat → Bool) (hm : Model 10 3 2 320 G) (hr : Root 10 320 12 G) : False :=
  proof_sound _ _ _ cert14 G hm hr (by decide)

def cert15 : ProofData := .direct [⟨[7,448,8,16,32,512],none,[(455,true),(63,false)]⟩]
theorem small15 (G : Nat → Bool) (hm : Model 10 3 2 320 G) (hr : Root 10 320 5 G) : False :=
  proof_sound _ _ _ cert15 G hm hr (by decide)

#print axioms extend_edges
#print axioms stitchParity
#print axioms stitchExceptional
#print axioms base11
#print axioms base13
#print axioms base14
#print axioms base15
#print axioms base17
#print axioms base18
#print axioms base19
#print axioms classify9
#print axioms classify10
#print axioms proof_sound
#print axioms small0
#print axioms small1
#print axioms small2
#print axioms small3
#print axioms small4
#print axioms small5
#print axioms small6
#print axioms small7
#print axioms small8
#print axioms small9
#print axioms small10
#print axioms small11
#print axioms small12
#print axioms small13
#print axioms small14
#print axioms small15
end UniformTriple29
