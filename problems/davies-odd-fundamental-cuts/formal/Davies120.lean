import Std

namespace Davies120

def parity (xs : List α) (p : α → Bool) : Bool :=
  match xs with
  | [] => false
  | x :: ys => p x ^^ parity ys p

theorem parity_congr (xs : List α) (p q : α → Bool)
    (h : ∀ x ∈ xs, p x = q x) : parity xs p = parity xs q := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [parity]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem parity_zero (xs : List α) : parity xs (fun _ => false) = false := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [parity, ih]

theorem parity_xor (xs : List α) (p q : α → Bool) :
    parity xs (fun x => p x ^^ q x) = (parity xs p ^^ parity xs q) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [parity, ih]
    cases p x <;> cases q x <;> cases parity xs p <;> cases parity xs q <;> rfl

theorem parity_and (xs : List α) (b : Bool) (p : α → Bool) :
    parity xs (fun x => b && p x) = (b && parity xs p) := by
  cases b <;> simp [parity_zero]

theorem parity_swap (xs : List α) (ys : List β) (p : α → β → Bool) :
    parity xs (fun x => parity ys (p x)) = parity ys (fun y => parity xs (fun x => p x y)) := by
  induction xs with
  | nil => simp [parity, parity_zero]
  | cons x xs ih =>
    simp only [parity, ih]
    rw [parity_xor]

theorem parity_single [DecidableEq α] (xs : List α) (a : α) (S : α → Bool)
    (h : xs.Nodup) : parity xs (fun v => decide (v = a) && S v) =
      if a ∈ xs then S a else false := by
  induction xs with
  | nil => simp [parity]
  | cons x xs ih =>
    obtain ⟨hn, ht⟩ := List.nodup_cons.mp h
    simp only [parity, ih ht, List.mem_cons]
    by_cases he : x = a
    · subst x
      simp [hn]
    · have hne : a ≠ x := Ne.symm he
      simp [he, hne]

theorem parity_count (xs : List α) (p : α → Bool) :
    parity xs p = decide (xs.countP p % 2 = 1) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [parity, ih, List.countP_cons]
    cases hp : p x <;> simp [hp]
    have hh : xs.countP p % 2 = 0 ∨ xs.countP p % 2 = 1 := by omega
    rcases hh with hh | hh
    · have h : (xs.countP p + 1) % 2 = 1 := by omega
      simp [hh, h]
    · have h : (xs.countP p + 1) % 2 = 0 := by omega
      simp [hh, h]

structure Graph (n m : Nat) where
  ends : Fin m → Fin n × Fin n

def u (G : Graph n m) (e : Fin m) : Fin n := (G.ends e).1
def v (G : Graph n m) (e : Fin m) : Fin n := (G.ends e).2

inductive Reach (G : Graph n m) (P : Fin m → Prop) : Fin n → Fin n → Prop
  | refl (a) : Reach G P a a
  | edge (e) : P e → Reach G P (u G e) (v G e)
  | symm : Reach G P a b → Reach G P b a
  | trans : Reach G P a b → Reach G P b c → Reach G P a c

theorem reach_mono {G : Graph n m} {P Q : Fin m → Prop} {a b : Fin n}
    (h : ∀ e, P e → Q e) (r : Reach G P a b) : Reach G Q a b := by
  induction r with
  | refl a => exact Reach.refl a
  | edge e he => exact Reach.edge e (h e he)
  | symm _ ih => exact Reach.symm ih
  | trans _ _ ih ih' => exact Reach.trans ih ih'

structure Forest (G : Graph n m) (T : Fin m → Bool) : Prop where
  spans : ∀ e, Reach G (fun f => T f = true) (u G e) (v G e)
  acyclic : ∀ f, T f = true → ¬ Reach G (fun e => T e = true ∧ e ≠ f) (u G f) (v G f)

def NonBridge (G : Graph n m) (f : Fin m) : Prop :=
  Reach G (fun e => e ≠ f) (u G f) (v G f)

theorem chord_nonbridge (G : Graph n m) (T : Fin m → Bool) (hT : Forest G T)
    (e : Fin m) (he : T e = false) : NonBridge G e := by
  apply reach_mono _ (hT.spans e)
  intro f hf h
  subst f
  simp [he] at hf

