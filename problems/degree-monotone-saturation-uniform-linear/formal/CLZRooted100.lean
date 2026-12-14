import CLZGirth100

/-! Rooted Hamilton-path endpoint clique obstruction. -/
namespace CLZRooted100
open CLZGirth100
variable {V : Type} {E : V → V → Prop}

def RootPath (x : V) (l : List V) : Prop :=
  l.head? = some x ∧ Walk E l ∧ l.Nodup ∧ ∀ z, z ∈ l

def Reach (x y : V) : Prop := ∃ l, RootPath (E := E) x l ∧ l.getLast? = some y

theorem root_perm {x : V} {l q : List V} (h : RootPath (E := E) x l)
    (hp : q.Perm l) (hw : Walk E q) (hh : q.head? = l.head?) : RootPath (E := E) x q := by
  exact ⟨hh.trans h.1, hw, hp.symm.nodup h.2.2.1, fun z => hp.mem_iff.mpr (h.2.2.2 z)⟩

theorem walk_join {a : V} {p t : List V} (hp : Walk E (p ++ [a])) (ht : From E a t) :
    Walk E (p ++ a :: t) := by
  cases p with
  | nil => exact ht
  | cons b p =>
    change From E b (p ++ a :: t)
    have h := (from_append (E := E) b (p ++ [a]) t).2 ⟨hp, by simpa [List.getLast?_concat] using ht⟩
    simpa using h

theorem root_rotate (sym : ∀ {a b}, E a b → E b a)
    {x a b y : V} {p s : List V} (h : RootPath (E := E) x (p ++ a :: b :: (s ++ [y])))
    (hay : E a y) : RootPath (E := E) x (p ++ a :: y :: (s.reverse ++ [b])) := by
  have hw := h.2.1
  have hb : From E b (s ++ [y]) := walk_suffix (p ++ [a]) (b :: (s ++ [y])) (by simpa using hw)
  have hp : Walk E (p ++ [a]) := walk_prefix (p ++ [a]) (b :: (s ++ [y])) (by simpa using hw)
  apply root_perm h
  · apply List.Perm.append_left
    apply List.Perm.cons
    simpa [List.reverse_append, List.reverse_cons] using List.reverse_perm (b :: (s ++ [y]))
  · exact walk_join hp ⟨hay, from_reverse sym b y s hb⟩
  · cases p <;> rfl

theorem root_rotate_reach (sym : ∀ {a b}, E a b → E b a)
    {x a b y : V} {p s : List V} (h : RootPath (E := E) x (p ++ a :: b :: s))
    (hy : (p ++ a :: b :: s).getLast? = some y) (hay : E a y) : Reach (E := E) x b := by
  cases s with
  | nil =>
    have hb : b = y := by simpa [List.getLast?_append, List.getLast?_cons] using hy
    exact ⟨_, h, by simp [List.getLast?_append, List.getLast?_cons]⟩
  | cons c s =>
    have hs : (c :: s).getLast? = some y := by
      simpa [List.getLast?_append, List.getLast?_cons] using hy
    obtain ⟨t, ht⟩ := List.getLast?_eq_some_iff.mp hs
    rw [ht] at h
    exact ⟨_, root_rotate sym h hay, by simp [List.getLast?_append, List.getLast?_cons]⟩

theorem reach_not_root {x z : V} (hz : z ≠ x) : ¬ Reach (E := E) x x := by
  rintro ⟨l,h,hl⟩
  obtain ⟨s,rfl⟩ := List.head?_eq_some_iff.mp h.1
  cases s with
  | nil => exact hz (by simpa using h.2.2.2 z)
  | cons a t =>
    have hx : (a :: t).getLast? = some x := by simpa [List.getLast?_cons] using hl
    obtain ⟨u,hu⟩ := List.getLast?_eq_some_iff.mp hx
    exact (List.nodup_cons.mp h.2.2.1).1 (by rw [hu]; simp)

def IsClique (R : V → Prop) : Prop := ∀ a b, R a → R b → a ≠ b → E a b

