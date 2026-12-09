import Std

namespace DeadlineGreedy29

/-- Coordinatewise domination of equal-length ordered lists of remaining ranks. -/
inductive Dom : List Nat → List Nat → Prop
  | nil : Dom [] []
  | cons {x y xs ys} : x≤y → Dom xs ys → Dom (x::xs) (y::ys)

theorem dom_refl (xs : List Nat) : Dom xs xs := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih => exact .cons (Nat.le_refl _) ih

theorem dom_trans {xs ys zs : List Nat} (h : Dom xs ys) (g : Dom ys zs) : Dom xs zs := by
  induction h generalizing zs with
  | nil => cases g; exact .nil
  | cons h ht ih => cases g with
    | cons h' ht' => exact .cons (Nat.le_trans h h') (ih ht')

def valid (D : Nat→Nat) (j : Nat) (xs : List Nat) : Bool :=
  xs.all (fun a => decide (j<D a))

theorem valid_iff (D : Nat→Nat) (j : Nat) (xs : List Nat) : valid D j xs = true ↔ ∀ a∈xs, j<D a := by
  simp [valid,List.all_eq_true]

theorem valid_dom (D : Nat→Nat) (mono : ∀ a b, a≤b → D a≤D b) (j : Nat)
    {xs ys : List Nat} (h : Dom xs ys) (v : valid D j xs=true) : valid D j ys=true := by
  induction h with
  | nil => rfl
  | @cons x y xs ys h ht ih =>
    simp [valid] at v ⊢
    exact ⟨Nat.lt_of_lt_of_le v.1 (mono x y h), (valid_iff D j ys).mp (ih ((valid_iff D j xs).mpr v.2))⟩

/-- The greedy two-way branching process: try the smallest and the
second smallest remaining rank, whenever these exist. D(a) is the
last allowed move number (1-based); j moves have already occurred. -/
def greedy (D : Nat→Nat) : Nat → Nat → List Nat → Nat
  | 0, _, xs => if xs=[] then 1 else 0
  | f+1,j,xs => if valid D j xs then
      match xs with
      | [] => 0
      | [_] => greedy D f (j+1) []
      | a::b::rest => greedy D f (j+1) (b::rest)+greedy D f (j+1) (a::rest)
    else 0

