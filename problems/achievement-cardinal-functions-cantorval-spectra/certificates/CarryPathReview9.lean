import Std

namespace CarryPathReview9

-- All natural times, not a bounded-prefix approximation.
def Valid (P : β → α → α) (input : Nat → β) (p : Nat → α) : Prop :=
  ∀ n, P (input n) (p (n+1)) = p n

theorem neq_later (P : β → α → α) (input : Nat → β) (p q : Nat → α)
    (hp : Valid P input p) (hq : Valid P input q) {n m : Nat}
    (h : n ≤ m) (hne : p n ≠ q n) : p m ≠ q m := by
  obtain ⟨k,rfl⟩ := Nat.le.dest h
  clear h
  induction k with
  | zero => simpa using hne
  | succ k ih =>
    intro he
    apply ih
    have hh : p (n+k+1) = q (n+k+1) := he
    rw [← hp (n+k), ← hq (n+k), hh]

theorem some_difference (p q : Nat → α) (h : p ≠ q) : ∃ n, p n ≠ q n := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  funext n
  apply Classical.byContradiction
  intro hne
  exact hn ⟨n,hne⟩

theorem separate_from (P : β → α → α) (input : Nat → β) (p : Nat → α)
    (hp : Valid P input p) (L : List (Nat → α))
    (hv : ∀ q ∈ L, Valid P input q) (hne : ∀ q ∈ L, p ≠ q) :
    ∃ n, ∀ q ∈ L, p n ≠ q n := by
  induction L with
  | nil => exact ⟨0, by simp⟩
  | cons q L ih =>
    obtain ⟨n,hn⟩ := some_difference p q (hne q (by simp))
    obtain ⟨m,hm⟩ := ih (fun r hr => hv r (by simp [hr])) (fun r hr => hne r (by simp [hr]))
    refine ⟨max n m, ?_⟩
    intro r hr
    rcases List.mem_cons.mp hr with rfl | hr
    · exact neq_later P input p r hp (hv r (by simp)) (Nat.le_max_left ..) hn
    · exact neq_later P input p r hp (hv r (by simp [hr])) (Nat.le_max_right ..) (hm r hr)

theorem separate_family (P : β → α → α) (input : Nat → β) (L : List (Nat → α))
    (hv : ∀ q ∈ L, Valid P input q) (hd : L.Nodup) :
    ∃ n, L.Pairwise (fun p q => p n ≠ q n) := by
  induction L with
  | nil => exact ⟨0, by simp⟩
  | cons p L ih =>
    have hnd := List.nodup_cons.mp hd
    have hl := fun q hq => hv q (List.mem_cons_of_mem p hq)
    obtain ⟨n,hn⟩ := separate_from P input p (hv p (by simp)) L hl
      (fun q hq h => hnd.1 (h ▸ hq))
    obtain ⟨m,hm⟩ := ih hl hnd.2
    refine ⟨max n m, List.pairwise_cons.mpr ⟨?_,?_⟩⟩
    · intro q hq
      exact neq_later P input p q (hv p (by simp)) (hl q hq) (Nat.le_max_left ..) (hn q hq)
    · apply List.Pairwise.imp_of_mem _ hm
      intro p q hp hq he
      exact neq_later P input p q (hl p hp) (hl q hq) (Nat.le_max_right ..) he

-- Stronger than a state-count bound: each separated state lies in the
-- image of the NEXT backward transition. No assumed global injectivity.
theorem image_bound (P : β → Fin q → Fin q) (input : Nat → β)
    (L : List (Nat → Fin q)) (hv : ∀ p ∈ L, Valid P input p) (hd : L.Nodup)
    (K : Nat) (hK : ∀ c, ((List.finRange q).map (P c)).eraseDups.length ≤ K) :
    L.length ≤ K := by
  obtain ⟨n,hn⟩ := separate_family P input L hv hd
  let E := L.map (fun p => p n)
  have he : E.Nodup := by
    change List.Pairwise (fun a b : Fin q => a ≠ b) E
    exact List.Pairwise.map (R := fun p q : Nat → Fin q => p n ≠ q n) (fun p => p n) (fun _ _ h => h) hn
  have hsub : E ⊆ ((List.finRange q).map (P (input n))).eraseDups := by
    intro x hx
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
    apply List.mem_eraseDups.mpr
    exact List.mem_map.mpr ⟨p (n+1), List.mem_finRange _, hv p hp n⟩
  have h := he.length_le_of_subset hsub
  have hlen : E.length = L.length := List.length_map _
  exact hlen ▸ (Nat.le_trans h (hK (input n)))

