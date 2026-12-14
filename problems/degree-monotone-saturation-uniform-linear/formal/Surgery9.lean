import Std

namespace Surgery9
variable {V : Type} {E : V → V → Prop}

inductive Route (E : V → V → Prop) : V → V → List V → Prop where
  | single (v : V) : Route E v v [v]
  | step {a b c : V} {xs : List V} : E a b → Route E b c xs → Route E a c (a :: xs)

theorem join {a b c d : V} {p q : List V} (hp : Route E a b p)
    (hq : Route E c d q) (h : E b c) : Route E a d (p ++ q) := by
  induction hp with
  | single v => exact Route.step h hq
  | step hab hp ih => exact Route.step hab (ih h)

theorem rev (sym : ∀ a b, E a b → E b a) {a b : V} {p : List V}
    (hp : Route E a b p) : Route E b a p.reverse := by
  induction hp with
  | single v => exact Route.single v
  | @step a b c xs hab hp ih =>
    simpa using join ih (Route.single a) (sym a b hab)

structure Forest (E : V → V → Prop) (a b c d : V) (all : List V) where
  p : List V
  q : List V
  first : Route E a b p
  second : Route E c d q
  cover : (p ++ q).Perm all
  simple : (p ++ q).Nodup

-- x is the last endpoint of the middle run, v its first.
theorem leftMiddle (sym : ∀ a b, E a b → E b a)
    {l u v x y r : V} {L M R : List V}
    (hL : Route E l u L) (hM : Route E v x M) (hR : Route E y r R)
    (hn : (L ++ M ++ R).Nodup) (h : E u x) :
    Nonempty (Forest E l v y r (L ++ M ++ R)) := by
  have p := ((List.reverse_perm M).append_left L).append_right R
  exact ⟨⟨L ++ M.reverse, R, join hL (rev sym hM) h, hR, p, p.nodup_iff.mpr hn⟩⟩

theorem leftRight {l u v x y r : V} {L M R : List V}
    (hL : Route E l u L) (hM : Route E v x M) (hR : Route E y r R)
    (hn : (L ++ M ++ R).Nodup) (h : E u y) :
    Nonempty (Forest E l r v x (L ++ M ++ R)) := by
  have p : ((L ++ R) ++ M).Perm (L ++ M ++ R) := by
    simpa [List.append_assoc] using (List.perm_append_comm (l₁ := R) (l₂ := M)).append_left L
  exact ⟨⟨L ++ R, M, join hL hR h, hM, p, p.nodup_iff.mpr hn⟩⟩

theorem middleRight (sym : ∀ a b, E a b → E b a)
    {l u v x y r : V} {L M R : List V}
    (hL : Route E l u L) (hM : Route E v x M) (hR : Route E y r R)
    (hn : (L ++ M ++ R).Nodup) (h : E v y) :
    Nonempty (Forest E l u x r (L ++ M ++ R)) := by
  have p : (L ++ (M.reverse ++ R)).Perm (L ++ M ++ R) := by
    simpa [List.append_assoc] using ((List.reverse_perm M).append_right R).append_left L
  exact ⟨⟨L, M.reverse ++ R, hL, join (rev sym hM) hR h, p, p.nodup_iff.mpr hn⟩⟩

#print axioms join
#print axioms rev
#print axioms leftMiddle
#print axioms leftRight
#print axioms middleRight
end Surgery9
