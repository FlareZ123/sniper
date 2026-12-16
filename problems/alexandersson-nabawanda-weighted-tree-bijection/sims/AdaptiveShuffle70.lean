import Std
namespace AdaptiveShuffle70

/-- Stable selection by a Boolean mask. `b=true` selects the recursive part. -/
def pick {α : Type} (b : Bool) : List Bool → List α → List α
  | m::ms, x::xs => if m == b then x :: pick b ms xs else pick b ms xs
  | _, _ => []

def weave {α : Type} : List Bool → List α → List α → List α
  | true::ms, a::as, bs => a :: weave ms as bs
  | false::ms, as, b::bs => b :: weave ms as bs
  | _, _, _ => []

def countL : List Bool → Nat
  | [] => 0
  | true::ms => countL ms + 1
  | false::ms => countL ms

theorem countL_le (ms : List Bool) : countL ms ≤ ms.length := by
  induction ms with
  | nil => simp [countL]
  | cons m ms ih => cases m <;> simp [countL] <;> omega

theorem pick_lengths {α : Type} (ms : List Bool) (xs : List α)
    (h : ms.length = xs.length) :
    (pick true ms xs).length = countL ms ∧
    (pick false ms xs).length = ms.length - countL ms := by
  induction ms generalizing xs with
  | nil => simp [pick, countL]
  | cons m ms ih =>
    cases xs with
    | nil => simp at h
    | cons x xs =>
      have ht : ms.length = xs.length := by simpa using h
      obtain ⟨hl, hr⟩ := ih xs ht
      have hc := countL_le ms
      cases m <;> simp [pick, countL, hl, hr] <;> omega

theorem pick_perm {α : Type} (ms : List Bool) (xs : List α)
    (h : ms.length = xs.length) :
    (pick true ms xs ++ pick false ms xs).Perm xs := by
  induction ms generalizing xs with
  | nil => cases xs <;> simp_all [pick]
  | cons m ms ih =>
    cases xs with
    | nil => simp at h
    | cons x xs =>
      have ht : ms.length = xs.length := by simpa using h
      cases m with
      | true => simpa [pick] using (ih xs ht).cons x
      | false =>
        simpa [pick] using (List.perm_middle.trans ((ih xs ht).cons x))

theorem weave_pick {α : Type} (ms : List Bool) (xs : List α)
    (h : ms.length = xs.length) : weave ms (pick true ms xs) (pick false ms xs) = xs := by
  induction ms generalizing xs with
  | nil => cases xs <;> simp_all [weave]
  | cons m ms ih =>
    cases xs with
    | nil => simp at h
    | cons x xs =>
      have ht : ms.length = xs.length := by simpa using h
      cases m <;> simp [pick, weave, ih xs ht]

theorem pick_weave {α : Type} (ms : List Bool) (as bs : List α)
    (ha : as.length = countL ms) (hb : bs.length = ms.length - countL ms) :
    pick true ms (weave ms as bs) = as ∧ pick false ms (weave ms as bs) = bs := by
  induction ms generalizing as bs with
  | nil => cases as <;> cases bs <;> simp_all [countL, pick]
  | cons m ms ih =>
    have hc := countL_le ms
    cases m with
    | true =>
      cases as with
      | nil => simp [countL] at ha
      | cons a as =>
        have hat : as.length = countL ms := by simp [countL] at ha; omega
        have hbt : bs.length = ms.length - countL ms := by simp [countL] at hb; omega
        obtain ⟨hl, hr⟩ := ih as bs hat hbt
        simp [pick, weave, hl, hr]
    | false =>
      cases bs with
      | nil => simp [countL] at hb; omega
      | cons b bs =>
        have hat : as.length = countL ms := by simpa [countL] using ha
        have hbt : bs.length = ms.length - countL ms := by simp [countL] at hb; omega
        obtain ⟨hl, hr⟩ := ih as bs hat hbt
        simp [pick, weave, hl, hr]