def iter (f : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem iter_path (f : α → α) (p : Nat → α) (hp : ∀ n, f (p (n+1)) = p n)
    (n k : Nat) : iter f k (p (n+k)) = p n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    have he : n+(k+1) = (n+1)+k := by omega
    rw [iter, he, ih, hp]

theorem live_of_path (f : α → α) (p : Nat → α) (hp : ∀ n, f (p (n+1)) = p n)
    (T : List α) (k : Nat) (hlive : ∀ x, iter f k x ∈ T) (n : Nat) : p n ∈ T := by
  rw [← iter_path f p hp n k]
  exact hlive _

theorem unique_tail (f g : α → α) (T : List α) (k : Nat)
    (hlive : ∀ x, iter f k x ∈ T) (hinv : ∀ x ∈ T, g (f x) = x)
    (p q : Nat → α) (hp : ∀ n, f (p (n+1)) = p n)
    (hq : ∀ n, f (q (n+1)) = q n) (h0 : p 0 = q 0) : p = q := by
  funext n
  induction n with
  | zero => exact h0
  | succ n ih =>
    rw [← hinv (p (n+1)) (live_of_path f p hp T k hlive _), hp,
        ← hinv (q (n+1)) (live_of_path f q hq T k hlive _), hq, ih]

theorem iter_live (g : α → α) (T : List α) (hg : ∀ x ∈ T, g x ∈ T)
    (x : α) (hx : x ∈ T) (n : Nat) : iter g n x ∈ T := by
  induction n with
  | zero => exact hx
  | succ n ih => exact hg _ ih

def prefixPath (P : β → α → α) : List β → (Nat → α) → Nat → α
  | [], tail => tail
  | c :: w, tail => fun n => match n with
      | 0 => P c (prefixPath P w tail 0)
      | n+1 => prefixPath P w tail n

theorem prefix_start (P : β → α → α) (w : List β) (tail : Nat → α) :
    prefixPath P w tail 0 = w.foldr P (tail 0) := by
  induction w with
  | nil => rfl
  | cons c w ih => simp only [prefixPath, List.foldr_cons, ih]

theorem prefix_boundary (P : β → α → α) (w : List β) (tail : Nat → α) (n : Nat) :
    prefixPath P w tail (w.length+n) = tail n := by
  induction w with
  | nil => simp [prefixPath]
  | cons c w ih =>
    have h : (c::w).length+n = (w.length+n)+1 := by simp; omega
    rw [h]; exact ih

theorem prefix_valid (P : β → α → α) (w : List β) (c : β) (tail : Nat → α)
    (ht : ∀ n, P c (tail (n+1)) = tail n) :
    Valid P (fun n => w.getD n c) (prefixPath P w tail) := by
  induction w with
  | nil => exact ht
  | cons a w ih =>
    intro n
    cases n with
    | zero => rfl
    | succ n => exact ih n

theorem drop_valid (P : β → α → α) (w : List β) (c : β) (p : Nat → α)
    (hp : Valid P (fun n => w.getD n c) p) :
    ∀ n, P c (p (w.length+n+1)) = p (w.length+n) := by
  have hh : ∀ n, w.getD (w.length+n) c = c := by
    clear hp
    induction w with
    | nil => simp
    | cons a w ih =>
      intro n
      have he : (a::w).length+n = (w.length+n)+1 := by simp; omega
      rw [he,List.getD_cons_succ,ih]
  intro n
  simpa only [hh] using hp (w.length+n)

theorem original_start (P : β → α → α) (w : List β) (c : β) (p : Nat → α)
    (hp : Valid P (fun n => w.getD n c) p) : p 0 = w.foldr P (p w.length) := by
  induction w generalizing p with
  | nil => rfl
  | cons a w ih =>
    have hv : Valid P (fun n => w.getD n c) (fun n => p (n+1)) := fun n => hp (n+1)
    have h0 := hp 0
    change P a (p 1) = p 0 at h0
    simp only [List.length_cons]
    rw [← h0, List.foldr_cons, ← ih (fun n => p (n+1)) hv]

-- Existence and uniqueness of a full infinite path for each live terminal
-- state, with literal finite prefix and initial state. Every path recovered.
theorem exact_path (P : β → α → α) (w : List β) (c : β) (T : List α)
    (k : Nat) (g : α → α) (hlive : ∀ x, iter (P c) k x ∈ T)
    (hinv : ∀ x ∈ T, g (P c x) = x)
    (hnext : ∀ x ∈ T, g x ∈ T ∧ P c (g x) = x) (s t : α) :
    (t ∈ T ∧ w.foldr P t = s) ↔
    ∃ p : Nat → α, Valid P (fun n => w.getD n c) p ∧ p 0 = s ∧ p w.length = t ∧
      ∀ q : Nat → α, Valid P (fun n => w.getD n c) q → q w.length = t → q = p := by
  constructor
  · rintro ⟨ht,hs⟩
    let tail := fun n => iter g n t
    have htail : ∀ n, P c (tail (n+1)) = tail n := by
      intro n
      exact (hnext _ (iter_live g T (fun x hx => (hnext x hx).1) t ht n)).2
    let p := prefixPath P w tail
    have hp := prefix_valid P w c tail htail
    have hp0 : p 0 = s := (prefix_start P w tail).trans hs
    have hpt : p w.length = t := by simpa [p,tail,iter] using prefix_boundary P w tail 0
    refine ⟨p,hp,hp0,hpt,?_⟩
    intro q hq hqt
    have he := unique_tail (P c) g T k hlive hinv (fun n => q (w.length+n)) (fun n => p (w.length+n))
      (drop_valid P w c q hq) (drop_valid P w c p hp) (by simpa using hqt.trans hpt.symm)
    funext n
    by_cases h : w.length ≤ n
    · obtain ⟨j,rfl⟩ := Nat.le.dest h
      exact congrFun he j
    · apply Classical.byContradiction
      intro hne
      exact neq_later P (fun n => w.getD n c) q p hq hp (by omega : n ≤ w.length) hne (hqt.trans hpt.symm)
  · rintro ⟨p,hp,h0,hpt,_⟩
    have ht := live_of_path (P c) (fun n => p (w.length+n)) (drop_valid P w c p hp) T k hlive 0
    have hs := original_start P w c p hp
    simp only [Nat.add_zero] at ht
    rw [hpt] at ht hs
    exact ⟨ht, hs.symm.trans h0⟩

-- Literal indexed three-atom block selections, independently enumerated.
def digit (a b c : Nat) (j : Fin 8) : Nat :=
  (if j.val.testBit 0 then a else 0) + (if j.val.testBit 1 then b else 0) + (if j.val.testBit 2 then c else 0)
def dA := digit 3 4 10
def dB := digit 6 7 28

def dIndex (d : Fin 8 → Nat) (c : Fin 8) (t : Fin q) : Fin 8 :=
  ((List.finRange 8).find? (fun j => (d j + t.val) % 8 == c.val)).getD 0

def pred (d : Fin 8 → Nat) (c : Fin 8) (t : Fin (q+1)) : Fin (q+1) :=
  Fin.ofNat (q+1) ((d (dIndex d c t)+t.val-c.val)/8)

def PA (c : Fin 8) (t : Fin 3) : Fin 3 := pred dA c t
def PB (c : Fin 8) (t : Fin 6) : Fin 6 := pred dB c t

theorem residueA : ∀ r : Fin 8, ∃ j : Fin 8, dA j % 8 = r.val := by decide
theorem residueB : ∀ r : Fin 8, ∃ j : Fin 8, dB j % 8 = r.val := by decide
theorem digitInjA : ∀ i j : Fin 8, dA i = dA j → i=j := by decide
theorem digitInjB : ∀ i j : Fin 8, dB i = dB j → i=j := by decide
theorem gapA : 17 < 3*7 := by decide
theorem gapB : 41 < 6*7 := by decide

theorem exactA : ∀ c : Fin 8, ∀ p t : Fin 3, ∀ j : Fin 8,
    8*p.val+c.val=t.val+dA j ↔ p=PA c t ∧ j=dIndex dA c t := by decide
theorem exactB : ∀ c : Fin 8, ∀ p t : Fin 6, ∀ j : Fin 8,
    8*p.val+c.val=t.val+dB j ↔ p=PB c t ∧ j=dIndex dB c t := by decide

theorem imageA : ∀ c : Fin 8, ((List.finRange 3).map (PA c)).eraseDups.length ≤ 3 := by decide
theorem imageB : ∀ c : Fin 8, ((List.finRange 6).map (PB c)).eraseDups.length ≤ 5 := by decide

theorem arbitraryInputA (input : Nat → Fin 8) (L : List (Nat → Fin 3))
    (hv : ∀ p ∈ L, Valid PA input p) (hd : L.Nodup) : L.length ≤ 3 :=
  image_bound PA input L hv hd 3 imageA
theorem arbitraryInputB (input : Nat → Fin 8) (L : List (Nat → Fin 6))
    (hv : ∀ p ∈ L, Valid PB input p) (hd : L.Nodup) : L.length ≤ 5 :=
  image_bound PB input L hv hd 5 imageB

def TA : List (Fin 3) := [0,1,2]
def TB : List (Fin 6) := [0,1,2,4,5]
def invA (x : Fin 3) := (TA.find? (fun t => PA 1 t == x)).getD 0
def invB (x : Fin 6) := (TB.find? (fun t => PB 1 t == x)).getD 0

theorem liveA : ∀ x : Fin 3, iter (PA 1) 3 x ∈ TA := by decide
theorem liveB : ∀ x : Fin 6, iter (PB 1) 6 x ∈ TB := by decide
theorem invLeftA : ∀ x : Fin 3, x ∈ TA → invA (PA 1 x) = x := by decide
theorem invLeftB : ∀ x : Fin 6, x ∈ TB → invB (PB 1 x) = x := by decide
theorem invRightA : ∀ x : Fin 3, x ∈ TA → invA x ∈ TA ∧ PA 1 (invA x) = x := by decide
theorem invRightB : ∀ x : Fin 6, x ∈ TB → invB x ∈ TB ∧ PB 1 (invB x) = x := by decide

theorem exactFiberA (w : List (Fin 8)) (s t : Fin 3) :
    (t ∈ TA ∧ w.foldr PA t = s) ↔
    ∃ p : Nat → Fin 3, Valid PA (fun n => w.getD n 1) p ∧ p 0 = s ∧ p w.length = t ∧
      ∀ q : Nat → Fin 3, Valid PA (fun n => w.getD n 1) q → q w.length = t → q = p :=
  exact_path PA w 1 TA 3 invA liveA invLeftA invRightA s t

theorem exactFiberB (w : List (Fin 8)) (s t : Fin 6) :
    (t ∈ TB ∧ w.foldr PB t = s) ↔
    ∃ p : Nat → Fin 6, Valid PB (fun n => w.getD n 1) p ∧ p 0 = s ∧ p w.length = t ∧
      ∀ q : Nat → Fin 6, Valid PB (fun n => w.getD n 1) q → q w.length = t → q = p :=
  exact_path PB w 1 TB 6 invB liveB invLeftB invRightB s t

def countA (s : Fin 3) (w : List (Fin 8)) := TA.countP (fun t => w.foldr PA t == s)
def countB (s : Fin 6) (w : List (Fin 8)) := TB.countP (fun t => w.foldr PB t == s)

theorem witnessesA : [countA 0 [], countA 0 [4], countA 0 [4,4]] = [1,2,3] := by decide
theorem witnessesB : [countB 0 [],countB 1 [0],countB 1 [2,4],countB 1 [0,2,5,3],countB 1 [0,2,5,3,0]] = [1,2,3,4,5] := by decide

end CarryPathReview9

#print axioms CarryPathReview9.separate_family
#print axioms CarryPathReview9.image_bound
#print axioms CarryPathReview9.exact_path
#print axioms CarryPathReview9.residueA
#print axioms CarryPathReview9.residueB
#print axioms CarryPathReview9.digitInjA
#print axioms CarryPathReview9.digitInjB
#print axioms CarryPathReview9.gapA
#print axioms CarryPathReview9.gapB
#print axioms CarryPathReview9.exactA
#print axioms CarryPathReview9.exactB
#print axioms CarryPathReview9.arbitraryInputA
#print axioms CarryPathReview9.arbitraryInputB
#print axioms CarryPathReview9.exactFiberA
#print axioms CarryPathReview9.exactFiberB
#print axioms CarryPathReview9.witnessesA
#print axioms CarryPathReview9.witnessesB
