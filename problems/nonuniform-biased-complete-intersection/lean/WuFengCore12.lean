import Std

/-! Literal finite subset model for the shifted-core witness lemma.
A set on [n] is a Boolean function, false at every index >= n. The
cardinality below counts actual indices 0,...,n-1, not a postulated rank. -/
namespace WuFengCore12

abbrev Bits := Nat → Bool

def bit (b : Bool) : Nat := if b then 1 else 0

def card : Nat → Bits → Nat
  | 0, _ => 0
  | n+1, s => card n s + bit (s n)

def Inside (n : Nat) (s : Bits) : Prop := ∀ i, n ≤ i → s i = false

def union (s t : Bits) : Bits := fun i => s i || t i

def inter (s t : Bits) : Bits := fun i => s i && t i

def put (s : Bits) (i : Nat) (b : Bool) : Bits := fun j => if j=i then b else s j

def move (s : Bits) (i j : Nat) : Bits := put (put s j false) i true

def tail (m : Nat) (s : Bits) : Bits := fun j => decide (m ≤ j) && s j

def Shifted (n : Nat) (F : Bits → Prop) : Prop :=
  ∀ s i j, F s → i < j → j < n → s i = false → s j = true → F (move s i j)

def KUnion (n k : Nat) (F : Bits → Prop) : Prop :=
  ∀ s t, F s → F t → card n (union s t) ≤ k

theorem card_congr (n : Nat) (s t : Bits) (h : ∀ i, i<n → s i=t i) :
    card n s = card n t := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [card]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem card_mono (n : Nat) (s t : Bits)
    (h : ∀ i, i<n → s i=true → t i=true) : card n s ≤ card n t := by
  induction n with
  | zero => simp [card]
  | succ n ih =>
    simp only [card]
    have hp := ih (fun i hi => h i (by omega))
    have hq : bit (s n) ≤ bit (t n) := by
      cases hs : s n with
      | false => simp [bit]
      | true => rw [h n (by omega) hs]; decide
    omega

theorem card_prefix (n m : Nat) (hm : m≤n) (s : Bits)
    (h : ∀ i, i<m → s i=true) : m≤card n s := by
  induction n generalizing m with
  | zero => simp [card] at *; omega
  | succ n ih =>
    by_cases hmn : m≤n
    · have hp := ih m hmn h
      simp [card]; omega
    · have he : m=n+1 := by omega
      subst m
      have hp := ih n (by omega) (fun i hi => h i (by omega))
      simp [card, h n (by omega), bit]; omega

theorem card_put (n : Nat) (s : Bits) (i : Nat) (b : Bool) (hi : i<n) :
    card n (put s i b) + bit (s i) = card n s + bit b := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [card]
    by_cases he : i=n
    · subst i
      have h := card_congr n (put s n b) s (by intro j hj; simp [put, show j≠n by omega])
      rw [h]; simp [put]; omega
    · have hi' : i<n := by omega
      have hp := ih hi'
      simp [put, show n≠i by omega]; omega

theorem card_put_add (n : Nat) (s : Bits) (i : Nat) (hi : i<n) (hs : s i=false) :
    card n (put s i true) = card n s+1 := by
  have h := card_put n s i true hi
  simpa [bit, hs] using h

theorem card_put_remove (n : Nat) (s : Bits) (i : Nat) (hi : i<n) (hs : s i=true) :
    card n (put s i false)+1 = card n s := by
  have h := card_put n s i false hi
  simpa [bit, hs] using h

theorem card_union_self (n : Nat) (s : Bits) : card n (union s s)=card n s := by
  apply card_congr; intro i _; simp [union]

