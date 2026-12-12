import Std

namespace Centroid118

-- Parity at arbitrary finite lists. No assumption on their length.
def xorSum (f : A → Bool) : List A → Bool
  | [] => false
  | x :: xs => f x ^^ xorSum f xs

def countTrue (f : A → Bool) : List A → Nat
  | [] => 0
  | x :: xs => (if f x then 1 else 0) + countTrue f xs

theorem xorSum_count (f : A → Bool) (xs : List A) :
    xorSum f xs = true ↔ countTrue f xs % 2 = 1 := by
  induction xs with
  | nil => simp [xorSum, countTrue]
  | cons x xs ih =>
    have hb : countTrue f xs % 2 < 2 := Nat.mod_lt _ (by decide)
    cases hx : f x <;> cases ht : xorSum f xs <;>
      simp [xorSum, countTrue, hx, ht] at ih ⊢ <;> omega

theorem xorSum_congr (xs : List A) (f g : A → Bool)
    (h : ∀ x, f x = g x) : xorSum f xs = xorSum g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [xorSum, h x, ih]

theorem xorSum_xor (xs : List A) (f g : A → Bool) :
    xorSum (fun x => f x ^^ g x) xs = (xorSum f xs ^^ xorSum g xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [xorSum, ih]
    cases f x <;> cases g x <;> cases xorSum f xs <;> cases xorSum g xs <;> rfl

theorem xorSum_and (xs : List A) (f : A → Bool) (b : Bool) :
    xorSum (fun x => b && f x) xs = (b && xorSum f xs) := by
  induction xs with
  | nil => cases b <;> rfl
  | cons x xs ih =>
    simp only [xorSum, ih]
    cases b <;> cases f x <;> cases xorSum f xs <;> rfl

theorem xorSum_comm (xs : List A) (ys : List B) (f : A → B → Bool) :
    xorSum (fun x => xorSum (f x) ys) xs =
      xorSum (fun y => xorSum (fun x => f x y) xs) ys := by
  induction xs with
  | nil =>
    symm
    induction ys with
    | nil => rfl
    | cons y ys ih => simpa [xorSum] using ih
  | cons x xs ih =>
    simp only [xorSum, ih]
    rw [xorSum_xor]

abbrev Color := Fin 4
structure Edge (V : Type) where
  u : V
  v : V
  color : Color

def oddMember [BEq V] (v : V) (vs : List V) : Bool :=
  xorSum (fun x => x == v) vs

def crosses [BEq V] (vs : List V) (e : Edge V) : Bool :=
  oddMember e.u vs ^^ oddMember e.v vs

def incident [BEq V] (c : Color) (v : V) (e : Edge V) : Bool :=
  (e.color == c) && ((v == e.u) ^^ (v == e.v))

def cutParity [BEq V] (c : Color) (vs : List V) (es : List (Edge V)) : Bool :=
  xorSum (fun e => (e.color == c) && crosses vs e) es

def cutCount [BEq V] (c : Color) (vs : List V) (es : List (Edge V)) : Nat :=
  countTrue (fun e => (e.color == c) && crosses vs e) es

-- The XOR of all vertex incidences cancels internal edges twice, exactly.
-- Parallel edges are separate list entries; a loop cancels automatically.
theorem incidence_cut [BEq V] (c : Color) (vs : List V) (es : List (Edge V)) :
    xorSum (fun v => xorSum (incident c v) es) vs = cutParity c vs es := by
  rw [xorSum_comm]
  unfold cutParity
  apply xorSum_congr
  intro e
  unfold incident crosses oddMember
  rw [xorSum_and, xorSum_xor]

theorem cutParity_count [BEq V] (c : Color) (vs : List V) (es : List (Edge V)) :
    cutParity c vs es = true ↔ cutCount c vs es % 2 = 1 :=
  xorSum_count _ _

-- On a genuine vertex set (listed without repetitions), the parity indicator
-- is exactly the ordinary Boolean membership predicate.
theorem oddMember_contains [BEq V] [LawfulBEq V] (v : V) (vs : List V)
    (h : vs.Nodup) : oddMember v vs = vs.contains v := by
  induction vs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.nodup_cons] at h
    unfold oddMember at *
    simp only [xorSum, ih h.2, List.contains_cons]
    by_cases he : x = v
    · subst x
      simpa using h.1
    · have hbe : (x == v) = false := by simp [he]
      have hbe' : (v == x) = false := by simp [Ne.symm he]
      simp [hbe, hbe']

theorem literal_cut_count [BEq V] [LawfulBEq V] (c : Color) (vs : List V)
    (es : List (Edge V)) (h : vs.Nodup) :
    xorSum (fun v => xorSum (incident c v) es) vs = true ↔
    countTrue (fun e => (e.color == c) && (vs.contains e.u ^^ vs.contains e.v)) es % 2 = 1 := by
  rw [incidence_cut, cutParity_count]
  unfold cutCount
  simp only [crosses, oddMember_contains _ _ h]

-- A rooted full binary branch on labelled leaves. The boundary edge and
-- every descendant edge correspond to the leaves of a subtree.
inductive Branch (V : Type) where
  | leaf : V → Branch V
  | fork : Branch V → Branch V → Branch V

def leaves : Branch V → List V
  | .leaf v => [v]
  | .fork a b => leaves a ++ leaves b

abbrev Mask (W : Type) := W → Prop

def feasible (good : List V → W → Prop) (w : W) : Branch V → Prop
  | .leaf v => good [v] w
  | .fork a b => good (leaves a ++ leaves b) w ∧ feasible good w a ∧ feasible good w b

def mask (good : List V → W → Prop) (t : Branch V) : Mask W :=
  fun w => feasible good w t

def intersect (a b c : Mask W) : Mask W := fun w => a w ∧ b w ∧ c w

-- The two child states and parent cut are all the constraints at a fork.
theorem mask_fork (good : List V → W → Prop) (a b : Branch V) :
    mask good (.fork a b) = intersect (good (leaves a ++ leaves b)) (mask good a) (mask good b) := rfl

-- An exact semantic closure under leaf, disjoint bipartition (the disjoint
-- set invariant is supplied by the finite enumerator), and reordering.
inductive State (good : List V → W → Prop) : List V → Mask W → Prop where
  | leaf (v : V) : State good [v] (good [v])
  | fork {u v : List V} {a b : Mask W} : State good u a → State good v b →
      State good (u ++ v) (intersect (good (u ++ v)) a b)
  | perm {u v : List V} {a : Mask W} : State good u a → u.Perm v → State good v a

theorem state_complete (good : List V → W → Prop) (t : Branch V) :
    State good (leaves t) (mask good t) := by
  induction t with
  | leaf v => exact State.leaf v
  | fork a b ha hb => exact State.fork ha hb

theorem state_sound (good : List V → W → Prop)
    (hp : ∀ u v : List V, u.Perm v → good u = good v)
    {u : List V} {a : Mask W} (h : State good u a) :
    ∃ t : Branch V, (leaves t).Perm u ∧ mask good t = a := by
  induction h with
  | leaf v => exact ⟨.leaf v, List.Perm.refl _, rfl⟩
  | @fork u v a b ha hb ia ib =>
    obtain ⟨ta, hta, rfl⟩ := ia
    obtain ⟨tb, htb, rfl⟩ := ib
    refine ⟨.fork ta tb, hta.append htb, ?_⟩
    rw [mask_fork, hp _ _ (hta.append htb)]
  | perm h huv ih =>
    obtain ⟨t, ht, hm⟩ := ih
    exact ⟨t, ht.trans huv, hm⟩

theorem exact_state_family (good : List V → W → Prop)
    (hp : ∀ u v : List V, u.Perm v → good u = good v)
    (u : List V) (a : Mask W) : State good u a ↔
    ∃ t : Branch V, (leaves t).Perm u ∧ mask good t = a := by
  constructor
  · exact state_sound good hp
  · rintro ⟨t, h, rfl⟩
    exact State.perm (state_complete good t) h

-- A checked common witness for every triple of semantic branch states
-- gives a literal one-coloring witness for the whole centroid-rooted tree.
theorem centroid_certificate (good : List V → W → Prop)
    (u v z : List V)
    (h : ∀ a b c, State good u a → State good v b → State good z c →
      ∃ w, a w ∧ b w ∧ c w)
    (ta tb tc : Branch V)
    (ha : (leaves ta).Perm u) (hb : (leaves tb).Perm v) (hc : (leaves tc).Perm z) :
    ∃ w, feasible good w ta ∧ feasible good w tb ∧ feasible good w tc :=
  h (mask good ta) (mask good tb) (mask good tc)
    (State.perm (state_complete good ta) ha)
    (State.perm (state_complete good tb) hb)
    (State.perm (state_complete good tc) hc)

#print axioms xorSum_count
#print axioms xorSum_comm
#print axioms incidence_cut
#print axioms literal_cut_count
#print axioms mask_fork
#print axioms state_complete
#print axioms state_sound
#print axioms exact_state_family
#print axioms centroid_certificate
end Centroid118
