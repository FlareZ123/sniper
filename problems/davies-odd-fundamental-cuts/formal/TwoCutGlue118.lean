import Centroid118

namespace TwoCutGlue118
open Centroid118 (countTrue)
abbrev Color := Fin 4

def swap (a b x : Color) : Color := if x=a then b else if x=b then a else x

theorem swap_injective : ∀ a b x y : Color, swap a b x = swap a b y → x=y := by decide

def pairRename (a b c d x : Color) : Color := swap (swap a c b) d (swap a c x)

theorem pairRename_injective (a b c d : Color) : ∀ x y, pairRename a b c d x = pairRename a b c d y → x=y := by
  intro x y h
  exact swap_injective a c x y (swap_injective _ _ _ _ h)

theorem pairRename_align : ∀ a b c d : Color, a≠b → c≠d →
    pairRename a b c d a=c ∧ pairRename a b c d b=d := by decide

theorem swap_align : ∀ a b : Color, swap a b a=b := by decide

variable {E : Type}

def Good (col : E → Color) (row : List E) : Prop :=
  ∃ c : Color, countTrue (fun e => col e == c) row % 2 = 1

theorem count_congr (row : List E) (f g : E → Bool) (h : ∀ e∈row, f e=g e) :
    countTrue f row = countTrue g row := by
  induction row with
  | nil => rfl
  | cons a xs ih =>
    have he := h a (by simp)
    have ht : ∀ e∈xs, f e=g e := fun e he => h e (by simp [he])
    simp [countTrue,he,ih ht]

theorem good_congr (row : List E) (a b : E → Color) (h : ∀ e∈row, a e=b e) :
    Good a row ↔ Good b row := by
  unfold Good
  have he (c : Color) : countTrue (fun e => a e == c) row = countTrue (fun e => b e == c) row :=
    count_congr _ _ _ (fun e he => by rw [h e he])
  simp only [he]

theorem good_rename (row : List E) (col : E → Color) (p : Color → Color)
    (hinj : ∀ x y, p x=p y → x=y) (h : Good col row) : Good (p ∘ col) row := by
  obtain ⟨c,hc⟩ := h
  refine ⟨p c,?_⟩
  rw [count_congr row _ (fun e => col e == c)]
  · exact hc
  · intro e he
    by_cases h : col e=c
    · change (p (col e) == p c) = (col e == c)
      rw [h]
      simp
    · have h' : p (col e)≠p c := fun he => h (hinj _ _ he)
      change (p (col e) == p c) = (col e == c)
      rw [beq_false_of_ne h',beq_false_of_ne h]

/-- The two row systems share only chord indices on the separating cut.
    Any injective palette rename aligning those indices glues the colorings. -/
theorem glue (A B : E → Prop) (ra rb : List (List E))
    (ca cb : E → Color) (p : Color → Color)
    (hinj : ∀ x y, p x=p y → x=y)
    (align : ∀ e, A e → B e → ca e=p (cb e))
    (ha : ∀ row∈ra, ∀ e∈row, A e) (hb : ∀ row∈rb, ∀ e∈row, B e)
    (ga : ∀ row∈ra, Good ca row) (gb : ∀ row∈rb, Good cb row) :
    ∃ c : E → Color, ∀ row∈ra++rb, Good c row := by
  classical
  let c : E → Color := fun e => if A e then ca e else p (cb e)
  refine ⟨c,?_⟩
  intro row hr
  rw [List.mem_append] at hr
  rcases hr with h | h
  · apply (good_congr row c ca (fun e he => by simp [c,ha row h e he])).2
    exact ga row h
  · apply (good_congr row c (p ∘ cb) _).2 (good_rename row cb p hinj (gb row h))
    intro e he
    by_cases hae : A e
    · exact by simpa [c,hae,Function.comp_def] using align e hae (hb row h e he)
    · simp [c,hae]

/-- Width zero gluing: there are no shared chord variables. -/
theorem glue_zero (A B : E → Prop) (ra rb : List (List E))
    (ca cb : E → Color) (inter : ∀ e, ¬(A e ∧ B e))
    (ha : ∀ row∈ra, ∀ e∈row, A e) (hb : ∀ row∈rb, ∀ e∈row, B e)
    (ga : ∀ row∈ra, Good ca row) (gb : ∀ row∈rb, Good cb row) :
    ∃ c : E → Color, ∀ row∈ra++rb, Good c row :=
  glue A B ra rb ca cb id (fun _ _ h => h) (fun e h1 h2 => False.elim (inter e ⟨h1,h2⟩)) ha hb ga gb

/-- Width one gluing works even when no parity condition is imposed at the interface. -/
theorem glue_one (A B : E → Prop) (ra rb : List (List E))
    (ca cb : E → Color) (u : E) (inter : ∀ e, A e → B e → e=u)
    (ha : ∀ row∈ra, ∀ e∈row, A e) (hb : ∀ row∈rb, ∀ e∈row, B e)
    (ga : ∀ row∈ra, Good ca row) (gb : ∀ row∈rb, Good cb row) :
    ∃ c : E → Color, ∀ row∈ra++rb, Good c row := by
  apply glue A B ra rb ca cb (swap (cb u) (ca u)) (swap_injective _ _) _ ha hb ga gb
  intro e h1 h2
  rw [inter e h1 h2, swap_align]

/-- Width two gluing: each side's two-wire cut forces distinct colors. -/
theorem glue_two (A B : E → Prop) (ra rb : List (List E))
    (ca cb : E → Color) (u v : E)
    (inter : ∀ e, A e → B e → e=u ∨ e=v)
    (da : ca u≠ca v) (db : cb u≠cb v)
    (ha : ∀ row∈ra, ∀ e∈row, A e) (hb : ∀ row∈rb, ∀ e∈row, B e)
    (ga : ∀ row∈ra, Good ca row) (gb : ∀ row∈rb, Good cb row) :
    ∃ c : E → Color, ∀ row∈ra++rb, Good c row := by
  let p := pairRename (cb u) (cb v) (ca u) (ca v)
  have al := pairRename_align (cb u) (cb v) (ca u) (ca v) db da
  apply glue A B ra rb ca cb p (pairRename_injective _ _ _ _) _ ha hb ga gb
  intro e h1 h2
  rcases inter e h1 h2 with he | he
  · subst e; exact al.1.symm
  · subst e; exact al.2.symm

theorem good_two_iff (col : E → Color) (u v : E) : Good col [u,v] ↔ col u ≠ col v := by
  have h : ∀ a b : Color,
      (∃ c : Color, (if a==c then 1 else 0) + ((if b==c then 1 else 0) + 0) |> fun n => n%2=1) ↔ a≠b := by decide
  simpa [Good,countTrue] using h (col u) (col v)

/-- Every internal width-zero or width-two cut of a cycle-port tree reduces
    the number of chords on BOTH sides. The equations count two incidences
    per port, and each crossing chord once on each side. -/
theorem smaller_sides (a b ia ib w n : Nat)
    (ha : 2≤a) (hb : 2≤b) (h1 : 2*ia+w=2*a) (h2 : 2*ib+w=2*b)
    (hn : n=ia+ib+w) (hw : w≤2) : ia+w<n ∧ ib+w<n := by omega

#print axioms pairRename_align
#print axioms good_rename
#print axioms glue_zero
#print axioms glue_one
#print axioms glue_two
#print axioms good_two_iff
#print axioms smaller_sides
end TwoCutGlue118
