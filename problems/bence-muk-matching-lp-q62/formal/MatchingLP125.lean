import Lean
import Std

namespace MatchingLP125

-- All numbers are unscaled prefix counts. An edge is an r-element subset
-- of {0,...,n-1}, represented by its 0/1 word in reverse chronological order.
def ones : List Bool → Nat
  | [] => 0
  | b::w => ones w + (if b then 1 else 0)

def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

theorem words_len (n : Nat) (w : List Bool) (h : w ∈ words n) : w.length = n := by
  induction n generalizing w with
  | zero => simp [words] at h; simp [h]
  | succ n ih =>
    simp only [words, List.mem_append, List.mem_map] at h
    rcases h with ⟨v,hv,rfl⟩ | ⟨v,hv,rfl⟩ <;> simp [ih v hv]

theorem words_complete (w : List Bool) : w ∈ words w.length := by
  induction w with
  | nil => simp [words]
  | cons b w ih =>
    cases b <;> simp only [List.length_cons, words, List.mem_append, List.mem_map]
    · exact Or.inl ⟨w,ih,rfl⟩
    · exact Or.inr ⟨w,ih,rfl⟩

theorem words_nodup (n : Nat) : (words n).Nodup := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    rw [words, List.nodup_append]
    refine ⟨?_, ?_, ?_⟩
    · exact List.Pairwise.map (false :: ·) (fun a b hab he => hab (List.cons.inj he).2) ih
    · exact List.Pairwise.map (true :: ·) (fun a b hab he => hab (List.cons.inj he).2) ih
    · simp

-- Predicate c(t,s) is tested at every nonzero prefix.
def ok (c : Nat → Nat → Bool) : List Bool → Bool
  | [] => true
  | b::w => ok c w && c (w.length+1) (ones (b::w))

def countWords (c : Nat → Nat → Bool) (n s : Nat) : Nat :=
  (words n).countP (fun w => ok c w && decide (ones w = s))

theorem count_zero (c : Nat → Nat → Bool) (s : Nat) :
    countWords c 0 s = if s=0 then 1 else 0 := by
  by_cases h : s=0 <;> simp [countWords, words, ok, ones, h, eq_comm]

