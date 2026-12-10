import Std

/-! Agent 11, issue #4120. Exact abstract combinatorial lemmas for the U=2
branch of rank-three sparse-paving, multiplicity-at-most-two tuples.
The manuscript supplies the bridge from literal bases to these hypotheses.
No external axioms or native_decide. -/
namespace U2Agent11

-- h is the number of nonduplicate common-hard vertices, w the unpaired
-- ones. A nonduplicate vertex costs one residual slot; an unpaired one
-- costs three. Matching parity says w is even.
theorem all_common_paired (h w m e b : Nat)
    (hh : 2 ≤ h) (hw : w % 2 = 0)
    (slots : h + 2*w ≤ m + 2*b)
    (cap : m + 2*e = 4) (be : b ≤ e) : w = 0 := by
  omega

theorem two_distinct_blocker_edges (m e b : Nat)
    (cap : m + 2*e = 4) (be : b ≤ e) (hb : 2 ≤ b) : m = 0 := by
  omega

theorem positive_singleton_edge (h m e : Nat)
    (hh : 2 ≤ h) (slots : h ≤ m) (cap : m + 2*e = 4)
    (he : 1 ≤ e) : h = 2 ∧ m = 2 ∧ e = 1 := by
  omega

theorem six_core_counts (h m e : Nat)
    (hh : 4 ≤ h) (slots : h ≤ m) (cap : m + 2*e = 4) :
    h = 4 ∧ m = 4 ∧ e = 0 := by
  omega

section Matchings
variable {V : Type} (P Q : V → V) (x1 x2 y1 y2 : V)

-- Endpoint pairing functions, with the singleton vertices paired artificially.
def Invol (p : V → V) := ∀ i, p (p i) = i

def PairMismatch :=
  ∀ i, P i ≠ Q i →
    (i = y1 ∨ i = y2 ∨ i = x1 ∨ i = x2 ∨ Q i = x1 ∨ Q i = x2) ∧
    (i = x1 ∨ i = x2 ∨ i = y1 ∨ i = y2 ∨ P i = y1 ∨ P i = y2)

def FourDistinct :=
  x1 ≠ x2 ∧ y1 ≠ y2 ∧ x1 ≠ y1 ∧ x1 ≠ y2 ∧ x2 ≠ y1 ∧ x2 ≠ y2

theorem mismatch_mate (p q : V → V) (hp : Invol p) (hq : Invol q)
    {i : V} (h : p i ≠ q i) : p (q i) ≠ q (q i) := by
  intro he
  have h1 : p (q i) = i := he.trans (hq i)
  have h2 := congrArg p h1
  rw [hp (q i)] at h2
  exact h h2.symm

