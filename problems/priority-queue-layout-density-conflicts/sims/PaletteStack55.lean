import Std

namespace PaletteStack55

structure Bar where
  x : Nat
  e : Nat
  h : Nat
deriving DecidableEq

def covers (a : Bar) (p : Nat) : Prop := a.x ≤ p ∧ p ≤ a.e
def defect (a b : Bar) : Prop := a.x < b.x ∧ b.h < a.h ∧ b.e < a.e
def edge (a b : Bar) : Prop := a.x < b.x ∧ b.x ≤ a.e ∧ a.h < b.h

theorem defect_trans {a b c : Bar} (hab : defect a b) (hbc : defect b c) :
    defect a c := by
  unfold defect at *
  omega

theorem expired_never_returns {a : Bar} {p q : Nat}
    (hexp : a.e < p) (hpq : p ≤ q) : ¬ covers a q := by
  unfold covers
  omega

theorem dominated_forever {a b : Bar} {p : Nat}
    (hx : b.x ≤ p) (he : a.e ≤ b.e) (hh : b.h < a.h)
    (hc : covers a p) : covers b p ∧ b.h < a.h := by
  unfold covers at *
  omega

theorem independent_track_dominance {a b : Bar} {p : Nat}
    (ha : a.x < b.x) (hp : b.x ≤ p) (hne : a.h ≠ b.h)
    (hno : ¬ edge a b) (hnd : ¬ defect a b)
    (hc : covers a p) : covers b p ∧ b.h < a.h := by
  unfold edge defect covers at *
  omega

theorem top_minimum {a : Bar} {rest : List Bar} {p : Nat}
    (hp : p ≤ a.e)
    (hanchor : ∀ b ∈ rest, b.x ≤ p)
    (horder : ∀ b ∈ rest, a.e ≤ b.e ∧ a.h ≤ b.h) :
    ∀ b ∈ rest, covers b p ∧ a.h ≤ b.h := by
  intro b hb
  have ha := hanchor b hb
  have hh := horder b hb
  unfold covers
  omega

theorem top_push_order {a b : Bar} {rest : List Bar}
    (hba : b.e < a.e ∧ b.h < a.h)
    (horder : ∀ c ∈ rest, a.e ≤ c.e ∧ a.h ≤ c.h) :
    ∀ c ∈ a :: rest, b.e ≤ c.e ∧ b.h ≤ c.h := by
  intro c hc
  rcases List.mem_cons.mp hc with rfl | hc
  · omega
  · have := horder c hc
    omega

structure Shape where
  l : Nat
  x : Nat
  r : Nat
  h : Nat
deriving DecidableEq

def reach (a : Shape) (p : Nat) : Prop := a.l ≤ p ∧ p ≤ a.r

theorem highest_split_left {a v : Shape}
    (hx : a.x < v.x) (hl : a.l ≤ a.x)
    (hn : ¬ reach a v.x) : a.r < v.x := by
  unfold reach at *
  omega

theorem highest_split_right {a v : Shape}
    (hx : v.x < a.x) (hr : a.x ≤ a.r)
    (hn : ¬ reach a v.x) : v.x < a.l := by
  unfold reach at *
  omega

inductive Move (α : Type) where
| stay : α → Move α
| push : α → α → Move α
| pop : α → Move α
deriving DecidableEq

/-- Literal top-reading stack trace, terminating on its first empty stack. -/
inductive Exec {α : Type} : List α → List (Move α) → Prop where
| stop : Exec [] []
| stay {a : α} {s : List α} {w : List (Move α)} :
    Exec (a :: s) w → Exec (a :: s) (Move.stay a :: w)
| push {a b : α} {s : List α} {w : List (Move α)} :
    Exec (b :: a :: s) w → Exec (a :: s) (Move.push a b :: w)
| pop {a : α} {s : List α} {w : List (Move α)} :
    Exec s w → Exec (a :: s) (Move.pop a :: w)

theorem exec_empty {α : Type} {w : List (Move α)} (h : Exec [] w) : w = [] := by
  cases h
  rfl

theorem concat_exec {α : Type} {u v : List α} {p q : List (Move α)}
    (hp : Exec u p) (hq : Exec v q) : Exec (u ++ v) (p ++ q) := by
  induction hp with
  | stop => simpa using hq
  | stay h ih => exact Exec.stay ih
  | push h ih => exact Exec.push ih
  | pop h ih => exact Exec.pop ih

