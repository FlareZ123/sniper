import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace RepeatLucky100

-- A weighted prefix distribution; its entries need not be unique for soundness.
abbrev Dist := List (Nat × Nat)
def eval (D : Dist) (f : Nat → Nat) : Nat := (D.map fun (h,w) => w*f h).sum

def insert (h w : Nat) : Dist → Dist
  | [] => [(h,w)]
  | (x,v)::xs => if x=h then (x,v+w)::xs else (x,v)::insert h w xs

theorem eval_insert (h w : Nat) (D : Dist) (f : Nat → Nat) :
    eval (insert h w D) f = eval D f + w*f h := by
  induction D with
  | nil => simp [insert,eval]
  | cons p xs ih =>
    rcases p with ⟨x,v⟩
    by_cases hx : x=h
    · subst x
      simp [insert,eval,Nat.add_mul]
      omega
    · simp [insert,hx,eval] at ih ⊢
      omega

def merge (D A : Dist) : Dist := D.foldl (fun A (h,w) => insert h w A) A

theorem eval_merge (D A : Dist) (f : Nat → Nat) :
    eval (merge D A) f = eval A f + eval D f := by
  induction D generalizing A with
  | nil => simp [merge,eval]
  | cons p xs ih =>
    rcases p with ⟨h,w⟩
    simp [merge,List.foldl_cons,eval] at ih ⊢
    rw [ih,show ((insert h w A).map (fun x => x.2*f x.1)).sum =
      (A.map (fun x => x.2*f x.1)).sum+w*f h from eval_insert h w A f]
    omega

def transition (step : Nat → Nat → List Nat) (D : Dist) (a : Nat) : Dist :=
  merge (D.flatMap fun (h,w) => (step h a).map fun g => (g,w)) []

theorem eval_transition (step : Nat → Nat → List Nat) (D : Dist) (a : Nat) (f : Nat → Nat) :
    eval (transition step D a) f = eval D (fun h => ((step h a).map f).sum) := by
  simp only [transition,eval_merge]
  induction D with
  | nil => rfl
  | cons p xs ih =>
    rcases p with ⟨h,w⟩
    simp [eval,List.map_append,List.sum_append] at ih ⊢
    have he : (((step h a).map fun g => w*f g).sum) = w*((step h a).map f).sum := by
      induction (step h a) with
      | nil => simp
      | cons g gs ih => simp [Nat.mul_add,ih]
    simp only [Function.comp_def]
    rw [he]
    omega

def count (step : Nat → Nat → List Nat) (h : Nat) : List Nat → Nat
  | [] => 1
  | a::as => ((step h a).map (fun g => count step g as)).sum

def advanceAvail (seed avail : List Nat) (a : Nat) : List Nat :=
  if seed.contains a then avail else avail.erase a

def admissible (seed avail : List Nat) : List Nat → Prop
  | [] => True
  | a::as => a ∈ avail ∧ admissible seed (advanceAvail seed avail a) as

def check (step : Nat → Nat → List Nat) (cap : Nat → Nat) (B : Nat)
    (seed : List Nat) : Nat → List Nat → Dist → Bool
  | 0, _, D => eval D cap ≤ B
  | k+1, avail, D => if eval D cap ≤ B then true else
      avail.all fun a => check step cap B seed k (advanceAvail seed avail a) (transition step D a)

theorem eval_mono (D : Dist) (f g : Nat → Nat) (h : ∀ x, f x ≤ g x) : eval D f ≤ eval D g := by
  induction D with
  | nil => simp [eval]
  | cons p xs ih =>
    rcases p with ⟨x,w⟩
    exact Nat.add_le_add (Nat.mul_le_mul_left w (h x)) ih

theorem sum_map_mono (L : List Nat) (f g : Nat → Nat) (h : ∀ x, f x ≤ g x) :
    (L.map f).sum ≤ (L.map g).sum := by
  induction L with
  | nil => exact Nat.le_refl _
  | cons x xs ih => exact Nat.add_le_add (h x) ih

theorem count_le_cap (step : Nat → Nat → List Nat) (cap : Nat → Nat)
    (hc1 : ∀ h, 1 ≤ cap h) (hc2 : ∀ h a, ((step h a).map cap).sum ≤ cap h)
    (h : Nat) (word : List Nat) : count step h word ≤ cap h := by
  induction word generalizing h with
  | nil => exact hc1 h
  | cons a as ih =>
    exact Nat.le_trans (sum_map_mono (step h a) (fun g => count step g as) cap ih) (hc2 h a)