theorem weave_length {α : Type} (ms : List Bool) (as bs : List α)
    (ha : as.length = countL ms) (hb : bs.length = ms.length - countL ms) :
    (weave ms as bs).length = ms.length := by
  induction ms generalizing as bs with
  | nil => rfl
  | cons m ms ih =>
    have hc := countL_le ms
    cases m with
    | true =>
      cases as with
      | nil => simp [countL] at ha
      | cons a as =>
        have hat : as.length = countL ms := by simp [countL] at ha; omega
        have hbt : bs.length = ms.length - countL ms := by simp [countL] at hb; omega
        simp [weave, ih as bs hat hbt]
    | false =>
      cases bs with
      | nil => simp [countL] at hb; omega
      | cons b bs =>
        have hat : as.length = countL ms := by simpa [countL] using ha
        have hbt : bs.length = ms.length - countL ms := by simp [countL] at hb; omega
        simp [weave, ih as bs hat hbt]

theorem weave_perm {α : Type} (ms : List Bool) (as bs : List α)
    (ha : as.length = countL ms) (hb : bs.length = ms.length - countL ms) :
    (weave ms as bs).Perm (as ++ bs) := by
  have h := pick_perm ms (weave ms as bs) (weave_length ms as bs ha hb).symm
  obtain ⟨hl, hr⟩ := pick_weave ms as bs ha hb
  rw [hl, hr] at h
  exact h.symm


def partA (rev : Bool) (ms : List Bool) (w : List Nat) : List Nat :=
  if rev then w.take (countL ms) else pick true ms w

def partB (rev : Bool) (ms : List Bool) (w : List Nat) : List Nat :=
  if rev then w.drop (countL ms) else pick false ms w

def join (rev : Bool) (ms : List Bool) (a b : List Nat) : List Nat :=
  if rev then weave ms a b else a ++ b

theorem part_lengths (rev : Bool) (ms : List Bool) (w : List Nat)
    (h : ms.length = w.length) :
    (partA rev ms w).length = countL ms ∧
    (partB rev ms w).length = ms.length - countL ms := by
  cases rev with
  | false => simpa [partA, partB] using pick_lengths ms w h
  | true =>
    have hc := countL_le ms
    simp [partA, partB, List.length_take, List.length_drop, ← h, Nat.min_eq_left hc]

theorem part_perm (rev : Bool) (ms : List Bool) (w : List Nat)
    (h : ms.length = w.length) :
    (partA rev ms w ++ partB rev ms w).Perm w := by
  cases rev with
  | false => simpa [partA, partB] using pick_perm ms w h
  | true => simp [partA, partB]

theorem join_perm (rev : Bool) (ms : List Bool) (a b : List Nat)
    (ha : a.length = countL ms) (hb : b.length = ms.length - countL ms) :
    (join rev ms a b).Perm (a ++ b) := by
  cases rev with
  | false => simp [join]
  | true => simpa [join] using weave_perm ms a b ha hb

theorem join_parts (rev : Bool) (ms : List Bool) (w : List Nat)
    (h : ms.length = w.length) :
    join (!rev) ms (partA rev ms w) (partB rev ms w) = w := by
  cases rev with
  | false => simpa [partA, partB, join] using weave_pick ms w h
  | true => simp [partA, partB, join]

theorem parts_join (rev : Bool) (ms : List Bool) (a b : List Nat)
    (ha : a.length = countL ms) (hb : b.length = ms.length - countL ms) :
    partA (!rev) ms (join rev ms a b) = a ∧
    partB (!rev) ms (join rev ms a b) = b := by
  cases rev with
  | false => simp [partA, partB, join, ← ha]
  | true => simpa [partA, partB, join] using pick_weave ms a b ha hb

def root (w : List Nat) : Nat := w.min?.getD 0

def rank (w : List Nat) : Nat := w.idxOf (root w)

