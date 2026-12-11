import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace GPWitness115

abbrev V (n : Nat) := Fin n
abbrev Adj (n : Nat) := V n → V n → Bool
abbrev Mark (n : Nat) := V n → Bool

/-- The mask records membership, not an external oracle. -/
def maskOf {n : Nat} : List (V n) → Nat
  | [] => 0
  | v :: vs => (2 ^ v.val) ||| maskOf vs

theorem bit_mask_iff {n : Nat} (xs : List (V n)) (v : V n) :
    (maskOf xs).testBit v.val = true ↔ v ∈ xs := by
  induction xs with
  | nil => simp [maskOf]
  | cons u us ih =>
    rw [maskOf, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, ih]
    simp [Fin.ext_iff, eq_comm]

/-- Exact, bounded enumeration of subset masks with cardinalities. -/
def smallSets {n : Nat} (k : Nat) (xs : List (V n)) : List (Nat × Nat) :=
  match xs with
  | [] => [(0,0)]
  | v :: vs => match k with
    | 0 => [(0,0)]
    | k+1 => smallSets (k+1) vs ++ (smallSets k vs).map (fun p => ((2 ^ v.val) ||| p.1, p.2+1))

theorem filtered_pair_mem {n : Nat} (p : Mark n) (xs : List (V n)) (k : Nat)
    (h : (xs.filter p).length ≤ k) :
    (maskOf (xs.filter p), (xs.filter p).length) ∈ smallSets k xs := by
  induction xs generalizing k with
  | nil => simp [smallSets, maskOf]
  | cons v vs ih =>
    cases k with
    | zero =>
      have hz : (List.filter p (v :: vs)) = [] := by
        apply List.length_eq_zero_iff.mp
        omega
      simp [hz, smallSets, maskOf]
    | succ k =>
      cases hp : p v with
      | false =>
        simp [hp] at h ⊢
        exact List.mem_append_left _ (ih _ h)
      | true =>
        simp [hp] at h ⊢
        apply List.mem_append_right
        apply List.mem_map.mpr
        exact ⟨_, ih _ (by omega), by simp [maskOf]⟩

inductive Reach {n : Nat} (G : Adj n) (S : Mark n) (a : V n) : V n → Prop
  | base : S a = false → Reach G S a a
  | step {b c : V n} : Reach G S a b → G b c = true → S c = false → Reach G S a c

/-- A connected patch comes with an ordering in which each vertex after the
    first has an earlier neighbor. -/
def growOK {n : Nat} (G : Adj n) (seen : List (V n)) : List (V n) → Bool
  | [] => true
  | v :: vs => (seen.any (fun w => G w v)) && growOK G (v :: seen) vs

def connOK {n : Nat} (G : Adj n) : List (V n) → Bool
  | [] => false
  | a :: as => growOK G [a] as

theorem grow_sound {n : Nat} (G : Adj n) (S : Mark n) (a : V n)
    (seen todo : List (V n)) (hs : ∀ v ∈ seen, Reach G S a v)
    (ht : ∀ v ∈ todo, S v = false) (h : growOK G seen todo = true) :
    ∀ v ∈ todo, Reach G S a v := by
  induction todo generalizing seen with
  | nil => simp
  | cons b bs ih =>
    simp only [growOK, Bool.and_eq_true] at h
    obtain ⟨w, hw, hwb⟩ := List.any_eq_true.mp h.1
    have hb : Reach G S a b := Reach.step (hs w hw) hwb (ht b (by simp))
    have hseen : ∀ v ∈ b :: seen, Reach G S a v := by
      intro v hv
      rcases List.mem_cons.mp hv with he | hm
      · subst v; exact hb
      · exact hs v hm
    have hbs : ∀ v ∈ bs, S v = false := fun v hv => ht v (List.mem_cons_of_mem _ hv)
    intro v hv
    rcases List.mem_cons.mp hv with he | hm
    · subst v; exact hb
    · exact ih (b :: seen) hseen hbs h.2 v hm

theorem conn_sound {n : Nat} (G : Adj n) (S : Mark n) (xs : List (V n))
    (h : connOK G xs = true) (hS : ∀ v ∈ xs, S v = false) :
    ∃ a : V n, ∀ v ∈ xs, Reach G S a v := by
  cases xs with
  | nil => simp [connOK] at h
  | cons a as =>
    refine ⟨a, ?_⟩
    have ha : Reach G S a a := Reach.base (hS a (by simp))
    have hs : ∀ v ∈ [a], Reach G S a v := by
      intro v hv; simp at hv; subst v; exact ha
    have ht : ∀ v ∈ as, S v = false := fun v hv => hS v (List.mem_cons_of_mem _ hv)
    have H := grow_sound G S a [a] as hs ht h
    intro v hv
    rcases List.mem_cons.mp hv with he | hm
    · subst v; exact ha
    · exact H v hm

/-- An explicit block partition of undeleted vertices certifies the upper
    separator bound. A path in the residual graph cannot leave its block. -/
def partitionOK {n : Nat} (G : Adj n) (S : Mark n) (part : V n → Nat) (k : Nat) : Bool :=
  ((List.finRange n).all (fun u => S u ||
    decide (((List.finRange n).filter (fun v => !S v && part v == part u)).length ≤ k))) &&
  (List.finRange n).all (fun u => (List.finRange n).all (fun v => S u || S v || !G u v || part u == part v))

theorem partition_sound {n : Nat} (G : Adj n) (S : Mark n) (part : V n → Nat) (k : Nat)
    (h : partitionOK G S part k = true) :
    ∀ a : V n, S a = false → ∃ xs : List (V n), xs.length ≤ k ∧
      (∀ v, Reach G S a v → v ∈ xs) := by
  simp only [partitionOK, Bool.and_eq_true] at h
  intro a ha
  let xs := (List.finRange n).filter (fun v => !S v && part v == part a)
  have hs := List.all_eq_true.mp h.1 a (List.mem_finRange a)
  have hs' : xs.length ≤ k := by simpa [ha,xs] using hs
  refine ⟨xs,hs',?_⟩
  intro v hr
  have H : S v = false ∧ part v = part a := by
    induction hr with
    | base hb => exact ⟨hb,rfl⟩
    | @step b c _ hbc hc ih =>
      have hpart := List.all_eq_true.mp (List.all_eq_true.mp h.2 b (List.mem_finRange b)) c (List.mem_finRange c)
      simp [ih.1,hc,hbc] at hpart
      exact ⟨hc, hpart.symm.trans ih.2⟩
  exact List.mem_filter.mpr ⟨List.mem_finRange v,by simp [H.1,H.2]⟩

structure Pattern (n : Nat) where
  mask : Nat
  count : Nat
  nodes : List (V n)

def validP {n : Nat} (G : Adj n) (p : Pattern n) : Bool :=
  (p.mask == maskOf p.nodes) && (p.count == p.nodes.length) &&
  decide p.nodes.Nodup && connOK G p.nodes

def works {n : Nat} (p : Pattern n) (s : Nat × Nat) : Bool :=
  ((s.1 &&& p.mask) == 0) && decide (p.count > (n-s.2+1)/2)

def coverOK {n : Nat} (ps : List (Pattern n)) (ss : List (Nat × Nat)) : Bool :=
  ss.all (fun s => ps.any (fun p => works p s))