theorem check_sound (step : Nat → Nat → List Nat) (cap : Nat → Nat)
    (hc1 : ∀ h, 1 ≤ cap h) (hc2 : ∀ h a, ((step h a).map cap).sum ≤ cap h)
    (B : Nat) (seed avail : List Nat) (D : Dist) (word : List Nat)
    (hw : admissible seed avail word)
    (hc : check step cap B seed word.length avail D = true) :
    eval D (fun h => count step h word) ≤ B := by
  induction word generalizing avail D with
  | nil =>
    simp [check] at hc
    exact Nat.le_trans (eval_mono D _ _ (fun h => hc1 h)) hc
  | cons a as ih =>
    rw [List.length_cons, check] at hc
    split at hc
    · rename_i hle
      exact Nat.le_trans (eval_mono D _ _ (fun h => count_le_cap step cap hc1 hc2 h (a::as))) hle
    · have hbranch : check step cap B seed as.length (advanceAvail seed avail a) (transition step D a) = true :=
        List.all_eq_true.mp hc a hw.1
      have hs := ih (advanceAvail seed avail a) (transition step D a) hw.2 hbranch
      rw [eval_transition] at hs
      exact hs

-- Literal 0-based hole masks on twelve positions.  Outside the valid mask range
-- or palette, the transition is empty (this makes the abstract cap hypothesis global).
def holes (h : Nat) : List Nat := (List.range 12).filter (fun i => h.testBit i)
def remove (h a : Nat) : Nat := h - (2^a)
def step12 (h a : Nat) : List Nat :=
  if h < 4096 && a < 12 then
    if h.testBit a then [remove h a] else
      let lo := h % 2^a
      let hi := h-lo
      (if lo>0 then [remove h lo.log2] else []) ++
      (if hi>0 then [h-(hi-(hi &&& (hi-1)))] else [])
  else []

-- Build exact adaptive caps in increasing mask order.  All legal children
-- have smaller masks.  The separate capOK check certifies the table.
def capArray : Array Nat := (List.range 4096).foldl (fun A h =>
  if h=0 then A.push 1 else A.push ((List.range 12).foldl (fun v a =>
    max v (((step12 h a).map (fun g => A[g]?.getD 0)).sum)) 1)) #[]

def cap12 (h : Nat) : Nat := if h<4096 then capArray[h]?.getD 1 else 1

def seedCheck (s : Nat) : Bool :=
  let S := holes s
  if 1 ≤ S.length && S.length ≤ 6 then
    check step12 cap12 462 S (12-S.length) (List.range 12) [(4095-s,1)]
  else true

def capOK : Bool := (List.range 4096).all fun h =>
  1 ≤ cap12 h && (List.range 12).all fun a => ((step12 h a).map cap12).sum ≤ cap12 h

def seedOK : Bool := (List.range 4096).all seedCheck

theorem cap_positive (hc : capOK = true) (h : Nat) : 1 ≤ cap12 h := by
  by_cases hh : h < 4096
  · have hh' := List.all_eq_true.mp hc h (List.mem_range.mpr hh)
    exact of_decide_eq_true (Bool.and_eq_true_iff.mp hh').1
  · simp [cap12,hh]

theorem cap_super (hc : capOK = true) (h a : Nat) : ((step12 h a).map cap12).sum ≤ cap12 h := by
  by_cases hh : h < 4096
  · by_cases ha : a < 12
    · have hrow := List.all_eq_true.mp hc h (List.mem_range.mpr hh)
      exact of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true_iff.mp hrow).2 a (List.mem_range.mpr ha))
    · simp [step12,ha]
  · simp [step12,hh]

-- Fully quantified checker-to-fixed-word implication; the two Boolean premises
-- are the only finite computational obligations for this twelve-site bound.
theorem twelve_upper (hc : capOK = true) (hs : seedOK = true)
    (s : Nat) (word : List Nat) (hmask : s < 4096)
    (hk : 1 ≤ (holes s).length ∧ (holes s).length ≤ 6)
    (hlen : word.length = 12-(holes s).length)
    (hw : admissible (holes s) (List.range 12) word) : count step12 (4095-s) word ≤ 462 := by
  have h := List.all_eq_true.mp hs s (List.mem_range.mpr hmask)
  simp [seedCheck,hk.1,hk.2] at h
  have h' : check step12 cap12 462 (holes s) word.length (List.range 12) [(4095-s,1)] = true := by
    rw [hlen];exact h
  have hu := check_sound step12 cap12 (cap_positive hc) (cap_super hc) 462 (holes s)
    (List.range 12) [(4095-s,1)] word hw h'
  simpa [eval] using hu