theorem root_spec (w : List Nat) (hw : w ≠ []) :
    root w ∈ w ∧ ∀ x ∈ w, root w ≤ x := by
  cases he : w.min? with
  | none => exact (hw (List.min?_eq_none_iff.mp he)).elim
  | some a => simpa [root, he] using (List.min?_eq_some_iff.mp he)

theorem rank_lt (w : List Nat) (hw : w ≠ []) : rank w < w.length :=
  List.idxOf_lt_length_iff.mpr (root_spec w hw).1

theorem root_perm {w v : List Nat} (h : w.Perm v) (hw : w ≠ []) : root w = root v := by
  have hmem := (root_spec w hw).1
  have hv : v ≠ [] := List.ne_nil_of_mem (h.mem_iff.mp hmem)
  exact Nat.le_antisymm ((root_spec w hw).2 _ (h.mem_iff.mpr (root_spec v hv).1))
    ((root_spec v hv).2 _ (h.mem_iff.mp hmem))

theorem insert_erase_get {α : Type} (w : List α) (p : Nat) (hp : p < w.length) :
    (w.eraseIdx p).insertIdx p w[p] = w := by
  induction w generalizing p with
  | nil => simp at hp
  | cons x xs ih =>
    cases p with
    | zero => rfl
    | succ p =>
      have ht : p < xs.length := by simpa using hp
      simpa [List.eraseIdx_cons_succ, List.insertIdx_succ_cons] using congrArg (List.cons x) (ih p ht)

theorem restore_root (w : List Nat) (hw : w ≠ []) :
    (w.eraseIdx (rank w)).insertIdx (rank w) (root w) = w := by
  have hr := rank_lt w hw
  have hget : w[rank w] = root w := List.getElem_idxOf hr
  simpa only [hget] using insert_erase_get w (rank w) hr

theorem insert_root_perm (w v : List Nat) (hw : w ≠ [])
    (hv : v.Perm (w.eraseIdx (rank w))) :
    (v.insertIdx (rank w) (root w)).Perm w := by
  have hr := rank_lt w hw
  have hlen := List.length_eraseIdx_of_lt hr
  have hvlen := hv.length_eq
  have h1 := List.perm_insertIdx (root w) v (i := rank w) (by omega)
  have h2 := List.perm_insertIdx (root w) (w.eraseIdx (rank w)) (i := rank w) (by omega)
  rw [restore_root w hw] at h2
  exact h1.trans ((hv.cons _).trans h2.symm)

theorem insert_root_rank (w v : List Nat) (hw : w ≠ []) (hd : w.Nodup)
    (hv : v.Perm (w.eraseIdx (rank w))) :
    rank (v.insertIdx (rank w) (root w)) = rank w := by
  let z := v.insertIdx (rank w) (root w)
  have hp : z.Perm w := insert_root_perm w v hw hv
  have hz : z ≠ [] := List.ne_nil_of_mem (hp.mem_iff.mpr (root_spec w hw).1)
  have hd' := hp.nodup_iff.mpr hd
  have hlen := hp.length_eq
  have hlt : rank w < z.length := by have h := rank_lt w hw; omega
  have hg : z[rank w] = root w := List.getElem_insertIdx_self hlt
  have hidx := hd'.idxOf_getElem (rank w) hlt
  change z.idxOf (root z) = rank w
  rw [root_perm hp hz, ← hg]
  exact hidx


/-- A deterministic rule on the ordered residual tokens and the rank of the
minimum token. Its mask refers to the residual token list with that token erased.
True keeps a token for the recursive subproblem; false sends it to the leaves. -/
abbrev Policy := List Nat → Nat → List Bool

def Sound (P : Policy) : Prop :=
  ∀ s p, p < s.length → (P s p).length = s.length - 1

def child (P : Policy) (s : List Nat) (p : Nat) : List Nat :=
  pick true (P s p) (s.eraseIdx p)

