import Std

namespace EndpointPattern17

abbrev Word := Nat → Nat

def Mismatch (P Q : Word) (t : Nat) : Prop := P t ≠ Q t

def MaxBound (P Q : Word) (N j : Nat) : Prop :=
  ∀ t, t < N → Mismatch P Q t → P t ≤ j ∧ Q t ≤ j

def HasMismatchLabel (P Q : Word) (N j : Nat) : Prop :=
  ∃ t, t < N ∧ Mismatch P Q t ∧ (P t = j ∨ Q t = j)

/-- A finite nonempty mismatch set has a greatest involved label. -/
theorem greatest_mismatch (P Q : Word) (N : Nat) :
    (∀ t, t < N → P t = Q t) ∨
    ∃ j, HasMismatchLabel P Q N j ∧ MaxBound P Q N j := by
  induction N with
  | zero => exact Or.inl (by omega)
  | succ N ih =>
    by_cases h : P N = Q N
    · rcases ih with hold | ⟨j, hj, hb⟩
      · left
        intro t ht
        by_cases he : t = N
        · simpa [he] using h
        · exact hold t (by omega)
      · right
        refine ⟨j, ?_, ?_⟩
        · rcases hj with ⟨t, ht, hm, he⟩
          exact ⟨t, by omega, hm, he⟩
        · intro t ht hm
          have hne : t ≠ N := by
            intro he
            subst t
            exact hm h
          exact hb t (by omega) hm
    · have hPN : Mismatch P Q N := h
      let k := max (P N) (Q N)
      have hkP : P N ≤ k := Nat.le_max_left _ _
      have hkQ : Q N ≤ k := Nat.le_max_right _ _
      have hkw : P N = k ∨ Q N = k := by
        dsimp [k]
        by_cases hh : P N ≤ Q N
        · right; exact (Nat.max_eq_right hh).symm
        · left; exact (Nat.max_eq_left (by omega)).symm
      right
      rcases ih with hold | ⟨j, hj, hb⟩
      · refine ⟨k, ⟨N, by omega, hPN, hkw⟩, ?_⟩
        intro t ht hm
        have he : t = N := by
          apply Classical.byContradiction
          intro hn
          exact hm (hold t (by omega))
        subst t
        exact ⟨hkP,hkQ⟩
      · by_cases hjk : j ≤ k
        · refine ⟨k, ⟨N, by omega, hPN, hkw⟩, ?_⟩
          intro t ht hm
          by_cases he : t = N
          · subst t; exact ⟨hkP,hkQ⟩
          · obtain ⟨hp,hq⟩ := hb t (by omega) hm
            exact ⟨by omega,by omega⟩
        · refine ⟨j, ?_, ?_⟩
          · rcases hj with ⟨t,ht,hm,he⟩
            exact ⟨t,by omega,hm,he⟩
          · intro t ht hm
            by_cases he : t = N
            · subst t; exact ⟨by omega,by omega⟩
            · exact hb t (by omega) hm

/-- Each deletion endpoint is the only one at its time. -/
def EndpointInjective (P d : Word) (N : Nat) : Prop :=
  ∀ s t, s < N → t < N → P s + d s = P t + d t → s = t

/-- Both histories remove the same endpoint set. -/
def EndpointEqual (P Q d : Word) (N : Nat) : Prop :=
  (∀ s, s < N → ∃ t, t < N ∧ Q t + d t = P s + d s) ∧
  (∀ t, t < N → ∃ s, s < N ∧ P s + d s = Q t + d t)

/-- Each slot strictly before an endpoint within its deletion interval survives that deletion. -/
def Precedence (P d : Word) (N : Nat) : Prop :=
  ∀ s t, s < N → t < N → P s ≤ P t + d t →
    P t + d t < P s + d s → s < t

/-- A paired label has no lower events strictly between its two occurrences. -/
def Blocks (P : Word) (j a r : Nat) : Prop :=
  ∀ t, min a r < t → t < max a r → j ≤ P t

/-- Reverse opening has strictly larger displacement than reverse closing. -/
def Ordered (d : Word) (a r : Nat) : Prop :=
  (a < r → d r < d a) ∧ (r < a → d a < d r)

/-- All mismatch occurrences of a label are its single hidden event in each path.
    A label is either an inherited singleton (blocks all lower moves before its
    event), or a two with one common recorded event and the strict pair order. -/
structure LabelTiming (P Q d : Word) (N j a b : Nat) : Prop where
  ha : a < N
  hb : b < N
  Pa : P a = j
  Qb : Q b = j
  ma : Mismatch P Q a
  mb : Mismatch P Q b
  onlyP : ∀ t, t < N → Mismatch P Q t → P t = j → t = a
  onlyQ : ∀ t, t < N → Mismatch P Q t → Q t = j → t = b
  timing :
    ((∀ t, t < a → j ≤ P t) ∧ (∀ t, t < b → j ≤ Q t)) ∨
    ∃ r, r < N ∧ r ≠ a ∧ r ≠ b ∧ P r = j ∧ Q r = j ∧
      Blocks P j a r ∧ Blocks Q j b r ∧ Ordered d a r ∧ Ordered d b r