noncomputable def side (G : Graph n m) (T : Fin m → Bool) (f : Fin m) (a : Fin n) : Bool := by
  classical
  exact decide (Reach G (fun e => T e = true ∧ e ≠ f) (u G f) a)

def cross (G : Graph n m) (S : Fin n → Bool) (e : Fin m) : Bool := S (u G e) ^^ S (v G e)

theorem side_self (G : Graph n m) (T : Fin m → Bool) (f : Fin m) :
    side G T f (u G f) = true := by
  classical
  simp [side, Reach.refl]

theorem side_cross_self (G : Graph n m) (T : Fin m → Bool) (hT : Forest G T)
    (f : Fin m) (hf : T f = true) : cross G (side G T f) f = true := by
  classical
  have hn := hT.acyclic f hf
  simp [cross, side, hn, Reach.refl]

theorem side_cross_other (G : Graph n m) (T : Fin m → Bool) (f e : Fin m)
    (he : T e = true) (hne : e ≠ f) : cross G (side G T f) e = false := by
  classical
  have hr : Reach G (fun x => T x = true ∧ x ≠ f) (u G e) (v G e) := Reach.edge e ⟨he,hne⟩
  have heq : Reach G (fun x => T x = true ∧ x ≠ f) (u G f) (u G e) ↔
    Reach G (fun x => T x = true ∧ x ≠ f) (u G f) (v G e) :=
      ⟨fun h => Reach.trans h hr, fun h => Reach.trans h (Reach.symm hr)⟩
  have hh : side G T f (u G e) = side G T f (v G e) := by simp [side, heq]
  simp [cross, hh]

-- Endpoint parity counts a loop twice, hence zero modulo two.
def inc (G : Graph n m) (e : Fin m) (a : Fin n) : Bool :=
  decide (a = u G e) ^^ decide (a = v G e)

def Even (G : Graph n m) (p : Fin m → Bool) : Prop :=
  ∀ a : Fin n, parity (List.finRange m) (fun e => p e && inc G e a) = false

theorem cross_parity (G : Graph n m) (S : Fin n → Bool) (e : Fin m) :
    cross G S e = parity (List.finRange n) (fun a => S a && inc G e a) := by
  have h : ∀ a : Fin n, (S a && inc G e a) =
      ((decide (a = u G e) && S a) ^^ (decide (a = v G e) && S a)) := by
    intro a
    simp only [inc]
    cases S a <;> cases decide (a = u G e) <;> cases decide (a = v G e) <;> rfl
  rw [parity_congr _ _ _ (fun x _ => h x), parity_xor]
  rw [parity_single _ _ _ (List.nodup_finRange n), parity_single _ _ _ (List.nodup_finRange n)]
  simp [List.mem_finRange, cross]

theorem even_cut (G : Graph n m) (p : Fin m → Bool) (h : Even G p) (S : Fin n → Bool) :
    parity (List.finRange m) (fun e => p e && cross G S e) = false := by
  calc
    _ = parity (List.finRange m) (fun e => parity (List.finRange n) (fun a => p e && (S a && inc G e a))) := by
      apply parity_congr
      intro e _
      rw [cross_parity, parity_and]
    _ = parity (List.finRange n) (fun a => parity (List.finRange m) (fun e => p e && (S a && inc G e a))) := parity_swap _ _ _
    _ = parity (List.finRange n) (fun a => S a && parity (List.finRange m) (fun e => p e && inc G e a)) := by
      apply parity_congr
      intro a _
      rw [← parity_and]
      apply parity_congr
      intro e _
      cases p e <;> cases S a <;> rfl
    _ = false := by
      rw [parity_congr _ _ (fun _ => false) (fun a _ => by simp [h a]), parity_zero]


theorem tree_cut (G : Graph n m) (T : Fin m → Bool) (hT : Forest G T)
    (f : Fin m) (hf : T f = true) (p : Fin m → Bool) :
    parity (List.finRange m) (fun e => T e && p e && cross G (side G T f) e) = p f := by
  calc
    _ = parity (List.finRange m) (fun e => decide (e = f) && p e) := by
      apply parity_congr
      intro e _
      by_cases he : e = f
      · subst e
        simp [hf, side_cross_self G T hT f hf]
      · cases ht : T e
        · simp [ht, he]
        · simp [ht, he, side_cross_other G T f e ht he]
    _ = p f := by rw [parity_single _ _ _ (List.nodup_finRange m)]; simp [List.mem_finRange]

