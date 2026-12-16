import Std

namespace TUEndpoints89

def fsum : {n : Nat} → (Fin n → Int) → Int
  | 0, _ => 0
  | n+1, f => f 0 + fsum (fun j : Fin n => f j.succ)

theorem fsum_add {n} (f g : Fin n → Int) :
    fsum (fun j => f j + g j) = fsum f + fsum g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [fsum, ih]
    omega

theorem fsum_neg {n} (f : Fin n → Int) :
    fsum (fun j => -f j) = -fsum f := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [fsum, ih]
    omega

theorem fsum_sub {n} (f g : Fin n → Int) :
    fsum (fun j => f j - g j) = fsum f - fsum g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [fsum, ih]
    omega

theorem fsum_lower {n} (f : Fin n → Int) (L : Int) (h : ∀ j, L ≤ f j) :
    (n : Int) * L ≤ fsum f := by
  induction n with
  | zero => simp [fsum]
  | succ n ih =>
    have h0 := h 0
    have hs := ih (fun j : Fin n => f j.succ) (fun j => h j.succ)
    have hc : ((n+1 : Nat) : Int) = (n : Int)+1 := by omega
    rw [hc, Int.add_mul, Int.one_mul]
    simp only [fsum]
    omega

theorem fsum_zero {n} : fsum (fun _ : Fin n => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [fsum, ih]

def single {n} (j : Fin n) (v : Int) : Fin n → Int :=
  fun k => if k = j then v else 0

theorem fsum_single {n} (j : Fin n) (v : Int) : fsum (single j v) = v := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    refine Fin.cases ?_ (fun k => ?_) j
    · have h : (fun k : Fin n => single 0 v k.succ) = fun _ => 0 := by
        funext k
        simp [single, Fin.succ_ne_zero]
      change v + fsum (fun k : Fin n => single 0 v k.succ) = v
      rw [h, fsum_zero]
      omega
    · have h : (fun l : Fin n => single k.succ v l.succ) = single k v := by
        funext l
        simp [single]
      have hz : single k.succ v 0 = 0 := by
        simp [single, Ne.symm (Fin.succ_ne_zero k)]
      change single k.succ v 0 + fsum (fun l : Fin n => single k.succ v l.succ) = v
      rw [hz, h, ih]
      omega

abbrev Vec (n : Nat) := Fin n → Nat
abbrev Row (n : Nat) := Fin n → Int
abbrev Eqn (n : Nat) := Row n × Int

def dot {n} (a : Row n) (x : Vec n) : Int := fsum (fun j => a j * (x j : Int))

def bump {n} (x : Vec n) (j : Fin n) (t : Nat) : Vec n :=
  fun k => if k = j then x k + t else x k

theorem dot_bump {n} (a : Row n) (x : Vec n) (j : Fin n) (t : Nat) :
    dot a (bump x j t) = dot a x + a j * (t : Int) := by
  have h : (fun k => a k * (bump x j t k : Int)) =
      fun k => a k * (x k : Int) + single j (a j * (t : Int)) k := by
    funext k
    by_cases hk : k = j
    · subst k
      simp [bump, single, Int.mul_add]
    · simp [bump, single, hk]
  unfold dot
  rw [h, fsum_add, fsum_single]

theorem dot_neg {n} (a : Row n) (x : Vec n) :
    dot (fun j => -a j) x = -dot a x := by
  unfold dot
  rw [← fsum_neg]
  congr 1
  funext j
  exact Int.neg_mul _ _

def feasible {n} (rows : List (Eqn n)) (x : Vec n) : Prop :=
  ∀ e ∈ rows, dot e.1 x = e.2

def free {n} (rows : List (Eqn n)) (j : Fin n) : Prop :=
  ∀ e ∈ rows, e.1 j = 0

def bounded {n} (rows : List (Eqn n)) : Prop :=
  ∃ K : Nat, ∀ x, feasible rows x → ∀ j, ¬free rows j → x j ≤ K

def oneSided {n} (a : Row n) (rows : List (Eqn n)) : Prop :=
  (∃ L : Int, ∀ x, feasible rows x → L ≤ dot a x) ∨
  (∃ U : Int, ∀ x, feasible rows x → dot a x ≤ U)

def signConsistent {n} (a : Row n) (rows : List (Eqn n)) : Prop :=
  (∀ j, free rows j → 0 ≤ a j) ∨ (∀ j, free rows j → a j ≤ 0)

def unitRow {n} (a : Row n) : Prop := ∀ j, -1 ≤ a j ∧ a j ≤ 1

theorem feasible_bump {n} (rows : List (Eqn n)) (x : Vec n) (hx : feasible rows x)
    (j : Fin n) (hj : free rows j) (t : Nat) : feasible rows (bump x j t) := by
  intro e he
  rw [dot_bump, hj e he, hx e he]
  simp

theorem no_lower_if_negative {n} (a : Row n) (rows : List (Eqn n))
    (x : Vec n) (hx : feasible rows x) (j : Fin n) (hj : free rows j) (hn : a j < 0) :
    ¬∃ L : Int, ∀ y, feasible rows y → L ≤ dot a y := by
  rintro ⟨L, hL⟩
  let t := (dot a x - L).toNat + 1
  have ht : (dot a x - L) < (t : Int) := by
    dsimp [t]
    omega
  have hp : a j * (t : Int) ≤ -(t : Int) := by
    have hh := Int.mul_le_mul_of_nonneg_right (show a j ≤ -1 by omega)
      (show 0 ≤ (t : Int) by omega)
    simpa using hh
  have h := hL (bump x j t) (feasible_bump rows x hx j hj t)
  rw [dot_bump] at h
  omega

theorem no_upper_if_positive {n} (a : Row n) (rows : List (Eqn n))
    (x : Vec n) (hx : feasible rows x) (j : Fin n) (hj : free rows j) (hp : 0 < a j) :
    ¬∃ U : Int, ∀ y, feasible rows y → dot a y ≤ U := by
  rintro ⟨U, hU⟩
  let t := (U - dot a x).toNat + 1
  have ht : U - dot a x < (t : Int) := by
    dsimp [t]
    omega
  have hmul : (t : Int) ≤ a j * (t : Int) := by
    have hh := Int.mul_le_mul_of_nonneg_right (show 1 ≤ a j by omega)
      (show 0 ≤ (t : Int) by omega)
    simpa using hh
  have h := hU (bump x j t) (feasible_bump rows x hx j hj t)
  rw [dot_bump] at h
  omega

theorem sign_of_oneSided {n} (a : Row n) (rows : List (Eqn n))
    (hfeas : ∃ x, feasible rows x) (h : oneSided a rows) : signConsistent a rows := by
  obtain ⟨x, hx⟩ := hfeas
  rcases h with hlo | hup
  · left
    intro j hj
    by_cases hn : a j < 0
    · exact False.elim (no_lower_if_negative a rows x hx j hj hn hlo)
    · omega
  · right
    intro j hj
    by_cases hn : 0 < a j
    · exact False.elim (no_upper_if_positive a rows x hx j hj hn hup)
    · omega

theorem term_lower {n} (a : Row n) (rows : List (Eqn n)) (ha : unitRow a)
    (K : Nat) (hK : ∀ x, feasible rows x → ∀ j, ¬free rows j → x j ≤ K)
    (hs : ∀ j, free rows j → 0 ≤ a j) (x : Vec n) (hx : feasible rows x) (j : Fin n) :
    -(K : Int) ≤ a j * (x j : Int) := by
  by_cases hf : free rows j
  · have hh := Int.mul_nonneg (hs j hf) (show 0 ≤ (x j : Int) by omega)
    omega
  · have hb := hK x hx j hf
    have hh := Int.mul_le_mul_of_nonneg_right (ha j).1 (show 0 ≤ (x j : Int) by omega)
    simp at hh
    omega

theorem lower_of_sign {n} (a : Row n) (rows : List (Eqn n)) (ha : unitRow a)
    (hb : bounded rows) (hs : ∀ j, free rows j → 0 ≤ a j) :
    ∃ L : Int, ∀ x, feasible rows x → L ≤ dot a x := by
  obtain ⟨K, hK⟩ := hb
  refine ⟨(n : Int) * (-(K : Int)), ?_⟩
  intro x hx
  exact fsum_lower _ _ (term_lower a rows ha K hK hs x hx)

theorem neg_unit {n} (a : Row n) (ha : unitRow a) : unitRow (fun j => -a j) := by
  intro j
  have h := ha j
  change -1 ≤ -a j ∧ -a j ≤ 1
  omega

theorem oneSided_of_sign {n} (a : Row n) (rows : List (Eqn n)) (ha : unitRow a)
    (hb : bounded rows) (hs : signConsistent a rows) : oneSided a rows := by
  rcases hs with hp | hm
  · exact Or.inl (lower_of_sign a rows ha hb hp)
  · right
    have hpos : ∀ j, free rows j → 0 ≤ -a j := by
      intro j hj
      have hh := hm j hj
      omega
    obtain ⟨L,hL⟩ := lower_of_sign (fun j => -a j) rows (neg_unit a ha) hb hpos
    refine ⟨-L, ?_⟩
    intro x hx
    have hh := hL x hx
    rw [dot_neg] at hh
    omega

theorem free_cons {n} (a : Row n) (b : Int) (rows : List (Eqn n)) (j : Fin n) :
    free ((a,b)::rows) j ↔ a j = 0 ∧ free rows j := by
  simp [free]

theorem feasible_cons {n} (a : Row n) (b : Int) (rows : List (Eqn n)) (x : Vec n) :
    feasible ((a,b)::rows) x ↔ dot a x = b ∧ feasible rows x := by
  simp [feasible]

theorem bounded_extend_positive {n} (a : Row n) (b : Int) (rows : List (Eqn n))
    (ha : unitRow a) (hb : bounded rows) (hs : ∀ j, free rows j → 0 ≤ a j) :
    bounded ((a,b)::rows) := by
  obtain ⟨K,hK⟩ := hb
  refine ⟨K + (b - (n : Int) * (-(K : Int))).toNat, ?_⟩
  intro x hx j hj
  rw [feasible_cons] at hx
  rw [free_cons] at hj
  by_cases hf : free rows j
  · have hne : a j ≠ 0 := by
      intro he
      exact hj ⟨he,hf⟩
    have ha1 : a j = 1 := by
      have h := hs j hf
      have hh := ha j
      omega
    have hterms : ∀ k, -(K : Int) ≤ a k * (x k : Int) - single j (x j : Int) k := by
      intro k
      by_cases hk : k = j
      · subst k
        simp [ha1, single]
      · simpa [single,hk] using term_lower a rows ha K hK hs x hx.2 k
    have hsum := fsum_lower _ _ hterms
    rw [fsum_sub, fsum_single] at hsum
    change (n : Int) * (-(K : Int)) ≤ dot a x - (x j : Int) at hsum
    rw [hx.1] at hsum
    omega
  · have hh := hK x hx.2 j hf
    omega

theorem bounded_extend {n} (a : Row n) (b : Int) (rows : List (Eqn n))
    (ha : unitRow a) (hb : bounded rows) (hs : signConsistent a rows) :
    bounded ((a,b)::rows) := by
  rcases hs with hp | hm
  · exact bounded_extend_positive a b rows ha hb hp
  · have hpos : ∀ j, free rows j → 0 ≤ -a j := by
      intro j hj
      have hh := hm j hj
      omega
    obtain ⟨K,hK⟩ := bounded_extend_positive (fun j => -a j) (-b) rows (neg_unit a ha) hb hpos
    refine ⟨K, ?_⟩
    intro x hx j hj
    apply hK x
    · rw [feasible_cons] at hx ⊢
      rw [dot_neg,hx.1]
      exact ⟨rfl,hx.2⟩
    · rw [free_cons] at hj ⊢
      intro h
      apply hj
      exact ⟨by have hh := h.1; omega, h.2⟩

def goodRows {n} : List (Eqn n) → Prop
  | [] => True
  | e::rows => goodRows rows ∧ signConsistent e.1 rows

def endpointRows {n} : List (Eqn n) → Prop
  | [] => True
  | e::rows => endpointRows rows ∧ oneSided e.1 rows

def unitRows {n} (rows : List (Eqn n)) : Prop := ∀ e ∈ rows, unitRow e.1

theorem bounded_of_good {n} (rows : List (Eqn n)) (hu : unitRows rows) (hg : goodRows rows) :
    bounded rows := by
  induction rows with
  | nil =>
    refine ⟨0, ?_⟩
    intro x hx j hj
    exfalso
    apply hj
    simp [free]
  | cons e rows ih =>
    obtain ⟨hgt,hgs⟩ := hg
    have hut : unitRows rows := by
      intro d hd
      exact hu d (List.mem_cons_of_mem _ hd)
    exact bounded_extend e.1 e.2 rows (hu e (by simp)) (ih hut hgt) hgs

-- Main statement: for a nonempty integer fiber of a matrix with entries -1,0,1,
-- each row has a finite endpoint after constraining all later rows iff each
-- row has a consistent sign on the columns vanishing in all later rows.
theorem exact_endpoint_iff_sign {n} (rows : List (Eqn n)) (hu : unitRows rows)
    (hfeas : ∃ x, feasible rows x) : endpointRows rows ↔ goodRows rows := by
  induction rows with
  | nil => simp [endpointRows,goodRows]
  | cons e rows ih =>
    have hut : unitRows rows := by
      intro d hd
      exact hu d (List.mem_cons_of_mem _ hd)
    obtain ⟨x,hx⟩ := hfeas
    have hft : ∃ x, feasible rows x := by
      refine ⟨x, ?_⟩
      intro d hd
      exact hx d (List.mem_cons_of_mem _ hd)
    constructor
    · intro he
      obtain ⟨het,hes⟩ := he
      exact ⟨(ih hut hft).1 het, sign_of_oneSided e.1 rows hft hes⟩
    · intro hg
      obtain ⟨hgt,hgs⟩ := hg
      exact ⟨(ih hut hft).2 hgt,
        oneSided_of_sign e.1 rows (hu e (by simp)) (bounded_of_good rows hut hgt) hgs⟩

-- A list of rows can be independently sign-flipped.  A nonzero column's
-- last entry is positive precisely when each row is nonnegative on columns
-- that vanish on the later rows.
def negateEqn {n} (e : Eqn n) : Eqn n := (fun j => -e.1 j, -e.2)

inductive Flips {n} : List (Eqn n) → List (Eqn n) → Prop
  | nil : Flips [] []
  | keep (e : Eqn n) {xs ys} : Flips xs ys → Flips (e::xs) (e::ys)
  | flip (e : Eqn n) {xs ys} : Flips xs ys → Flips (e::xs) (negateEqn e::ys)

def lastPositive {n} : List (Eqn n) → Prop
  | [] => True
  | e::rows => lastPositive rows ∧ ∀ j, free rows j → 0 ≤ e.1 j

theorem free_flips {n} {xs ys : List (Eqn n)} (h : Flips xs ys) (j : Fin n) :
    free xs j ↔ free ys j := by
  induction h with
  | nil => rfl
  | keep e h ih =>
    cases e with
    | mk a b => simp only [free_cons, ih]
  | flip e h ih =>
    cases e with
    | mk a b => simp only [negateEqn, free_cons, ih, Int.neg_eq_zero]

theorem good_iff_flips {n} (rows : List (Eqn n)) :
    goodRows rows ↔ ∃ ys, Flips rows ys ∧ lastPositive ys := by
  constructor
  · intro hg
    induction rows with
    | nil => exact ⟨[], Flips.nil, trivial⟩
    | cons e rows ih =>
      obtain ⟨hgt,hgs⟩ := hg
      obtain ⟨ys,hflip,hpos⟩ := ih hgt
      rcases hgs with hp | hm
      · refine ⟨e::ys, Flips.keep e hflip, hpos, ?_⟩
        intro j hj
        exact hp j ((free_flips hflip j).2 hj)
      · refine ⟨negateEqn e::ys, Flips.flip e hflip, hpos, ?_⟩
        intro j hj
        have hh := hm j ((free_flips hflip j).2 hj)
        change 0 ≤ -e.1 j
        omega
  · rintro ⟨ys,hflip,hpos⟩
    induction hflip with
    | nil => trivial
    | keep e h ih =>
      obtain ⟨ht,hs⟩ := hpos
      refine ⟨ih ht, Or.inl ?_⟩
      intro j hj
      exact hs j ((free_flips h j).1 hj)
    | flip e h ih =>
      obtain ⟨ht,hs⟩ := hpos
      refine ⟨ih ht, Or.inr ?_⟩
      intro j hj
      have hh := hs j ((free_flips h j).1 hj)
      change 0 ≤ -e.1 j at hh
      omega

theorem exact_endpoint_iff_orientable {n} (rows : List (Eqn n)) (hu : unitRows rows)
    (hfeas : ∃ x, feasible rows x) :
    endpointRows rows ↔ ∃ ys, Flips rows ys ∧ lastPositive ys :=
  (exact_endpoint_iff_sign rows hu hfeas).trans (good_iff_flips rows)

#print axioms dot_bump
#print axioms sign_of_oneSided
#print axioms bounded_extend
#print axioms exact_endpoint_iff_sign
#print axioms exact_endpoint_iff_orientable
end TUEndpoints89