/-- One shift does not decrease union cardinality when the receiving
core coordinate is missing from BOTH old sets. -/
theorem shift_union_nondecreasing (n : Nat) (e d : Bits) (i j : Nat)
    (hij : i<j) (hjn : j<n) (hei : e i=false) (hdi : d i=false) (hdj : d j=true) :
    card n (union e d) ≤ card n (union e (move d i j)) := by
  let u := union e d
  have hui : u i=false := by simp [u, union, hei, hdi]
  have huj : u j=true := by simp [u, union, hdj]
  have heq : union e (move d i j) = put (put u j (e j)) i true := by
    funext x
    by_cases hx : x=i
    · subst x; simp [union, move, put]
    · by_cases hy : x=j
      · subst x; simp [union, move, put, hx]
      · simp [union, move, put, u, hx, hy]
  rw [heq]
  have hkeep : put u j (e j) i=false := by simp [put, show i≠j by omega, hui]
  rw [card_put_add n _ _ (by omega : i<n) hkeep]
  have h := card_put n u j (e j) hjn
  rw [huj] at h
  simp [bit] at h
  change card n u ≤ card n (put u j (e j))+1
  omega

/-- A tail-to-core move strictly lowers the number of selected tail
coordinates. The tail cardinality is an explicit natural measure. -/
theorem tail_move_decreases (n m : Nat) (d : Bits) (i j : Nat)
    (hi : i<m) (hj : m≤j) (hjn : j<n) (hdj : d j=true) :
    card n (tail m (move d i j))+1 = card n (tail m d) := by
  have heq : tail m (move d i j) = put (tail m d) j false := by
    funext x
    by_cases hx : x=i
    · subst x; simp [tail, move, put, show ¬m≤i by omega, show i≠j by omega]
    · by_cases hy : x=j
      · subst x; simp [tail, move, put, hx]
      · simp [tail, move, put, hx, hy]
  rw [heq]
  exact card_put_remove n _ _ hjn (by simp [tail, hj, hdj])

/-- All-order core-witness theorem, in the exact Boolean subset model.
A shifted family of k-union sets has every incompatibility witnessed
inside the first k+1 coordinates. No maximality premise is needed for
this transport lemma; maximality is used separately in the manuscript. -/
theorem witness_to_core (n k : Nat) (hn : k+1≤n) (F : Bits → Prop)
    (hvalid : ∀ d, F d → Inside n d) (hshift : Shifted n F)
    (hunion : KUnion n k F) (e d : Bits) (hd : F d)
    (hbad : k<card n (union e d)) :
    ∃ c, F c ∧ Inside (k+1) c ∧ k<card n (union e c) := by
  classical
  induction hmeasure : card n (tail (k+1) d) using Nat.strongRecOn generalizing d with
  | ind measure ih =>
    by_cases hcore : Inside (k+1) d
    · exact ⟨d,hd,hcore,hbad⟩
    · have hjex : ∃ j, k+1≤j ∧ d j=true := by
        unfold Inside at hcore
        rw [Classical.not_forall] at hcore
        obtain ⟨j,hj⟩ := hcore
        have hlow : k+1≤j := by
          by_cases h : k+1≤j
          · exact h
          · exact False.elim (hj (fun h' => False.elim (h h')))
        have htrue : d j=true := by cases he : d j <;> simp_all
        exact ⟨j,hlow,htrue⟩
      obtain ⟨j,hj,hdj⟩ := hjex
      have hjn : j<n := by
        apply Classical.byContradiction
        intro h
        have hf := hvalid d hd j (by omega)
        simp [hdj] at hf
      have hex : ∃ i, i<k+1 ∧ d i=false := by
        apply Classical.byContradiction
        intro h
        have hall : ∀ i, i<k+1 → d i=true := by
          intro i hi
          cases he : d i with
          | false => exact False.elim (h ⟨i,hi,he⟩)
          | true => rfl
        have hc := card_prefix n (k+1) hn d hall
        have hbound := hunion d d hd hd
        rw [card_union_self] at hbound
        omega
      by_cases hgap : ∃ i, i<k+1 ∧ e i=false ∧ d i=false
      · obtain ⟨i,hi,hei,hdi⟩ := hgap
        have hnext := hshift d i j hd (by omega) hjn hdi hdj
        have hsize := shift_union_nondecreasing n e d i j (by omega) hjn hei hdi hdj
        have htail := tail_move_decreases n (k+1) d i j hi hj hjn hdj
        exact ih (card n (tail (k+1) (move d i j))) (by omega) (move d i j) hnext (by omega) rfl
      · obtain ⟨i,hi,hdi⟩ := hex
        have hnext := hshift d i j hd (by omega) hjn hdi hdj
        have hall : ∀ x, x<k+1 → union e (move d i j) x=true := by
          intro x hx
          by_cases hxi : x=i
          · subst x; simp [union, move, put]
          · have hxj : x≠j := by omega
            have hold : union e d x=true := by
              cases he : e x <;> cases hf : d x <;> simp_all [union]
            simpa [union, move, put, hxi, hxj] using hold
        have hsize := card_prefix n (k+1) hn (union e (move d i j)) hall
        have htail := tail_move_decreases n (k+1) d i j hi hj hjn hdj
        exact ih (card n (tail (k+1) (move d i j))) (by omega) (move d i j) hnext (by omega) rfl

