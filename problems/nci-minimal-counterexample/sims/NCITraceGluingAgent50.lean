import Std

/-! Independent, arbitrary-size synchronization of literal NCI words.
The alphabet can be the pair (nonbottom lattice label, Boolean sign).
The first two results are purely combinatorial trace gluing, with no
assumption of a lattice; the final game model checks the interpretation.
-/
namespace NCITraceGluing

universe u
variable {α : Type u}

/-- Merge two supported words with identical intersection trace. -/
theorem merge_filter (P Q : α → Bool) (l r : List α)
    (hl : l.filter P = l) (hr : r.filter Q = r)
    (hmatch : l.filter Q = r.filter P) :
    ∃ w : List α, w.filter P = l ∧ w.filter Q = r ∧
      w.filter (fun x => P x || Q x) = w := by
  induction l generalizing r with
  | nil =>
    refine ⟨r, ?_, hr, ?_⟩
    · exact hmatch.symm
    · apply List.filter_eq_self.mpr
      intro x hx
      have h := List.filter_eq_self.mp hr x hx
      simp [h]
  | cons a l ih =>
    have hlmem := List.filter_eq_self.mp hl
    have hPa : P a = true := hlmem a (by simp)
    have hlt : l.filter P = l := List.filter_eq_self.mpr fun x hx =>
      hlmem x (by simp [hx])
    cases hQa : Q a with
    | false =>
      have hm : l.filter Q = r.filter P := by simpa [List.filter_cons,hQa] using hmatch
      obtain ⟨w, hwP, hwQ, hwU⟩ := ih r hlt hr hm
      refine ⟨a :: w, ?_, ?_, ?_⟩
      · simp [List.filter_cons,hPa,hwP]
      · simp [List.filter_cons,hQa,hwQ]
      · simp [List.filter_cons,hPa,hwU]
    | true =>
      have hm : r.filter P = a :: l.filter Q := by
        simpa [List.filter_cons,hQa] using hmatch.symm
      obtain ⟨r1,r2,hrsplit,hr1none,_,hr2trace⟩ := List.filter_eq_cons_iff.mp hm
      have hrmem := List.filter_eq_self.mp hr
      have hr1Q : r1.filter Q = r1 := by
        apply List.filter_eq_self.mpr
        intro x hx
        apply hrmem x
        rw [hrsplit]
        exact List.mem_append.mpr (Or.inl hx)
      have hr2Q : r2.filter Q = r2 := by
        apply List.filter_eq_self.mpr
        intro x hx
        apply hrmem x
        rw [hrsplit]
        exact List.mem_append.mpr (Or.inr (List.mem_cons.mpr (Or.inr hx)))
      have hr1P : r1.filter P = [] := List.filter_eq_nil_iff.mpr hr1none
      have hr1U : r1.filter (fun x => P x || Q x) = r1 := by
        apply List.filter_eq_self.mpr
        intro x hx
        simp [List.filter_eq_self.mp hr1Q x hx]
      obtain ⟨w,hwP,hwQ,hwU⟩ := ih r2 hlt hr2Q hr2trace.symm
      refine ⟨r1 ++ a :: w, ?_, ?_, ?_⟩
      · simp [List.filter_append,List.filter_cons,hr1P,hPa,hwP]
      · simp [List.filter_append,List.filter_cons,hr1Q,hQa,hwQ,hrsplit]
      · simp [List.filter_append,List.filter_cons,hr1U,hPa,hwU]

structure Lane (α : Type u) where
  pred : α → Bool
  word : List α

def Region (S : α → Bool) (ls : List (Lane α)) (x : α) : Bool :=
  S x || ls.any (fun L => L.pred x)

def GoodLane (S : α → Bool) (master : List α) (L : Lane α) : Prop :=
  L.word.filter L.pred = L.word ∧ L.word.filter S = master.filter L.pred

def Separate (S : α → Bool) (ls : List (Lane α)) : Prop :=
  ls.Pairwise (fun A B => ∀ x, A.pred x = true → B.pred x = true → S x = true)

