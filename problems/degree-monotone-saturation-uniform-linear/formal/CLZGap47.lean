import Std

namespace CLZGap47
universe u
variable {V : Type u}

-- Labels are the old actual degrees. A promoted label has no occupied
-- successor, so every old strict comparison survives the promotion.
def newLabel (d : V → Nat) (p : V → Bool) (x : V) : Nat :=
  d x + if p x then 1 else 0

theorem strict_gap_preserved (d : V → Nat) (p : V → Bool)
    (gap : ∀ x y, p x = true → d x < d y → d x+1 < d y)
    (x y : V) (hlt : d x < d y) :
    newLabel d p x < newLabel d p y := by
  have h := gap x y
  cases hx : p x <;> cases hy : p y <;>
    simp [newLabel,hx,hy] at * <;> omega

theorem restore_gap_order (d : V → Nat) (p : V → Bool)
    (gap : ∀ x y, p x = true → d x < d y → d x+1 < d y)
    (xs : List V) (h : xs.Pairwise (fun x y => newLabel d p x ≤ newLabel d p y)) :
    xs.Pairwise (fun x y => d x ≤ d y) := by
  apply h.imp
  intro x y hxy
  by_cases hn : d x ≤ d y
  · exact hn
  · have hlt : d y < d x := by omega
    have hp := strict_gap_preserved d p gap y x hlt
    omega

-- Graph-semantic path bridge and endpoint rotation.
def Walk (E : V → V → Prop) : List V → Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => E a b ∧ Walk E (b :: xs)

def insertEdge (E : V → V → Prop) (u v : V) (x y : V) : Prop :=
  E x y ∨ (x=u ∧ y=v) ∨ (x=v ∧ y=u)

theorem walk_mono (E F : V → V → Prop) (xs : List V)
    (h : Walk E xs) (imp : ∀ x y, E x y → F x y) : Walk F xs := by
  match xs with
  | [] => trivial
  | [_] => trivial
  | a :: b :: xs => exact ⟨imp a b h.1, walk_mono E F (b::xs) h.2 imp⟩

theorem walk_append_left (E : V → V → Prop) (xs ys : List V)
    (h : Walk E (xs++ys)) : Walk E xs := by
  match xs with
  | [] => trivial
  | [_] => trivial
  | a::b::xs => exact ⟨h.1,walk_append_left E (b::xs) ys h.2⟩

theorem walk_append_right (E : V → V → Prop) (xs ys : List V)
    (h : Walk E (xs++ys)) : Walk E ys := by
  induction xs with
  | nil => exact h
  | cons a xs ih =>
    cases xs with
    | nil =>
      cases ys with
      | nil => trivial
      | cons b ys => exact h.2
    | cons b xs => exact ih h.2

theorem walk_bridge (E : V → V → Prop) (p : List V) (a b : V) (s : List V)
    (hp : Walk E (p++[a])) (hs : Walk E (b::s)) (hab : E a b) :
    Walk E (p++a::b::s) := by
  induction p with
  | nil => exact ⟨hab,hs⟩
  | cons x p ih =>
    cases p with
    | nil => exact ⟨hp.1,⟨hab,hs⟩⟩
    | cons y p => exact ⟨hp.1,ih hp.2⟩

theorem inserted_edge_bridge (E : V → V → Prop) (p s : List V) (a b : V)
    (hp : Walk E (p++[a])) (hs : Walk E (b::s))
    (hnd : (p++a::b::s).Nodup) :
    (p++a::b::s).Nodup ∧ Walk (insertEdge E a b) (p++a::b::s) := by
  refine ⟨hnd,walk_bridge _ _ _ _ _ ?_ ?_ (Or.inr (Or.inl ⟨rfl,rfl⟩))⟩
  · exact walk_mono _ _ _ hp (fun _ _ h => Or.inl h)
  · exact walk_mono _ _ _ hs (fun _ _ h => Or.inl h)

theorem reverse_walk (E : V → V → Prop) (symm : ∀ x y, E x y → E y x)
    (xs : List V) (h : Walk E xs) : Walk E xs.reverse := by
  match xs with
  | [] => trivial
  | [_] => trivial
  | a::b::xs =>
    have hr := reverse_walk E symm (b::xs) h.2
    have hb : Walk E (xs.reverse++[b]) := by
      simpa [List.reverse_cons] using hr
    have hw := walk_bridge E xs.reverse b a [] hb (by trivial) (symm a b h.1)
    simpa [List.reverse_cons,List.append_assoc] using hw