theorem covered {n : Nat} (G : Adj n) (ps : List (Pattern n))
    (hP : ps.all (validP G) = true) (hC : coverOK ps (smallSets 5 (List.finRange n)) = true)
    (S : Mark n) (hS : ((List.finRange n).filter S).length ≤ 5) :
    ∃ xs : List (V n), xs.Nodup ∧
      xs.length > (n-((List.finRange n).filter S).length+1)/2 ∧
      (∃ a : V n, ∀ v ∈ xs, Reach G S a v) := by
  let ds := (List.finRange n).filter S
  have hm := filtered_pair_mem S (List.finRange n) 5 hS
  obtain ⟨p,hp,hw⟩ := List.any_eq_true.mp (List.all_eq_true.mp hC _ hm)
  have hv := List.all_eq_true.mp hP _ hp
  simp only [validP, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hv
  simp only [works, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hw
  have hmask : p.mask = maskOf p.nodes := hv.1.1.1
  have hcount : p.count = p.nodes.length := hv.1.1.2
  have hdis : ∀ v ∈ p.nodes, S v = false := by
    intro v hmem
    cases hSv : S v with
    | false => rfl
    | true =>
      have hb : v ∈ ds := List.mem_filter.mpr ⟨List.mem_finRange v,hSv⟩
      have h1 := (bit_mask_iff ds v).mpr hb
      have h2 := (bit_mask_iff p.nodes v).mpr hmem
      have h := congrArg (fun x : Nat => x.testBit v.val) hw.1
      rw [Nat.testBit_and, hmask, h1, h2] at h
      simp at h
  exact ⟨p.nodes, hv.1.2, by rw [← hcount]; exact hw.2,
    conn_sound G S p.nodes hv.2 hdis⟩

/-- Descending vertex lists make subset-mask addition carry-free. -/
def descending (n : Nat) : List (V n) := (List.finRange n).reverse

theorem descending_order (n : Nat) : (descending n).Pairwise (fun a b => b.val < a.val) := by
  rw [descending, List.pairwise_reverse, List.pairwise_iff_getElem]
  intro i j hi hj hij
  simpa only [List.getElem_finRange, Fin.val_cast] using hij

theorem mask_lt_pow {n : Nat} (xs : List (V n)) (k : Nat)
    (h : ∀ v ∈ xs, v.val < k) : maskOf xs < 2 ^ k := by
  induction xs with
  | nil => simp [maskOf, Nat.two_pow_pos]
  | cons v vs ih =>
    exact Nat.or_lt_two_pow (Nat.pow_lt_pow_right (by decide : 1 < 2) (h v (by simp)))
      (ih (fun u hu => h u (List.mem_cons_of_mem _ hu)))

theorem mask_cons_add {n : Nat} (v : V n) (xs : List (V n))
    (h : ∀ u ∈ xs, u.val < v.val) : maskOf (v::xs) = maskOf xs + 2^v.val := by
  rw [maskOf, Nat.or_comm, Nat.or_two_pow_eq_add_of_lt (mask_lt_pow xs v.val h)]

/-- Bit at index m represents a subset whose vertex-membership mask is m.
    Only the required side tracks the exact subset size. -/
def exactBits {n : Nat} (k : Nat) (xs : List (V n)) : Nat :=
  match k, xs with
  | 0, _ => 1
  | _+1, [] => 0
  | k+1, v::vs => exactBits (k+1) vs ||| (exactBits k vs <<< 2^v.val)

def allBits {n : Nat} : List (V n) → Nat
  | [] => 1
  | v::vs => let b := allBits vs; b ||| (b <<< 2^v.val)

theorem one_bit (m : Nat) : (1 : Nat).testBit m = true ↔ m = 0 := by
  change (2^0 : Nat).testBit m = true ↔ m = 0
  rw [Nat.testBit_two_pow, decide_eq_true_eq]
  exact eq_comm

theorem required_bit {n : Nat} (S : Mark n) (xs : List (V n))
    (h : xs.Pairwise (fun a b => b.val < a.val)) :
    (exactBits (xs.filter S).length xs).testBit (maskOf (xs.filter S)) = true := by
  induction xs with
  | nil => simp [exactBits, maskOf]
  | cons v vs ih =>
    obtain ⟨hord,hvs⟩ := List.pairwise_cons.mp h
    have H := ih hvs
    cases hv : S v with
    | false =>
      simp only [List.filter_cons, hv, Bool.false_eq_true, ite_false]
      cases hk : (List.filter S vs).length with
      | zero =>
        have hz := List.length_eq_zero_iff.mp hk
        simp [exactBits, hz, maskOf]
      | succ k =>
        simp only [exactBits, Nat.testBit_or, Bool.or_eq_true]
        exact Or.inl (by simpa only [hk] using H)
    | true =>
      simp only [List.filter_cons, hv, ite_true, List.length_cons]
      rw [mask_cons_add v (List.filter S vs) (fun u hu => hord u (List.mem_filter.mp hu).1)]
      simp only [exactBits, Nat.testBit_or, Nat.testBit_shiftLeft, Bool.or_eq_true, Bool.and_eq_true]
      apply Or.inr
      refine ⟨by simp, ?_⟩
      simpa only [Nat.add_sub_cancel] using H

theorem allBits_sound {n : Nat} (xs : List (V n))
    (h : xs.Pairwise (fun a b => b.val < a.val)) (m : Nat)
    (hb : (allBits xs).testBit m = true) :
    ∃ ys : List (V n), ys.Sublist xs ∧ maskOf ys = m := by
  induction xs generalizing m with
  | nil =>
    have hm : m = 0 := (one_bit m).mp hb
    exact ⟨[], List.Sublist.slnil, by simp [maskOf,hm]⟩
  | cons v vs ih =>
    obtain ⟨hord,hvs⟩ := List.pairwise_cons.mp h
    simp only [allBits, Nat.testBit_or, Nat.testBit_shiftLeft, Bool.or_eq_true, Bool.and_eq_true] at hb
    rcases hb with ha | ⟨hm,hb⟩
    · obtain ⟨ys,hy,hym⟩ := ih hvs m ha
      exact ⟨ys,hy.cons v,hym⟩
    · have hge : m ≥ 2^v.val := of_decide_eq_true hm
      obtain ⟨ys,hy,hym⟩ := ih hvs (m-2^v.val) hb
      refine ⟨v::ys,hy.cons_cons v,?_⟩
      rw [mask_cons_add v ys (fun u hu => hord u (hy.subset hu)), hym]
      omega

/-- The union of the allowed subset-index bitsets of all large patches. -/
def patchBits {n : Nat} (p : Pattern n) : Nat :=
  allBits ((descending n).filter (fun v => !p.mask.testBit v.val))

def combinedBits {n : Nat} (q : Nat) : List (Pattern n) → Nat
  | [] => 0
  | p::ps => if p.count > (n-q+1)/2 then patchBits p ||| combinedBits q ps else combinedBits q ps

theorem combined_sound {n : Nat} (q : Nat) (ps : List (Pattern n)) (m : Nat)
    (h : (combinedBits q ps).testBit m = true) :
    ∃ p ∈ ps, p.count > (n-q+1)/2 ∧ (patchBits p).testBit m = true := by
  induction ps with
  | nil => simp [combinedBits] at h
  | cons p ps ih =>
    by_cases hp : p.count > (n-q+1)/2
    · simp [combinedBits, hp, Nat.testBit_or, Bool.or_eq_true] at h
      rcases h with hp' | ht
      · exact ⟨p,by simp,hp,hp'⟩
      · obtain ⟨r,hr,hc,hb⟩ := ih ht
        exact ⟨r,List.mem_cons_of_mem _ hr,hc,hb⟩
    · simp [combinedBits, hp] at h
      obtain ⟨r,hr,hc,hb⟩ := ih h
      exact ⟨r,List.mem_cons_of_mem _ hr,hc,hb⟩

theorem bitset_covered {n : Nat} (G : Adj n) (ps : List (Pattern n))
    (hP : ps.all (validP G) = true)
    (hC : ∀ q : Fin 6, exactBits q.val (descending n) &&& combinedBits q.val ps = exactBits q.val (descending n))
    (S : Mark n) (hS : ((List.finRange n).filter S).length ≤ 5) :
    ∃ xs : List (V n), xs.Nodup ∧
      xs.length > (n-((List.finRange n).filter S).length+1)/2 ∧
      (∃ a : V n, ∀ v ∈ xs, Reach G S a v) := by
  let ds := (descending n).filter S
  have hd : ds.length = ((List.finRange n).filter S).length := by simp [ds, descending, List.filter_reverse]
  let q : Fin 6 := ⟨ds.length, by omega⟩
  have hb := required_bit S (descending n) (descending_order n)
  have hc := congrArg (fun z : Nat => z.testBit (maskOf ds)) (hC q)
  change ((exactBits ds.length (descending n) &&& combinedBits ds.length ps).testBit (maskOf ds)) = _ at hc
  change (exactBits ds.length (descending n)).testBit (maskOf ds) = true at hb
  rw [Nat.testBit_and, hb] at hc
  have hcb : (combinedBits ds.length ps).testBit (maskOf ds) = true := by simpa [q,hb] using hc
  obtain ⟨p,hp,hcount,hbit⟩ := combined_sound ds.length ps (maskOf ds) hcb
  have hv := List.all_eq_true.mp hP _ hp
  simp only [validP, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hv
  have hmask : p.mask = maskOf p.nodes := hv.1.1.1
  have hlen : p.count = p.nodes.length := hv.1.1.2
  let comp := (descending n).filter (fun v => !p.mask.testBit v.val)
  have ho : comp.Pairwise (fun a b => b.val < a.val) := List.Pairwise.sublist List.filter_sublist (descending_order n)
  obtain ⟨ys,hy,hyM⟩ := allBits_sound comp ho (maskOf ds) hbit
  have hdis : ∀ v ∈ p.nodes, S v = false := by
    intro v hmem
    cases hSv : S v with
    | false => rfl
    | true =>
      have hds : v ∈ ds := List.mem_filter.mpr ⟨List.mem_reverse.mpr (List.mem_finRange v),hSv⟩
      have hyv : v ∈ ys := (bit_mask_iff ys v).mp (by rw [hyM]; exact (bit_mask_iff ds v).mpr hds)
      have hf := (List.mem_filter.mp (hy.subset hyv)).2
      rw [hmask, (bit_mask_iff p.nodes v).mpr hmem] at hf
      simp at hf
  exact ⟨p.nodes,hv.1.2, by rw [← hlen, ← hd]; exact hcount, conn_sound G S p.nodes hv.2 hdis⟩

/-- Standard generalized Petersen graph. -/
def gpAdj (p t : Nat) (u v : V (2*p)) : Bool :=
  if u.val < p then
    if v.val < p then ((u.val+1)%p == v.val) || ((v.val+1)%p == u.val)
    else (u.val+p == v.val)
  else
    if v.val < p then (v.val+p == u.val)
    else (((u.val-p+t)%p+p == v.val) || ((v.val-p+t)%p+p == u.val))

def closedN {n : Nat} (G : Adj n) (D : Mark n) (v : V n) : Bool :=
  D v || (List.finRange n).any (fun u => D u && G u v)

def extendMark {n : Nat} (B : Mark n) (v : V n) : Mark n := fun w => B w || w == v

def forceOK {n : Nat} (G : Adj n) (B : Mark n) (u v : V n) : Bool :=
  B u && G u v && !B v && (List.finRange n).all (fun w => !G u w || w == v || B w)

abbrev Force {n : Nat} (G : Adj n) (B : Mark n) (u v : V n) : Prop :=
  B u = true ∧ G u v = true ∧ B v = false ∧
    ∀ w : V n, G u w = true → w ≠ v → B w = true

theorem forceOK_sound {n : Nat} (G : Adj n) (B : Mark n) (u v : V n)
    (h : forceOK G B u v = true) : Force G B u v := by
  simp only [forceOK, Bool.and_eq_true] at h
  refine ⟨h.1.1.1,h.1.1.2,by simpa using h.1.2,?_⟩
  intro w hg hne
  have hw := List.all_eq_true.mp h.2 w (List.mem_finRange w)
  simp [hg,hne] at hw
  exact hw

inductive Trace {n : Nat} (G : Adj n) : Mark n → Prop
  | done {B} : (∀ v, B v = true) → Trace G B
  | step {B} (u v : V n) : Force G B u v → Trace G (extendMark B v) → Trace G B

def traceOK {n : Nat} (G : Adj n) (B : Mark n) : List (V n × V n) → Bool
  | [] => (List.finRange n).all B
  | (u,v) :: vs => forceOK G B u v && traceOK G (extendMark B v) vs

theorem traceOK_sound {n : Nat} (G : Adj n) (B : Mark n) (steps : List (V n × V n))
    (h : traceOK G B steps = true) : Trace G B := by
  induction steps generalizing B with
  | nil => exact Trace.done (fun v => List.all_eq_true.mp h v (List.mem_finRange v))
  | cons e es ih =>
    rcases e with ⟨u,v⟩
    simp only [traceOK, Bool.and_eq_true] at h
    exact Trace.step u v (forceOK_sound G B u v h.1) (ih _ h.2)


namespace G16

def G : Adj 16 := gpAdj 8 3

def P : List (Pattern 16) := [
  ⟨127, 7, [0,1,2,3,4,5,6]⟩,
  ⟨38785, 7, [0,7,8,15,10,12,9]⟩,
  ⟨27398, 7, [1,2,9,14,11,8,13]⟩,
  ⟨15416, 7, [3,4,5,11,12,13,10]⟩,
  ⟨51401, 7, [0,7,6,14,11,3,15]⟩,
  ⟨42150, 7, [1,2,10,13,5,15,7]⟩,
  ⟨21202, 7, [1,9,12,4,14,6,7]⟩,
  ⟨25953, 7, [0,8,13,5,6,10,14]⟩,
  ⟨39196, 7, [2,3,4,11,8,12,15]⟩,
  ⟨62048, 7, [5,6,13,14,9,12,15]⟩,
  ⟨3599, 7, [0,1,2,3,9,10,11]⟩,
  ⟨10673, 7, [0,7,8,11,13,5,4]⟩,
  ⟨34012, 7, [2,3,4,10,15,7,6]⟩,
  ⟨37427, 7, [0,1,9,12,4,5,15]⟩,
  ⟨19304, 7, [3,11,8,14,6,5,9]⟩,
  ⟨8591, 7, [0,1,2,3,7,8,13]⟩,
  ⟨22044, 7, [2,3,4,10,12,9,14]⟩,
  ⟨64768, 7, [8,11,13,10,14,15,12]⟩,
  ⟨17607, 7, [0,1,2,7,6,10,14]⟩,
  ⟨8696, 7, [3,4,5,6,7,13,8]⟩,
  ⟨18715, 7, [0,1,8,11,3,4,14]⟩,
  ⟨35267, 7, [0,1,7,6,8,11,15]⟩,
  ⟨42284, 7, [2,3,10,13,5,8,15]⟩,
  ⟨37518, 7, [1,2,3,9,12,15,7]⟩,
  ⟨14083, 7, [0,1,8,9,12,13,10]⟩,
  ⟨51440, 7, [4,5,6,7,14,11,15]⟩,
  ⟨27724, 7, [2,3,10,11,13,14,6]⟩,
  ⟨46225, 7, [0,7,15,10,12,4,13]⟩,
  ⟨56834, 7, [1,9,12,14,11,15,10]⟩,
  ⟨13428, 7, [2,10,13,5,4,6,12]⟩,
  ⟨23425, 7, [0,7,8,11,14,9,12]⟩,
  ⟨27192, 7, [3,4,5,11,13,14,9]⟩,
  ⟨8931, 7, [0,1,7,6,5,9,13]⟩,
  ⟨37049, 7, [0,7,15,12,4,3,5]⟩,
  ⟨18022, 7, [1,2,9,10,14,6,5]⟩,
  ⟨3469, 7, [0,7,8,11,3,2,10]⟩,
  ⟨50051, 7, [0,1,7,8,9,14,15]⟩,
  ⟨6938, 7, [1,9,12,4,3,11,8]⟩,
  ⟨22896, 7, [4,5,6,12,14,11,8]⟩,
  ⟨45536, 7, [5,6,7,13,8,15,12]⟩,
  ⟨59072, 7, [6,7,14,9,15,10,13]⟩,
  ⟨38116, 7, [2,10,15,7,6,5,12]⟩,
  ⟨37903, 7, [0,1,2,3,10,15,12]⟩,
  ⟨10595, 7, [0,1,8,11,13,5,6]⟩,
  ⟨53848, 7, [3,4,12,9,14,6,15]⟩,
  ⟨29488, 7, [4,5,12,9,13,8,14]⟩,
  ⟨4759, 7, [0,1,2,7,9,12,4]⟩,
  ⟨9502, 7, [1,2,3,4,10,13,8]⟩,
  ⟨18638, 7, [1,2,3,11,14,6,7]⟩,
  ⟨17137, 7, [0,7,6,5,4,14,9]⟩,
  ⟨52748, 7, [2,3,10,11,14,9,15]⟩,
  ⟨44336, 7, [4,5,13,8,10,11,15]⟩,
  ⟨28096, 7, [6,7,14,11,8,13,10]⟩,
  ⟨38008, 7, [3,4,5,6,12,15,10]⟩,
  ⟨19719, 7, [0,1,2,8,10,11,14]⟩,
  ⟨23051, 7, [0,1,9,12,14,11,3]⟩,
  ⟨46722, 7, [1,9,12,15,7,10,13]⟩,
  ⟨10364, 7, [2,3,4,5,6,11,13]⟩,
  ⟨53443, 7, [0,1,7,6,14,15,12]⟩,
  ⟨42503, 7, [0,1,2,9,10,13,15]⟩,
  ⟨43401, 7, [0,7,8,11,3,13,15]⟩,
  ⟨37639, 7, [0,1,2,8,9,12,15]⟩,
  ⟨42161, 7, [0,7,15,10,13,5,4]⟩,
  ⟨18494, 7, [1,2,3,4,5,11,14]⟩,
  ⟨27457, 7, [0,8,11,13,14,6,9]⟩,
  ⟨13838, 7, [1,2,3,9,10,12,13]⟩,
  ⟨54804, 7, [2,10,15,12,4,9,14]⟩,
  ⟨4339, 7, [0,1,7,6,5,4,12]⟩,
  ⟨17011, 7, [0,1,9,14,6,5,4]⟩,
  ⟨9669, 7, [0,7,6,8,13,10,2]⟩,
  ⟨32927, 7, [0,1,2,3,4,7,15]⟩,
  ⟨2537, 7, [0,7,6,5,8,11,3]⟩,
  ⟨37942, 7, [1,2,10,15,12,4,5]⟩,
  ⟨10542, 7, [1,2,3,11,8,13,5]⟩,
  ⟨4348, 7, [2,3,4,5,6,7,12]⟩,
  ⟨45368, 7, [3,4,5,12,13,8,15]⟩,
  ⟨55744, 7, [6,7,14,11,8,15,12]⟩,
  ⟨48896, 7, [8,11,13,10,15,12,9]⟩,
  ⟨17167, 7, [0,1,2,3,8,9,14]⟩,
  ⟨37585, 7, [0,7,6,15,12,4,9]⟩,
  ⟨9383, 7, [0,1,2,7,10,13,5]⟩,
  ⟨9501, 7, [0,8,13,10,2,3,4]⟩,
  ⟨21217, 7, [0,7,6,5,14,9,12]⟩,
  ⟨46241, 7, [0,7,15,10,12,13,5]⟩,
  ⟨52609, 7, [0,7,8,11,14,15,10]⟩,
  ⟨34502, 7, [1,2,9,10,15,7,6]⟩,
  ⟨27432, 7, [3,11,8,13,5,14,9]⟩,
  ⟨51843, 7, [0,1,7,9,14,11,15]⟩,
  ⟨12854, 7, [1,2,9,12,4,5,13]⟩,
  ⟨60512, 7, [5,6,13,10,14,11,15]⟩,
  ⟨46102, 7, [1,2,10,13,15,12,4]⟩,
  ⟨19160, 7, [3,4,11,14,6,7,9]⟩,
  ⟨18511, 7, [0,1,2,3,11,14,6]⟩,
  ⟨9667, 7, [0,1,7,6,8,13,10]⟩,
  ⟨638, 7, [1,2,3,4,5,6,9]⟩,
  ⟨37602, 7, [1,9,12,15,7,6,5]⟩,
  ⟨40204, 7, [2,3,10,11,8,15,12]⟩,
  ⟨34040, 7, [3,4,5,6,7,15,10]⟩,
  ⟨44312, 7, [3,4,11,8,13,10,15]⟩,
  ⟨25568, 7, [5,6,7,13,8,14,9]⟩,
  ⟨11744, 7, [5,6,7,13,8,10,11]⟩,
  ⟨18823, 7, [0,1,2,7,8,11,14]⟩,
  ⟨3847, 7, [0,1,2,8,9,10,11]⟩,
  ⟨15388, 7, [2,3,4,10,11,12,13]⟩,
  ⟨56344, 7, [3,4,11,12,14,15,10]⟩,
  ⟨8503, 7, [0,1,2,8,13,5,4]⟩,
  ⟨8507, 7, [0,1,8,13,5,4,3]⟩,
  ⟨2365, 7, [0,8,11,3,2,4,5]⟩,
  ⟨25537, 7, [0,7,6,8,13,14,9]⟩,
  ⟨23062, 7, [1,2,9,12,4,14,11]⟩,
  ⟨11372, 7, [2,3,10,11,13,5,6]⟩,
  ⟨4763, 7, [0,1,7,9,12,4,3]⟩,
  ⟨2843, 7, [0,1,8,9,11,3,4]⟩,
  ⟨18635, 7, [0,1,7,6,14,11,3]⟩,
  ⟨37021, 7, [0,7,15,12,4,3,2]⟩,
  ⟨2521, 7, [0,7,6,8,11,3,4]⟩,
  ⟨3854, 7, [1,2,3,9,10,11,8]⟩,
  ⟨17020, 7, [2,3,4,5,6,14,9]⟩,
  ⟨54852, 7, [2,10,15,12,9,14,6]⟩,
  ⟨31280, 7, [4,5,12,9,13,14,11]⟩,
  ⟨4383, 7, [0,1,2,3,4,8,12]⟩,
  ⟨239, 7, [0,1,2,3,7,6,5]⟩,
  ⟨6671, 7, [0,1,2,3,9,11,12]⟩,
  ⟨38659, 7, [0,1,8,9,12,15,10]⟩,
  ⟨46595, 7, [0,1,9,12,15,10,13]⟩,
  ⟨10541, 7, [0,8,11,3,2,13,5]⟩,
  ⟨33997, 7, [0,7,6,15,10,2,3]⟩,
  ⟨2545, 7, [0,7,6,5,4,8,11]⟩,
  ⟨16958, 7, [1,2,3,4,5,9,14]⟩,
  ⟨26210, 7, [1,9,14,6,5,13,10]⟩,
  ⟨53464, 7, [3,4,12,15,7,6,14]⟩,
  ⟨30832, 7, [4,5,6,12,13,14,11]⟩,
  ⟨31024, 7, [4,5,12,13,8,11,14]⟩,
  ⟨8495, 7, [0,1,2,3,8,13,5]⟩,
  ⟨18575, 7, [0,1,2,3,7,11,14]⟩,
  ⟨37015, 7, [0,1,2,7,15,12,4]⟩,
  ⟨18759, 7, [0,1,2,8,11,14,6]⟩,
  ⟨18971, 7, [0,1,9,14,11,3,4]⟩,
  ⟨10539, 7, [0,1,8,11,3,13,5]⟩,
  ⟨18763, 7, [0,1,8,11,3,14,6]⟩,
  ⟨34499, 7, [0,1,7,6,9,15,10]⟩,
  ⟨25411, 7, [0,1,8,9,13,14,6]⟩,
  ⟨46339, 7, [0,1,8,13,10,15,12]⟩,
  ⟨8509, 7, [0,8,13,5,4,3,2]⟩,
  ⟨33949, 7, [0,7,15,10,2,3,4]⟩,
  ⟨9517, 7, [0,8,13,5,10,2,3]⟩,
  ⟨10609, 7, [0,8,11,13,5,4,6]⟩,
  ⟨18801, 7, [0,8,11,14,6,5,4]⟩,
  ⟨21201, 7, [0,7,6,14,9,12,4]⟩,
  ⟨37601, 7, [0,7,6,5,15,12,9]⟩,
  ⟨45473, 7, [0,7,8,13,5,15,12]⟩,
  ⟨55937, 7, [0,7,15,12,9,14,11]⟩,
  ⟨16990, 7, [1,2,3,4,9,14,6]⟩,
  ⟨2846, 7, [1,2,3,4,9,11,8]⟩,
  ⟨9326, 7, [1,2,3,10,13,5,6]⟩,
  ⟨33998, 7, [1,2,3,10,15,7,6]⟩,
  ⟨4726, 7, [1,2,9,12,4,5,6]⟩,
  ⟨37526, 7, [1,2,9,12,4,15,7]⟩,
  ⟨13846, 7, [1,2,9,10,12,4,13]⟩,
  ⟨50822, 7, [1,2,9,10,14,15,7]⟩,
  ⟨19002, 7, [1,9,14,11,3,4,5]⟩,
  ⟨21050, 7, [1,9,12,4,3,5,14]⟩,
  ⟨27692, 7, [2,3,10,11,13,5,14]⟩,
  ⟨38004, 7, [2,10,15,12,4,5,6]⟩,
  ⟨11384, 7, [3,4,5,6,11,13,10]⟩,
  ⟨42168, 7, [3,4,5,13,10,15,7]⟩,
  ⟨10736, 7, [4,5,6,7,13,8,11]⟩,
  ⟨255, 8, [0,1,2,3,4,5,6,7]⟩,
  ⟨32513, 8, [0,8,11,13,10,14,9,12]⟩,
  ⟨36126, 8, [1,2,3,4,10,11,8,15]⟩,
  ⟨62176, 8, [5,6,7,13,14,9,12,15]⟩,
  ⟨36321, 8, [0,7,6,5,8,11,15,10]⟩,
  ⟨53775, 8, [0,1,2,3,9,12,14,15]⟩,
  ⟨13110, 8, [1,2,9,12,4,5,13,8]⟩,
  ⟨27852, 8, [2,3,10,11,13,14,6,7]⟩,
  ⟨40504, 8, [3,4,5,11,12,9,15,10]⟩,
  ⟨24953, 8, [0,8,13,5,4,3,6,14]⟩,
  ⟨37841, 8, [0,7,6,8,15,12,4,9]⟩,
  ⟨25031, 8, [0,1,2,7,6,8,13,14]⟩,
  ⟨20070, 8, [1,2,9,10,14,6,5,11]⟩,
  ⟨42151, 8, [0,1,2,7,10,13,5,15]⟩,
  ⟨18873, 8, [0,7,8,11,3,4,5,14]⟩,
  ⟨19162, 8, [1,9,14,6,7,11,3,4]⟩,
  ⟨15886, 8, [1,2,3,9,10,11,12,13]⟩,
  ⟨62672, 8, [4,12,15,7,6,10,13,14]⟩,
  ⟨9657, 8, [0,7,8,13,5,4,3,10]⟩,
  ⟨58470, 8, [1,2,10,13,5,6,14,15]⟩,
  ⟨7047, 8, [0,1,2,7,8,9,11,12]⟩,
  ⟨4350, 8, [1,2,3,4,5,6,7,12]⟩,
  ⟨65534, 15, [1,2,3,4,5,6,7,9,10,11,8,12,13,14,15]⟩,
  ⟨65533, 15, [0,7,6,5,4,3,2,8,10,11,12,9,13,14,15]⟩,
  ⟨65531, 15, [0,1,7,6,5,4,3,8,9,11,12,13,10,14,15]⟩,
  ⟨65527, 15, [0,1,2,7,6,5,4,8,9,10,11,12,13,14,15]⟩,
  ⟨65519, 15, [0,1,2,3,7,6,5,8,9,10,11,12,13,14,15]⟩,
  ⟨65503, 15, [0,1,2,3,4,7,6,8,9,10,11,12,13,14,15]⟩,
  ⟨65471, 15, [0,1,2,3,4,5,7,8,9,10,11,12,13,14,15]⟩,
  ⟨65407, 15, [0,1,2,3,4,5,6,8,9,10,11,12,13,14,15]⟩,
  ⟨65279, 15, [0,1,2,3,4,5,6,7,9,10,11,12,13,14,15]⟩,
  ⟨65023, 15, [0,1,2,3,4,5,6,7,8,10,11,12,13,14,15]⟩,
  ⟨64511, 15, [0,1,2,3,4,5,6,7,8,9,11,12,13,14,15]⟩,
  ⟨63487, 15, [0,1,2,3,4,5,6,7,8,9,10,12,13,14,15]⟩,
  ⟨61439, 15, [0,1,2,3,4,5,6,7,8,9,10,11,13,14,15]⟩,
  ⟨57343, 15, [0,1,2,3,4,5,6,7,8,9,10,11,12,14,15]⟩,
  ⟨49151, 15, [0,1,2,3,4,5,6,7,8,9,10,11,12,13,15]⟩,
  ⟨32767, 15, [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]⟩
]

theorem valid : P.all (validP G) = true := by decide

theorem coveredAll : ∀ q : Fin 6, exactBits q.val (descending 16) &&& combinedBits q.val P = exactBits q.val (descending 16) := by decide

theorem no_small_separator (S : Mark 16) (hS : ((List.finRange 16).filter S).length ≤ 5) :
    ∃ xs : List (V 16), xs.Nodup ∧
      xs.length > (16-((List.finRange 16).filter S).length+1)/2 ∧
      (∃ a : V 16, ∀ v ∈ xs, Reach G S a v) :=
  bitset_covered G P valid coveredAll S hS

def seeds : Mark 16 := fun v => v == 0 || v == 3

def forces : List (V 16 × V 16) := [(1,9),(2,10),(8,13),(10,15),(7,6),(11,14),(6,5),(4,12)]

theorem two_seed_power : ((List.finRange 16).filter seeds).length = 2 ∧
    Trace G (closedN G seeds) := by
  refine ⟨by decide, traceOK_sound G (closedN G seeds) forces ?_⟩
  decide

theorem cubic : ∀ v : V 16, ((List.finRange 16).filter (G v)).length = 3 := by decide

theorem symmetric : ∀ u v : V 16, G u v = G v u := by decide

theorem loopless : ∀ u : V 16, G u u = false := by decide

def separator : Mark 16 := fun v => [0,2,4,13,14,15].contains v.val

def part : V 16 → Nat := fun v => (#[99,0,99,1,99,2,2,2,1,0,3,1,0,99,99,99] : Array Nat)[v.val]!

theorem six_separator : ((List.finRange 16).filter separator).length = 6 ∧
    ∀ a : V 16, separator a = false → ∃ xs : List (V 16), xs.length ≤ (16-6+1)/2 ∧
      (∀ v, Reach G separator a v → v ∈ xs) := by
  refine ⟨by decide,partition_sound G separator part ((16-6+1)/2) ?_⟩
  decide

#print axioms six_separator

#print axioms no_small_separator
#print axioms two_seed_power
#print axioms cubic
#print axioms symmetric
#print axioms loopless

end G16


namespace G20

def G : Adj 20 := gpAdj 10 2

def P : List (Pattern 20) := [
  ⟨511, 9, [0,1,2,3,4,5,6,7,8]⟩,
  ⟨589313, 9, [0,9,10,12,14,19,11,13,15]⟩,
  ⟨985862, 9, [1,2,11,19,9,8,17,18,16]⟩,
  ⟨508984, 9, [3,4,5,14,15,16,17,18,10]⟩,
  ⟨341196, 9, [2,3,12,10,13,18,16,6,7]⟩,
  ⟨666352, 9, [4,5,6,7,17,19,9,11,13]⟩,
  ⟨415107, 9, [0,1,10,12,14,18,8,7,17]⟩,
  ⟨120934, 9, [1,2,11,12,14,16,6,5,15]⟩,
  ⟨369505, 9, [0,9,8,18,16,6,5,15,13]⟩,
  ⟨700446, 9, [1,2,3,4,12,13,15,17,19]⟩,
  ⟨92699, 9, [0,1,9,11,13,3,4,14,16]⟩,
  ⟨611280, 9, [4,14,12,16,6,7,8,9,19]⟩,
  ⟨691395, 9, [0,1,10,11,19,17,7,6,15]⟩,
  ⟨268092, 9, [2,3,4,5,12,10,18,8,9]⟩,
  ⟨174508, 9, [2,3,13,11,15,5,17,7,8]⟩,
  ⟨306227, 9, [0,1,10,11,13,15,5,4,18]⟩,
  ⟨677389, 9, [0,9,10,12,2,3,14,19,17]⟩,
  ⟨878872, 9, [3,4,13,11,14,16,18,8,19]⟩,
  ⟨853603, 9, [0,1,9,10,18,16,6,5,19]⟩,
  ⟨192944, 9, [4,5,14,12,15,13,17,7,8]⟩,
  ⟨42767, 9, [0,1,2,3,9,8,10,13,15]⟩,
  ⟨1040576, 9, [6,7,16,14,17,15,13,18,19]⟩,
  ⟨810006, 9, [1,2,11,12,10,14,4,18,19]⟩,
  ⟨535498, 9, [1,11,13,3,19,9,8,7,6]⟩,
  ⟨689016, 9, [3,4,5,6,15,17,19,9,8]⟩,
  ⟨497536, 9, [7,8,9,17,15,18,10,12,16]⟩,
  ⟨87157, 9, [0,10,12,2,14,4,5,6,16]⟩,
  ⟨688807, 9, [0,1,2,9,19,17,7,15,5]⟩,
  ⟨348431, 9, [0,1,2,3,12,14,16,18,8]⟩,
  ⟨213214, 9, [1,2,3,4,14,16,6,7,17]⟩,
  ⟨195596, 9, [2,3,12,10,13,11,14,15,17]⟩,
  ⟨921056, 9, [5,6,7,8,17,18,10,19,11]⟩,
  ⟨15239, 9, [0,1,2,9,8,7,11,12,13]⟩,
  ⟨29944, 9, [3,4,5,6,7,13,14,12,10]⟩,
  ⟨345009, 9, [0,9,8,7,18,16,14,4,5]⟩,
  ⟨567837, 9, [0,9,19,11,13,3,2,4,15]⟩,
  ⟨239722, 9, [1,11,13,3,15,5,6,16,17]⟩,
  ⟨928779, 9, [0,1,10,11,13,3,18,19,17]⟩,
  ⟨214977, 9, [0,9,8,7,6,10,16,14,17]⟩,
  ⟨360700, 9, [2,3,4,5,6,7,15,16,18]⟩,
  ⟨54835, 9, [0,1,9,10,12,14,4,5,15]⟩,
  ⟨335171, 9, [0,1,10,11,12,18,8,16,6]⟩,
  ⟨661566, 9, [1,2,3,4,5,11,12,19,17]⟩,
  ⟨568114, 9, [1,11,13,15,5,4,19,9,8]⟩,
  ⟨743648, 9, [5,6,7,16,14,12,17,19,11]⟩,
  ⟨434648, 9, [3,4,13,15,17,7,6,8,18]⟩,
  ⟨792516, 9, [2,12,10,18,8,7,6,9,19]⟩,
  ⟨1037056, 9, [8,9,18,16,14,12,19,17,15]⟩,
  ⟨61550, 9, [1,2,3,12,13,14,15,5,6]⟩,
  ⟨373872, 9, [4,5,6,15,13,16,18,10,12]⟩,
  ⟨265759, 9, [0,1,2,3,4,9,10,11,18]⟩,
  ⟨620551, 9, [0,1,2,11,12,13,14,16,19]⟩,
  ⟨1017217, 9, [0,10,18,8,7,16,17,15,19]⟩,
  ⟨353310, 9, [1,2,3,4,13,14,16,18,10]⟩,
  ⟨38881, 9, [0,9,8,7,6,5,10,12,15]⟩,
  ⟨108774, 9, [1,2,11,13,15,5,6,7,16]⟩,
  ⟨928521, 9, [0,9,8,18,19,11,13,3,17]⟩,
  ⟨869969, 9, [0,9,10,18,16,6,14,4,19]⟩,
  ⟨280560, 9, [4,5,6,7,8,9,14,18,10]⟩,
  ⟨660167, 9, [0,1,2,9,12,19,17,7,6]⟩,
  ⟨706611, 9, [0,1,11,19,17,15,5,4,14]⟩,
  ⟨96316, 9, [2,3,4,5,12,13,11,14,16]⟩,
  ⟨697001, 9, [0,9,19,17,7,15,5,13,3]⟩,
  ⟨548614, 9, [1,2,11,12,10,14,19,9,8]⟩,
  ⟨355335, 9, [0,1,2,10,11,13,18,16,14]⟩,
  ⟨396227, 9, [0,1,9,8,7,6,11,17,18]⟩,
  ⟨169148, 9, [2,3,4,5,12,10,15,17,7]⟩,
  ⟨292121, 9, [0,10,12,14,4,3,13,18,8]⟩,
  ⟨378081, 9, [0,10,18,16,6,5,7,14,15]⟩,
  ⟨671489, 9, [0,9,8,10,12,19,11,13,17]⟩,
  ⟨125144, 9, [3,4,13,11,14,15,16,6,7]⟩,
  ⟨533055, 9, [0,1,2,3,4,5,9,13,19]⟩,
  ⟨707248, 9, [4,5,14,15,17,7,19,9,11]⟩,
  ⟨178374, 9, [1,2,11,12,13,15,17,7,6]⟩,
  ⟨343308, 9, [2,3,12,10,13,11,18,8,16]⟩,
  ⟨205304, 9, [3,4,5,6,7,8,13,16,17]⟩,
  ⟨6943, 9, [0,1,2,3,4,9,8,11,12]⟩,
  ⟨708724, 9, [2,12,14,4,5,6,15,17,19]⟩,
  ⟨639968, 9, [5,6,7,8,9,15,16,14,19]⟩,
  ⟨608287, 9, [0,1,2,3,4,11,14,16,19]⟩,
  ⟨694019, 9, [0,1,9,8,10,12,19,17,15]⟩,
  ⟨464577, 9, [0,9,10,12,18,16,6,7,17]⟩,
  ⟨696494, 9, [1,2,3,13,15,5,17,7,19]⟩,
  ⟨283124, 9, [2,12,14,4,5,6,7,8,18]⟩,
  ⟨873264, 9, [4,5,14,12,16,18,8,9,19]⟩,
  ⟨857985, 9, [0,9,8,7,10,12,18,16,19]⟩,
  ⟨217548, 9, [2,3,12,14,16,6,7,8,17]⟩,
  ⟨1024352, 9, [5,6,15,13,16,17,18,8,19]⟩,
  ⟨556058, 9, [1,11,13,3,4,14,12,10,19]⟩,
  ⟨665991, 9, [0,1,2,11,13,19,17,7,8]⟩,
  ⟨43243, 9, [0,1,11,13,3,15,5,6,7]⟩,
  ⟨349461, 9, [0,10,12,2,14,4,16,18,8]⟩,
  ⟨294150, 9, [1,2,11,12,10,13,14,18,8]⟩,
  ⟨1018050, 9, [1,11,19,17,7,6,15,16,18]⟩,
  ⟨831234, 9, [1,11,13,15,19,9,8,18,10]⟩,
  ⟨512176, 9, [4,5,14,12,15,16,17,7,18]⟩,
  ⟨677395, 9, [0,1,9,10,12,14,4,19,17]⟩,
  ⟨859653, 9, [0,9,10,12,2,18,16,19,11]⟩,
  ⟨789473, 9, [0,9,8,7,6,5,18,19,11]⟩,
  ⟨190584, 9, [3,4,5,6,13,11,14,15,17]⟩,
  ⟨47159, 9, [0,1,2,11,12,13,15,5,4]⟩,
  ⟨344924, 9, [2,3,4,14,16,6,18,8,9]⟩,
  ⟨175875, 9, [0,1,9,8,10,11,13,15,17]⟩,
  ⟨571500, 9, [2,3,12,13,11,15,5,6,19]⟩,
  ⟨787343, 9, [0,1,2,3,9,8,7,18,19]⟩,
  ⟨809998, 9, [1,2,3,11,12,10,14,18,19]⟩,
  ⟨502146, 9, [1,11,13,15,17,7,8,18,16]⟩,
  ⟨415680, 9, [6,7,8,9,17,18,10,12,14]⟩,
  ⟨682524, 9, [2,3,4,13,11,14,19,9,17]⟩,
  ⟨119032, 9, [3,4,5,6,7,14,12,15,16]⟩,
  ⟨58399, 9, [0,1,2,3,4,10,13,14,15]⟩,
  ⟨830337, 9, [0,9,8,7,18,19,11,13,15]⟩,
  ⟨94735, 9, [0,1,2,3,9,12,13,14,16]⟩,
  ⟨329063, 9, [0,1,2,10,18,8,16,6,5]⟩,
  ⟨690630, 9, [1,2,11,19,17,7,6,8,15]⟩,
  ⟨479444, 9, [2,12,14,4,16,6,7,17,18]⟩,
  ⟨530205, 9, [0,9,8,10,12,2,3,4,19]⟩,
  ⟨690017, 9, [0,9,8,10,19,17,15,5,6]⟩,
  ⟨583920, 9, [4,5,6,7,14,15,13,11,19]⟩,
  ⟨2687, 9, [0,1,2,3,4,5,6,9,11]⟩,
  ⟨285447, 9, [0,1,2,9,8,11,12,14,18]⟩,
  ⟨278027, 9, [0,1,9,10,11,12,13,3,18]⟩,
  ⟨951745, 9, [0,10,18,8,7,6,17,15,19]⟩,
  ⟨731340, 9, [2,3,13,11,19,17,7,6,16]⟩,
  ⟨793987, 9, [0,1,10,11,12,18,8,7,19]⟩,
  ⟨698538, 9, [1,11,13,3,15,5,17,7,19]⟩,
  ⟨355096, 9, [3,4,13,11,14,16,18,8,9]⟩,
  ⟨762336, 9, [5,6,7,8,15,13,16,17,19]⟩,
  ⟨388192, 9, [5,6,15,13,11,16,14,18,10]⟩,
  ⟨536327, 9, [0,1,2,9,8,10,11,13,19]⟩,
  ⟨300093, 9, [0,10,12,2,3,4,5,15,18]⟩,
  ⟨525305, 9, [0,9,8,7,6,5,4,3,19]⟩,
  ⟨862986, 9, [1,11,13,3,19,9,8,18,16]⟩,
  ⟨1016624, 9, [4,5,15,17,19,9,8,18,16]⟩,
  ⟨460768, 9, [5,6,7,8,9,16,17,18,10]⟩,
  ⟨567327, 9, [0,1,2,3,4,11,13,15,19]⟩,
  ⟨164751, 9, [0,1,2,3,9,8,7,17,15]⟩,
  ⟨29758, 9, [1,2,3,4,5,12,10,13,14]⟩,
  ⟨341262, 9, [1,2,3,12,10,13,18,8,16]⟩,
  ⟨867334, 9, [1,2,11,12,10,13,18,16,19]⟩,
  ⟨249964, 9, [2,3,12,14,16,6,5,15,17]⟩,
  ⟨218576, 9, [4,14,12,10,16,6,7,8,17]⟩,
  ⟨286215, 9, [0,1,2,9,10,11,12,14,18]⟩,
  ⟨696859, 9, [0,1,9,19,17,15,13,3,4]⟩,
  ⟨691363, 9, [0,1,10,11,19,17,7,15,5]⟩,
  ⟨16141, 9, [0,9,8,10,12,2,3,13,11]⟩,
  ⟨62577, 9, [0,10,12,14,4,5,6,15,13]⟩,
  ⟨98812, 9, [2,3,4,5,6,7,8,15,16]⟩,
  ⟨721635, 9, [0,1,9,19,17,7,6,5,16]⟩,
  ⟨345657, 9, [0,9,10,18,16,14,4,3,5]⟩,
  ⟨691137, 9, [0,9,8,7,6,17,15,19,11]⟩,
  ⟨855938, 9, [1,11,19,9,8,7,18,10,16]⟩,
  ⟨20727, 9, [0,1,2,12,14,4,5,6,7]⟩,
  ⟨10491, 9, [0,1,11,13,3,4,5,6,7]⟩,
  ⟨344859, 9, [0,1,9,8,18,16,14,4,3]⟩,
  ⟨1023, 10, [0,1,2,3,4,5,6,7,8,9]⟩,
  ⟨261123, 10, [0,1,10,11,12,13,14,15,16,17]⟩,
  ⟨801852, 10, [2,3,4,5,12,10,13,11,18,19]⟩,
  ⟨1033152, 10, [6,7,8,9,16,14,17,15,18,19]⟩,
  ⟨794051, 10, [0,1,10,11,12,18,8,7,6,19]⟩,
  ⟨507966, 10, [1,2,3,4,5,14,15,16,17,18]⟩,
  ⟨178060, 10, [2,3,12,10,13,15,17,7,8,9]⟩,
  ⟨617049, 10, [0,9,19,11,13,3,4,14,16,6]⟩,
  ⟨349797, 10, [0,9,10,12,2,14,16,6,5,18]⟩,
  ⟨698982, 10, [1,2,11,13,15,5,6,17,19,9]⟩,
  ⟨435633, 10, [0,10,18,8,7,17,15,5,4,13]⟩,
  ⟨613254, 10, [1,2,11,12,14,16,19,9,8,7]⟩,
  ⟨354714, 10, [1,11,13,3,4,14,16,18,8,7]⟩,
  ⟨693817, 10, [0,9,10,12,19,17,15,5,4,3]⟩,
  ⟨698840, 10, [3,4,13,11,15,17,7,6,8,19]⟩,
  ⟨127460, 10, [2,12,14,16,6,5,7,8,15,13]⟩,
  ⟨275999, 10, [0,1,2,3,4,9,10,12,13,18]⟩,
  ⟨345571, 10, [0,1,10,18,8,7,6,5,16,14]⟩,
  ⟨694814, 10, [1,2,3,4,11,12,19,9,17,15]⟩,
  ⟨87516, 10, [2,3,4,12,10,14,16,6,7,8]⟩,
  ⟨649784, 10, [3,4,5,13,11,14,15,16,19,9]⟩,
  ⟨41903, 10, [0,1,2,3,9,8,7,13,15,5]⟩,
  ⟨1048574, 19, [1,2,3,4,5,6,7,8,9,11,12,10,13,14,15,16,17,18,19]⟩,
  ⟨1048573, 19, [0,9,8,7,6,5,4,3,2,10,12,13,11,14,15,16,17,18,19]⟩,
  ⟨1048571, 19, [0,1,9,8,7,6,5,4,3,10,11,12,13,14,15,16,17,18,19]⟩,
  ⟨1048567, 19, [0,1,2,9,8,7,6,5,4,10,11,12,13,14,15,16,17,18,19]⟩,
  ⟨1048559, 19, [0,1,2,3,9,8,7,6,5,10,11,12,13,14,15,16,17,18,19]⟩,
  ⟨1048543, 19, [0,1,2,3,4,9,8,7,6,10,11,12,13,14,15,16,17,18,19]⟩,
  ⟨1048511, 19, [0,1,2,3,4,5,9,8,7,10,11,12,13,14,15,16,17,18,19]⟩,
  ⟨1048447, 19, [0,1,2,3,4,5,6,9,8,10,11,12,13,14,15,16,17,18,19]⟩,
  ⟨1048319, 19, [0,1,2,3,4,5,6,7,9,10,11,12,13,14,15,16,17,18,19]⟩,
  ⟨1048063, 19, [0,1,2,3,4,5,6,7,8,10,11,12,13,14,15,16,17,18,19]⟩,
  ⟨1047551, 19, [0,1,2,3,4,5,6,7,8,9,11,12,13,14,15,16,17,18,19]⟩,
  ⟨1046527, 19, [0,1,2,3,4,5,6,7,8,9,10,12,13,14,15,16,17,18,19]⟩,
  ⟨1044479, 19, [0,1,2,3,4,5,6,7,8,9,10,11,13,14,15,16,17,18,19]⟩,
  ⟨1040383, 19, [0,1,2,3,4,5,6,7,8,9,10,11,12,14,15,16,17,18,19]⟩,
  ⟨1032191, 19, [0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,16,17,18,19]⟩,
  ⟨1015807, 19, [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,17,18,19]⟩,
  ⟨983039, 19, [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,18,19]⟩,
  ⟨917503, 19, [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,19]⟩,
  ⟨786431, 19, [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,19]⟩,
  ⟨524287, 19, [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18]⟩
]

theorem valid : P.all (validP G) = true := by decide

theorem coveredAll : ∀ q : Fin 6, exactBits q.val (descending 20) &&& combinedBits q.val P = exactBits q.val (descending 20) := by decide

theorem no_small_separator (S : Mark 20) (hS : ((List.finRange 20).filter S).length ≤ 5) :
    ∃ xs : List (V 20), xs.Nodup ∧
      xs.length > (20-((List.finRange 20).filter S).length+1)/2 ∧
      (∃ a : V 20, ∀ v ∈ xs, Reach G S a v) :=
  bitset_covered G P valid coveredAll S hS

def seeds : Mark 20 := fun v => v == 0 || v == 3

def forces : List (V 20 × V 20) := [(1,11),(2,12),(10,18),(11,19),(9,8),(8,7),(12,14),(4,5),(13,15),(5,6),(6,16),(7,17)]

theorem two_seed_power : ((List.finRange 20).filter seeds).length = 2 ∧
    Trace G (closedN G seeds) := by
  refine ⟨by decide, traceOK_sound G (closedN G seeds) forces ?_⟩
  decide

theorem cubic : ∀ v : V 20, ((List.finRange 20).filter (G v)).length = 3 := by decide

theorem symmetric : ∀ u v : V 20, G u v = G v u := by decide

theorem loopless : ∀ u : V 20, G u u = false := by decide

def separator : Mark 20 := fun v => [0,1,3,5,6,8].contains v.val

def part : V 20 → Nat := fun v => (#[99,99,0,99,0,99,99,1,99,1,0,1,0,1,0,1,0,1,0,1] : Array Nat)[v.val]!

theorem six_separator : ((List.finRange 20).filter separator).length = 6 ∧
    ∀ a : V 20, separator a = false → ∃ xs : List (V 20), xs.length ≤ (20-6+1)/2 ∧
      (∀ v, Reach G separator a v → v ∈ xs) := by
  refine ⟨by decide,partition_sound G separator part ((20-6+1)/2) ?_⟩
  decide

#print axioms six_separator

#print axioms no_small_separator
#print axioms two_seed_power
#print axioms cubic
#print axioms symmetric
#print axioms loopless

end G20

#print axioms filtered_pair_mem
#print axioms bitset_covered
#print axioms required_bit
#print axioms allBits_sound
#print axioms traceOK_sound

end GPWitness115