theorem consecutive_closed (sym : ∀ {a b}, E a b → E b a)
    {x y a b : V} {p s : List V}
    (h : RootPath (E := E) x (p ++ a :: b :: s))
    (hy : (p ++ a :: b :: s).getLast? = some y)
    (cl : IsClique (E := E) (Reach (E := E) x))
    (ha : Reach (E := E) x a) : Reach (E := E) x b := by
  have hy' : Reach (E := E) x y := ⟨_,h,hy⟩
  have hay : a ≠ y := by
    have ht : (b :: s).getLast? = some y := by
      simpa [List.getLast?_append, List.getLast?_cons] using hy
    obtain ⟨q,hq⟩ := List.getLast?_eq_some_iff.mp ht
    have hn := (List.nodup_cons.mp (List.nodup_append.mp h.2.2.1).2.1).1
    intro eq
    apply hn
    rw [hq,eq]; simp
  exact root_rotate_reach sym h hy (cl a y ha hy' hay)

-- A list with forward-closed R has a single transition from outside R to R.
theorem closed_suffix (R : V → Prop) (l : List V)
    (h : ∀ p a b s, l = p ++ a :: b :: s → R a → R b) :
    ∃ p s, l = p ++ s ∧ (∀ a ∈ p, ¬ R a) ∧ (∀ a ∈ s, R a) := by
  classical
  induction l with
  | nil => exact ⟨[],[],rfl,by simp,by simp⟩
  | cons a l ih =>
    have h' : ∀ p b c s, l = p ++ b :: c :: s → R b → R c := by
      intro p b c s eq hb
      apply h (a :: p) b c s (by simp [eq]) hb
    obtain ⟨p,s,eq,hp,hs⟩ := ih h'
    by_cases ha : R a
    · cases p with
      | nil => exact ⟨[],a :: s,by simp [eq],by simp,by simpa using And.intro ha hs⟩
      | cons b p =>
        exact False.elim (hp b (by simp) (h [] a b (p ++ s) (by simp [eq]) ha))
    · exact ⟨a :: p,s,by simp [eq],by simpa using And.intro ha hp,hs⟩

theorem reach_suffix (sym : ∀ {a b}, E a b → E b a)
    {x y : V} {l : List V} (h : RootPath (E := E) x l) (hy : l.getLast? = some y)
    (cl : IsClique (E := E) (Reach (E := E) x)) :
    ∃ p s, l = p ++ s ∧ (∀ a ∈ p, ¬ Reach (E := E) x a) ∧ (∀ a ∈ s, Reach (E := E) x a) := by
  apply closed_suffix _ l
  intro p a b s eq ha
  exact consecutive_closed sym (eq ▸ h) (eq ▸ hy) cl ha

theorem reach_boundary (sym : ∀ {a b}, E a b → E b a)
    {x y z : V} {l : List V} (hz : z ≠ x) (h : RootPath (E := E) x l)
    (hy : l.getLast? = some y) (cl : IsClique (E := E) (Reach (E := E) x)) :
    ∃ p c s, l = p ++ c :: s ∧ (∀ a ∈ p, ¬ Reach (E := E) x a) ∧
      ¬ Reach (E := E) x c ∧ (∀ a ∈ s, Reach (E := E) x a) ∧ s ≠ [] := by
  obtain ⟨p,s,eq,hp,hs⟩ := reach_suffix sym h hy cl
  have hnr : ¬ Reach (E := E) x x := reach_not_root hz
  have hpn : p ≠ [] := by
    intro hnil
    have hx : x ∈ l := h.2.2.2 x
    rw [eq,hnil,List.nil_append] at hx
    exact hnr (hs x hx)
  have hsn : s ≠ [] := by
    intro hnil
    have hm : y ∈ l := by
      obtain ⟨t,ht⟩ := List.getLast?_eq_some_iff.mp hy
      rw [ht]; simp
    rw [eq,hnil,List.append_nil] at hm
    exact hp y hm ⟨l,h,hy⟩
  obtain ⟨q,c,hqc⟩ : ∃ q c, p = q ++ [c] := by
    cases he : p.getLast? with
    | none => exact False.elim (hpn (List.getLast?_eq_none_iff.mp he))
    | some c => obtain ⟨q,hq⟩ := List.getLast?_eq_some_iff.mp he; exact ⟨q,c,hq⟩
  exact ⟨q,c,s,by simp [eq,hqc],fun a ha => hp a (by simp [hqc,ha]),
    hp c (by simp [hqc]),hs,hsn⟩

theorem no_edge_from_early (sym : ∀ {a b}, E a b → E b a)
    {x y c z : V} {p s : List V} (h : RootPath (E := E) x (p ++ c :: s))
    (hy : (p ++ c :: s).getLast? = some y)
    (hp : ∀ a ∈ p, ¬ Reach (E := E) x a) (hc : ¬ Reach (E := E) x c)
    (hz : z ∈ p) : ¬ E z y := by
  intro hzy
  obtain ⟨q,t,eq⟩ := List.mem_iff_append.mp hz
  cases t with
  | nil =>
    have he : p ++ c :: s = q ++ z :: c :: s := by simp [eq]
    exact hc (root_rotate_reach sym (he ▸ h) (he ▸ hy) hzy)
  | cons a t =>
    have he : p ++ c :: s = q ++ z :: a :: (t ++ c :: s) := by simp [eq]
    exact hp a (by simp [eq]) (root_rotate_reach sym (he ▸ h) (he ▸ hy) hzy)

theorem endpoint_outside_neighbor (sym : ∀ {a b}, E a b → E b a)
    {x y c z : V} {p s : List V} (h : RootPath (E := E) x (p ++ c :: s))
    (hy : (p ++ c :: s).getLast? = some y)
    (hp : ∀ a ∈ p, ¬ Reach (E := E) x a) (hc : ¬ Reach (E := E) x c)
    (hs : ∀ a ∈ s, Reach (E := E) x a) (hz : ¬ Reach (E := E) x z)
    (he : E z y) : z = c := by
  have hm := h.2.2.2 z
  rcases List.mem_append.mp hm with hm | hm
  · exact False.elim (no_edge_from_early sym h hy hp hc hm he)
  · rcases List.mem_cons.mp hm with hzc | hm
    · exact hzc
    · exact False.elim (hz (hs z hm))

theorem other_endpoint_neighbor (sym : ∀ {a b}, E a b → E b a)
    {x y c w z r : V} {p s : List V} (h : RootPath (E := E) x (p ++ c :: r :: s))
    (hy : (p ++ c :: r :: s).getLast? = some y)
    (hp : ∀ a ∈ p, ¬ Reach (E := E) x a) (hc : ¬ Reach (E := E) x c)
    (hs : ∀ a ∈ r :: s, Reach (E := E) x a)
    (cl : IsClique (E := E) (Reach (E := E) x))
    (hw : w ∈ s) (hz : ¬ Reach (E := E) x z) (he : E z w) : z = c := by
  obtain ⟨t,u,eq⟩ := List.mem_iff_append.mp hw
  obtain ⟨q,a,hq⟩ : ∃ q a, r :: t = q ++ [a] := by
    cases ht : (r :: t).getLast? with
    | none => simp [List.getLast?_cons] at ht
    | some a => obtain ⟨q,hq⟩ := List.getLast?_eq_some_iff.mp ht; exact ⟨q,a,hq⟩
  have heq : r :: s = q ++ a :: w :: u := by
    have heq' : r :: s = (r :: t) ++ w :: u := by simp [eq]
    rw [hq] at heq'
    simpa using heq'
  have hh : RootPath (E := E) x ((p ++ c :: q) ++ a :: w :: u) := by
    simpa [List.append_assoc, ← heq] using h
  cases u with
  | nil =>
    have hl : (p ++ c :: r :: s).getLast? = some w := by simp [heq,List.getLast?_append,List.getLast?_cons]
    exact endpoint_outside_neighbor sym h hl hp hc hs hz he
  | cons b u =>
    obtain ⟨v,hv⟩ : ∃ v, b :: u = v ++ [y] := by
      apply List.getLast?_eq_some_iff.mp
      simpa [heq,List.getLast?_append,List.getLast?_cons] using hy
    rw [hv] at hh
    have ha : Reach (E := E) x a := hs a (by simp [heq])
    have hyr : Reach (E := E) x y := ⟨_,h,hy⟩
    have hay : a ≠ y := by
      have hn := (List.nodup_cons.mp (List.nodup_append.mp hh.2.2.1).2.1).1
      intro eq
      exact hn (by simp [eq])
    have rot := root_rotate sym hh (cl a y ha hyr hay)
    have hrot : RootPath (E := E) x (p ++ c :: (q ++ a :: y :: (v.reverse ++ [w]))) := by
      simpa [List.append_assoc] using rot
    have hsr : ∀ j ∈ q ++ a :: y :: (v.reverse ++ [w]), Reach (E := E) x j := by
      intro j hj
      apply hs j
      rw [heq,hv]
      simpa [or_assoc,or_left_comm,or_comm] using hj
    exact endpoint_outside_neighbor sym hrot (by simp [List.getLast?_append,List.getLast?_cons]) hp hc hsr hz he

theorem rooted_clique_boundary (sym : ∀ {a b}, E a b → E b a)
    {x y z : V} (hz : z ≠ x) (hxy : Reach (E := E) x y)
    (cl : IsClique (E := E) (Reach (E := E) x)) :
    ∃ c, ¬ Reach (E := E) x c ∧
      ∀ w u, Reach (E := E) x w → ¬ Reach (E := E) x u → E u w → u = c := by
  obtain ⟨l,h,hy⟩ := hxy
  obtain ⟨p,c,s,eq,hp,hc,hs,hsn⟩ := reach_boundary sym hz h hy cl
  rw [eq] at h hy
  cases s with
  | nil => exact False.elim (hsn rfl)
  | cons r s =>
    refine ⟨c,hc,?_⟩
    intro w u hw hu he
    have hm : w ∈ r :: s := by
      rcases List.mem_append.mp (h.2.2.2 w) with hm | hm
      · exact False.elim (hp w hm hw)
      · rcases List.mem_cons.mp hm with heq | hm
        · exact False.elim (hc (heq ▸ hw))
        · exact hm
    rcases List.mem_cons.mp hm with heq | hm
    · subst w
      cases s with
      | nil =>
        have hl : (p ++ c :: [r]).getLast? = some r := by simp [List.getLast?_append,List.getLast?_cons]
        exact endpoint_outside_neighbor sym h hl hp hc hs hu he
      | cons a t =>
        obtain ⟨l',h',hl'⟩ := hw
        obtain ⟨p',c',s',eq',hp',hc',hs',hsn'⟩ := reach_boundary sym hz h' hl' cl
        rw [eq'] at h' hl'
        cases s' with
        | nil => exact False.elim (hsn' rfl)
        | cons r' t' =>
          have hrr : r' ≠ r := by
            intro eqrr
            subst r'
            have ht : t' = [] := by
              cases t' with
              | nil => rfl
              | cons b v =>
                have hl'' : (b :: v).getLast? = some r := by
                  simpa [List.getLast?_append,List.getLast?_cons] using hl'
                obtain ⟨v',hv'⟩ := List.getLast?_eq_some_iff.mp hl''
                have hn := (List.nodup_cons.mp (List.nodup_cons.mp (List.nodup_append.mp h'.2.2.1).2.1).2).1
                exact False.elim (hn (by rw [hv']; simp))
            rw [ht] at h'
            have ha := hs a (by simp)
            have hn : a ≠ r := by
              have hnd := (List.nodup_cons.mp (List.nodup_cons.mp (List.nodup_append.mp h.2.2.1).2.1).2).1
              intro heq
              exact hnd (by simp [heq])
            rcases List.mem_append.mp (h'.2.2.2 a) with hm | hm
            · exact hp' a hm ha
            · have hm' : a = c' ∨ a = r := by simpa using hm
              rcases hm' with heq | heq
              · exact hc' (heq ▸ ha)
              · exact hn heq
          have hr' : Reach (E := E) x r' := hs' r' (by simp)
          have hm' : r' ∈ a :: t := by
            rcases List.mem_append.mp (h.2.2.2 r') with hm | hm
            · exact False.elim (hp r' hm hr')
            · rcases List.mem_cons.mp hm with heq | hm
              · exact False.elim (hc (heq ▸ hr'))
              · exact (List.mem_cons.mp hm).resolve_left hrr
          have hcc : c' = c := other_endpoint_neighbor sym h hy hp hc hs cl hm' hc'
            (walk_adj p' t' c' r' h'.2.1)
          exact (endpoint_outside_neighbor sym h' hl' hp' hc' hs' hu he).trans hcc
    · exact other_endpoint_neighbor sym h hy hp hc hs cl hm hu he

-- A vertex separator statement, expressed without any finite enumeration.
-- If every singleton deletion is connected, any clique of rooted endpoints
-- must consist of all vertices except the root. Connectivity is needed only
-- in the form of an edge across every nontrivial partition avoiding c.
def NoSingletonCut : Prop := ∀ (c : V) (R : V → Prop),
  ¬ R c → (∃ w, R w) → (∃ u, u ≠ c ∧ ¬ R u) →
  ∃ w u, R w ∧ ¬ R u ∧ u ≠ c ∧ E u w

theorem rooted_clique_all_but_root (sym : ∀ {a b}, E a b → E b a)
    (nc : NoSingletonCut (E := E)) {x y z : V} (hz : z ≠ x)
    (hxy : Reach (E := E) x y) (cl : IsClique (E := E) (Reach (E := E) x)) :
    ∀ w, Reach (E := E) x w ↔ w ≠ x := by
  obtain ⟨c,hc,hboundary⟩ := rooted_clique_boundary sym hz hxy cl
  have all : ∀ w, w ≠ c → Reach (E := E) x w := by
    intro w hw
    classical
    by_cases hn : Reach (E := E) x w
    · exact hn
    · obtain ⟨a,b,ha,hb,hbc,he⟩ := nc c _ hc ⟨y,hxy⟩ ⟨w,hw,hn⟩
      exact False.elim (hbc (hboundary a b ha hb he))
  have hcx : c = x := by
    classical
    by_cases hn : c = x
    · exact hn
    · exact False.elim (reach_not_root (E := E) hz (all x (Ne.symm hn)))
  subst c
  intro w
  constructor
  · intro hw eq
    exact hc (eq ▸ hw)
  · exact all w

#print axioms rooted_clique_boundary
#print axioms rooted_clique_all_but_root
end CLZRooted100