/-- Restriction and relative complement in the first m indices. -/
def front (m : Nat) (s : Bits) : Bits := fun i => decide (i<m) && s i

def complement (m : Nat) (s : Bits) : Bits := fun i => decide (i<m) && !s i

def Subset (s t : Bits) : Prop := ∀ i, s i=true → t i=true

def Downward (F : Bits → Prop) : Prop := ∀ s t, F t → Subset s t → F s

def empty : Bits := fun _ => false

def FullCore (m : Nat) (s : Bits) : Prop := ∀ i, i<m → s i=true

def SelfDual (m : Nat) (C : Bits → Prop) : Prop :=
  ∀ s, Inside m s → (C s ↔ ¬ C (complement m s))

def Compatible (n k : Nat) (C : Bits → Prop) (s : Bits) : Prop :=
  ∀ t, C t → card n (union s t) ≤ k

def Maximal (n k : Nat) (F : Bits → Prop) : Prop :=
  ∀ s, Inside n s → card n s ≤ k → Compatible n k F s → F s

theorem card_le_n (n : Nat) (s : Bits) : card n s ≤ n := by
  induction n with
  | zero => simp [card]
  | succ n ih =>
    simp only [card]
    have hb : bit (s n) ≤ 1 := by cases s n <;> decide
    omega

theorem full_of_card_eq (n : Nat) (s : Bits) (h : card n s=n) : FullCore n s := by
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    have hbound := card_le_n n s
    simp only [card] at h
    have hb : s n=true := by cases he : s n <;> simp [bit,he] at h ⊢ <;> omega
    have hc : card n s=n := by simp [bit,hb] at h; omega
    intro i hi
    by_cases he : i=n
    · simpa [he] using hb
    · exact ih hc i (by omega)

theorem card_inside (n m : Nat) (hm : m≤n) (s : Bits) (hs : Inside m s) :
    card n s = card m s := by
  induction n with
  | zero =>
    have he : m=0 := by omega
    subst m
    rfl
  | succ n ih =>
    by_cases he : m=n+1
    · rw [he]
    · have hmn : m≤n := by omega
      simp [card,hs n hmn,bit,ih hmn]

theorem inside_front (m : Nat) (s : Bits) : Inside m (front m s) := by
  intro i hi; simp [front,show ¬i<m by omega]

theorem inside_complement (m : Nat) (s : Bits) : Inside m (complement m s) := by
  intro i hi; simp [complement,show ¬i<m by omega]

theorem inside_union (m : Nat) (s t : Bits) (hs : Inside m s) (ht : Inside m t) :
    Inside m (union s t) := by
  intro i hi; simp [union,hs i hi,ht i hi]