theorem chord_cut (G : Graph n m) (T : Fin m → Bool) (hT : Forest G T)
    (f : Fin m) (hf : T f = true) (p : Fin m → Bool) (hp : Even G p) :
    parity (List.finRange m) (fun e => !T e && cross G (side G T f) e && p e) = p f := by
  have h := even_cut G p hp (side G T f)
  have he : ∀ e, (p e && cross G (side G T f) e) =
      ((T e && p e && cross G (side G T f) e) ^^
        (!T e && cross G (side G T f) e && p e)) := by
    intro e
    cases T e <;> cases p e <;> cases cross G (side G T f) e <;> rfl
  rw [parity_congr _ _ _ (fun e _ => he e), parity_xor, tree_cut G T hT f hf] at h
  generalize hx : p f = b at h ⊢
  generalize hy : parity (List.finRange m) (fun e => !T e && cross G (side G T f) e && p e) = c at h ⊢
  cases b <;> cases c <;> simp_all

-- A seven-element palette encodes exactly the nonzero triples.
def encode (a b c : Bool) : Fin 7 :=
  match a, b, c with
  | true, false, false => 0
  | false, true, false => 1
  | true, true, false => 2
  | false, false, true => 3
  | true, false, true => 4
  | false, true, true => 5
  | true, true, true => 6
  | false, false, false => 0

def decode (c : Fin 7) (j : Fin 3) : Bool := Nat.testBit (c.val + 1) j.val

theorem fin3_cases (j : Fin 3) : j = 0 ∨ j = 1 ∨ j = 2 := by
  have hj : j.val = 0 ∨ j.val = 1 ∨ j.val = 2 := by omega
  rcases hj with h | h | h
  · left; apply Fin.eq_of_val_eq; exact h
  · right; left; apply Fin.eq_of_val_eq; exact h
  · right; right; apply Fin.eq_of_val_eq; exact h

theorem encode_decode (a b c : Bool) (h : (a || b || c) = true) :
    decode (encode a b c) 0 = a ∧ decode (encode a b c) 1 = b ∧ decode (encode a b c) 2 = c := by
  cases a <;> cases b <;> cases c <;> first | contradiction | decide

def colorOf (bits : Fin m → Fin 3 → Bool) (e : Fin m) : Fin 7 :=
  encode (bits e 0) (bits e 1) (bits e 2)

theorem colorOf_correct (bits : Fin m → Fin 3 → Bool) (e : Fin m)
    (h : ∃ j, bits e j = true) (j : Fin 3) : decode (colorOf bits e) j = bits e j := by
  have hn : (bits e 0 || bits e 1 || bits e 2) = true := by
    obtain ⟨i, hi⟩ := h
    rcases fin3_cases i with h | h | h <;> subst i <;> simp [hi]
  have hc := encode_decode (bits e 0) (bits e 1) (bits e 2) hn
  rcases fin3_cases j with h | h | h <;> subst j
  · exact hc.1
  · exact hc.2.1
  · exact hc.2.2

theorem parity_group (xs : List α) (c : α → Fin 7) (q : α → Bool) (j : Fin 3) :
    parity xs (fun e => q e && decode (c e) j) =
      parity (List.finRange 7) (fun i => decode i j && parity xs (fun e => q e && decide (c e = i))) := by
  calc
    _ = parity xs (fun e => parity (List.finRange 7) (fun i => q e && (decide (i = c e) && decode i j))) := by
      apply parity_congr
      intro e _
      rw [parity_and]
      rw [parity_single _ _ _ (List.nodup_finRange 7)]
      simp [List.mem_finRange]
    _ = parity (List.finRange 7) (fun i => parity xs (fun e => q e && (decide (i = c e) && decode i j))) := parity_swap _ _ _
    _ = _ := by
      apply parity_congr
      intro i _
      rw [← parity_and]
      apply parity_congr
      intro e _
      by_cases h : c e = i
      · simp [h, Bool.and_comm]
      · have hn := Ne.symm h
        simp [h, hn]

-- External input: the classical three-even-subgraph cover theorem on G
-- with its bridges deleted. No external theorem is declared as an axiom.
def ThreeCover (G : Graph n m) (bits : Fin m → Fin 3 → Bool) : Prop :=
  (∀ j, Even G (fun e => bits e j)) ∧ (∀ e, NonBridge G e → ∃ j, bits e j = true)