def Pattern (P Q d : Word) (N : Nat) : Prop :=
  ∃ c a b e, c < a ∧ a < b ∧ b < e ∧ e < N ∧
    Mismatch P Q c ∧ Mismatch P Q a ∧ Mismatch P Q b ∧ Mismatch P Q e ∧
    d a < d c ∧ d b < d a ∧ d b < d e

/-- At the greatest differing label, the recorded event is between the hidden
    events and there are no other mismatches between them. -/
theorem maximal_interval {P Q d : Word} {N j a b : Nat}
    (hmax : MaxBound P Q N j) (h : LabelTiming P Q d N j a b)
    (hab : a < b) :
    ∃ r, r < N ∧ a < r ∧ r < b ∧ P r = j ∧ Q r = j ∧
      d b < d r ∧ d r < d a ∧
      (∀ t, a < t → t < b → P t = Q t) := by
  have qa : Q a < j := by
    have hbnd := (hmax a h.ha h.ma).2
    have hn : Q a ≠ j := by
      intro he
      exact h.ma (h.Pa.trans he.symm)
    omega
  have pb : P b < j := by
    have hbnd := (hmax b h.hb h.mb).1
    have hn : P b ≠ j := by
      intro he
      exact h.mb (he.trans h.Qb.symm)
    omega
  rcases h.timing with hs | ⟨r, hr, hra, hrb, pr, qr, bp, bq, op, oq⟩
  · have := hs.2 a hab
    omega
  · have har : a < r := by
      apply Classical.byContradiction
      intro hn
      have hrl : r < a := by omega
      have hh := bq a (by omega) (by omega)
      omega
    have hrb' : r < b := by
      apply Classical.byContradiction
      intro hn
      have hbl : b < r := by omega
      have hh := bp b (by omega) (by omega)
      omega
    refine ⟨r,hr,har,hrb',pr,qr,oq.2 hrb',op.1 har,?_⟩
    intro t hat htb
    apply Classical.byContradiction
    intro hm
    have htn : t < N := Nat.lt_trans htb h.hb
    have ⟨hp,hq⟩ := hmax t htn hm
    by_cases htr : t < r
    · have hge := bp t (by omega) (by omega)
      have he : P t = j := by omega
      have := h.onlyP t htn hm he
      omega
    · by_cases he : t = r
      · subst t; exact hm (pr.trans qr.symm)
      · have hge := bq t (by omega) (by omega)
        have he' : Q t = j := by omega
        have := h.onlyQ t htn hm he'
        omega

/-- The compensating endpoint times lie before and after the entire maximal
    mismatch interval. This proof uses only endpoint equality, uniqueness,
    precedence and the common one-event stack skeleton. -/
theorem pattern_at_max {P Q d : Word} {N j a b : Nat}
    (hmax : MaxBound P Q N j) (h : LabelTiming P Q d N j a b)
    (hab : a < b) (ip : EndpointInjective P d N)
    (iq : EndpointInjective Q d N) (ep : EndpointEqual P Q d N)
    (pp : Precedence P d N) (pq : Precedence Q d N) : Pattern P Q d N := by
  have pa := h.Pa
  have qb := h.Qb
  obtain ⟨r,hr,har,hrb,pr,qr,hbr,hra,hagree⟩ := maximal_interval hmax h hab
  obtain ⟨c,hc,ec⟩ := ep.1 a h.ha
  obtain ⟨e,he,ee⟩ := ep.2 b h.hb
  have mc : Mismatch P Q c := by
    intro same
    have hce : c = a := ip c a hc h.ha (by omega)
    subst c
    exact h.ma same
  have me : Mismatch P Q e := by
    intro same
    have heb : e = b := iq e b he h.hb (by omega)
    subst e
    exact h.mb same
  have cne : c ≠ a := by
    intro hca
    subst c
    have hsame : P a = Q a := by omega
    exact h.ma hsame
  have ene : e ≠ b := by
    intro heb
    subst e
    have hsame : P b = Q b := by omega
    exact h.mb hsame
  have qcl : Q c < j := by
    have hl := (hmax c hc mc).2
    apply Classical.byContradiction
    intro hn
    have hq : Q c = j := by omega
    have hcb := h.onlyQ c hc mc hq
    subst c
    omega
  have pel : P e < j := by
    have hl := (hmax e he me).1
    apply Classical.byContradiction
    intro hn
    have hp : P e = j := by omega
    have hea := h.onlyP e he me hp
    subst e
    omega
  have hcr : c < r := pq c r hc hr (by omega) (by omega)
  have hre : r < e := pp r e hr he (by omega) (by omega)
  have hca : c < a := by
    apply Classical.byContradiction
    intro hn
    have hat : a < c := by omega
    exact mc (hagree c hat (by omega))
  have hbe : b < e := by
    apply Classical.byContradiction
    intro hn
    have het : e < b := by omega
    exact me (hagree e (by omega) het)
  exact ⟨c,a,b,e,hca,hab,hbe,he,mc,h.ma,h.mb,me,by omega,by omega,by omega⟩