theorem greedy_mono (D : Nat→Nat) (mono : ∀ a b, a≤b → D a≤D b)
    (f j : Nat) {xs ys : List Nat} (h : Dom xs ys) : greedy D f j xs≤greedy D f j ys := by
  induction f generalizing j xs ys with
  | zero => cases h <;> simp [greedy]
  | succ f ih =>
    by_cases v : valid D j xs=true
    · have vy := valid_dom D mono j h v
      simp only [greedy,v,vy,ite_true]
      cases h with
      | nil => exact Nat.le_refl _
      | @cons a b xs ys hab ht =>
        cases ht with
        | nil => exact Nat.le_refl _
        | @cons a' b' xs' ys' hab' ht' =>
          exact Nat.add_le_add (ih (j+1) (.cons hab' ht')) (ih (j+1) (.cons hab ht'))
    · simp [greedy,v]

theorem valid_relax (D E : Nat→Nat) (h : ∀ a, D a≤E a) (j : Nat) (xs : List Nat)
    (v : valid D j xs=true) : valid E j xs=true := by
  rw [valid_iff] at v ⊢
  exact fun a ha=>Nat.lt_of_lt_of_le (v a ha) (h a)

theorem greedy_relax (D E : Nat→Nat) (h : ∀ a, D a≤E a) (f j : Nat) (xs : List Nat) :
    greedy D f j xs≤greedy E f j xs := by
  induction f generalizing j xs with
  | zero => simp [greedy]
  | succ f ih =>
    by_cases v : valid D j xs=true
    · have ve := valid_relax D E h j xs v
      simp only [greedy,v,ve,ite_true]
      cases xs with
      | nil => exact Nat.le_refl _
      | cons a xs => cases xs with
        | nil => exact ih _ _
        | cons b rest => exact Nat.add_le_add (ih _ _) (ih _ _)
    · simp [greedy,v]

/-- Erasing any member of a strictly sorted list leaves a list dominated
by deleting the first member. -/
theorem erase_dom_tail (xs : List Nat) (a : Nat) (hs : xs.Pairwise (·<·)) (ha : a∈xs) :
    Dom (xs.erase a) xs.tail := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    by_cases he : x=a
    · subst x
      simp [List.erase_cons_head,dom_refl]
    · have hat : a∈xs := by exact (List.mem_cons.mp ha).resolve_left (Ne.symm he)
      have hp := List.pairwise_cons.mp hs
      have h := ih hp.2 hat
      cases xs with
      | nil => simp at hat
      | cons y ys =>
        have hxy : x≤y := Nat.le_of_lt (hp.1 y (by simp))
        have he' : (x::y::ys).erase a=x::(y::ys).erase a := by simp [List.erase_cons,he]
        rw [he']
        exact .cons hxy h

/-- If the removed element is not the first, deleting the second is a
coordinatewise upper bound for the resulting ordered list. -/
theorem erase_dom_second (x y : Nat) (ys : List Nat) (a : Nat)
    (hs : (x::y::ys).Pairwise (·<·)) (ha : a∈x::y::ys) (hne : a≠x) :
    Dom ((x::y::ys).erase a) (x::ys) := by
  have hat : a∈y::ys := by simpa [hne] using ha
  have h := erase_dom_tail (y::ys) a (List.pairwise_cons.mp hs).2 hat
  have he : (x::y::ys).erase a=x::(y::ys).erase a := by simp [List.erase_cons,Ne.symm hne]
  rw [he]
  exact .cons (Nat.le_refl _) h

/-- An arbitrary binary decision tree removing one distinct remaining rank
per branch. Dead branches are allowed; successful leaves must have
removed every rank. -/
inductive Tree where
  | dead
  | leaf
  | one (a : Nat) (t : Tree)
  | two (a b : Nat) (l r : Tree)

def leaves : Tree → Nat
  | .dead => 0
  | .leaf => 1
  | .one _ t => leaves t
  | .two _ _ l r => leaves l+leaves r

inductive Legal (D : Nat→Nat) : Nat → List Nat → Tree → Prop
  | dead (j xs) : Legal D j xs .dead
  | leaf (j) : Legal D j [] .leaf
  | one {j xs a t} : valid D j xs=true → a∈xs →
      Legal D (j+1) (xs.erase a) t → Legal D j xs (.one a t)
  | two {j xs a b l r} : valid D j xs=true → a∈xs → b∈xs → a≠b →
      Legal D (j+1) (xs.erase a) l → Legal D (j+1) (xs.erase b) r → Legal D j xs (.two a b l r)

/-- Exact optimum over all adaptive degree-at-most-two decision trees.
The upper bound uses only increasing deadlines, not any geometry. -/
theorem tree_bound (D : Nat→Nat) (mono : ∀ a b, a≤b → D a≤D b)
    {j : Nat} {xs : List Nat} {t : Tree} (h : Legal D j xs t)
    (hs : xs.Pairwise (·<·)) : leaves t≤greedy D xs.length j xs := by
  induction h with
  | dead => simp [leaves]
  | leaf => simp [leaves,greedy]
  | @one j xs a t v ha ht ih =>
    have hp : (xs.erase a).Pairwise (·<·) := hs.sublist List.erase_sublist
    have hb := ih hp
    rw [List.length_erase_of_mem ha] at hb
    have hc := greedy_mono D mono (xs.length-1) (j+1) (erase_dom_tail xs a hs ha)
    have hb := Nat.le_trans hb hc
    cases xs with
    | nil => simp at ha
    | cons x xs =>
      cases xs with
      | nil => simpa [leaves,greedy,v] using hb
      | cons y ys =>
        simp [leaves,greedy,v] at hb ⊢
        omega
  | @two j xs a b l r v ha hb hab hl hr ihl ihr =>
    have bl := ihl (hs.sublist List.erase_sublist)
    have br := ihr (hs.sublist List.erase_sublist)
    rw [List.length_erase_of_mem ha] at bl
    rw [List.length_erase_of_mem hb] at br
    cases xs with
    | nil => simp at ha
    | cons x xs => cases xs with
      | nil =>
        have hax : a=x := by simpa using ha
        have hbx : b=x := by simpa using hb
        exact False.elim (hab (hax.trans hbx.symm))
      | cons y ys =>
        by_cases hax : a=x
        · have hbx : b≠x := fun h=>hab (hax.trans h.symm)
          have h1 := greedy_mono D mono ((x::y::ys).length-1) (j+1) (erase_dom_tail (x::y::ys) a hs ha)
          have h2 := greedy_mono D mono ((x::y::ys).length-1) (j+1) (erase_dom_second x y ys b hs hb hbx)
          simp [leaves,greedy,v] at bl br h1 h2 ⊢
          omega
        · have h1 := greedy_mono D mono ((x::y::ys).length-1) (j+1) (erase_dom_second x y ys a hs ha hax)
          have h2 := greedy_mono D mono ((x::y::ys).length-1) (j+1) (erase_dom_tail (x::y::ys) b hs hb)
          simp [leaves,greedy,v] at bl br h1 h2 ⊢
          omega

/-- The greedy process can itself be realized as a legal decision tree. -/
def greedyTree (D : Nat→Nat) : Nat → Nat → List Nat → Tree
  | 0,_,xs => if xs=[] then .leaf else .dead
  | f+1,j,xs => if valid D j xs then
      match xs with
      | [] => .dead
      | [a] => .one a (greedyTree D f (j+1) [])
      | a::b::rest => .two a b (greedyTree D f (j+1) (b::rest)) (greedyTree D f (j+1) (a::rest))
    else .dead

theorem greedy_tree_count (D : Nat→Nat) (f j : Nat) (xs : List Nat) :
    leaves (greedyTree D f j xs)=greedy D f j xs := by
  induction f generalizing j xs with
  | zero => by_cases h : xs=[] <;> simp [greedyTree,greedy,leaves,h]
  | succ f ih =>
    by_cases v : valid D j xs=true
    · simp [greedyTree,greedy,v]
      cases xs with
      | nil => rfl
      | cons a xs => cases xs with
        | nil => exact ih _ _
        | cons b rest => simp [leaves,ih]
    · simp [greedyTree,greedy,v,leaves]

theorem greedy_tree_legal (D : Nat→Nat) (f j : Nat) (xs : List Nat) (hs : xs.Pairwise (·<·)) :
    Legal D j xs (greedyTree D f j xs) := by
  induction f generalizing j xs with
  | zero =>
    by_cases h : xs=[]
    · subst xs; exact .leaf j
    · simpa [greedyTree,h] using Legal.dead (D:=D) j xs
  | succ f ih =>
    by_cases v : valid D j xs=true
    · cases xs with
      | nil => simpa [greedyTree,v] using Legal.dead (D:=D) j []
      | cons a xs => cases xs with
        | nil =>
          simp only [greedyTree,v,ite_true]
          apply Legal.one v (by simp)
          simpa using ih (j+1) [] (by simp)
        | cons b rest =>
          simp only [greedyTree,v,ite_true]
          have hab : a≠b := Nat.ne_of_lt ((List.pairwise_cons.mp hs).1 b (by simp))
          refine Legal.two v (by simp) (by simp) hab ?_ ?_
          · simpa using ih (j+1) (b::rest) (List.pairwise_cons.mp hs).2
          · have hp : (a::rest).Pairwise (·<·) := by
              apply List.pairwise_cons.mpr
              exact ⟨fun z hz=>(List.pairwise_cons.mp hs).1 z (by simp [hz]), (List.pairwise_cons.mp (List.pairwise_cons.mp hs).2).2⟩
            simpa [List.erase_cons,hab] using ih (j+1) (a::rest) hp
    · simpa [greedyTree,v] using Legal.dead (D:=D) j xs

theorem relaxed_optimum (D : Nat→Nat) (mono : ∀ a b, a≤b → D a≤D b) (xs : List Nat)
    (hs : xs.Pairwise (·<·)) (j : Nat) :
    (∀ t, Legal D j xs t → leaves t≤greedy D xs.length j xs) ∧
    ∃ t, Legal D j xs t ∧ leaves t=greedy D xs.length j xs := by
  exact ⟨fun _ h=>tree_bound D mono h hs,
    greedyTree D xs.length j xs,greedy_tree_legal D xs.length j xs hs,greedy_tree_count D xs.length j xs⟩

/-- The run-count DP. There are f moves remaining and s consecutive
second-smallest choices since the last smallest choice. A block must
end with a smallest choice within r moves of its beginning. -/
def runBound (r : Nat) : Nat → Nat → Nat
  | 0,_ => 1
  | 1,s => if s<r then 1 else 0
  | f+2,s => if s<r then runBound r (f+1) 0 + runBound r (f+1) (s+1) else 0

theorem range_valid (r j s f : Nat) (hs : s≤j) :
    valid (fun a=>a+r) j (s::List.range' (j+1) f)=true ↔ j-s<r := by
  rw [valid_iff]
  constructor
  · intro h
    have he := h s (by simp)
    omega
  · intro h a ha
    rcases List.mem_cons.mp ha with hsa | ht
    · subst a; omega
    · obtain ⟨i,hi,he⟩ := List.mem_range'.mp ht
      omega

theorem greedy_run (r f j s : Nat) (hs : s≤j) :
    greedy (fun a=>a+r) (f+1) j (s::List.range' (j+1) f)=runBound r (f+1) (j-s) := by
  induction f generalizing j s with
  | zero =>
    have he := range_valid r j s 0 hs
    simp only [List.range'_zero] at he
    by_cases h : j-s<r
    · simp [greedy,runBound,he.mpr h,h]
    · have h' : valid (fun a=>a+r) j [s]≠true := fun g=>h (he.mp g)
      simp [greedy,runBound,h,h']
  | succ f ih =>
    have he := range_valid r j s (f+1) hs
    simp only [List.range'_succ] at he
    rw [List.range'_succ]
    by_cases h : j-s<r
    · rw [greedy, if_pos (he.mpr h), runBound, if_pos h]
      change greedy (fun a=>a+r) (f+1) (j+1) ((j+1)::List.range' (j+1+1) f) +
        greedy (fun a=>a+r) (f+1) (j+1) (s::List.range' (j+1+1) f) =
          runBound r (f+1) 0 + runBound r (f+1) (j-s+1)
      have ha := ih (j+1) (j+1) (Nat.le_refl _)
      have hb := ih (j+1) s (by omega)
      have hh : j+1-s=(j-s)+1 := by omega
      rw [ha,hb,hh,Nat.sub_self]
    · have h' : valid (fun a=>a+r) j (s::(j+1)::List.range' (j+1+1) f)≠true := fun g=>h (he.mp g)
      simp [greedy,runBound,h,h']

theorem range_sorted (s f : Nat) : (List.range' s f).Pairwise (·<·) := by
  induction f generalizing s with
  | zero => simp
  | succ f ih =>
    rw [List.range'_succ,List.pairwise_cons]
    exact ⟨fun a ha=>by obtain ⟨i,hi,he⟩:=List.mem_range'.mp ha; omega, ih _⟩

theorem greedy_uniform (r m : Nat) : greedy (fun a=>a+r) m 0 (List.range m)=runBound r m 0 := by
  cases m with
  | zero => rfl
  | succ f =>
    rw [List.range_eq_range',List.range'_succ]
    exact greedy_run r f 0 0 (by omega)

/-- All adaptive trees whose rank-i deadline is at most i+r, including
those with additional restrictions, satisfy the uniform bound. -/
theorem uniform_tree_bound (D : Nat→Nat) (r m : Nat) (mono : ∀ a b,a≤b→D a≤D b)
    (hd : ∀ a,D a≤a+r) (t : Tree) (h : Legal D 0 (List.range m) t) :
    leaves t≤runBound r m 0 := by
  have hs : (List.range m).Pairwise (·<·) := by rw [List.range_eq_range']; exact range_sorted 0 m
  have hu := tree_bound D mono h hs
  rw [List.length_range] at hu
  have hr := greedy_relax D (fun a=>a+r) hd m 0 (List.range m)
  rw [greedy_uniform] at hr
  exact Nat.le_trans hu hr

/-- Partition the greedy paths by the length of their first block. -/
theorem run_first_block (r f s : Nat) : runBound r (f+1) s =
    ((List.range (min (r-s) (f+1))).map (fun i=>runBound r (f-i) 0)).sum := by
  induction f generalizing s with
  | zero =>
    by_cases h : s<r
    · have he : min (r-s) (0+1)=1 := by omega
      simp [runBound,h,he]
    · have he : min (r-s) (0+1)=0 := by omega
      simp [runBound,h,he]
  | succ f ih =>
    by_cases h : s<r
    · have he : min (r-s) (f+1+1)=min (r-(s+1)) (f+1)+1 := by omega
      rw [runBound,if_pos h,he,List.range_eq_range',List.range'_succ]
      simp only [List.map_cons,List.sum_cons,Nat.sub_zero]
      rw [ih (s+1)]
      congr 1
      rw [List.range'_succ_left (s:=0),← List.range_eq_range',List.map_map]
      apply congrArg List.sum
      apply List.map_congr_left
      intro i hi
      simp only [Function.comp_apply]
      congr 1
      omega
    · have he : min (r-s) (f+1+1)=0 := by omega
      simp [runBound,h,he]

/-- The uniform upper bound is exactly the restricted-composition
recurrence C(0)=1 and C(m)=sum_{1<=l<=min(r,m)} C(m-l). -/
def compositionCount (r m : Nat) : Nat := runBound r m 0

theorem composition_zero (r : Nat) : compositionCount r 0=1 := rfl

theorem composition_recurrence (r f : Nat) : compositionCount r (f+1)=
    ((List.range (min r (f+1))).map (fun i=>compositionCount r (f-i))).sum := by
  simpa [compositionCount] using run_first_block r f 0

theorem uniform_composition_bound (D : Nat→Nat) (r m : Nat) (mono : ∀ a b,a≤b→D a≤D b)
    (hd : ∀ a,D a≤a+r) (t : Tree) (h : Legal D 0 (List.range m) t) :
    leaves t≤compositionCount r m := uniform_tree_bound D r m mono hd t h

/-- Some a requests rank a; none requests a site in the lucky support.
All of these events are nonlucky, so a requested rank cannot be vacant. -/
inductive RequestLegal : List (Option Nat) → List Nat → Tree → Prop
  | dead (qs xs) : RequestLegal qs xs .dead
  | leaf : RequestLegal [] [] .leaf
  | one {p qs xs a t} : (∀ x∈xs,p≠some x) → a∈xs →
      RequestLegal qs (xs.erase a) t → RequestLegal (p::qs) xs (.one a t)
  | two {p qs xs a b l r} : (∀ x∈xs,p≠some x) → a∈xs → b∈xs → a≠b →
      RequestLegal qs (xs.erase a) l → RequestLegal qs (xs.erase b) r →
      RequestLegal (p::qs) xs (.two a b l r)

def deadline (qs : List (Option Nat)) (a : Nat) : Nat := qs.idxOf (some a)

theorem request_valid (pref qs : List (Option Nat)) (p : Option Nat) (xs : List Nat)
    (hprev : ∀ a∈xs, some a∉pref) (hreq : ∀ a∈xs,p≠some a) :
    valid (deadline (pref++p::qs)) pref.length xs=true := by
  rw [valid_iff]
  intro a ha
  unfold deadline
  rw [List.idxOf_append]
  simp [hprev a ha,List.idxOf_cons,hreq a ha]

theorem extend_previous (pref : List (Option Nat)) (p : Option Nat) (xs : List Nat) (b : Nat)
    (hprev : ∀ a∈xs,some a∉pref) (hreq : ∀ a∈xs,p≠some a) :
    ∀ a∈xs.erase b,some a∉pref++[p] := by
  intro a ha
  have hm := List.mem_of_mem_erase ha
  simp [List.mem_append,hprev a hm,Ne.symm (hreq a hm)]

theorem request_deadline_aux {qs xs t} (h : RequestLegal qs xs t) (pref : List (Option Nat))
    (hprev : ∀ a∈xs,some a∉pref) : Legal (deadline (pref++qs)) pref.length xs t := by
  induction h generalizing pref with
  | dead qs xs => exact .dead _ _
  | leaf => exact .leaf _
  | @one p qs xs a t hreq ha h ih =>
    apply Legal.one (request_valid pref qs p xs hprev hreq) ha
    have hc := ih (pref++[p]) (extend_previous pref p xs a hprev hreq)
    simpa [List.append_assoc] using hc
  | @two p qs xs a b l r hreq ha hb hab hl hr ihl ihr =>
    refine Legal.two (request_valid pref qs p xs hprev hreq) ha hb hab ?_ ?_
    · have hc := ihl (pref++[p]) (extend_previous pref p xs a hprev hreq)
      simpa [List.append_assoc] using hc
    · have hc := ihr (pref++[p]) (extend_previous pref p xs b hprev hreq)
      simpa [List.append_assoc] using hc

theorem request_deadline {qs xs t} (h : RequestLegal qs xs t) : Legal (deadline qs) 0 xs t := by
  have hc := request_deadline_aux h [] (by simp)
  simpa using hc

/-- Ranks 0,...,d-1 are precisely the requested nonlucky sites, sorted by
first occurrence. Ranks >=d represent sites that are never requested.
The deadline of an unrequested rank is the length of the list. -/
def Ranked (qs : List (Option Nat)) (d : Nat) : Prop :=
  (∀ a, a<d → some a∈qs) ∧
  (∀ a, d≤a → some a∉qs) ∧
  (∀ a b, a<b → b<d → deadline qs a<deadline qs b)

theorem deadline_mono {qs d} (h : Ranked qs d) : ∀ a b,a≤b → deadline qs a≤deadline qs b := by
  intro a b hab
  by_cases hb : b<d
  · by_cases he : a=b
    · subst b; exact Nat.le_refl _
    · exact Nat.le_of_lt (h.2.2 a b (by omega) hb)
  · unfold deadline
    rw [List.idxOf_eq_length (h.2.1 b (by omega))]
    exact List.idxOf_le_length

theorem deadline_gap {qs d} (h : Ranked qs d) (a e : Nat) (he : a+e<d) :
    deadline qs a+e≤deadline qs (a+e) := by
  induction e with
  | zero => simp
  | succ e ih =>
    have hp := ih (by omega)
    have hg := h.2.2 (a+e) (a+(e+1)) (by omega) he
    omega

theorem deadline_bound {qs d r} (h : Ranked qs d) (hlen : qs.length=d+r) (a : Nat) :
    deadline qs a≤a+r := by
  by_cases ha : a<d
  · have hb : a+(d-1-a)=d-1 := by omega
    have hg := deadline_gap h a (d-1-a) (by omega)
    rw [hb] at hg
    have hm := List.idxOf_lt_length_iff.mpr (h.1 (d-1) (by omega))
    change deadline qs (d-1)<qs.length at hm
    omega
  · unfold deadline
    rw [List.idxOf_eq_length (h.2.1 a (by omega)),hlen]
    omega

theorem ranked_request_bound {qs d r t} (h : Ranked qs d) (hlen : qs.length=d+r)
    (ht : RequestLegal qs (List.range qs.length) t) : leaves t≤compositionCount r qs.length := by
  exact uniform_composition_bound (deadline qs) r qs.length (deadline_mono h)
    (deadline_bound h hlen) t (request_deadline ht)

/-- A direct literal parking-tree model. The event type retains physical
preferences; nonlucky events also retain the optional rank of the request.
A lucky event has a deterministic action and contributes no branch. -/
inductive Event where
  | lucky (p : Nat)
  | nonlucky (p : Nat) (req : Option Nat)

def requests : List Event → List (Option Nat)
  | [] => []
  | .lucky _::es => requests es
  | .nonlucky _ req::es => req::requests es

/-- Exact nearest-free relation on a finite list of physical vacancies. -/
def Near (holes : List Nat) (p d : Nat) : Prop :=
  d∈holes ∧ ((d<p ∧ ∀ z∈holes, ¬(d<z ∧ z<p)) ∨
             (p<d ∧ ∀ z∈holes, ¬(p<z ∧ z<d)))

theorem near_left_unique {holes p a b} (ha : Near holes p a) (hb : Near holes p b)
    (h1 : a<p) (h2 : b<p) : a=b := by
  rcases ha.2 with hl|hr
  · rcases hb.2 with gl|gr
    · by_cases hne : a=b
      · exact hne
      · exfalso
        by_cases h : a<b
        · exact hl.2 b hb.1 ⟨h,h2⟩
        · exact gl.2 a ha.1 ⟨by omega,h1⟩
    · omega
  · omega

theorem near_right_unique {holes p a b} (ha : Near holes p a) (hb : Near holes p b)
    (h1 : p<a) (h2 : p<b) : a=b := by
  rcases ha.2 with hl|hr
  · omega
  · rcases hb.2 with gl|gr
    · omega
    · by_cases hne : a=b
      · exact hne
      · exfalso
        by_cases h : a<b
        · exact gr.2 a ha.1 ⟨h1,h⟩
        · exact hr.2 b hb.1 ⟨h2,by omega⟩

theorem near_at_most_two {holes p a b c} (ha : Near holes p a) (hb : Near holes p b)
    (hc : Near holes p c) : a=b ∨ a=c ∨ b=c := by
  rcases ha.2 with hla|hra <;> rcases hb.2 with hlb|hrb <;> rcases hc.2 with hlc|hrc
  · exact Or.inl (near_left_unique ha hb hla.1 hlb.1)
  · exact Or.inl (near_left_unique ha hb hla.1 hlb.1)
  · exact Or.inr (Or.inl (near_left_unique ha hc hla.1 hlc.1))
  · exact Or.inr (Or.inr (near_right_unique hb hc hrb.1 hrc.1))
  · exact Or.inr (Or.inr (near_left_unique hb hc hlb.1 hlc.1))
  · exact Or.inr (Or.inl (near_right_unique ha hc hra.1 hrc.1))
  · exact Or.inl (near_right_unique ha hb hra.1 hrb.1)
  · exact Or.inl (near_right_unique ha hb hra.1 hrb.1)

def RankVacant (loc : Nat→Nat) (holes xs : List Nat) : Prop :=
  ∀ a∈xs,loc a∈holes

theorem rank_vacant_lucky {loc holes xs p} (h : RankVacant loc holes xs)
    (hp : ∀ a∈xs,loc a≠p) : RankVacant loc (holes.erase p) xs := by
  intro a ha
  exact (List.mem_erase_of_ne (hp a ha)).mpr (h a ha)

theorem rank_vacant_nonlucky {loc holes xs a} (hinj : Function.Injective loc)
    (hn : xs.Nodup) (h : RankVacant loc holes xs) :
    RankVacant loc (holes.erase (loc a)) (xs.erase a) := by
  intro b hb
  have hne : b≠a := fun he=>hn.not_mem_erase (he ▸ hb)
  exact (List.mem_erase_of_ne (fun he=>hne (hinj he))).mpr (h b (List.mem_of_mem_erase hb))

/-- The nonlucky branches remove physical vacancies at their rank locations.
All nonlucky requests to ranked sites are identified with their location.
The lucky sites lie outside the current remaining rank locations. Dead
branches can be pruned; a leaf is complete only with no remaining events
and no vacancies. -/
inductive ParkingLegal (loc : Nat→Nat) : List Event → List Nat → List Nat → Tree → Prop
  | dead (es holes xs) : ParkingLegal loc es holes xs .dead
  | leaf : ParkingLegal loc [] [] [] .leaf
  | lucky {p es holes xs t} : p∈holes → (∀ a∈xs,loc a≠p) →
      ParkingLegal loc es (holes.erase p) xs t → ParkingLegal loc (.lucky p::es) holes xs t
  | one {p req es holes xs a t} : p∉holes → (∀ b,req=some b→loc b=p) →
      a∈xs → Near holes p (loc a) → ParkingLegal loc es (holes.erase (loc a)) (xs.erase a) t →
      ParkingLegal loc (.nonlucky p req::es) holes xs (.one a t)
  | two {p req es holes xs a b l r} : p∉holes → (∀ c,req=some c→loc c=p) →
      a∈xs → b∈xs → a≠b → Near holes p (loc a) → Near holes p (loc b) →
      ParkingLegal loc es (holes.erase (loc a)) (xs.erase a) l →
      ParkingLegal loc es (holes.erase (loc b)) (xs.erase b) r →
      ParkingLegal loc (.nonlucky p req::es) holes xs (.two a b l r)

theorem parking_request {loc es holes xs t} (h : ParkingLegal loc es holes xs t)
    (hinj : Function.Injective loc) (hn : xs.Nodup) (hv : RankVacant loc holes xs) :
    RequestLegal (requests es) xs t := by
  induction h with
  | dead es holes xs => exact .dead _ _
  | leaf => exact .leaf
  | @lucky p es holes xs t hp hdis h ih =>
    exact ih hn (rank_vacant_lucky hv hdis)
  | @one p req es holes xs a t hp hreq ha hnear h ih =>
    have hq : ∀ b∈xs,req≠some b := by
      intro b hb he
      exact hp ((hreq b he) ▸ hv b hb)
    exact .one hq ha (ih (hn.erase a) (rank_vacant_nonlucky hinj hn hv))
  | @two p req es holes xs a b l r hp hreq ha hb hab hna hnb hl hr ihl ihr =>
    have hq : ∀ c∈xs,req≠some c := by
      intro c hc he
      exact hp ((hreq c he) ▸ hv c hc)
    exact .two hq ha hb hab (ihl (hn.erase a) (rank_vacant_nonlucky hinj hn hv))
      (ihr (hn.erase b) (rank_vacant_nonlucky hinj hn hv))

/-- The bound on a literal finite-street trace tree with prescribed lucky
events and rank-normalized nonlucky requests. No geometric relaxation
is assumed in the input; the proof passes through the deadline tree. -/
theorem literal_parking_bound {loc es holes d r t} (hinj : Function.Injective loc)
    (hrank : Ranked (requests es) d) (hlen : (requests es).length=d+r)
    (hv : RankVacant loc holes (List.range (requests es).length))
    (h : ParkingLegal loc es holes (List.range (requests es).length) t) :
    leaves t≤compositionCount r (requests es).length := by
  exact ranked_request_bound hrank hlen (parking_request h hinj List.nodup_range hv)

/-- Executable nearest-vacancy test equivalent to the literal relation. -/
def nearB (holes : List Nat) (p d : Nat) : Bool :=
  holes.contains d && ((decide (d<p) && holes.all (fun z=>decide (¬(d<z ∧ z<p)))) ||
    (decide (p<d) && holes.all (fun z=>decide (¬(p<z ∧ z<d)))))

theorem nearB_spec (holes : List Nat) (p d : Nat) : nearB holes p d=true ↔ Near holes p d := by
  simp only [nearB,Near,Bool.and_eq_true,Bool.or_eq_true,List.contains_iff_mem,List.all_eq_true,decide_eq_true_eq]

def choices (loc : Nat→Nat) (holes xs : List Nat) (p : Nat) : List Nat :=
  xs.filter (fun a=>nearB holes p (loc a))

theorem choices_spec (loc : Nat→Nat) (holes xs : List Nat) (p a : Nat) :
    a∈choices loc holes xs p ↔ a∈xs ∧ Near holes p (loc a) := by
  simp [choices,nearB_spec]

theorem choices_length {loc holes xs p} (hinj : Function.Injective loc) (hn : xs.Nodup) :
    (choices loc holes xs p).length≤2 := by
  have hn' : (choices loc holes xs p).Nodup := List.filter_sublist.nodup hn
  cases hc : choices loc holes xs p with
  | nil => simp
  | cons a rest => cases rest with
    | nil => simp
    | cons b rest => cases rest with
      | nil => simp
      | cons c rest =>
        have ha : a∈choices loc holes xs p := by simp [hc]
        have hb : b∈choices loc holes xs p := by simp [hc]
        have hd : c∈choices loc holes xs p := by simp [hc]
        have he := near_at_most_two ((choices_spec _ _ _ _ _).mp ha).2
          ((choices_spec _ _ _ _ _).mp hb).2 ((choices_spec _ _ _ _ _).mp hd).2
        rw [hc,List.nodup_cons,List.nodup_cons] at hn'
        rcases he with he|he|he
        · have hab := hinj he
          subst b
          exact False.elim (hn'.1 (by simp))
        · have hac := hinj he
          subst c
          exact False.elim (hn'.1 (by simp))
        · have hbc := hinj he
          subst c
          exact False.elim (hn'.2.1 (by simp))

def luckyGuard (loc : Nat→Nat) (holes xs : List Nat) (p : Nat) : Bool :=
  holes.contains p && xs.all (fun a=>decide (loc a≠p))

def requestMatches (loc : Nat→Nat) (p : Nat) : Option Nat→Bool
  | none => true
  | some a => decide (loc a=p)

def nonluckyGuard (loc : Nat→Nat) (holes : List Nat) (p : Nat) (req : Option Nat) : Bool :=
  !holes.contains p && requestMatches loc p req

theorem luckyGuard_spec (loc : Nat→Nat) (holes xs : List Nat) (p : Nat) :
    luckyGuard loc holes xs p=true ↔ p∈holes ∧ ∀ a∈xs,loc a≠p := by
  simp [luckyGuard,List.all_eq_true]

theorem nonluckyGuard_spec (loc : Nat→Nat) (holes : List Nat) (p : Nat) (req : Option Nat) :
    nonluckyGuard loc holes p req=true ↔ p∉holes ∧ (∀ b,req=some b→loc b=p) := by
  cases req <;> simp [nonluckyGuard,requestMatches]

/-- Exact recursive history count for rank-normalized events. Every valid
lucky event is forced; every valid nonlucky event contributes one branch
for each nearest physical vacancy with a remaining nonlucky rank. -/
def literalCount (loc : Nat→Nat) : List Event→List Nat→List Nat→Nat
  | [],holes,xs => if holes=[] ∧ xs=[] then 1 else 0
  | .lucky p::es,holes,xs =>
      if luckyGuard loc holes xs p then literalCount loc es (holes.erase p) xs else 0
  | .nonlucky p req::es,holes,xs =>
      if nonluckyGuard loc holes p req then
        ((choices loc holes xs p).map (fun a=>literalCount loc es (holes.erase (loc a)) (xs.erase a))).sum
      else 0

/-- The full literal branching tree, using the at-most-two property of
nearest vacancies. The guard excludes any event incompatible with the
prescribed lucky-site support. -/
def literalTree (loc : Nat→Nat) : List Event→List Nat→List Nat→Tree
  | [],holes,xs => if holes=[] ∧ xs=[] then .leaf else .dead
  | .lucky p::es,holes,xs =>
      if luckyGuard loc holes xs p then literalTree loc es (holes.erase p) xs else .dead
  | .nonlucky p req::es,holes,xs =>
      if nonluckyGuard loc holes p req then
        match choices loc holes xs p with
        | [a] => .one a (literalTree loc es (holes.erase (loc a)) (xs.erase a))
        | [a,b] => .two a b (literalTree loc es (holes.erase (loc a)) (xs.erase a))
            (literalTree loc es (holes.erase (loc b)) (xs.erase b))
        | _ => .dead
      else .dead

theorem literal_tree_legal (loc : Nat→Nat) (es : List Event) (holes xs : List Nat) (hn : xs.Nodup) :
    ParkingLegal loc es holes xs (literalTree loc es holes xs) := by
  induction es generalizing holes xs with
  | nil =>
    by_cases h : holes=[] ∧ xs=[]
    · obtain ⟨rfl,rfl⟩:=h; exact .leaf
    · simpa [literalTree,h] using ParkingLegal.dead (loc:=loc) [] holes xs
  | cons e es ih => cases e with
    | lucky p =>
      by_cases hg : luckyGuard loc holes xs p=true
      · have h := (luckyGuard_spec _ _ _ _).mp hg
        rw [literalTree,if_pos hg]
        exact .lucky h.1 h.2 (ih _ _ hn)
      · simpa [literalTree,hg] using ParkingLegal.dead (loc:=loc) (.lucky p::es) holes xs
    | nonlucky p req =>
      by_cases hg : nonluckyGuard loc holes p req=true
      · have h := (nonluckyGuard_spec _ _ _ _).mp hg
        rw [literalTree,if_pos hg]
        have hn' : (choices loc holes xs p).Nodup := List.filter_sublist.nodup hn
        cases hc : choices loc holes xs p with
        | nil => exact .dead _ _ _
        | cons a rest => cases rest with
          | nil =>
            have ha := (choices_spec loc holes xs p a).mp (by simp [hc])
            exact .one h.1 h.2 ha.1 ha.2 (ih _ _ (hn.erase a))
          | cons b rest => cases rest with
            | nil =>
              have ha := (choices_spec loc holes xs p a).mp (by simp [hc])
              have hb := (choices_spec loc holes xs p b).mp (by simp [hc])
              have hab : a≠b := by
                rw [hc,List.nodup_cons] at hn'
                simpa using hn'.1
              exact .two h.1 h.2 ha.1 hb.1 hab ha.2 hb.2 (ih _ _ (hn.erase a)) (ih _ _ (hn.erase b))
            | cons c rest => exact .dead _ _ _
      · simpa [literalTree,hg] using ParkingLegal.dead (loc:=loc) (.nonlucky p req::es) holes xs

theorem literal_tree_count (loc : Nat→Nat) (hinj : Function.Injective loc)
    (es : List Event) (holes xs : List Nat) (hn : xs.Nodup) :
    leaves (literalTree loc es holes xs)=literalCount loc es holes xs := by
  induction es generalizing holes xs with
  | nil => by_cases h : holes=[] ∧ xs=[] <;> simp [literalTree,literalCount,h,leaves]
  | cons e es ih => cases e with
    | lucky p => by_cases hg : luckyGuard loc holes xs p=true <;> simp [literalTree,literalCount,hg,leaves,ih _ _ hn]
    | nonlucky p req =>
      by_cases hg : nonluckyGuard loc holes p req=true
      · rw [literalTree,literalCount,if_pos hg,if_pos hg]
        have hl := choices_length (p:=p) (holes:=holes) hinj hn
        cases hc : choices loc holes xs p with
        | nil => rfl
        | cons a rest => cases rest with
          | nil => simpa [leaves] using ih (holes.erase (loc a)) (xs.erase a) (hn.erase a)
          | cons b rest => cases rest with
            | nil => simp [leaves,ih _ _ (hn.erase a),ih _ _ (hn.erase b)]
            | cons c rest => simp [hc] at hl
      · simp [literalTree,literalCount,hg,leaves]

/-- Direct bound on the literal recursive history count. The only
normalization hypotheses are the physical rank map, rank ordering by
first nonlucky request, and the number of unrequested nonlucky sites. -/
theorem literal_count_bound {loc es holes d r} (hinj : Function.Injective loc)
    (hrank : Ranked (requests es) d) (hlen : (requests es).length=d+r)
    (hv : RankVacant loc holes (List.range (requests es).length)) :
    literalCount loc es holes (List.range (requests es).length)≤compositionCount r (requests es).length := by
  rw [← literal_tree_count loc hinj _ _ _ List.nodup_range]
  exact literal_parking_bound hinj hrank hlen hv (literal_tree_legal _ _ _ _ List.nodup_range)

#print axioms valid_dom
#print axioms greedy_mono
#print axioms greedy_relax
#print axioms erase_dom_tail
#print axioms erase_dom_second
#print axioms tree_bound
#print axioms greedy_tree_count
#print axioms greedy_tree_legal
#print axioms relaxed_optimum
#print axioms greedy_run
#print axioms greedy_uniform
#print axioms uniform_tree_bound
#print axioms run_first_block
#print axioms composition_recurrence
#print axioms uniform_composition_bound
#print axioms request_deadline
#print axioms deadline_mono
#print axioms deadline_bound
#print axioms ranked_request_bound
#print axioms near_at_most_two
#print axioms parking_request
#print axioms literal_parking_bound
#print axioms choices_spec
#print axioms choices_length
#print axioms literal_tree_legal
#print axioms literal_tree_count
#print axioms literal_count_bound

end DeadlineGreedy29