-- The forward minimality-marker compression.  A zero marker denotes an empty
-- set. All actual displacements in the successor gap are strictly above z.
def marker (xs : List Nat) : Nat := xs.foldr max 0

def moveMarker (z a x : Nat) : Nat := if x=0 then 0 else if x≤a then z else x

theorem marker_append (xs ys : List Nat) : marker (xs++ys) = max (marker xs) (marker ys) := by
  induction xs with
  | nil => simp [marker]
  | cons x xs ih => simp only [List.cons_append,marker,List.foldr_cons] at ih ⊢;rw [ih];omega

theorem marker_ge_iff (xs : List Nat) (b : Nat) (hb : 0 < b) : b ≤ marker xs ↔ ∃ x ∈ xs, b ≤ x := by
  induction xs with
  | nil => simp [marker,show ¬b≤0 by omega]
  | cons x xs ih =>
    change b ≤ max x (marker xs) ↔ ∃ y ∈ x::xs, b≤y
    constructor
    · intro h
      by_cases hx : b≤x
      · exact ⟨x,by simp,hx⟩
      · have ht : b≤marker xs := by omega
        obtain ⟨y,hy,hby⟩ := ih.mp ht
        exact ⟨y,by simp [hy],hby⟩
    · rintro ⟨y,hy,hby⟩
      rcases List.mem_cons.mp hy with rfl | hy
      · exact Nat.le_trans hby (Nat.le_max_left _ _)
      · exact Nat.le_trans (ih.mpr ⟨y,hy,hby⟩) (Nat.le_max_right _ _)

theorem move_mono_gap (z a x y : Nat) (_hx : x=0 ∨ z<x) (hy : y=0 ∨ z<y) (hxy : x≤y) :
    moveMarker z a x ≤ moveMarker z a y := by
  unfold moveMarker
  by_cases hx0 : x=0 <;> by_cases hy0 : y=0 <;> by_cases hxa : x≤a <;> by_cases hya : y≤a <;> simp [hx0,hy0,hxa,hya] <;> omega

theorem marker_in_gap (xs : List Nat) (z : Nat) (h : ∀ x ∈ xs, z<x) :
    marker xs = 0 ∨ z < marker xs := by
  cases xs with
  | nil => exact Or.inl rfl
  | cons x xs => have hx := h x (by simp); simp [marker]; omega

theorem marker_move (xs : List Nat) (z a : Nat) (h : ∀ x ∈ xs, z<x) :
    marker (xs.map (moveMarker z a)) = moveMarker z a (marker xs) := by
  induction xs with
  | nil => simp [marker,moveMarker]
  | cons x xs ih =>
    have hx : z<x := h x (by simp)
    have ht : ∀ y ∈ xs, z<y := fun y hy => h y (by simp [hy])
    have hg := marker_in_gap xs z ht
    simp only [List.map_cons,marker,List.foldr_cons] at ih ⊢
    rw [ih ht]
    change max (moveMarker z a x) (moveMarker z a (marker xs)) = moveMarker z a (max x (marker xs))
    by_cases hxm : x≤marker xs
    · have hm := move_mono_gap z a x (marker xs) (Or.inr hx) hg hxm
      simp [Nat.max_eq_right hxm,Nat.max_eq_right hm]
    · have hmx : marker xs≤x := by omega
      have hm := move_mono_gap z a (marker xs) x hg (Or.inr hx) hmx
      simp [Nat.max_eq_left hmx,Nat.max_eq_left hm]

theorem merge_marker_update (X Y : List Nat) (z a : Nat) (hY : ∀ x ∈ Y, z<x) :
    marker ((Y.map (moveMarker z a)) ++ X ++ (if z<a then [z] else [])) =
      max (moveMarker z a (marker Y)) (max (marker X) (if z<a then z else 0)) := by
  rw [marker_append,marker_append,marker_move Y z a hY]
  split <;> simp [marker]

#print axioms eval_insert
#print axioms eval_merge
#print axioms eval_transition
#print axioms check_sound
#print axioms twelve_upper
#print axioms marker_ge_iff
#print axioms marker_move
#print axioms merge_marker_update

-- Executable exact evaluations, not kernel reductions of the large instances.
#eval capOK
#eval seedOK

end RepeatLucky100