theorem card_union_le (n : Nat) (s t : Bits) :
    card n (union s t) ≤ card n s+card n t := by
  induction n with
  | zero => simp [card]
  | succ n ih =>
    simp only [card]
    have hb : bit (union s t n) ≤ bit (s n)+bit (t n) := by
      cases hs : s n <;> cases ht : t n <;> simp [union,bit,hs,ht]
    omega

theorem card_union_disjoint (n : Nat) (s t : Bits)
    (h : ∀ i, i<n → s i=true → t i=false) :
    card n (union s t) = card n s+card n t := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [card]
    have hpre := ih (fun i hi => h i (by omega))
    have hb : bit (union s t n) = bit (s n)+bit (t n) := by
      cases hs : s n with
      | false => simp [union,bit,hs]
      | true => simp [union,bit,hs,h n (by omega) hs]
    omega

theorem split_card (n m : Nat) (s : Bits) :
    card n s = card n (front m s)+card n (tail m s) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [card]
    have hb : bit (s n) = bit (front m s n)+bit (tail m s n) := by
      by_cases h : n<m
      · simp [front,tail,h,show ¬m≤n by omega,bit]
      · simp [front,tail,h,show m≤n by omega,bit]
    omega

theorem card_front_complement (n m : Nat) (hm : m≤n) (s : Bits) :
    card n (front m s)+card n (complement m s)=m := by
  rw [card_inside n m hm _ (inside_front m s),card_inside n m hm _ (inside_complement m s)]
  have he : ∀ j, j≤m → card j (front m s)+card j (complement m s)=j := by
    intro j
    induction j with
    | zero => intro _; rfl
    | succ j ih =>
      intro hj
      have hp := ih (by omega)
      simp only [card]
      have hb : bit (front m s j)+bit (complement m s j)=1 := by
        cases h : s j <;> simp [front,complement,show j<m by omega,h,bit]
      omega
  exact he m (by omega)

theorem card_empty (n : Nat) : card n empty=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [card,empty,bit,ih]

theorem union_empty (s : Bits) : union s empty=s := by
  funext i; simp [union,empty]

theorem subset_front (m : Nat) (s : Bits) : Subset (front m s) s := by
  intro i hi; simp [front] at hi; exact hi.2

theorem subset_union_left (s t : Bits) : Subset s (union s t) := by
  intro i hi; simp [union,hi]

theorem subset_union_right (s t : Bits) : Subset t (union s t) := by
  intro i hi; simp [union,hi]

theorem core_union_complement_full (m : Nat) (s : Bits) :
    FullCore m (union s (complement m s)) := by
  intro i hi; cases he : s i <;> simp [union,complement,hi,he]

/-- Compatibility with the core decides membership of every valid set
in a shifted inclusion-maximal k-union family. -/
theorem maximal_core_equiv (n k : Nat) (hn : k+1≤n) (F : Bits → Prop)
    (hvalid : ∀ d, F d → Inside n d) (hshift : Shifted n F)
    (hunion : KUnion n k F) (hmax : Maximal n k F) (hemp : F empty)
    (e : Bits) (he : Inside n e) :
    F e ↔ Compatible n k (fun c => F c ∧ Inside (k+1) c) e := by
  constructor
  · intro h c hc; exact hunion e c h hc.1
  · intro hc
    have hs := hc empty ⟨hemp,by intro i _; rfl⟩
    rw [union_empty] at hs
    apply hmax e he hs
    intro d hd
    by_cases h : card n (union e d)≤k
    · exact h
    · obtain ⟨c,hc1,hc2,hc3⟩ := witness_to_core n k hn F hvalid hshift hunion e d hd (by omega)
      have hgood := hc c ⟨hc1,hc2⟩
      omega