theorem seven_colors_of_cover (G : Graph n m) (T : Fin m → Bool) (hT : Forest G T)
    (bits : Fin m → Fin 3 → Bool) (hc : ThreeCover G bits) :
    ∃ c : Fin m → Fin 7, ∀ f, T f = true → NonBridge G f → ∃ i : Fin 7,
      (List.finRange m).countP (fun e => !T e && cross G (side G T f) e && decide (c e = i)) % 2 = 1 := by
  refine ⟨colorOf bits, ?_⟩
  intro f hf hn
  obtain ⟨j, hj⟩ := hc.2 f hn
  have hx := chord_cut G T hT f hf (fun e => bits e j) (hc.1 j)
  rw [hj] at hx
  have he : ∀ e, (!T e && cross G (side G T f) e && bits e j) =
      (!T e && cross G (side G T f) e && decode (colorOf bits e) j) := by
    intro e
    cases ht : T e
    · rw [colorOf_correct bits e (hc.2 e (chord_nonbridge G T hT e ht)) j]
    · simp [ht]
  rw [parity_congr _ _ _ (fun e _ => he e), parity_group] at hx
  classical
  by_cases h : ∃ i : Fin 7, (List.finRange m).countP (fun e => !T e && cross G (side G T f) e && decide (colorOf bits e = i)) % 2 = 1
  · exact h
  exfalso
  have hz : ∀ i : Fin 7, parity (List.finRange m)
      (fun e => !T e && cross G (side G T f) e && decide (colorOf bits e = i)) = false := by
    intro i
    rw [parity_count]
    have hi : ¬ (List.finRange m).countP (fun e => !T e && cross G (side G T f) e && decide (colorOf bits e = i)) % 2 = 1 := fun hh => h ⟨i, hh⟩
    simp [hi]
  have hzero : parity (List.finRange 7) (fun i => decode i j && parity (List.finRange m)
      (fun e => !T e && cross G (side G T f) e && decide (colorOf bits e = i))) = false := by
    rw [parity_congr _ _ (fun _ => false) (fun i _ => by simp [hz i]), parity_zero]
  rw [hzero] at hx
  contradiction

end Davies120

#print axioms Davies120.seven_colors_of_cover
#print axioms Davies120.even_cut
#print axioms Davies120.chord_cut
#print axioms Davies120.parity_count

namespace Davies120

/-- Edge index f means the path-tree edge from f to f+1. -/
def pathChords : Fin 4 → Nat × Nat
  | 0 => (0,4)
  | 1 => (1,5)
  | 2 => (2,6)
  | _ => (3,7)

def pathCross (f : Nat) (e : Fin 4) : Bool :=
  decide ((pathChords e).1 ≤ f ∧ f < (pathChords e).2)

def pathCounts (f : Nat) (a b c d : Fin k) (i : Fin k) : Nat :=
  ([(0:Fin 4),1,2,3]).countP (fun e =>
    pathCross f e && decide (([a,b,c,d][e.val]) = i))

-- Four actual chord intervals in an eight-vertex spanning path.
example : (List.finRange 4).filter (pathCross 1) = [0,1] := by decide
example : (List.finRange 4).filter (pathCross 3) = [0,1,2,3] := by decide
example : (List.finRange 4).filter (pathCross 5) = [2,3] := by decide

theorem path_no_two : ∀ a b c d : Fin 2,
    (∃ i : Fin 2, pathCounts 1 a b c d i % 2 = 1) →
    (∃ i : Fin 2, pathCounts 5 a b c d i % 2 = 1) →
    ¬ (∃ i : Fin 2, pathCounts 3 a b c d i % 2 = 1) := by decide

theorem path_three_witness : ∀ f : Fin 7, ∃ i : Fin 3,
    pathCounts f.val 0 1 1 2 i = 1 := by decide

/-- If every chord crossing a reduced cut is the designated copy of
exactly one original crossing chord, its parity witness transfers. -/
theorem exact_row_transfer (r : List α) (emb : α → β) (c : β → Fin k) (i : Fin k)
    (h : (r.map emb).countP (fun e => decide (c e = i)) % 2 = 1) :
    r.countP (fun e => decide (c (emb e) = i)) % 2 = 1 := by
  rw [List.countP_map] at h
  exact h

end Davies120
#print axioms Davies120.path_no_two
#print axioms Davies120.path_three_witness
#print axioms Davies120.exact_row_transfer