/-- Splits a literal trace at the first return to its hidden lower stack. -/
theorem split_exec {α : Type} {s : List α} {w : List (Move α)}
    (h : Exec s w) (u v : List α) (he : s = u ++ v) :
    ∃ p q, w = p ++ q ∧ Exec u p ∧ Exec v q := by
  induction h generalizing u v with
  | stop =>
    cases u with
    | nil =>
      simp at he
      subst v
      exact ⟨[], [], rfl, Exec.stop, Exec.stop⟩
    | cons a u => simp at he
  | @stay a s w h ih =>
    cases u with
    | nil =>
      simp at he
      subst v
      exact ⟨[], Move.stay a :: w, rfl, Exec.stop, Exec.stay h⟩
    | cons b u =>
      simp only [List.cons_append, List.cons.injEq] at he
      rcases he with ⟨rfl, hs⟩
      obtain ⟨p,q,hw,hp,hq⟩ := ih (a :: u) v (by simp [hs])
      exact ⟨Move.stay a :: p, q, by simp [hw], Exec.stay hp, hq⟩
  | @push a b s w h ih =>
    cases u with
    | nil =>
      simp at he
      subst v
      exact ⟨[], Move.push a b :: w, rfl, Exec.stop, Exec.push h⟩
    | cons c u =>
      simp only [List.cons_append, List.cons.injEq] at he
      rcases he with ⟨rfl, hs⟩
      obtain ⟨p,q,hw,hp,hq⟩ := ih (b :: a :: u) v (by simp [hs])
      exact ⟨Move.push a b :: p, q, by simp [hw], Exec.push hp, hq⟩
  | @pop a s w h ih =>
    cases u with
    | nil =>
      simp at he
      subst v
      exact ⟨[], Move.pop a :: w, rfl, Exec.stop, Exec.pop h⟩
    | cons b u =>
      simp only [List.cons_append, List.cons.injEq] at he
      rcases he with ⟨rfl, hs⟩
      obtain ⟨p,q,hw,hp,hq⟩ := ih u v hs
      exact ⟨Move.pop a :: p, q, by simp [hw], Exec.pop hp, hq⟩

/-- A frame-ending prefix is unique even if arbitrary suffixes follow it. -/
theorem unique_prefix {α : Type} {s : List α} {p r q t : List (Move α)}
    (hp : Exec s p) (hr : Exec s r) (he : p ++ q = r ++ t) : p = r := by
  induction hp generalizing r q t with
  | stop =>
    cases hr
    rfl
  | stay h ih =>
    cases hr with
    | stay h' =>
      simp only [List.cons_append, List.cons.injEq, true_and] at he
      rw [ih h' he]
    | push h' => simp at he
    | pop h' => simp at he
  | push h ih =>
    cases hr with
    | stay h' => simp at he
    | push h' =>
      simp only [List.cons_append, List.cons.injEq, Move.push.injEq, true_and] at he
      obtain ⟨rfl, he⟩ := he
      rw [ih h' he]
    | pop h' => simp at he
  | pop h ih =>
    cases hr with
    | stay h' => simp at he
    | push h' => simp at he
    | pop h' =>
      simp only [List.cons_append, List.cons.injEq, true_and] at he
      rw [ih h' he]

/-- Unambiguous first-pop grammar used in the weighted summary DP. -/
inductive Frame {α : Type} : α → List (Move α) → Prop where
| pop (a : α) : Frame a [Move.pop a]
| stay {a : α} {w : List (Move α)} :
    Frame a w → Frame a (Move.stay a :: w)
| push {a b : α} {p q : List (Move α)} :
    Frame b p → Frame a q → Frame a (Move.push a b :: (p ++ q))

theorem frame_sound {α : Type} {a : α} {w : List (Move α)}
    (h : Frame a w) : Exec [a] w := by
  induction h with
  | pop a => exact Exec.pop Exec.stop
  | stay h ih => exact Exec.stay ih
  | push h1 h2 ih1 ih2 => exact Exec.push (concat_exec ih1 ih2)

theorem frame_complete {α : Type} {a : α} {w : List (Move α)}
    (h : Exec [a] w) : Frame a w := by
  have aux : ∀ n : Nat, ∀ {a : α} {w : List (Move α)},
      w.length = n → Exec [a] w → Frame a w := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro a w hn h
      cases h with
      | @stay _ _ z h =>
        exact Frame.stay (ih z.length (by simp at hn; omega) rfl h)
      | pop h =>
        cases h
        exact Frame.pop a
      | @push _ b _ z h =>
        obtain ⟨p,q,he,hp,hq⟩ := split_exec h [b] [a] rfl
        subst z
        have hp_lt : p.length < n := by simp at hn; omega
        have hq_lt : q.length < n := by simp at hn; omega
        exact Frame.push (ih p.length hp_lt rfl hp) (ih q.length hq_lt rfl hq)
  exact aux w.length rfl h

theorem frame_iff {α : Type} (a : α) (w : List (Move α)) :
    Frame a w ↔ Exec [a] w := ⟨frame_sound, frame_complete⟩

theorem frame_unique_split {α : Type} {a b : α}
    {p q p' q' : List (Move α)} (hp : Frame b p) (hp' : Frame b p')
    (_hq : Frame a q) (_hq' : Frame a q') (he : p ++ q = p' ++ q') :
    p = p' ∧ q = q' := by
  have hpp := unique_prefix (frame_sound hp) (frame_sound hp') he
  subst p'
  exact ⟨rfl, List.append_cancel_left he⟩

#print axioms defect_trans
#print axioms expired_never_returns
#print axioms dominated_forever
#print axioms independent_track_dominance
#print axioms top_minimum
#print axioms top_push_order
#print axioms highest_split_left
#print axioms highest_split_right
#print axioms concat_exec
#print axioms split_exec
#print axioms unique_prefix
#print axioms frame_iff
#print axioms frame_unique_split

end PaletteStack55