/-- A fixed one-event skeleton supplies the timing data for every mismatched
    label. The data are symmetric in the two histories. -/
def CommonSkeleton (P Q d : Word) (N : Nat) : Prop :=
  ∀ j, HasMismatchLabel P Q N j → ∃ a b, LabelTiming P Q d N j a b

theorem swap_bound {P Q : Word} {N j : Nat} (h : MaxBound P Q N j) :
    MaxBound Q P N j := by
  intro t ht hm
  exact ((h t ht (Ne.symm hm))).symm

theorem swap_timing {P Q d : Word} {N j a b : Nat}
    (h : LabelTiming P Q d N j a b) : LabelTiming Q P d N j b a := by
  refine ⟨h.hb,h.ha,h.Qb,h.Pa,Ne.symm h.mb,Ne.symm h.ma,?_,?_,?_⟩
  · intro t ht hm he; exact h.onlyQ t ht (Ne.symm hm) he
  · intro t ht hm he; exact h.onlyP t ht (Ne.symm hm) he
  · rcases h.timing with hs | ⟨r,hr,hra,hrb,pr,qr,bp,bq,op,oq⟩
    · exact Or.inl hs.symm
    · exact Or.inr ⟨r,hr,hrb,hra,qr,pr,bq,bp,oq,op⟩

theorem swap_pattern {P Q d : Word} {N : Nat} (h : Pattern Q P d N) :
    Pattern P Q d N := by
  rcases h with ⟨c,a,b,e,hca,hab,hbe,he,mc,ma,mb,me,dc,db,de⟩
  exact ⟨c,a,b,e,hca,hab,hbe,he,Ne.symm mc,Ne.symm ma,Ne.symm mb,Ne.symm me,dc,db,de⟩

/-- Any two distinct histories meeting the exact abstract parking interface
    exhibit a strict double-drop and rebound at four mismatching hidden times. -/
theorem collision_pattern (P Q d : Word) (N : Nat)
    (hs : CommonSkeleton P Q d N)
    (ip : EndpointInjective P d N) (iq : EndpointInjective Q d N)
    (ep : EndpointEqual P Q d N) (pp : Precedence P d N) (pq : Precedence Q d N)
    (hne : ∃ t, t < N ∧ Mismatch P Q t) : Pattern P Q d N := by
  rcases greatest_mismatch P Q N with heq | ⟨j,hj,hmax⟩
  · obtain ⟨t,ht,hm⟩ := hne
    exact False.elim (hm (heq t ht))
  · obtain ⟨a,b,h⟩ := hs j hj
    have hab : a ≠ b := by
      intro he
      subst b
      exact h.ma (h.Pa.trans h.Qb.symm)
    by_cases hlt : a < b
    · exact pattern_at_max hmax h hlt ip iq ep pp pq
    · exact swap_pattern (pattern_at_max (swap_bound hmax) (swap_timing h)
        (by omega) iq ip ep.symm pq pp)

/-- Recording any set of additional hidden positions that destroys all such
    four-time patterns forces uniqueness. -/
theorem pattern_free_unique (P Q d : Word) (N : Nat) (known : Nat → Prop)
    (hs : CommonSkeleton P Q d N)
    (ip : EndpointInjective P d N) (iq : EndpointInjective Q d N)
    (ep : EndpointEqual P Q d N) (pp : Precedence P d N) (pq : Precedence Q d N)
    (hk : ∀ t, t < N → known t → P t = Q t)
    (hf : ∀ c a b e, c < a → a < b → b < e → e < N →
      ¬ known c → ¬ known a → ¬ known b → ¬ known e →
      d a < d c → d b < d a → d b < d e → False) :
    ∀ t, t < N → P t = Q t := by
  intro t ht
  apply Classical.byContradiction
  intro hm
  obtain ⟨c,a,b,e,hca,hab,hbe,he,mc,ma,mb,me,dc,db,de⟩ :=
    collision_pattern P Q d N hs ip iq ep pp pq ⟨t,ht,hm⟩
  exact hf c a b e hca hab hbe he
    (fun h => mc (hk c (by omega) h)) (fun h => ma (hk a (by omega) h))
    (fun h => mb (hk b (by omega) h)) (fun h => me (hk e he h)) dc db de

#print axioms greatest_mismatch
#print axioms maximal_interval
#print axioms pattern_at_max
#print axioms swap_timing
#print axioms collision_pattern
#print axioms pattern_free_unique

end EndpointPattern17