theorem child_length (P : Policy) (hP : Sound P) (s : List Nat) (p : Nat)
    (hp : p < s.length) : (child P s p).length = countL (P s p) := by
  exact (pick_lengths _ _ ((hP s p hp).trans (List.length_eraseIdx_of_lt hp).symm)).1

/-- Forward (`rev=false`) concatenates the recursively transformed retained
part and leaves, then inserts the minimum at its old rank. Backward splits
at the retained-part size, reverses recursion, and interleaves by the mask.
The fuel is at least the number of input slots in the theorems below. -/
def transform (P : Policy) (rev : Bool) : Nat → List Nat → List Nat → List Nat
  | 0, _, w => w
  | n+1, s, w =>
    if w = [] then w else
      let p := rank w
      let ms := P s p
      let z := w.eraseIdx p
      let a := partA rev ms z
      let b := partB rev ms z
      let a' := transform P rev n (child P s p) a
      (join rev ms a' b).insertIdx p (root w)

theorem transform_perm (P : Policy) (hP : Sound P) (fuel : Nat)
    (rev : Bool) (s w : List Nat) (hsize : s.length = w.length) (hfuel : w.length ≤ fuel) :
    (transform P rev fuel s w).Perm w := by
  induction fuel generalizing rev s w with
  | zero => rfl
  | succ n ih =>
    by_cases hw : w = []
    · simp [transform, hw]
    rw [transform, ite_eq_right hw]
    let p := rank w
    let ms := P s p
    let z := w.eraseIdx p
    let a := partA rev ms z
    let b := partB rev ms z
    let c := child P s p
    have hp : p < w.length := rank_lt w hw
    have hps : p < s.length := by omega
    have hms : ms.length = z.length := by
      change (P s p).length = (w.eraseIdx p).length
      rw [hP s p hps, List.length_eraseIdx_of_lt hp, hsize]
    have hz : z.length = w.length - 1 := List.length_eraseIdx_of_lt hp
    have hcount := countL_le ms
    obtain ⟨ha, hb⟩ := part_lengths rev ms z hms
    change a.length = countL ms at ha
    change b.length = ms.length - countL ms at hb
    have hc : c.length = a.length := (child_length P hP s p hps).trans ha.symm
    have hf : a.length ≤ n := by omega
    have hrec := ih rev c a hc hf
    let a' := transform P rev n c a
    have ha' : a'.length = countL ms := hrec.length_eq.trans ha
    have hv : (join rev ms a' b).Perm z :=
      (join_perm rev ms a' b ha' hb).trans ((hrec.append_right b).trans (part_perm rev ms z hms))
    exact insert_root_perm w _ hw hv

set_option maxHeartbeats 1000000 in
theorem transform_inverse (P : Policy) (hP : Sound P) (fuel : Nat)
    (rev : Bool) (s w : List Nat) (hsize : s.length = w.length) (hfuel : w.length ≤ fuel)
    (hd : w.Nodup) :
    transform P (!rev) fuel s (transform P rev fuel s w) = w := by
  induction fuel generalizing rev s w with
  | zero => rfl
  | succ n ih =>
    by_cases hw : w = []
    · simp [transform, hw]
    let p := rank w
    let ms := P s p
    let z := w.eraseIdx p
    let a := partA rev ms z
    let b := partB rev ms z
    let c := child P s p
    have hp : p < w.length := rank_lt w hw
    have hps : p < s.length := by omega
    have hms : ms.length = z.length := by
      change (P s p).length = (w.eraseIdx p).length
      rw [hP s p hps, List.length_eraseIdx_of_lt hp, hsize]
    have hz : z.length = w.length - 1 := List.length_eraseIdx_of_lt hp
    have hcount := countL_le ms
    obtain ⟨ha, hb⟩ := part_lengths rev ms z hms
    change a.length = countL ms at ha
    change b.length = ms.length - countL ms at hb
    have hc : c.length = a.length := (child_length P hP s p hps).trans ha.symm
    have hf : a.length ≤ n := by omega
    have hab := part_perm rev ms z hms
    have hdz : z.Nodup := hd.eraseIdx p
    have hda : a.Nodup := (List.nodup_append.mp (hab.nodup_iff.mpr hdz)).1
    let a' := transform P rev n c a
    have hrec := transform_perm P hP n rev c a hc hf
    have ha' : a'.length = countL ms := hrec.length_eq.trans ha
    let v := join rev ms a' b
    have hv : v.Perm z :=
      (join_perm rev ms a' b ha' hb).trans ((hrec.append_right b).trans hab)
    let w' := v.insertIdx p (root w)
    have hwp : w'.Perm w := insert_root_perm w v hw hv
    have hne : w' ≠ [] := List.ne_nil_of_mem (hwp.mem_iff.mpr (root_spec w hw).1)
    have hroot : root w' = root w := root_perm hwp hne
    have hrank : rank w' = p := insert_root_rank w v hw hd hv
    have herase : w'.eraseIdx p = v := List.eraseIdx_insertIdx_self _
    have hfirst : transform P rev (n+1) s w = w' := by
      rw [transform, ite_eq_right hw]
    rw [hfirst, transform, ite_eq_right hne, hrank, hroot]
    change (join (!rev) ms (transform P (!rev) n c (partA (!rev) ms (w'.eraseIdx p)))
      (partB (!rev) ms (w'.eraseIdx p))).insertIdx p (root w) = w
    rw [herase]
    obtain ⟨hleft, hright⟩ := parts_join rev ms a' b ha' hb
    change (join (!rev) ms (transform P (!rev) n c (partA (!rev) ms v))
      (partB (!rev) ms v)).insertIdx p (root w) = w
    rw [hleft, hright]
    have hi : transform P (!rev) n c a' = a := ih rev c a hc hf hda
    rw [hi, join_parts rev ms z hms]
    exact restore_root w hw


/-- Token states are ordered lists of owner IDs, with repetitions for weights.
The chosen owner's principal upset is removed from the residual state. -/
def posetPolicy (rel : Nat → Nat → Bool) : Policy := fun s p =>
  (s.eraseIdx p).map (fun x => !(rel (s[p]?.getD 0) x))

theorem posetPolicy_sound (rel : Nat → Nat → Bool) : Sound (posetPolicy rel) := by
  intro s p hp
  simp [posetPolicy, List.length_eraseIdx_of_lt hp]

/-- In a rooted monotone fiber partition, the last fiber of a residual
prefix is precisely its root's principal upset inside that prefix. -/
theorem rooted_fiber {α : Type} (rel : α → α → Prop) (f : α → Nat) (r : α) (j : Nat)
    (hr : f r = j) (hm : ∀ x y, rel x y → f x ≤ f y)
    (hf : ∀ x, f x = j → rel r x) (x : α) (hx : f x ≤ j) :
    f x = j ↔ rel r x := by
  constructor
  · exact hf x
  · intro h
    have h' := hm r x h
    omega

/-- Greedy-tree preorder serialization and sum of original root ranks. -/
def serialize (P : Policy) : Nat → List Nat → List Nat → List Nat
  | 0, _, w => w
  | n+1, s, w =>
    if w = [] then w else
      let p := rank w
      let ms := P s p
      let z := w.eraseIdx p
      root w :: (serialize P n (child P s p) (pick true ms z) ++ pick false ms z)

def rankSum (P : Policy) : Nat → List Nat → List Nat → Nat
  | 0, _, _ => 0
  | n+1, s, w =>
    if w = [] then 0 else
      let p := rank w
      p + rankSum P n (child P s p) (pick true (P s p) (w.eraseIdx p))

theorem root_cons_perm (w : List Nat) (hw : w ≠ []) :
    (root w :: w.eraseIdx (rank w)).Perm w := by
  have hr := rank_lt w hw
  have hlen := List.length_eraseIdx_of_lt hr
  have h := List.perm_insertIdx (root w) (w.eraseIdx (rank w)) (i := rank w) (by omega)
  rw [restore_root w hw] at h
  exact h.symm

theorem serialize_perm (P : Policy) (hP : Sound P) (fuel : Nat)
    (s w : List Nat) (hsize : s.length = w.length) (hfuel : w.length ≤ fuel) :
    (serialize P fuel s w).Perm w := by
  induction fuel generalizing s w with
  | zero => rfl
  | succ n ih =>
    by_cases hw : w = []
    · simp [serialize, hw]
    rw [serialize, ite_eq_right hw]
    let p := rank w
    let ms := P s p
    let z := w.eraseIdx p
    let a := pick true ms z
    let b := pick false ms z
    let c := child P s p
    have hp : p < w.length := rank_lt w hw
    have hps : p < s.length := by omega
    have hms : ms.length = z.length := by
      change (P s p).length = (w.eraseIdx p).length
      rw [hP s p hps, List.length_eraseIdx_of_lt hp, hsize]
    have hz : z.length = w.length - 1 := List.length_eraseIdx_of_lt hp
    have hcount := countL_le ms
    have ha : a.length = countL ms := (pick_lengths ms z hms).1
    have hc : c.length = a.length := (child_length P hP s p hps).trans ha.symm
    have hf : a.length ≤ n := by omega
    have hrec := ih c a hc hf
    have hv : (serialize P n c a ++ b).Perm z := (hrec.append_right b).trans (pick_perm ms z hms)
    exact (hv.cons _).trans (root_cons_perm w hw)

/-- Inversion lemmas, rederived from the list-count identities used by A47. -/
def inv : List Nat → Nat
  | [] => 0
  | a::as => (as.filter (fun b => b < a)).length + inv as

def cross : List Nat → List Nat → Nat
  | [], _ => 0
  | a::as, b => (b.filter (fun z => z < a)).length + cross as b

theorem inv_append (a b : List Nat) : inv (a++b) = inv a + inv b + cross a b := by
  induction a with
  | nil => simp [inv, cross]
  | cons x xs ih =>
    simp only [List.cons_append, inv, cross, List.filter_append, List.length_append]
    rw [ih]
    omega

theorem cross_perm_left (a a' b : List Nat) (hp : a.Perm a') : cross a b = cross a' b := by
  induction hp with
  | nil => rfl
  | cons x h ih => simp [cross, ih]
  | swap x y l => simp only [cross]; omega
  | trans _ _ ih ih' => exact ih.trans ih'

theorem inv_cons_min (x : Nat) (w : List Nat) (h : ∀ z ∈ w, x ≤ z) :
    inv (x::w) = inv w := by
  have hf : w.filter (fun z => z < x) = [] := by
    induction w with
    | nil => rfl
    | cons a w ih =>
      have ha := h a (by simp)
      have ht : ∀ z ∈ w, x ≤ z := fun z hz => h z (by simp [hz])
      simp [Nat.not_lt_of_ge ha, ih ht]
  simp [inv, hf]

theorem inv_insert_min (x : Nat) (w : List Nat) (p : Nat) (hp : p ≤ w.length)
    (h : ∀ z ∈ w, x < z) : inv (w.insertIdx p x) = inv w + p := by
  induction w generalizing p with
  | nil =>
    have hp0 : p = 0 := by simpa using hp
    simp [hp0, inv, List.insertIdx_zero]
  | cons a w ih =>
    have ha := h a (by simp)
    have ht : ∀ z ∈ w, x < z := fun z hz => h z (by simp [hz])
    cases p with
    | zero => simpa [List.insertIdx_zero] using inv_cons_min x (a::w) (fun z hz => Nat.le_of_lt (h z hz))
    | succ p =>
      have hp' : p ≤ w.length := by simpa using hp
      have hperm := List.perm_insertIdx x w (i := p) hp'
      have hfilter := (hperm.filter (fun z => z < a)).length_eq
      simp [ha] at hfilter
      simp only [List.insertIdx_succ_cons, inv]
      rw [hfilter, ih p hp' ht]
      omega

theorem root_strict_erase (w : List Nat) (hw : w ≠ []) (hd : w.Nodup) :
    ∀ x ∈ w.eraseIdx (rank w), root w < x := by
  have hnd := (root_cons_perm w hw).nodup_iff.mpr hd
  have hnot := (List.nodup_cons.mp hnd).1
  intro x hx
  have hle := (root_spec w hw).2 x (List.mem_of_mem_eraseIdx hx)
  have hne : root w ≠ x := fun he => hnot (he ▸ hx)
  omega

set_option maxHeartbeats 1000000 in
theorem transform_inv_stat (P : Policy) (hP : Sound P) (fuel : Nat) (s w : List Nat)
    (hsize : s.length = w.length) (hfuel : w.length ≤ fuel) (hd : w.Nodup) :
    inv (transform P false fuel s w) = inv (serialize P fuel s w) + rankSum P fuel s w := by
  induction fuel generalizing s w with
  | zero => simp [transform, serialize, rankSum]
  | succ n ih =>
    by_cases hw : w = []
    · simp [transform, serialize, rankSum, hw]
    rw [transform, ite_eq_right hw, serialize, ite_eq_right hw, rankSum, ite_eq_right hw]
    let p := rank w
    let ms := P s p
    let z := w.eraseIdx p
    let a := pick true ms z
    let b := pick false ms z
    let c := child P s p
    have hp : p < w.length := rank_lt w hw
    have hps : p < s.length := by omega
    have hms : ms.length = z.length := by
      change (P s p).length = (w.eraseIdx p).length
      rw [hP s p hps, List.length_eraseIdx_of_lt hp, hsize]
    have hz : z.length = w.length - 1 := List.length_eraseIdx_of_lt hp
    have hcount := countL_le ms
    have ha : a.length = countL ms := (pick_lengths ms z hms).1
    have hc : c.length = a.length := (child_length P hP s p hps).trans ha.symm
    have hf : a.length ≤ n := by omega
    have hab := pick_perm ms z hms
    have hdz : z.Nodup := hd.eraseIdx p
    have hda : a.Nodup := (List.nodup_append.mp (hab.nodup_iff.mpr hdz)).1
    let v := transform P false n c a
    let t := serialize P n c a
    have hv : v.Perm a := transform_perm P hP n false c a hc hf
    have ht : t.Perm a := serialize_perm P hP n c a hc hf
    have hvb : (v++b).Perm z := (hv.append_right b).trans hab
    have htb : (t++b).Perm z := (ht.append_right b).trans hab
    have hl := hvb.length_eq
    have hpl : p ≤ (v++b).length := by omega
    have hminv : ∀ x ∈ v++b, root w < x := fun x hx => root_strict_erase w hw hd x (hvb.mem_iff.mp hx)
    have hmint : ∀ x ∈ t++b, root w ≤ x := fun x hx => Nat.le_of_lt (root_strict_erase w hw hd x (htb.mem_iff.mp hx))
    have hrec : inv v = inv t + rankSum P n c a := ih c a hc hf hda
    change inv ((v++b).insertIdx p (root w)) = inv (root w :: (t++b)) + (p + rankSum P n c a)
    rw [inv_insert_min _ _ _ hpl hminv, inv_cons_min _ _ hmint, inv_append, inv_append,
      cross_perm_left v t b (hv.trans ht.symm), hrec]
    omega

#print axioms pick_weave
#print axioms weave_pick
#print axioms transform_perm
#print axioms transform_inverse
#print axioms posetPolicy_sound
#print axioms rooted_fiber
#print axioms serialize_perm
#print axioms transform_inv_stat
end AdaptiveShuffle70
