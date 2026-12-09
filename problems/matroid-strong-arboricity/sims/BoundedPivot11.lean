import Std

namespace BoundedPivot11

universe u
variable {S : Type u}

/-- An exact number of directed moves, with no connectivity assumption. -/
inductive Moves (adj : S → S → Prop) : Nat → S → S → Prop where
  | nil (s : S) : Moves adj 0 s s
  | cons {n : Nat} {s t u : S} : adj s t → Moves adj n t u → Moves adj (n+1) s u

def Near (adj : S → S → Prop) (good : S → Prop) (n : Nat) (s : S) : Prop :=
  ∃ k t, k ≤ n ∧ Moves adj k s t ∧ good t

/-- A repair law for each of two sides. Good is not assumed to be preserved. -/
def Repair (adj : S → S → Prop) (A B : S → Prop) : Prop :=
  ∀ s t, adj s t → ((¬ A s → A t) ∧ (¬ B s → B t))

theorem both_bad_one_move {adj : S → S → Prop} {A B : S → Prop}
    (repair : Repair adj A B) {s t : S} (e : adj s t)
    (ha : ¬ A s) (hb : ¬ B s) : A t ∧ B t :=
  ⟨(repair s t e).1 ha, (repair s t e).2 hb⟩

/-- Two exchange alternatives sharing one ground element form a triangle.
    If a starting pair is not both-good, one alternative is both-good.
    No uniqueness assumption is made for the alternative pairs. -/
theorem triangle_one_move {adj : S → S → Prop} {A B : S → Prop}
    (repair : Repair adj A B) {s t u : S}
    (est : adj s t) (esu : adj s u) (etu : adj t u)
    (hbad : ¬ (A s ∧ B s)) : (A t ∧ B t) ∨ (A u ∧ B u) := by
  classical
  by_cases ha : A s
  · have hb : ¬ B s := fun h => hbad ⟨ha,h⟩
    have ht := (repair s t est).2 hb
    have hu := (repair s u esu).2 hb
    by_cases hat : A t
    · exact Or.inl ⟨hat,ht⟩
    · exact Or.inr ⟨(repair t u etu).1 hat,hu⟩
  · have ht := (repair s t est).1 ha
    have hu := (repair s u esu).1 ha
    by_cases hbt : B t
    · exact Or.inl ⟨ht,hbt⟩
    · exact Or.inr ⟨hu,(repair t u etu).2 hbt⟩

theorem near_zero {adj : S → S → Prop} {good : S → Prop} {s : S}
    (h : good s) : Near adj good 0 s := ⟨0,s,by omega,Moves.nil s,h⟩

theorem near_weaken {adj : S → S → Prop} {good : S → Prop} {n m : Nat} {s : S}
    (h : Near adj good n s) (hle : n ≤ m) : Near adj good m s := by
  obtain ⟨k,t,hk,hm,hg⟩ := h
  exact ⟨k,t,Nat.le_trans hk hle,hm,hg⟩

theorem near_prepend {adj : S → S → Prop} {good : S → Prop} {n : Nat} {s t : S}
    (e : adj s t) (h : Near adj good n t) : Near adj good (n+1) s := by
  obtain ⟨k,u,hk,hm,hg⟩ := h
  exact ⟨k+1,u,by omega,Moves.cons e hm,hg⟩

/-- Local descent: hard states have potential at least two, and can move to
    an easy state or a strictly smaller hard state. Easy states are at most
    one move from success. The path length is bounded by the initial potential,
    not the number of possible states. -/
theorem bounded_local_descent (adj : S → S → Prop) (good hard : S → Prop)
    (p : S → Nat)
    (hmin : ∀ s, hard s → 2 ≤ p s)
    (easy : ∀ s, ¬ hard s → Near adj good 1 s)
    (step : ∀ s, hard s → ∃ t, adj s t ∧ (¬ hard t ∨ p t < p s))
    (s : S) (hs : hard s) : Near adj good (p s) s := by
  have aux : ∀ n : Nat, ∀ x : S, p x = n → hard x → Near adj good n x := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro x hx hh
      obtain ⟨t,e,ht⟩ := step x hh
      by_cases hht : hard t
      · have hlt : p t < n := by
          rw [← hx]
          exact ht.resolve_left (fun h => h hht)
        exact near_weaken (near_prepend e (ih (p t) hlt t rfl hht)) (by omega)
      · have hm := hmin x hh
        exact near_weaken (near_prepend e (easy t hht)) (by omega)
  exact aux (p s) s rfl hs

/-- Among one even and one odd cycle of length at most r, the smaller length
    is at most r-1. This is the rank-minus-one rather than rank bound. -/
theorem parity_rank_bound (r e o : Nat) (he : e ≤ r) (ho : o ≤ r)
    (hev : e % 2 = 0) (hod : o % 2 = 1) : min e o ≤ r - 1 := by
  have hne : e ≠ o := by omega
  omega