/-- A downward shifted maximal family has a self-dual core, with
complement taken relative to exactly k+1 coordinates. -/
theorem maximal_core_selfdual (n k : Nat) (hn : k+1≤n) (F : Bits → Prop)
    (hvalid : ∀ d, F d → Inside n d) (hshift : Shifted n F)
    (hunion : KUnion n k F) (hmax : Maximal n k F) (hemp : F empty)
    (hdown : Downward F) : SelfDual (k+1) (fun c => F c ∧ Inside (k+1) c) := by
  classical
  intro s hs
  constructor
  · intro h hc
    have hbound := hunion s (complement (k+1) s) h.1 hc.1
    have hsize := card_prefix n (k+1) hn _ (core_union_complement_full (k+1) s)
    omega
  · intro h
    refine ⟨?_,hs⟩
    apply Classical.byContradiction
    intro hnot
    have hnotcompat : ¬ Compatible n k (fun c => F c ∧ Inside (k+1) c) s := by
      intro hc
      exact hnot ((maximal_core_equiv n k hn F hvalid hshift hunion hmax hemp s
        (by intro i hi; exact hs i (by omega))).mpr hc)
    unfold Compatible at hnotcompat
    rw [Classical.not_forall] at hnotcompat
    obtain ⟨c,hc⟩ := hnotcompat
    have hcvalid : F c ∧ Inside (k+1) c := by
      apply Classical.byContradiction
      intro hno; exact hc (fun hh => False.elim (hno hh))
    have hbad : k<card n (union s c) := by
      apply Classical.byContradiction
      intro hh; exact hc (fun _ => by omega)
    have hu := inside_union (k+1) s c hs hcvalid.2
    rw [card_inside n (k+1) hn _ hu] at hbad
    have hle := card_le_n (k+1) (union s c)
    have hfull := full_of_card_eq (k+1) (union s c) (by omega)
    apply h
    refine ⟨hdown (complement (k+1) s) c hcvalid.1 ?_,inside_complement (k+1) s⟩
    intro i hi
    simp [complement] at hi
    have hh := hfull i hi.1
    simpa [union,hi.2] using hh

/-- Take the first a selected indices of a Boolean subset, using its
actual prefix cardinality. This supplies a constructive partition of
any remainder into two parts with specified cardinal capacities. -/
def takeRank (a : Nat) (s : Bits) : Bits := fun i => s i && decide (card i s<a)

def dropRank (a : Nat) (s : Bits) : Bits := fun i => s i && decide (a≤card i s)

theorem card_takeRank (n a : Nat) (s : Bits) :
    card n (takeRank a s) = min a (card n s) := by
  induction n with
  | zero => simp [card]
  | succ n ih =>
    simp only [card,ih]
    cases hs : s n with
    | false => simp [takeRank,hs,bit]
    | true =>
      by_cases h : card n s<a
      · have ha : card n s+1≤a := by omega
        simp [takeRank,hs,bit,h,Nat.min_eq_right (by omega : card n s≤a),Nat.min_eq_right ha]
      · have ha : a≤card n s := by omega
        simp [takeRank,hs,bit,h,Nat.min_eq_left ha,Nat.min_eq_left (by omega : a≤card n s+1)]

theorem rank_partition (a : Nat) (s : Bits) :
    union (takeRank a s) (dropRank a s)=s := by
  funext i
  by_cases h : card i s<a
  · simp [union,takeRank,dropRank,h,show ¬a≤card i s by omega]
  · simp [union,takeRank,dropRank,h,show a≤card i s by omega]

theorem rank_disjoint (a : Nat) (s : Bits) (i : Nat) :
    takeRank a s i=true → dropRank a s i=false := by
  intro h; simp [takeRank] at h
  simp [dropRank,show ¬a≤card i s by omega]

theorem rank_subset_take (a : Nat) (s : Bits) : Subset (takeRank a s) s := by
  intro i hi; simp [takeRank] at hi; exact hi.1

theorem rank_subset_drop (a : Nat) (s : Bits) : Subset (dropRank a s) s := by
  intro i hi; simp [dropRank] at hi; exact hi.1