theorem count_succ_zero (c : Nat → Nat → Bool) (n : Nat) :
    countWords c (n+1) 0 = if c (n+1) 0 then countWords c n 0 else 0 := by
  unfold countWords
  rw [words, List.countP_append, List.countP_map, List.countP_map]
  have hz : ((words n).countP ((fun w => ok c w && decide (ones w=0)) ∘ (true::·))) = 0 := by
    apply List.countP_eq_zero.mpr
    intro w _
    simp [ones]
  rw [hz, Nat.add_zero]
  by_cases hc : c (n+1) 0 = true
  · simp only [hc, ite_true]
    apply List.countP_congr
    intro w hw
    simp only [Function.comp_apply, ok, ones, Bool.false_eq_true, ite_false, Nat.add_zero, Bool.and_eq_true, decide_eq_true_eq]
    rw [words_len n w hw]
    by_cases h : ones w = 0 <;> simp_all
  · have hc' : c (n+1) 0 = false := Bool.eq_false_iff.mpr hc
    simp only [hc', Bool.false_eq_true, ite_false]
    apply List.countP_eq_zero.mpr
    intro w hw
    simp only [Function.comp_apply, ok, ones, Bool.false_eq_true, ite_false, Nat.add_zero, Bool.and_eq_true, decide_eq_true_eq]
    rw [words_len n w hw]
    by_cases h : ones w = 0 <;> simp_all

theorem count_succ_succ (c : Nat → Nat → Bool) (n s : Nat) :
    countWords c (n+1) (s+1) = if c (n+1) (s+1) then countWords c n (s+1) + countWords c n s else 0 := by
  unfold countWords
  rw [words, List.countP_append, List.countP_map, List.countP_map]
  by_cases hc : c (n+1) (s+1) = true
  · simp only [hc, ite_true]
    congr 1
    · apply List.countP_congr
      intro w hw
      simp only [Function.comp_apply, ok, ones, Bool.false_eq_true, ite_false, Nat.add_zero, Bool.and_eq_true, decide_eq_true_eq]
      rw [words_len n w hw]
      by_cases h : ones w = s+1 <;> simp_all
    · apply List.countP_congr
      intro w hw
      simp only [Function.comp_apply, ok, ones, ite_true, Bool.and_eq_true, decide_eq_true_eq, Nat.add_right_cancel_iff]
      rw [words_len n w hw]
      by_cases h : ones w = s <;> simp_all
  · have hc' : c (n+1) (s+1) = false := Bool.eq_false_iff.mpr hc
    simp only [hc', Bool.false_eq_true, ite_false]
    have h0 : ((words n).countP ((fun w => ok c w && decide (ones w=s+1)) ∘ (false::·))) = 0 := by
      apply List.countP_eq_zero.mpr
      intro w hw
      simp only [Function.comp_apply, ok, ones, Bool.false_eq_true, ite_false, Nat.add_zero, Bool.and_eq_true, decide_eq_true_eq]
      rw [words_len n w hw]
      by_cases h : ones w = s+1 <;> simp_all
    have h1 : ((words n).countP ((fun w => ok c w && decide (ones w=s+1)) ∘ (true::·))) = 0 := by
      apply List.countP_eq_zero.mpr
      intro w hw
      simp only [Function.comp_apply, ok, ones, ite_true, Bool.and_eq_true, decide_eq_true_eq, Nat.add_right_cancel_iff]
      rw [words_len n w hw]
      by_cases h : ones w = s <;> simp_all
    rw [h0,h1]

-- Linear-time step: each adjacent pair is visited exactly once.
def step (p : Nat → Bool) : Nat → Nat → List Nat → List Nat
  | _, _, [] => []
  | i, prev, x::xs => (if p i then x+prev else 0) :: step p (i+1) x xs

theorem step_len (p : Nat → Bool) (i prev : Nat) (xs : List Nat) :
  (step p i prev xs).length = xs.length := by
  induction xs generalizing i prev with
  | nil => rfl
  | cons x xs ih => simp [step, ih]

theorem step_get (p : Nat → Bool) (i prev : Nat) (xs : List Nat) (s : Nat) (hs : s < xs.length) :
  (step p i prev xs)[s]! = if p (i+s) then xs[s]! + (if s=0 then prev else xs[s-1]!) else 0 := by
  induction xs generalizing i prev s with
  | nil => simp at hs
  | cons x xs ih =>
    cases s with
    | zero => simp [step]
    | succ s =>
      have hs' : s < xs.length := by simpa using hs
      simp only [step, List.getElem!_cons_succ, Nat.succ_ne_zero, ite_false, Nat.succ_sub_one]
      rw [ih (i+1) x s hs']
      have he : i+1+s=i+(s+1) := by omega
      rw [he]
      cases s <;> simp

def row (c : Nat → Nat → Bool) (r : Nat) : Nat → List Nat
  | 0 => 1 :: List.replicate r 0
  | t+1 => step (c (t+1)) 0 0 (row c r t)

theorem row_len (c : Nat → Nat → Bool) (r t : Nat) : (row c r t).length = r+1 := by
  induction t with
  | zero => simp [row]
  | succ t ih => rw [row, step_len, ih]

theorem row_correct (c : Nat → Nat → Bool) (r t s : Nat) (hs : s≤r) :
    (row c r t)[s]! = countWords c t s := by
  induction t generalizing s with
  | zero =>
    rw [count_zero, row]
    cases s with
    | zero => simp
    | succ s =>
      simp only [List.getElem!_cons_succ, Nat.succ_ne_zero, ite_false]
      rw [getElem!_pos]
      · exact List.getElem_replicate _
      · simp; omega
  | succ t ih =>
    rw [row, step_get]
    · simp only [Nat.zero_add]
      cases s with
      | zero => simp [count_succ_zero, ih 0 (by omega)]
      | succ s => simp [count_succ_succ, ih (s+1) hs, ih s (by omega)]
    · rw [row_len]; omega

-- A path function gives the number of selected vertices in each prefix.
def Allowed (a : Nat → Nat) (n : Nat) : Prop := ∃ t, t≤n ∧ t<3*a t
def High (a u : Nat → Nat) (n : Nat) : Prop :=
  (∀ t, t≤n → t+1≤2*u t+a t) ∧ (∃ t, t≤n ∧ u t≤a t)

-- These are exactly the (S),(T),(M),(P) feasibility arguments after
-- translating componentwise dominance and disjointness to prefix counts.
theorem high_monotone (a b u : Nat → Nat) (n : Nat)
    (h : ∀ t, t≤n → a t≤b t) (ha : High a u n) : High b u n := by
  refine ⟨?_,?_⟩
  · intro t ht; have := ha.1 t ht; have := h t ht; omega
  · obtain ⟨t,ht,hu⟩ := ha.2
    exact ⟨t,ht,Nat.le_trans hu (h t ht)⟩

theorem high_allowed (a u : Nat → Nat) (n : Nat)
    (hu : ∀ t, t≤n → t<3*u t) (h : High a u n) : Allowed a n := by
  obtain ⟨t,ht,hut⟩ := h.2
  exact ⟨t,ht,by have := hu t ht; omega⟩

theorem pair_high_impossible (a c u : Nat → Nat) (n : Nat)
    (hp : ∀ t, t≤n → 2*a t+c t≤t) (ha : High a u n) (hc : High c u n) : False := by
  obtain ⟨t,ht,hut⟩ := ha.2
  have := hc.1 t ht
  have := hp t ht
  omega

theorem pair_prefix_necessary (e a b c t : Nat)
    (ha : e≤a) (hb : e≤b) (hdisj : a+b+c≤t) : 2*e+c≤t := by omega

theorem weight_matching (a b c : Nat) (ha : a≤2) (hb : b≤2) (hc : c≤2) : a+b+c≤6 := by omega

theorem weight_pair (a b : Nat) (ha : a≤2) (hb : b≤2)
    (h : ¬ (a=2 ∧ b=2)) : a+b≤3 := by omega

-- The actual prefix count of a reversed binary word.
def prefCount (w : List Bool) (t : Nat) : Nat := ones (w.drop (w.length-t))

theorem prefix_cons (w : List Bool) (b : Bool) (t : Nat) (ht : t≤w.length) :
  prefCount (b::w) t = prefCount w t := by
  unfold prefCount
  have he : (b::w).length-t = (w.length-t)+1 := by simp; omega
  rw [he]
  simp

theorem prefix_end (w : List Bool) : prefCount w w.length = ones w := by simp [prefCount]

theorem ok_iff (c : Nat → Nat → Bool) (w : List Bool) :
  ok c w = true ↔ ∀ t, 0<t → t≤w.length → c t (prefCount w t)=true := by
  induction w with
  | nil => simp [ok]; omega
  | cons b w ih =>
    simp only [ok, Bool.and_eq_true, ih, List.length_cons]
    constructor
    · intro h t ht hlen
      by_cases h0 : t≤w.length
      · rw [prefix_cons w b t h0]
        exact h.1 t ht h0
      · have he : t=w.length+1 := by omega
        subst t
        simpa [prefCount, List.length_cons] using h.2
    · intro h
      constructor
      · intro t ht hlen
        have hh := h t ht (by omega)
        rwa [prefix_cons w b t hlen] at hh
      · simpa [prefCount, List.length_cons] using h (w.length+1) (by omega) (by omega)

-- The three-tier point: 4/6 on High, 2/6 on Allowed neighbors,
-- 3/6 on other Allowed paths, and zero otherwise.
def Pair (a b : Nat → Nat) (n : Nat) : Prop := ∀ t, t≤n → 2*a t+b t≤t

-- Only valid r-set paths can be witnesses for the neighbor relation.
def Path (a : Nat → Nat) (n r : Nat) : Prop :=
  a 0=0 ∧ a n=r ∧ ∀ t, t<n → a t≤a (t+1) ∧ a (t+1)≤a t+1

def Neighbor (a u : Nat → Nat) (n r : Nat) : Prop :=
  ∃ b : Nat → Nat, Path b n r ∧ High b u n ∧ (Pair a b n ∨ Pair b a n)

theorem neighbor_antitone (a b u : Nat → Nat) (n r : Nat)
    (h : ∀ t, t≤n → a t≤b t) (hn : Neighbor b u n r) : Neighbor a u n r := by
  obtain ⟨d,hpath,hd,hp⟩ := hn
  refine ⟨d,hpath,hd,?_⟩
  rcases hp with hp | hp
  · left; intro t ht; have := hp t ht; have := h t ht; omega
  · right; intro t ht; have := hp t ht; have := h t ht; omega

theorem high_not_neighbor (a u : Nat → Nat) (n r : Nat) (ha : High a u n) : ¬Neighbor a u n r := by
  rintro ⟨b,_,hb,hp⟩
  rcases hp with hp | hp
  · exact pair_high_impossible a b u n hp ha hb
  · exact pair_high_impossible b a u n hp hb ha

theorem allowed_monotone (a b : Nat → Nat) (n : Nat)
    (h : ∀ t, t≤n → a t≤b t) (ha : Allowed a n) : Allowed b n := by
  obtain ⟨t,ht,ha⟩ := ha
  exact ⟨t,ht,by have := h t ht; omega⟩

noncomputable def weight6 (a u : Nat → Nat) (n r : Nat) : Nat := by
  classical
  exact if High a u n then 4 else if Allowed a n then (if Neighbor a u n r then 2 else 3) else 0

theorem weight6_bound (a u : Nat → Nat) (n r : Nat) : weight6 a u n r≤4 := by
  classical
  unfold weight6
  split <;> try omega
  split <;> try omega
  split <;> omega

theorem weight6_mono (a b u : Nat → Nat) (n r : Nat)
    (h : ∀ t, t≤n → a t≤b t) : weight6 a u n r≤weight6 b u n r := by
  classical
  by_cases ha : High a u n
  · simp [weight6,ha,high_monotone a b u n h ha]
  by_cases hb : High b u n
  · simpa [weight6,hb] using weight6_bound a u n r
  by_cases aa : Allowed a n
  · have ab := allowed_monotone a b n h aa
    by_cases na : Neighbor a u n r
    · by_cases nb : Neighbor b u n r <;> simp [weight6,ha,hb,aa,ab,na,nb]
    · have nb : ¬Neighbor b u n r := fun hn => na (neighbor_antitone a b u n r h hn)
      simp [weight6,ha,hb,aa,ab,na,nb]
  · simp [weight6,ha,aa]

theorem weight6_threshold (a u : Nat → Nat) (n r : Nat)
    (hu : ∀ t, t≤n → t<3*u t) (ht : ¬Allowed a n) : weight6 a u n r=0 := by
  classical
  have ha : ¬High a u n := fun h => ht (high_allowed a u n hu h)
  simp [weight6,ha,ht]

theorem weight6_matching (a b c u : Nat → Nat) (n r : Nat) :
    weight6 a u n r+weight6 b u n r+weight6 c u n r≤12 := by
  have := weight6_bound a u n r
  have := weight6_bound b u n r
  have := weight6_bound c u n r
  omega

theorem weight6_pair (a b u : Nat → Nat) (n r : Nat) (hp : Pair a b n)
    (pa : Path a n r) (pb : Path b n r) :
    weight6 a u n r+weight6 b u n r≤6 := by
  classical
  by_cases ha : High a u n
  · have hb : ¬High b u n := fun h => pair_high_impossible a b u n hp ha h
    have nb : Neighbor b u n r := ⟨a,pa,ha,Or.inr hp⟩
    by_cases ab : Allowed b n <;> simp [weight6,ha,hb,nb,ab]
  by_cases hb : High b u n
  · have na : Neighbor a u n r := ⟨b,pb,hb,Or.inl hp⟩
    by_cases aa : Allowed a n <;> simp [weight6,ha,hb,na,aa]
  have h1 : weight6 a u n r≤3 := by
    by_cases aa : Allowed a n <;> by_cases na : Neighbor a u n r <;> simp [weight6,ha,aa,na]
  have h2 : weight6 b u n r≤3 := by
    by_cases ab : Allowed b n <;> by_cases nb : Neighbor b u n r <;> simp [weight6,hb,ab,nb]
  omega

-- A fixed 56-uniform witness, exact integer boundaries, no floating point.
def u56 : List Nat := [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 5, 6, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, 10, 11, 11, 11, 12, 12, 12, 13, 13, 13, 14, 14, 15, 15, 15, 16, 16, 16, 17, 17, 17, 18, 18, 19, 19, 19, 20, 20, 20, 21, 21, 21, 22, 22, 22, 23, 23, 23, 24, 24, 25, 25, 25, 26, 26, 26, 27, 27, 27, 28, 28, 28, 29, 29, 29, 30, 30, 30, 31, 31, 31, 32, 32, 32, 33, 33, 33, 34, 34, 34, 35, 35, 35, 36, 36, 36, 37, 37, 37, 38, 38, 38, 39, 39, 39, 40, 40, 40, 41, 41, 41, 42, 42, 42, 43, 43, 43, 44, 44, 44, 45, 45, 45, 45, 46, 46, 46, 47, 47, 47, 48, 48, 48, 49, 49, 49, 50, 50, 50, 50, 51, 51, 51, 52, 52, 52, 52, 53, 53, 53, 54, 54, 54, 54, 55, 55, 55, 56, 56, 56, 56, 57, 57, 57, 57, 57, 57, 57]

def u (t : Nat) : Nat := u56[t]!

def lower (t s : Nat) : Bool := decide (t+1≤2*u t+s)
def nohit (t s : Nat) : Bool := lower t s && decide (s<u t)
def forbidden (t s : Nat) : Bool := decide (3*s≤t)
def total (_ _ : Nat) : Bool := true

def L : Nat := (row lower 56 169)[56]!
def N : Nat := (row nohit 56 169)[56]!
def F : Nat := (row forbidden 56 169)[56]!
def V : Nat := (row total 56 169)[56]!
def U : Nat := V - (row total 56 167)[56]!

theorem boundary_valid : ∀ t : Fin 170, t.val<3*u t.val := by decide +kernel
-- The certificate generator is untrusted: each intermediate row is
-- independently checked by the kernel against the preceding checked row.
open Lean Elab Command
elab "certify_rows " c:ident r:num t:num : command => do
  let r := r.getNat
  let t := t.getNat
  let name := c.getId.toString
  let f := if name == "lower" then lower else if name == "nohit" then nohit else if name == "forbidden" then forbidden else total
  let mut prev : Array Nat := (List.range (r+1)).toArray.map (fun i => if i == 0 then 1 else 0)
  for j in [:t+1] do
    let ident := mkIdent (Name.mkSimple (name ++ "Row" ++ toString j))
    let rStx := Syntax.mkNumLit (toString r)
    let jStx := Syntax.mkNumLit (toString j)
    if j > 0 then
      prev := (List.range (r+1)).toArray.map (fun i => if f j i then prev[i]! + (if i == 0 then 0 else prev[i-1]!) else 0)
    let ns := prev.map (fun v => (⟨Syntax.mkNumLit (toString v)⟩ : TSyntax `term))
    let result ← `([$[$ns],*])
    if j == 0 then
      elabCommand (← `(theorem $ident:ident : row $c $rStx $jStx = $result := by decide +kernel))
    else
      let prevIdent := mkIdent (Name.mkSimple (name ++ "Row" ++ toString (j-1)))
      let prevIdx := Syntax.mkNumLit (toString (j-1))
      elabCommand (← `(theorem $ident:ident : row $c $rStx $jStx = $result := by
        rw [row.eq_2 $c $rStx $prevIdx, $prevIdent:ident]
        decide +kernel))
    if j % 50 == 0 then logInfo m!"{name} row {j} certified"

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
certify_rows lower 56 169
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
certify_rows nohit 56 169
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
certify_rows forbidden 56 169
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
certify_rows total 56 169

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_gap : 3*U < V-F+(L-N) := by
  unfold U V F L N
  rw [totalRow169, totalRow167, forbiddenRow169, lowerRow169, nohitRow169]
  decide +kernel

theorem exact_combinatorial_gap :
  3*(countWords total 169 56-countWords total 167 56) <
      countWords total 169 56-countWords forbidden 169 56+
      (countWords lower 169 56-countWords nohit 169 56) := by
  have h := finite_gap
  unfold U V F L N at h
  simp only [row_correct _ _ _ _ (by decide : 56≤56)] at h
  exact h

#print axioms words_len
#print axioms words_complete
#print axioms words_nodup
#print axioms count_zero
#print axioms count_succ_zero
#print axioms count_succ_succ
#print axioms step_len
#print axioms step_get
#print axioms row_len
#print axioms row_correct
#print axioms high_monotone
#print axioms high_allowed
#print axioms pair_high_impossible
#print axioms pair_prefix_necessary
#print axioms weight_matching
#print axioms weight_pair
#print axioms prefix_cons
#print axioms prefix_end
#print axioms ok_iff
#print axioms neighbor_antitone
#print axioms high_not_neighbor
#print axioms allowed_monotone
#print axioms weight6_bound
#print axioms weight6_mono
#print axioms weight6_threshold
#print axioms weight6_matching
#print axioms weight6_pair
#print axioms boundary_valid
#print axioms finite_gap
#print axioms exact_combinatorial_gap
end MatchingLP125
