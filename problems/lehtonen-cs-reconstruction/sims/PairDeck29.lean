import Std

/-! Literal disjoint-pair deck reconstruction for symmetric functions.
    No finite search or group-theory library; all words and output types arbitrary. -/
namespace PairDeck29

variable {A B : Type} [DecidableEq A]

def Symmetric (f : List A → B) : Prop := ∀ xs ys, xs.Perm ys → f xs = f ys

def PairEdge (f g : List A → B) (t w : Nat) : Prop :=
  ∀ a b c : List A, a.length = t → b.length = t → c.length = w →
    f (a ++ a ++ b ++ c) = g (a ++ b ++ b ++ c)

/-- One exchange of the chosen and unchosen t-lists, through a shared disjoint
    selection containing the spare token z. List permutation proves exact content. -/
theorem exchange_one {f g : List A → B} {t w : Nat}
    (hf : Symmetric f) (hg : Symmetric g) (edge : PairEdge f g t w)
    (X Y C : List A) (x y z : A)
    (hx : X.length + 1 = t) (hy : Y.length + 1 = t)
    (hc : C.length + 1 = w) :
    f ((x::X) ++ (x::X) ++ (y::Y) ++ (z::C)) =
    f ((y::X) ++ (y::X) ++ (x::Y) ++ (z::C)) := by
  calc
    _ = f ((x::X) ++ (x::X) ++ (z::Y) ++ (y::C)) := by
      apply hf; apply List.perm_iff_count.mpr; intro a
      simp only [List.count_append, List.count_cons]; omega
    _ = g ((x::X) ++ (z::Y) ++ (z::Y) ++ (y::C)) :=
      edge _ _ _ (by simpa using hx) (by simpa using hy) (by simpa using hc)
    _ = g ((y::X) ++ (z::Y) ++ (z::Y) ++ (x::C)) := by
      apply hg; apply List.perm_iff_count.mpr; intro a
      simp only [List.count_append, List.count_cons]; omega
    _ = f ((y::X) ++ (y::X) ++ (z::Y) ++ (x::C)) :=
      (edge _ _ _ (by simpa using hx) (by simpa using hy) (by simpa using hc)).symm
    _ = _ := by
      apply hf; apply List.perm_iff_count.mpr; intro a
      simp only [List.count_append, List.count_cons]; omega

/-- Exchange every selected token by recursion, with common prefix lists P,Q.
    This is the even Kneser path, written with literal words rather than subsets. -/
theorem exchange_many {f g : List A → B} {t w : Nat}
    (hf : Symmetric f) (hg : Symmetric g) (edge : PairEdge f g t w)
    (C : List A) (z : A) (hc : C.length + 1 = w)
    (P Q a b : List A) (ha : P.length + a.length = t)
    (hb : Q.length + b.length = t) (hab : a.length = b.length) :
    f ((P++a) ++ (P++a) ++ (Q++b) ++ (z::C)) =
    f ((P++b) ++ (P++b) ++ (Q++a) ++ (z::C)) := by
  induction a generalizing b P Q with
  | nil =>
      have : b = [] := List.eq_nil_of_length_eq_zero (by simpa using hab.symm)
      subst b; rfl
  | cons x a ih =>
      cases b with
      | nil => simp at hab
      | cons y b =>
        have hlen : a.length = b.length := by simpa using hab
        have hx : (P++a).length + 1 = t := by simp at ha ⊢; omega
        have hy : (Q++b).length + 1 = t := by simp at hb ⊢; omega
        calc
          _ = f ((x::(P++a)) ++ (x::(P++a)) ++ (y::(Q++b)) ++ (z::C)) := by
            apply hf; apply List.perm_iff_count.mpr; intro u
            simp only [List.count_append, List.count_cons]; omega
          _ = f ((y::(P++a)) ++ (y::(P++a)) ++ (x::(Q++b)) ++ (z::C)) :=
            exchange_one hf hg edge (P++a) (Q++b) C x y z hx hy hc
          _ = f (((y::P)++a) ++ ((y::P)++a) ++ ((x::Q)++b) ++ (z::C)) := rfl
          _ = f (((y::P)++b) ++ ((y::P)++b) ++ ((x::Q)++a) ++ (z::C)) :=
            ih (y::P) (x::Q) b (by simp at hx ⊢; omega)
              (by simp at hy ⊢; omega) hlen
          _ = _ := by
            apply hf; apply List.perm_iff_count.mpr; intro u
            simp only [List.count_append, List.count_cons]; omega

/-- Disjoint mark equality with at least one ordinary spare coordinate. -/
theorem disjoint_pair_aligned {f g : List A → B} {t w : Nat}
    (hf : Symmetric f) (hg : Symmetric g) (edge : PairEdge f g t w)
    (hw : 0 < w) (a b c : List A)
    (ha : a.length = t) (hb : b.length = t) (hc : c.length = w) :
    f (a ++ a ++ b ++ c) = g (a ++ a ++ b ++ c) := by
  cases c with
  | nil => simp at hc; omega
  | cons z C =>
    have hw' : C.length + 1 = w := by simpa using hc
    calc
      _ = f (b ++ b ++ a ++ (z::C)) := by
        simpa using exchange_many hf hg edge C z hw' [] [] a b
          (by simpa using ha) (by simpa using hb) (ha.trans hb.symm)
      _ = g (b ++ a ++ a ++ (z::C)) := edge b a _ hb ha hc
      _ = _ := by
        apply hg; apply List.perm_iff_count.mpr; intro u
        simp only [List.count_append, List.count_cons]; omega