theorem rank_partition_caps (n a b : Nat) (s : Bits) (h : card n s≤a+b) :
    card n (takeRank a s)≤a ∧ card n (dropRank a s)≤b := by
  have ht := card_takeRank n a s
  have hp := card_union_disjoint n (takeRank a s) (dropRank a s)
    (fun i _ => rank_disjoint a s i)
  rw [rank_partition] at hp
  omega

/-- Compatible sets force membership of every core superset obtained
by filling no more positions than their actual tail cardinality. -/
theorem compatible_fill (n k : Nat) (hn : k+1≤n) (C : Bits → Prop)
    (hdual : SelfDual (k+1) C) (e u : Bits) (hu : Inside (k+1) u)
    (hcompat : Compatible n k C e) (hcount : card n u≤card n (tail (k+1) e)) :
    C (union (front (k+1) e) u) := by
  classical
  let s := union (front (k+1) e) u
  have hs : Inside (k+1) s := inside_union _ _ _ (inside_front _ _) hu
  apply Classical.byContradiction
  intro hnot
  have hc : C (complement (k+1) s) := by
    apply Classical.byContradiction
    intro hno; exact hnot ((hdual s hs).mpr hno)
  have hbad := hcompat _ hc
  let r := complement (k+1) u
  have hr : card n r + card n u=k+1 := by
    have hh := card_front_complement n (k+1) hn u
    have hfront : front (k+1) u = u := by
      funext i; by_cases hi : i<k+1
      · simp [front,hi]
      · simp [front,hi,hu i (by omega)]
    rw [hfront] at hh
    dsimp [r]; omega
  have hsub : Subset (union r (tail (k+1) e)) (union e (complement (k+1) s)) := by
    intro i hi
    have hh := Bool.or_eq_true_iff.mp hi
    rcases hh with hh|hh
    · simp [r,complement] at hh
      rcases hh with ⟨hi,hui⟩
      cases hei : e i
      · simp [union,complement,s,front,hi,hui,hei]
      · simp [union,hei]
    · simp [tail] at hh
      simp [union,hh.2]
  have hdis : ∀ i, i<n → r i=true → tail (k+1) e i=false := by
    intro i _ hi
    simp [r,complement] at hi
    simp [tail,show ¬k+1≤i by omega]
  have hsum := card_union_disjoint n r (tail (k+1) e) hdis
  have hm := card_mono n _ _ (fun i _ => hsub i)
  omega