theorem aligned_if_singletons_aligned (hp : Invol P) (hq : Invol Q)
    (hx : P x1 = x2) (hy : Q y1 = y2)
    (hm : PairMismatch P Q x1 x2 y1 y2) (hqx : Q x1 = x2)
    (hn : ∀ i, P i ≠ i) :
    ∀ i, P i = Q i := by
  have hpx2 : P x2 = x1 := by rw [← hx, hp x1]
  have hqx2 : Q x2 = x1 := by rw [← hqx, hq x1]
  have hqy2 : Q y2 = y1 := by rw [← hy, hq y1]
  have onlyY : ∀ i, P i ≠ Q i → i = y1 ∨ i = y2 := by
    intro i hi
    have hor := (hm i hi).1
    rcases hor with h | h | h | h | h | h
    · exact Or.inl h
    · exact Or.inr h
    · subst i; exact False.elim (hi (hx.trans hqx.symm))
    · subst i; exact False.elim (hi (hpx2.trans hqx2.symm))
    · have h' : i = x2 := by rw [← hq i, h, hqx]
      subst i; exact False.elim (hi (hpx2.trans hqx2.symm))
    · have h' : i = x1 := by rw [← hq i, h, hqx2]
      subst i; exact False.elim (hi (hx.trans hqx.symm))
  classical
  intro i
  by_cases hi : P i = Q i
  · exact hi
  exfalso
  have hj : P (P i) ≠ Q (P i) :=
    Ne.symm (mismatch_mate Q P hq hp (Ne.symm hi))
  rcases onlyY i hi with h | h <;> rcases onlyY (P i) hj with h' | h'
  · subst i; exact hn y1 h'
  · subst i; exact hi (h'.trans hy.symm)
  · subst i; exact hi (h'.trans hqy2.symm)
  · subst i; exact hn y2 h'

-- A mismatch gives exactly the six-row alternating component, without a
-- finiteness hypothesis on the ambient vertex type.
theorem six_core_matching (hp : Invol P) (hq : Invol Q)
    (hnq : ∀ i, Q i ≠ i)
    (hx : P x1 = x2) (hy : Q y1 = y2)
    (hd : FourDistinct x1 x2 y1 y2)
    (hm : PairMismatch P Q x1 x2 y1 y2) (hneq : Q x1 ≠ x2) :
    let z1 := Q x1
    let z2 := Q x2
    z1 ≠ z2 ∧ z1 ≠ x1 ∧ z1 ≠ x2 ∧ z1 ≠ y1 ∧ z1 ≠ y2 ∧
    z2 ≠ x1 ∧ z2 ≠ x2 ∧ z2 ≠ y1 ∧ z2 ≠ y2 ∧
    ((P z1 = y1 ∧ P z2 = y2) ∨ (P z1 = y2 ∧ P z2 = y1)) ∧
    (∀ i, i ≠ x1 → i ≠ x2 → i ≠ y1 → i ≠ y2 →
       i ≠ z1 → i ≠ z2 → P i = Q i) := by
  dsimp
  rcases hd with ⟨hd12, hd34, hd13, hd14, hd23, hd24⟩
  have hpx2 : P x2 = x1 := by rw [← hx, hp x1]
  have hqy2 : Q y2 = y1 := by rw [← hy, hq y1]
  have q11 := hnq x1
  have q22 := hnq x2
  have q21 : Q x2 ≠ x1 := by
    intro h
    have he := hq x2
    rw [h] at he
    exact hneq he
  have q13 : Q x1 ≠ y1 := by
    intro h
    have he := hq x1
    rw [h, hy] at he
    exact hd14 he.symm
  have q14 : Q x1 ≠ y2 := by
    intro h
    have he := hq x1
    rw [h, hqy2] at he
    exact hd13 he.symm
  have q23 : Q x2 ≠ y1 := by
    intro h
    have he := hq x2
    rw [h, hy] at he
    exact hd24 he.symm
  have q24 : Q x2 ≠ y2 := by
    intro h
    have he := hq x2
    rw [h, hqy2] at he
    exact hd23 he.symm
  have q12 : Q x1 ≠ Q x2 := by
    intro he
    have he2 := congrArg Q he
    rw [hq x1, hq x2] at he2
    exact hd12 he2
  have mis1 : P x1 ≠ Q x1 := by rw [hx]; exact Ne.symm hneq
  have mis2 : P x2 ≠ Q x2 := by rw [hpx2]; exact Ne.symm q21
  have mz1 := mismatch_mate P Q hp hq mis1
  have mz2 := mismatch_mate P Q hp hq mis2
  have pz1 : P (Q x1) = y1 ∨ P (Q x1) = y2 := by
    rcases (hm (Q x1) mz1).2 with h | h | h | h | h | h
    · exact False.elim (q11 h)
    · exact False.elim (hneq h)
    · exact False.elim (q13 h)
    · exact False.elim (q14 h)
    · exact Or.inl h
    · exact Or.inr h
  have pz2 : P (Q x2) = y1 ∨ P (Q x2) = y2 := by
    rcases (hm (Q x2) mz2).2 with h | h | h | h | h | h
    · exact False.elim (q21 h)
    · exact False.elim (q22 h)
    · exact False.elim (q23 h)
    · exact False.elim (q24 h)
    · exact Or.inl h
    · exact Or.inr h
  have pdiff : P (Q x1) ≠ P (Q x2) := by
    intro h
    have he := congrArg P h
    rw [hp (Q x1), hp (Q x2)] at he
    exact q12 he
  refine ⟨q12, q11, hneq, q13, q14, q21, q22, q23, q24, ?_, ?_⟩
  · rcases pz1 with h | h <;> rcases pz2 with h' | h'
    · exact False.elim (pdiff (h.trans h'.symm))
    · exact Or.inl ⟨h,h'⟩
    · exact Or.inr ⟨h,h'⟩
    · exact False.elim (pdiff (h.trans h'.symm))
  · classical
    intro i hi1 hi2 hi3 hi4 hi5 hi6
    by_cases h : P i = Q i
    · exact h
    exfalso
    rcases (hm i h).1 with h' | h' | h' | h' | h' | h'
    · exact hi3 h'
    · exact hi4 h'
    · exact hi1 h'
    · exact hi2 h'
    · apply hi5; rw [← hq i, h']
    · apply hi6; rw [← hq i, h']

end Matchings
section Packing
variable {L : Type} (bad : L → L → L → Prop)

def Linear := ∀ a d p q, bad a p q → bad d p q → a = d

def Sym12 := ∀ a b c, bad a b c → bad b a c

def Sym23 := ∀ a b c, bad a b c → bad a c b

def Admits (a p q : L) := a ≠ p ∧ a ≠ q ∧ ¬ bad a p q

-- A genuine rejected blocker makes every distinct noncolliding old label
-- admissible at the same donor.
theorem external_donor_accepts (lin : Linear bad) (u a p q : L)
    (hu : bad u p q) (hau : a ≠ u) (hap : a ≠ p) (haq : a ≠ q) :
    Admits bad a p q := by
  refine ⟨hap,haq,?_⟩
  intro ha
  exact hau (lin a u p q ha hu)

-- If the same donor held two desired labels, rejection of the common
-- blocker on both would violate sparse paving.
theorem separate_donors (lin : Linear bad) (sym : Sym12 bad)
    (u r s t : L) (hrs : r ≠ s)
    (hr : bad u s t) (hs : bad u r t) : False := by
  exact hrs (lin r s u t (sym u r t hs) (sym u s t hr))

-- In the unique-admissible case the singleton can be inserted FIRST.
-- This is a local literal-label lemma, not a finite graph heuristic.
theorem singleton_first_legal (lin : Linear bad) (sym12 : Sym12 bad)
    (sym23 : Sym23 bad) (x b c p q : L)
    (hbc : b ≠ c) (hxp : x ≠ p) (hxq : x ≠ q)
    (donor : ¬ bad x p q)
    (hb : ¬ Admits bad b p q) (hc : ¬ Admits bad c p q) :
    ¬ bad x b c := by
  classical
  intro hbad
  have br : b = p ∨ b = q ∨ bad b p q := by
    by_cases h1 : b = p
    · exact Or.inl h1
    by_cases h2 : b = q
    · exact Or.inr (Or.inl h2)
    by_cases h3 : bad b p q
    · exact Or.inr (Or.inr h3)
    exact False.elim (hb ⟨h1,h2,h3⟩)
  have cr : c = p ∨ c = q ∨ bad c p q := by
    by_cases h1 : c = p
    · exact Or.inl h1
    by_cases h2 : c = q
    · exact Or.inr (Or.inl h2)
    by_cases h3 : bad c p q
    · exact Or.inr (Or.inr h3)
    exact False.elim (hc ⟨h1,h2,h3⟩)
  rcases br with h | h | h <;> rcases cr with j | j | j
  · exact hbc (h.trans j.symm)
  · exact donor (h ▸ j ▸ hbad)
  · subst p
    have hb' : bad q b c := sym23 q c b
      (sym12 c q b (sym23 c b q j))
    exact hxq (lin x q b c hbad hb')
  · subst b; subst c
    exact donor (sym23 x q p hbad)
  · exact hbc (h.trans j.symm)
  · subst q
    have hb' : bad p b c := sym23 p c b (sym12 c p b j)
    exact hxp (lin x p b c hbad hb')
  · subst p
    have hb' : bad q b c := sym12 b q c (sym23 b c q h)
    exact hxq (lin x q b c hbad hb')
  · subst q
    have hb' : bad p b c := sym12 b p c h
    exact hxp (lin x p b c hbad hb')
  · exact hbc (lin b c p q h j)

-- After the singleton is inserted first, choose which of the two remaining
-- desired labels is inserted second. At least one intermediate is a basis.
theorem second_choice (lin : Linear bad) (sym12 : Sym12 bad)
    (sym23 : Sym23 bad) (x c r s : L) (hrs : r ≠ s) :
    ¬ bad x c r ∨ ¬ bad x c s := by
  classical
  by_cases hr : bad x c r
  · right
    intro hs
    have hr' := sym12 x r c (sym23 x c r hr)
    have hs' := sym12 x s c (sym23 x c s hs)
    exact hrs (lin r s x c hr' hs')
  · exact Or.inl hr

-- Four literal rows, three ordered slots per row. The ordering is only a
-- representation: Good requires distinct entries and a nonforbidden set.
abbrev Row (L : Type) := Fin 3 → L
abbrev State (L : Type) := Fin 4 → Row L

def row (a b c : L) : Row L := fun i =>
  if i = 0 then a else if i = 1 then b else c

def state (A B C D : Row L) : State L := fun i =>
  if i = 0 then A else if i = 1 then B else if i = 2 then C else D

def Good (A : Row L) :=
  A 0 ≠ A 1 ∧ A 0 ≠ A 2 ∧ A 1 ≠ A 2 ∧ ¬ bad (A 0) (A 1) (A 2)

def GoodState (S : State L) := ∀ i, Good bad (S i)

def swap (S : State L) (i j : Fin 4) (p q : Fin 3) : State L := fun k t =>
  if k = i ∧ t = p then S j q
  else if k = j ∧ t = q then S i p
  else S k t

theorem state_good (A B C D : Row L)
    (ha : Good bad A) (hb : Good bad B) (hc : Good bad C) (hd : Good bad D) :
    GoodState bad (state A B C D) := by
  intro i
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  rcases hi with h | h | h | h <;> subst i <;> simp [state, ha, hb, hc, hd]

theorem row_good (a b c : L) (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) (hbad : ¬bad a b c) : Good bad (row a b c) := by
  simpa [Good, row] using And.intro hab (And.intro hac (And.intro hbc hbad))

theorem row_good_admits (a p q : L) (hpq : p ≠ q)
    (ha : Admits bad a p q) : Good bad (row a p q) :=
  row_good bad a p q ha.1 ha.2.1 hpq ha.2.2

-- Formalizes the actual D0 repair after the manuscript identifies four
-- distinct donor/receiver indices. The noncommon singleton witness accepts
-- a and rejects b,c; common blocker u is forbidden at both other donors.
-- No claim is made that arbitrary pairs of graphs satisfy these assumptions.
theorem literal_triangle_repair (lin : Linear bad) (sym12 : Sym12 bad)
    (sym23 : Sym23 bad)
    (a b c x r s u p q rp rq sp sq : L)
    (old : Good bad (row a b c))
    (single : Good bad (row x p q))
    (donorR : Good bad (row r rp rq))
    (donorS : Good bad (row s sp sq))
    (target : Good bad (row x r s))
    (xa : x ≠ a) (xb : x ≠ b) (xc : x ≠ c)
    (rb : r ≠ b) (rc : r ≠ c) (sb : s ≠ b) (sc : s ≠ c)
    (ha : Admits bad a p q) (hb : ¬ Admits bad b p q)
    (hc : ¬ Admits bad c p q)
    (hbr : b ≠ rp) (hbr' : b ≠ rq) (hcr : c ≠ rp) (hcr' : c ≠ rq)
    (hbs : b ≠ sp) (hbs' : b ≠ sq) (hcs : c ≠ sp) (hcs' : c ≠ sq)
    (hbu : b ≠ u) (hcu : c ≠ u)
    (hur : bad u rp rq) (hus : bad u sp sq) :
    let S0 := state (row a b c) (row x p q) (row r rp rq) (row s sp sq)
    let S1 := swap S0 0 1 0 0
    let R2 := swap S1 0 2 1 0
    let R3 := swap R2 0 3 2 0
    let S2 := swap S1 0 3 1 0
    let S3 := swap S2 0 2 2 0
    GoodState bad S0 ∧ GoodState bad S1 ∧ S0 0 0 ≠ S0 1 0 ∧
      ((GoodState bad R2 ∧ GoodState bad R3 ∧
          S1 0 1 ≠ S1 2 0 ∧ R2 0 2 ≠ R2 3 0 ∧ R3 0 = row x r s) ∨
       (GoodState bad S2 ∧ GoodState bad S3 ∧
          S1 0 1 ≠ S1 3 0 ∧ S2 0 2 ≠ S2 2 0 ∧ S3 0 = row x s r)) := by
  have old' : a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ ¬bad a b c := by
    simpa [Good,row] using old
  have single' : x ≠ p ∧ x ≠ q ∧ p ≠ q ∧ ¬bad x p q := by
    simpa [Good,row] using single
  have dr : r ≠ rp ∧ r ≠ rq ∧ rp ≠ rq ∧ ¬bad r rp rq := by
    simpa [Good,row] using donorR
  have ds : s ≠ sp ∧ s ≠ sq ∧ sp ≠ sq ∧ ¬bad s sp sq := by
    simpa [Good,row] using donorS
  have target' : x ≠ r ∧ x ≠ s ∧ r ≠ s ∧ ¬bad x r s := by
    simpa [Good,row] using target
  have g1 := row_good bad x b c xb xc old'.2.2.1
    (singleton_first_legal bad lin sym12 sym23 x b c p q
      old'.2.2.1 single'.1 single'.2.1 single'.2.2.2 hb hc)
  have gsingle := row_good_admits bad a p q single'.2.2.1 ha
  have gbr := row_good_admits bad b rp rq dr.2.2.1
    (external_donor_accepts bad lin u b rp rq hur hbu hbr hbr')
  have gcr := row_good_admits bad c rp rq dr.2.2.1
    (external_donor_accepts bad lin u c rp rq hur hcu hcr hcr')
  have gbs := row_good_admits bad b sp sq ds.2.2.1
    (external_donor_accepts bad lin u b sp sq hus hbu hbs hbs')
  have gcs := row_good_admits bad c sp sq ds.2.2.1
    (external_donor_accepts bad lin u c sp sq hus hcu hcs hcs')
  have gsrt := row_good bad x s r target'.2.1 target'.1 (Ne.symm target'.2.2.1)
    (fun h => target'.2.2.2 (sym23 x s r h))
  dsimp only
  refine ⟨state_good bad _ _ _ _ old single donorR donorS, ?_, ?_, ?_⟩
  · have hswap : swap (state (row a b c) (row x p q) (row r rp rq) (row s sp sq)) 0 1 0 0 =
        state (row x b c) (row a p q) (row r rp rq) (row s sp sq) := by
      funext i j
      have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
      have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
      rcases hi with h | h | h | h <;> rcases hj with h' | h' | h' <;>
        subst i <;> subst j <;> simp [swap,state,row]
    rw [hswap]
    exact state_good bad _ _ _ _ g1 gsingle donorR donorS
  · simpa [state,row] using Ne.symm xa
  · -- Unfolding the three specified swaps computes the four rows literally.
    have h1 : swap (state (row a b c) (row x p q) (row r rp rq) (row s sp sq)) 0 1 0 0 =
        state (row x b c) (row a p q) (row r rp rq) (row s sp sq) := by
      funext i j
      have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
      have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
      rcases hi with h | h | h | h <;> rcases hj with h' | h' | h' <;>
        subst i <;> subst j <;> simp [swap,state,row]
    rw [h1]
    rcases second_choice bad lin sym12 sym23 x c r s target'.2.2.1 with h | h
    · left
      have g2 := row_good bad x r c target'.1 xc rc
        (fun h' => h (sym23 x r c h'))
      have hr2 : swap (state (row x b c) (row a p q) (row r rp rq) (row s sp sq)) 0 2 1 0 =
          state (row x r c) (row a p q) (row b rp rq) (row s sp sq) := by
        funext i j
        have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
        have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
        rcases hi with h | h | h | h <;> rcases hj with h' | h' | h' <;>
          subst i <;> subst j <;> simp [swap,state,row]
      have hr3 : swap (state (row x r c) (row a p q) (row b rp rq) (row s sp sq)) 0 3 2 0 =
          state (row x r s) (row a p q) (row b rp rq) (row c sp sq) := by
        funext i j
        have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
        have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
        rcases hi with h | h | h | h <;> rcases hj with h' | h' | h' <;>
          subst i <;> subst j <;> simp [swap,state,row]
      rw [hr2,hr3]
      exact ⟨state_good bad _ _ _ _ g2 gsingle gbr donorS,
        state_good bad _ _ _ _ target gsingle gbr gcs,
        by simpa [state,row] using Ne.symm rb,
        by simpa [state,row] using Ne.symm sc, by simp [state]⟩
    · right
      have g2 := row_good bad x s c target'.2.1 xc sc
        (fun h' => h (sym23 x s c h'))
      have hs2 : swap (state (row x b c) (row a p q) (row r rp rq) (row s sp sq)) 0 3 1 0 =
          state (row x s c) (row a p q) (row r rp rq) (row b sp sq) := by
        funext i j
        have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
        have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
        rcases hi with h | h | h | h <;> rcases hj with h' | h' | h' <;>
          subst i <;> subst j <;> simp [swap,state,row]
      have hs3 : swap (state (row x s c) (row a p q) (row r rp rq) (row b sp sq)) 0 2 2 0 =
          state (row x s r) (row a p q) (row c rp rq) (row b sp sq) := by
        funext i j
        have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
        have hj : j = 0 ∨ j = 1 ∨ j = 2 := by omega
        rcases hi with h | h | h | h <;> rcases hj with h' | h' | h' <;>
          subst i <;> subst j <;> simp [swap,state,row]
      rw [hs2,hs3]
      exact ⟨state_good bad _ _ _ _ g2 gsingle donorR gbs,
        state_good bad _ _ _ _ gsrt gsingle gcr gbs,
        by simpa [state,row] using Ne.symm sb,
        by simpa [state,row] using Ne.symm rc, by simp [state]⟩

end Packing

section CutCount
variable {L : Type}

theorem sum_zero_if (f : L → Nat) (l : List L)
    (hz : ∀ x, x ∈ l → f x = 0) : (l.map f).sum = 0 := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    have hx := hz x (by simp)
    have hxs : ∀ y, y ∈ xs → f y = 0 := by
      intro y hy
      exact hz y (by simp [hy])
    simp [hx, ih hxs]

theorem single_support_bound (f : L → Nat) (key : L) (l : List L)
    (nd : l.Nodup) (hz : ∀ x, x ≠ key → f x = 0) :
    (l.map f).sum ≤ f key := by
  classical
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hn := List.nodup_cons.mp nd
    by_cases h : x = key
    · subst x
      have hzero := sum_zero_if f xs (fun y hy => hz y (by
        intro he; subst y; exact hn.1 hy))
      simp [hzero]
    · simpa [hz x h] using ih hn.2

-- All doubled labels split once at each endpoint. Each endpoint selects
-- exactly one of the two literal singleton labels. The actual aggregate
-- defect (positive count differences over distinct labels) is at most one.
theorem singleton_cut_defect (X Y : L → Nat) (a b : L) (l : List L)
    (_hab : a ≠ b) (nd : l.Nodup)
    (hx : X a + X b = 1) (hy : Y a + Y b = 1)
    (hrest : ∀ z, z ≠ a → z ≠ b → X z = Y z) :
    (l.map (fun z => X z - Y z)).sum ≤ 1 := by
  classical
  by_cases h : X a = 0
  · have hs : ∀ z, z ≠ b → X z - Y z = 0 := by
      intro z hz
      by_cases he : z = a
      · subst z; simp [h]
      · rw [hrest z he hz]; simp
    have hb := single_support_bound (fun z => X z - Y z) b l nd hs
    omega
  · have hxb : X b = 0 := by omega
    have hs : ∀ z, z ≠ a → X z - Y z = 0 := by
      intro z hz
      by_cases he : z = b
      · subst z; simp [hxb]
      · rw [hrest z hz he]; simp
    have ha := single_support_bound (fun z => X z - Y z) a l nd hs
    omega
end CutCount

-- Concrete colorings of the only nontrivial split cases. Repeated edges
-- can have any positive multiplicity on the listed supports.
def SplitEdges {n : Nat} (color : Fin n → Bool)
    (edges : List (Fin n × Fin n)) : Prop :=
  edges.all (fun e => color e.1 != color e.2) = true

def squareColor (i : Fin 4) : Bool := i = 0 ∨ i = 3

def sixColor (i : Fin 6) : Bool := i = 0 ∨ i = 2 ∨ i = 5

-- 0,1 are one singleton pair; 2,3 the other pair. A cross matching
-- can be relabeled to 0--2,1--3.
theorem square_split : SplitEdges squareColor [(0,1),(2,3),(0,2),(1,3)] := by
  unfold SplitEdges; decide

-- Rows x1,x2,y1,y2,z1,z2 are 0,1,2,3,4,5. The swapped permutation
-- case has this union of endpoint repeat supports.
theorem six_split : SplitEdges sixColor
    [(2,4),(3,5),(0,4),(1,5),(2,1),(3,0),(0,4),(1,5),(2,4),(3,5),(0,3),(1,2)] := by
  unfold SplitEdges; decide

#print axioms all_common_paired
#print axioms two_distinct_blocker_edges
#print axioms positive_singleton_edge
#print axioms six_core_counts
#print axioms mismatch_mate
#print axioms aligned_if_singletons_aligned
#print axioms six_core_matching
#print axioms external_donor_accepts
#print axioms separate_donors
#print axioms singleton_first_legal
#print axioms second_choice
#print axioms literal_triangle_repair
#print axioms singleton_cut_defect
#print axioms square_split
#print axioms six_split

end U2Agent11