/- An exact local matching interface: a bad side admits no directed 2-cycle
    under any support matching. No full matroid formalization is claimed. -/
variable {V : Type u}
abbrev Rel (V : Type u) := V → V → Prop

def Diag (R : Rel V) : Prop := ∀ i, R i i

def Match (R : Rel V) (f : V → V) : Prop :=
  Function.Injective f ∧ Function.Surjective f ∧ ∀ x, R x (f x)

def NoMatchedTwo (R : Rel V) : Prop :=
  ∀ f, Match R f → ∀ x y, x ≠ y → R x (f y) → R y (f x) → False

def SymMatch (R T : Rel V) (f : V → V) : Prop :=
  Match T f ∧ ∀ x, R (f x) x

def Unique (R T : Rel V) : Prop :=
  ∀ x y z, T x y → R y x → T x z → R z x → y = z

structure Pivot (R Q : Rel V) (i : V) : Prop where
  diag : Q i i
  row : ∀ x, x ≠ i → (Q i x ↔ R i x)
  col : ∀ x, x ≠ i → (Q x i ↔ R x i)
  unchanged : ∀ q x, q ≠ i → x ≠ i → ¬ R q i → (Q q x ↔ R q x)
  xorRule : ∀ q x, q ≠ i → x ≠ i → R q i →
    ((R q x ∧ ¬ R i x) ∨ (¬ R q x ∧ R i x)) → Q q x

theorem id_match {R : Rel V} (hd : Diag R) : Match R id :=
  ⟨fun _ _ h => h,fun x => ⟨x,rfl⟩,hd⟩

theorem bad_diag_retained {R Q : Rel V} {i : V}
    (p : Pivot R Q i) (hd : Diag R) (hb : NoMatchedTwo R) : Diag Q := by
  classical
  intro x
  by_cases hxi : x = i
  · subst x; exact p.diag
  · by_cases hr : R x i
    · have hri : ¬ R i x := fun h => hb id (id_match hd) x i hxi hr h
      exact p.xorRule x x hxi hxi hr (Or.inl ⟨hd x,hri⟩)
    · exact (p.unchanged x x hxi hxi hr).2 (hd x)

theorem lost_reciprocal {R Q : Rel V} {i q : V}
    (p : Pivot R Q i) (hd : Diag R) (h : ¬ Q q q) :
    q ≠ i ∧ Q q i ∧ Q i q := by
  classical
  have hqi : q ≠ i := by
    intro e; subst q; exact h p.diag
  have h1 : R q i := by
    apply Classical.byContradiction; intro hn
    exact h ((p.unchanged q q hqi hqi hn).2 (hd q))
  have h2 : R i q := by
    apply Classical.byContradiction; intro hn
    exact h (p.xorRule q q hqi hqi h1 (Or.inl ⟨hd q,hn⟩))
  exact ⟨hqi,(p.col q hqi).2 h1,(p.row q hqi).2 h2⟩

/-- Matching stability is local, with no global assumption that all states
    lack a good pair. This is the useful form for the bounded search. -/
theorem local_matching_stability {R T R' T' : Rel V} {i : V} {f : V → V}
    (pR : Pivot R R' i) (pT : Pivot T T' i)
    (dR : Diag R) (dT : Diag T) (bR : NoMatchedTwo R) (bT : NoMatchedTwo T')
    (m : SymMatch R' T' f) (uniq : Unique R' T') :
    Diag R' ∧ Diag T' ∧ ∀ x, f x = x := by
  classical
  have dR' := bad_diag_retained pR dR bR
  have fixed : ∀ q, T' q q → f q = q := fun q h =>
    uniq q (f q) q (m.1.2.2 q) (m.2 q) h (dR' q)
  have fi := fixed i pT.diag
  have dT' : Diag T' := by
    intro q
    apply Classical.byContradiction; intro hq
    have qrec := lost_reciprocal pT dT hq
    have fqne : f q ≠ q := by
      intro eq
      have hf := m.1.2.2 q
      rw [eq] at hf
      exact hq hf
    have hlost : ¬ T' (f q) (f q) := fun h => fqne (m.1.1 (fixed (f q) h))
    have krec := lost_reciprocal pT dT hlost
    have cross : T' q (f i) := by rw [fi]; exact qrec.2.1
    exact bT f m.1 q i qrec.1 cross krec.2.2
  exact ⟨dR',dT',fun x => fixed x (dT' x)⟩

#print axioms both_bad_one_move
#print axioms triangle_one_move
#print axioms near_zero
#print axioms near_weaken
#print axioms near_prepend
#print axioms bounded_local_descent
#print axioms parity_rank_bound
#print axioms bad_diag_retained
#print axioms lost_reciprocal
#print axioms local_matching_stability

end BoundedPivot11