/-- If a word is longer than its finite alphabet list, a literal duplicate can
    be removed twice, leaving a word two symbols shorter. -/
theorem take_pair (alphabet xs : List A) (hsub : xs ⊆ alphabet)
    (hl : alphabet.length < xs.length) :
    ∃ a rest, xs.Perm (a :: a :: rest) ∧ rest ⊆ alphabet ∧ rest.length + 2 = xs.length := by
  have hn : ¬xs.Nodup := fun h => (Nat.not_le_of_lt hl) (h.length_le_of_subset hsub)
  obtain ⟨a, ha⟩ : ∃ a, 1 < xs.count a := by
    apply Classical.byContradiction
    intro h
    apply hn; apply List.nodup_iff_count.mpr; intro a
    apply Classical.byContradiction
    intro ha; exact h ⟨a, by omega⟩
  have hm : a ∈ xs := List.count_pos_iff.mp (by omega)
  have he : a ∈ xs.erase a := List.count_pos_iff.mp (by rw [List.count_erase]; simp; omega)
  let rest := (xs.erase a).erase a
  have hp := (List.perm_cons_erase hm).trans ((List.perm_cons_erase he).cons a)
  refine ⟨a,rest,hp,?_,?_⟩
  · intro x hx; exact hsub (List.erase_subset (List.erase_subset hx))
  · have hh := hp.length_eq; simp at hh; simp [rest]; omega

/-- All words of arity at least k+2t−1 have t disjoint equal pairs. -/
theorem pair_visible (alphabet xs : List A) (t : Nat) (hsub : xs ⊆ alphabet)
    (hl : alphabet.length + 2*t ≤ xs.length + 1) :
    ∃ a rest : List A, a.length = t ∧ xs.Perm (a ++ a ++ rest) := by
  induction t generalizing xs with
  | zero => exact ⟨[],xs,rfl,by simp⟩
  | succ t ih =>
    obtain ⟨x,ys,hp,hys,hylen⟩ := take_pair alphabet xs hsub (by omega)
    obtain ⟨a,rest,ha,hr⟩ := ih ys hys (by omega)
    refine ⟨x::a,rest,by simp [ha],?_⟩
    apply hp.trans ((hr.cons x).cons x) |>.trans
    apply List.perm_iff_count.mpr; intro u
    simp only [List.count_cons, List.count_append]; omega

/-- End-to-end symmetric word theorem for disjoint marks.  The alphabet may
    be any explicit finite covering list (duplicates only strengthen the bound). -/
theorem symmetric_disjoint_reconstruction {f g : List A → B} {t w : Nat}
    (hf : Symmetric f) (hg : Symmetric g) (edge : PairEdge f g t w)
    (hw : 0 < w) (alphabet xs : List A) (hsub : xs ⊆ alphabet)
    (hn : xs.length = 3*t+w) (hvis : alphabet.length+2*t ≤ xs.length+1) :
    f xs = g xs := by
  obtain ⟨a,rest,ha,hperm⟩ := pair_visible alphabet xs t hsub hvis
  have hlen := hperm.length_eq
  simp [ha] at hlen
  let b := rest.take t
  let c := rest.drop t
  have hbc : b++c=rest := List.take_append_drop _ _
  have hb : b.length=t := by simp [b, List.length_take, Nat.min_eq_left (show t ≤ rest.length by omega)]
  have hc : c.length=w := by simp [c, List.length_drop]; omega
  have hpr : xs.Perm (a++a++b++c) := by simpa [List.append_assoc,hbc] using hperm
  exact (hf _ _ hpr).trans ((disjoint_pair_aligned hf hg edge hw a b c ha hb hc).trans (hg _ _ hpr.symm))

/-- Content-count congruence at the exceptional arity 3t: the two disjoint
    mark profiles are negatives modulo three. -/
theorem mod_three_edge (a b : List A) (u : A) :
    ((a++a++b).count u + (a++b++b).count u) % 3 = 0 := by
  simp only [List.count_append]; omega

/-- The arithmetic obstruction gives an actual pair of distinct symmetric
    Boolean functions at every t>0, not merely a failure of a proof method. -/
def modOne (xs : List Bool) : Bool := xs.count true % 3 == 1
def modTwo (xs : List Bool) : Bool := xs.count true % 3 == 2

theorem mod_three_equal_minors (t : Nat) : PairEdge modOne modTwo t 0 := by
  intro a b c ha hb hc
  have : c=[] := List.eq_nil_of_length_eq_zero hc
  subst c
  unfold modOne modTwo
  simp only [List.append_nil, List.count_append]
  apply Bool.eq_iff_iff.mpr
  simp only [beq_iff_eq]
  omega

theorem mod_three_not_equal (t : Nat) (ht : 0 < t) :
    ∃ xs : List Bool, xs.length = 3*t ∧ modOne xs ≠ modTwo xs := by
  refine ⟨true :: List.replicate (3*t-1) false, ?_, ?_⟩
  · simp; omega
  · simp [modOne,modTwo,List.count_replicate]

#print axioms exchange_one
#print axioms exchange_many
#print axioms disjoint_pair_aligned
#print axioms take_pair
#print axioms pair_visible
#print axioms symmetric_disjoint_reconstruction
#print axioms mod_three_edge
#print axioms mod_three_equal_minors
#print axioms mod_three_not_equal
end PairDeck29