/-- The extension of a self-dual core is k-union.  This is the hard
sufficiency direction of the codimension formula, for arbitrary
core downsets (indeed only self-duality and downward closure enter). -/
theorem extension_is_KUnion (n k : Nat) (hn : k+1≤n) (C : Bits → Prop)
    (hvalid : ∀ s, C s → Inside (k+1) s) (hdual : SelfDual (k+1) C)
    (hdown : Downward C) :
    KUnion n k (fun e => Inside n e ∧ Compatible n k C e) := by
  classical
  intro e d he hd
  apply Classical.byContradiction
  intro hbad
  let r := complement (k+1) (union e d)
  let a := card n (tail (k+1) e)
  let b := card n (tail (k+1) d)
  have hsplit := split_card n (k+1) (union e d)
  have hfront := card_front_complement n (k+1) hn (union e d)
  have htail : tail (k+1) (union e d) = union (tail (k+1) e) (tail (k+1) d) := by
    funext i; by_cases hi : k+1≤i <;> simp [tail,union,hi]
  have htaille := card_union_le n (tail (k+1) e) (tail (k+1) d)
  rw [htail] at hsplit
  have hcap : card n r≤a+b := by dsimp [r,a,b]; omega
  let u := takeRank a r
  let v := dropRank a r
  have hcaps := rank_partition_caps n a b r hcap
  have hsubu := rank_subset_take a r
  have hsubv := rank_subset_drop a r
  have hui : Inside (k+1) u := by
    intro i hi
    have hr := inside_complement (k+1) (union e d) i hi
    cases hh : u i with
    | false => rfl
    | true =>
      have h := hsubu i hh
      change r i = true at h
      change r i = false at hr
      rw [hr] at h
      contradiction
  have hvi : Inside (k+1) v := by
    intro i hi
    have hr := inside_complement (k+1) (union e d) i hi
    cases hh : v i with
    | false => rfl
    | true =>
      have h := hsubv i hh
      change r i = true at h
      change r i = false at hr
      rw [hr] at h
      contradiction
  let s := union (front (k+1) e) u
  let t := union (front (k+1) d) v
  have hs : C s := compatible_fill n k hn C hdual e u hui he.2 hcaps.1
  have ht : C t := compatible_fill n k hn C hdual d v hvi hd.2 hcaps.2
  have hfull : FullCore (k+1) (union s t) := by
    intro i hi
    have hpart : union u v i=r i := congrFun (rank_partition a r) i
    cases hei : e i <;> cases hdi : d i
    · have hp : union u v i=true := by simpa [r,complement,union,hi,hei,hdi] using hpart
      simpa [s,t,front,union,hi,hei,hdi] using hp
    · simp [s,t,front,union,hi,hdi]
    · simp [s,t,front,union,hi,hei]
    · simp [s,t,front,union,hi,hei,hdi]
  have hcomp : Subset (complement (k+1) s) t := by
    intro i hi
    simp [complement] at hi
    have hh := hfull i hi.1
    simpa [union,hi.2] using hh
  have hcs := hdown _ t ht hcomp
  exact ((hdual s (hvalid s hs)).mp hs) hcs

/-- The literal original t-intersection constraint is equivalent to
k-union after complementing in exactly n positions, with t+k=n. -/
theorem complement_union_intersection_eq (n : Nat) (s t : Bits) :
    card n (inter s t)+card n (union (complement n s) (complement n t))=n := by
  have h := card_front_complement n n (by omega) (inter s t)
  have hf : card n (front n (inter s t))=card n (inter s t) := by
    apply card_congr; intro i hi; simp [front,hi]
  have hu : union (complement n s) (complement n t)=complement n (inter s t) := by
    funext i; by_cases hi : i<n
    · cases hs : s i <;> cases ht : t i <;> simp [union,complement,inter,hi,hs,ht]
    · simp [union,complement,hi]
  rw [hf] at h
  rw [hu]
  exact h

theorem t_intersection_iff_k_union (n t k : Nat) (h : t+k=n) (s u : Bits) :
    t≤card n (inter s u) ↔ card n (union (complement n s) (complement n u))≤k := by
  have hcard := complement_union_intersection_eq n s u
  omega

/-- The cardinal compatibility condition factors exactly into its core
union and the tail size, for each core witness. This identifies the
slack h_C(S) used in the arithmetic formula. -/
theorem union_core_tail (n m : Nat) (e c : Bits) (hc : Inside m c) :
    card n (union e c) = card n (union (front m e) c)+card n (tail m e) := by
  have h := split_card n m (union e c)
  have hf : front m (union e c)=union (front m e) c := by
    funext i; by_cases hi : i<m
    · simp [front,union,hi]
    · simp [front,union,hi,hc i (by omega)]
  have ht : tail m (union e c)=tail m e := by
    funext i; by_cases hi : m≤i
    · simp [tail,union,hi,hc i hi]
    · simp [tail,union,hi]
  rwa [hf,ht] at h

theorem compatible_iff_core_slack (n k : Nat) (C : Bits → Prop)
    (hc : ∀ c, C c → Inside (k+1) c) (e : Bits) :
    Compatible n k C e ↔
      ∀ c, C c → card n (union (front (k+1) e) c)+card n (tail (k+1) e)≤k := by
  constructor <;> intro h c hC
  · rw [← union_core_tail n (k+1) e c (hc c hC)]
    exact h c hC
  · rw [union_core_tail n (k+1) e c (hc c hC)]
    exact h c hC