-- Rotate the entire forced initial chain through its anchor chord.
-- This is an actual simple path, not just a length inequality.
theorem rotate_initial_chain (E : V → V → Prop)
    (symm : ∀ x y, E x y → E y x) (a b : V) (chain rest : List V)
    (hab : E a b)
    (hnd : ((a::chain)++b::rest).Nodup)
    (hw : Walk E ((a::chain)++b::rest)) :
    (chain.reverse++a::b::rest).Nodup ∧
      Walk E (chain.reverse++a::b::rest) ∧
      (chain.reverse++a::b::rest).length = ((a::chain)++b::rest).length := by
  have hp := walk_append_left E (a::chain) (b::rest) hw
  have hs := walk_append_right E (a::chain) (b::rest) hw
  have hr := reverse_walk E symm (a::chain) hp
  have hr' : Walk E (chain.reverse++[a]) := by simpa [List.reverse_cons] using hr
  have hperm := (List.reverse_perm (a::chain)).append_right (b::rest)
  have hnd' := hperm.nodup_iff.mpr hnd
  refine ⟨?_, walk_bridge E chain.reverse a b rest hr' hs hab, ?_⟩
  · simpa [List.reverse_cons,List.append_assoc] using hnd'
  · simp; omega

-- A degree-two interior vertex cannot have an omitted neighbor. The
-- hypothesis says its neighborhood admits no three distinct elements.
theorem forced_neighbor_present (E : V → V → Prop)
    (symm : ∀ x y, E x y → E y x) (pre post : List V)
    (x t y z : V)
    (degreeTwo : ∀ a b c, E t a → E t b → E t c → a=b ∨ a=c ∨ b=c)
    (hnd : (pre++x::t::y::post).Nodup)
    (hw : Walk E (pre++x::t::y::post)) (htz : E t z) :
    z ∈ pre++x::t::y::post := by
  have hnd' := (List.nodup_append.mp hnd).2.1
  have hxy : x ≠ y := by
    intro h
    apply (List.nodup_cons.mp hnd').1
    simp [h]
  have h := walk_append_right E pre (x::t::y::post) hw
  rcases degreeTwo x y z (symm x t h.1) h.2.1 htz with he | he | he
  · exact False.elim (hxy he)
  · simp [← he]
  · simp [← he]

-- Integer score intervals with overlapping interiors cannot satisfy either
-- terminal orientation. This is the clique inequality behind Theorem 1.
theorem overlapping_scores (k lx ly sx sy j : Nat)
    (hx : lx ≤ j) (hy : ly ≤ j) (hxs : j+sx < k-1) (hys : j+sy < k-1) :
    lx+1+sy < k ∧ ly+1+sx < k := by omega

theorem skipped_class_budget (k P left skipped right : Nat)
    (hs : P=left+skipped+right) (hk : k≤left+1+right) :
    skipped+k≤P+1 := by omega

theorem skipped_vertex_budget (r outsideDef skippedDef skippedLen skippedSize : Nat)
    (hsize : skippedSize=skippedDef+skippedLen)
    (h : skippedLen+outsideDef+skippedDef≤r+1) :
    skippedSize+outsideDef≤r+1 := by omega

theorem high_population (d r delta h exceptional complete : Nat)
    (hs : h=exceptional+complete) (hc : complete≤d)
    (he : exceptional≤r+1-delta) : h≤d+(r+1-delta) := by omega

theorem one_slack_exception (delta pref : Nat)
    (hd : 1≤delta) (hp : 1≤pref) (h : pref+delta≤2) :
    delta=1 ∧ pref=1 := by omega

#print axioms strict_gap_preserved
#print axioms restore_gap_order
#print axioms inserted_edge_bridge
#print axioms rotate_initial_chain
#print axioms forced_neighbor_present
#print axioms overlapping_scores
#print axioms skipped_class_budget
#print axioms skipped_vertex_budget
#print axioms high_population
#print axioms one_slack_exception
end CLZGap47