theorem filter_subset (P Q : α → Bool) (w : List α)
    (hsub : ∀ x, P x = true → Q x = true) :
    (w.filter Q).filter P = w.filter P := by
  rw [List.filter_filter]
  apply List.filter_congr
  intro x _
  cases hp : P x
  · simp [hp]
  · simp [hp,hsub x hp]

/-- A common master trace suffices for arbitrary many lanes, provided every
label shared by two lanes belongs to the master region.  No join-tree
assumption and no bound on word length or alphabet size. -/
theorem merge_many (S : α → Bool) (master : List α) (ls : List (Lane α))
    (hmaster : master.filter S = master)
    (hgood : ∀ L ∈ ls, GoodLane S master L)
    (hsep : Separate S ls) :
    ∃ w : List α, w.filter S = master ∧
      (∀ L ∈ ls, w.filter L.pred = L.word) ∧
      w.filter (Region S ls) = w := by
  induction ls with
  | nil =>
    refine ⟨master,hmaster,?_,?_⟩
    · simp
    · simpa [Region] using hmaster
  | cons L ls ih =>
    have hL : GoodLane S master L := hgood L (by simp)
    have hrest : ∀ J ∈ ls, GoodLane S master J := fun J hJ => hgood J (by simp [hJ])
    have hsep' := List.pairwise_cons.mp hsep
    obtain ⟨v,hvS,hvlanes,hvR⟩ := ih hrest hsep'.2
    let R := Region S ls
    have hR : ∀ x, S x = true → R x = true := by
      intro x h
      simp [R,Region,h]
    have hinter : ∀ x, L.pred x = true → R x = true → S x = true := by
      intro x hLx hRx
      have h' : S x = true ∨ ls.any (fun J => J.pred x) = true := by
        simpa [R,Region,Bool.or_eq_true] using hRx
      rcases h' with hs | ha
      · exact hs
      · obtain ⟨J,hJ,hJx⟩ := List.any_eq_true.mp ha
        exact hsep'.1 J hJ x hLx hJx
    have hvproj : v.filter L.pred = (v.filter S).filter L.pred := by
      rw [List.filter_filter]
      apply List.filter_congr
      intro x hx
      cases hLx : L.pred x
      · simp [hLx]
      · have hRx : R x = true := List.filter_eq_self.mp hvR x hx
        simp [hLx,hinter x hLx hRx]
    have hLproj : L.word.filter R = L.word.filter S := by
      apply List.filter_congr
      intro x hx
      have hLx : L.pred x = true := List.filter_eq_self.mp hL.1 x hx
      cases hs : S x
      · have hn : R x = false := by
          apply Bool.eq_false_iff.mpr
          intro ht
          have := hinter x hLx ht
          simp [hs] at this
        simp [hs,hn]
      · simp [hs,hR x hs]
    have hm : v.filter L.pred = L.word.filter R := by
      rw [hvproj,hvS,hLproj,hL.2]
    obtain ⟨w,hwR,hwL,hwU⟩ := merge_filter R L.pred v L.word hvR hL.1 hm
    refine ⟨w,?_,?_,?_⟩
    · calc
        w.filter S = (w.filter R).filter S := (filter_subset S R w hR).symm
        _ = master := by rw [hwR,hvS]
    · intro J hJ
      rcases List.mem_cons.mp hJ with hJ | hJ
      · subst J; exact hwL
      · have hsub : ∀ x, J.pred x = true → R x = true := by
          intro x hx
          have ha : ls.any (fun K => K.pred x) = true := List.any_eq_true.mpr ⟨J,hJ,hx⟩
          simp [R,Region,ha]
        calc
          w.filter J.pred = (w.filter R).filter J.pred := (filter_subset J.pred R w hsub).symm
          _ = J.word := by rw [hwR,hvlanes J hJ]
    · calc
        w.filter (Region S (L::ls)) = w.filter (fun x => R x || L.pred x) := by
          apply List.filter_congr
          intro x _
          simp [R,Region,List.any_cons,Bool.or_assoc,Bool.or_comm,Bool.or_left_comm]
        _ = w := hwU

#print axioms merge_filter
#print axioms merge_many

end NCITraceGluing