/-- A relative-core move cannot leave the validity range. -/
theorem inside_move (n : Nat) (s : Bits) (i j : Nat) (hi : i<n) (hj : j<n)
    (hs : Inside n s) : Inside n (move s i j) := by
  intro x hx
  simp [move,put,show x≠i by omega,show x≠j by omega,hs x hx]

/-- When the other set contains the destination, or does not contain
 the source, moving a selected index earlier cannot increase the union. -/
theorem shift_union_nonincreasing (n : Nat) (e d : Bits) (i j : Nat)
    (hij : i<j) (hjn : j<n) (hei : e i=false) (hej : e j=true)
    (hother : d i=true ∨ d j=false) :
    card n (union (move e i j) d)≤card n (union e d) := by
  let u := union e d
  have huj : u j=true := by simp [u,union,hej]
  have hui : u i=d i := by simp [u,union,hei]
  have heq : union (move e i j) d=put (put u j (d j)) i true := by
    funext x; by_cases hi : x=i
    · subst x; simp [union,move,put]
    · by_cases hj : x=j
      · subst x; simp [union,move,put,hi]
      · simp [union,move,put,u,hi,hj]
  rw [heq]
  have hc := card_put n u j (d j) hjn
  have hc2 := card_put n (put u j (d j)) i true (by omega : i<n)
  have hii : put u j (d j) i=d i := by simp [put,show i≠j by omega,hui]
  rw [huj] at hc
  rw [hii] at hc2
  change card n (put (put u j (d j)) i true)≤card n u
  cases hdi : d i <;> cases hdj : d j <;> simp [bit,hdi,hdj] at hc hc2 hother ⊢ <;> omega

/-- In the remaining case, moving the first set or moving the second
set produces the same union cardinality (in fact the same set). -/
theorem move_union_exchange (e d : Bits) (i j : Nat)
    (_hei : e i=false) (hej : e j=true) (_hdi : d i=false) (hdj : d j=true) :
    union (move e i j) d=union e (move d i j) := by
  funext x; by_cases hi : x=i
  · subst x; simp [union,move,put]
  · by_cases hj : x=j
    · subst x; simp [union,move,put,hi,hej,hdj]
    · simp [union,move,put,hi,hj]

/-- A shifted core has a shifted compatible extension.  Thus the
optimization may enumerate only shifted self-dual core downsets. -/
theorem extension_shifted (n m k : Nat) (C : Bits → Prop)
    (hvalid : ∀ c, C c → Inside m c) (hshift : Shifted m C) :
    Shifted n (fun e => Inside n e ∧ Compatible n k C e) := by
  intro e i j he hij hjn hei hej
  refine ⟨inside_move n e i j (by omega) hjn he.1,?_⟩
  intro c hc
  by_cases h : c i=true ∨ c j=false
  · exact Nat.le_trans (shift_union_nonincreasing n e c i j hij hjn hei hej h) (he.2 c hc)
  · have hci : c i=false := by cases hh : c i <;> simp_all
    have hcj : c j=true := by cases hh : c j <;> simp_all
    have hjm : j<m := by
      by_cases hh : j<m
      · exact hh
      · have hv := hvalid c hc j (by omega)
        simp [hcj] at hv
    have hC := hshift c i j hc hij hjm hci hcj
    rw [move_union_exchange e c i j hei hej hci hcj]
    exact he.2 _ hC

end WuFengCore12

#print axioms WuFengCore12.witness_to_core
#print axioms WuFengCore12.maximal_core_equiv
#print axioms WuFengCore12.maximal_core_selfdual
#print axioms WuFengCore12.extension_is_KUnion
#print axioms WuFengCore12.t_intersection_iff_k_union
#print axioms WuFengCore12.compatible_iff_core_slack
#print axioms WuFengCore12.extension_shifted
