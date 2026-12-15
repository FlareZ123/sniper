import Std

/- Arbitrary-order path surgery and the common-neighbor successor matching.
   No bounded graph enumeration or degree oracle. -/
namespace SuccessorHall126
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

def Maximal (E : V → V → Prop) (L : Nat) : Prop :=
  ∀ a b p, Route E a b p → p.Nodup → p.length ≤ L

theorem first_shape {a b : V} {p : List V} (hp : Route E a b p) :
    ∃ t, p = a :: t := by
  cases hp <;> exact ⟨_, rfl⟩

theorem first_mem {a b : V} {p : List V} (hp : Route E a b p) :
    a ∈ p := by
  obtain ⟨t, rfl⟩ := first_shape hp
  simp

theorem no_successor_adjacency (sym : ∀ a b, E a b → E b a)
    {u w y r v : V} {p q : List V} (hp : Route E u w p)
    (hq : Route E y r q) (hvw : E v w)
    (hn : (p ++ q).Nodup) (hv : v ∉ p ++ q)
    (hm : Maximal E (p ++ q).length) :
    (¬ E u y) ∧ (¬ E v y) := by
  have hn0 : (v :: (p ++ q)).Nodup := List.nodup_cons.mpr ⟨hv, hn⟩
  constructor
  · intro huy
    have hr : Route E v r (v :: (p.reverse ++ q)) :=
      Route.step hvw (join (rev sym hp) hq huy)
    have hperm : (v :: (p.reverse ++ q)).Perm (v :: (p ++ q)) :=
      List.Perm.cons v ((List.reverse_perm p).append_right q)
    have h := hm _ _ _ hr (hperm.nodup_iff.mpr hn0)
    simp only [List.length_cons, List.length_append, List.length_reverse] at h
    omega
  · intro hvy
    have hr : Route E u r ((p ++ [v]) ++ q) :=
      join (join hp (Route.single v) (sym v w hvw)) hq hvy
    have hperm : ((p ++ [v]) ++ q).Perm (v :: (p ++ q)) := by
      simpa using (List.perm_append_comm (l₁ := p) (l₂ := [v])).append_right q
    have h := hm _ _ _ hr (hperm.nodup_iff.mpr hn0)
    simp only [List.length_append, List.length_cons, List.length_nil] at h
    omega

theorem no_bypass {u x w y r v : V} {p q : List V}
    (hp : Route E u x p) (hq : Route E y r q)
    (huw : E w u) (hvw : E v w)
    (hn : ((p ++ [w]) ++ q).Nodup) (hv : v ∉ (p ++ [w]) ++ q)
    (hm : Maximal E ((p ++ [w]) ++ q).length) :
    ¬ E x y := by
  intro hxy
  have hr : Route E v r (v :: w :: (p ++ q)) :=
    Route.step hvw (Route.step huw (join hp hq hxy))
  have hperm0 : ((p ++ [w]) ++ q).Perm (w :: (p ++ q)) := by
    simpa using (List.perm_append_comm (l₁ := p) (l₂ := [w])).append_right q
  have hn0 : (v :: ((p ++ [w]) ++ q)).Nodup :=
    List.nodup_cons.mpr ⟨hv, hn⟩
  have hperm : (v :: ((p ++ [w]) ++ q)).Perm (v :: w :: (p ++ q)) :=
    List.Perm.cons v hperm0
  have h := hm _ _ _ hr (hperm.nodup_iff.mp hn0)
  simp only [List.length_cons, List.length_append, List.length_nil] at h
  omega

def pairs : List V → List (V × V)
  | a :: b :: xs => (a,b) :: pairs (b :: xs)
  | _ => []

theorem map_pairs_snd (l : List V) :
    (pairs l).map Prod.snd = l.tail := by
  induction l with
  | nil => rfl
  | cons a xs ih =>
    cases xs with
    | nil => rfl
    | cons b ys => simpa [pairs] using congrArg (List.cons b) ih

theorem snd_unique {l : List (V × V)} (hn : (l.map Prod.snd).Nodup)
    {x z y : V} (hx : (x,y) ∈ l) (hz : (z,y) ∈ l) : x = z := by
  induction l with
  | nil => simp at hx
  | cons p ps ih =>
    have hn0 : (p.2 :: ps.map Prod.snd).Nodup := by simpa using hn
    obtain ⟨hnp, hnt⟩ := List.nodup_cons.mp hn0
    simp only [List.mem_cons] at hx hz
    rcases hx with hxp | hx
    · rcases hz with hzp | hz
      · exact congrArg Prod.fst (hxp.trans hzp.symm)
      · have hy : y ∈ ps.map Prod.snd := List.mem_map.mpr ⟨(z,y), hz, rfl⟩
        exact False.elim (hnp (by simpa [← hxp] using hy))
    · rcases hz with hzp | hz
      · have hy : y ∈ ps.map Prod.snd := List.mem_map.mpr ⟨(x,y), hx, rfl⟩
        exact False.elim (hnp (by simpa [← hzp] using hy))
      · exact ih hnt hx hz

theorem pairs_pred_unique {l : List V} (hn : l.Nodup)
    {x z y : V} (hx : (x,y) ∈ pairs l) (hz : (z,y) ∈ pairs l) : x = z := by
  apply snd_unique (l := pairs l) _ hx hz
  rw [map_pairs_snd]
  cases l with
  | nil => simp
  | cons a xs => exact (List.nodup_cons.mp hn).2

theorem split_at {a b : V} {l : List V} (h : Route E a b l) :
    ∀ w, w ∈ l → w ≠ b →
    ∃ p q y, Route E a w p ∧ Route E y b q ∧ E w y ∧
      l = p ++ q ∧ (w,y) ∈ pairs l := by
  induction h with
  | single a =>
    intro w hw hwb
    simp at hw
    exact False.elim (hwb hw)
  | @step a b c xs hab hrest ih =>
    intro w hw hwc
    by_cases hwa : w = a
    · subst w
      obtain ⟨t, rfl⟩ := first_shape hrest
      refine ⟨[a], b :: t, b, Route.single a, hrest, hab, rfl, ?_⟩
      simp [pairs]
    · have hws : w ∈ xs := by simpa [hwa] using hw
      obtain ⟨p,q,y,hp,hq,hwy,heq,hpair⟩ := ih w hws hwc
      refine ⟨a :: p,q,y,Route.step hab hp,hq,hwy,?_,?_⟩
      · simp [heq]
      · obtain ⟨t, rfl⟩ := first_shape hrest
        simp [pairs, hpair]

theorem common_neighbor_successor (sym : ∀ a b, E a b → E b a)
    {u v r w : V} {l : List V}
    (h : Route E u r l) (hn : l.Nodup) (hv : v ∉ l)
    (hm : Maximal E l.length) (huw : E u w) (hvw : E v w) :
    ∃ y, (w,y) ∈ pairs l ∧ E w y ∧ y ≠ u ∧ y ≠ v ∧
      (¬ E u y) ∧ (¬ E v y) := by
  have hw : w ∈ l := by
    by_contra hw
    have hr : Route E w r (w :: l) := Route.step (sym u w huw) h
    have hx := hm _ _ _ hr (List.nodup_cons.mpr ⟨hw, hn⟩)
    simp only [List.length_cons] at hx
    omega
  have hwr : w ≠ r := by
    intro heq
    subst w
    have hv0 : v ∉ l.reverse := by simpa using hv
    have hn0 : l.reverse.Nodup := (List.reverse_perm l).nodup_iff.mpr hn
    have hr : Route E v u (v :: l.reverse) := Route.step hvw (rev sym h)
    have hx := hm _ _ _ hr (List.nodup_cons.mpr ⟨hv0,hn0⟩)
    simp only [List.length_cons,List.length_reverse] at hx
    omega
  obtain ⟨p,q,y,hp,hq,hwy,heq,hpair⟩ := split_at h w hw hwr
  have hyq := first_mem hq
  have hn1 : (p ++ q).Nodup := by simpa [← heq] using hn
  have hv1 : v ∉ p ++ q := by simpa [← heq] using hv
  have hm1 : Maximal E (p ++ q).length := by simpa [← heq] using hm
  have hyu : y ≠ u := by
    intro hy
    subst y
    obtain ⟨t,rfl⟩ := first_shape hp
    have hn2 : (u :: (t ++ q)).Nodup := by simpa using hn1
    exact (List.nodup_cons.mp hn2).1 (by simp [hyq])
  have hyv : y ≠ v := by
    intro hy
    subst y
    exact hv1 (by simp [hyq])
  exact ⟨y,hpair,hwy,hyu,hyv,no_successor_adjacency sym hp hq hvw hn1 hv1 hm1⟩

def CN (E : V → V → Prop) (u v : V) := {w : V // E u w ∧ E v w}

theorem matching_from_witness (sym : ∀ a b, E a b → E b a)
    {u v r : V} {l : List V}
    (h : Route E u r l) (hn : l.Nodup) (hv : v ∉ l)
    (hm : Maximal E l.length) :
    ∃ f : CN E u v → V, Function.Injective f ∧
      ∀ w, E w.val (f w) ∧ f w ≠ u ∧ f w ≠ v ∧
        (¬ E u (f w)) ∧ (¬ E v (f w)) := by
  classical
  have H (w : CN E u v) :=
    common_neighbor_successor sym h hn hv hm w.property.1 w.property.2
  let f : CN E u v → V := fun w => Classical.choose (H w)
  have hf (w : CN E u v) := Classical.choose_spec (H w)
  refine ⟨f,?_,?_⟩
  · intro w z he
    have hw : (w.val,f w) ∈ pairs l := (hf w).1
    have hz : (z.val,f z) ∈ pairs l := (hf z).1
    exact Subtype.ext (pairs_pred_unique hn hw (by simpa [he] using hz))
  · intro w
    exact (hf w).2

def Terminal (E : V → V → Prop) (L : Nat) : Prop :=
  Maximal E L ∧ ∀ u v, u ≠ v → ¬ E u v →
    (∃ r l, Route E u r l ∧ l.Nodup ∧ l.length = L ∧ v ∉ l) ∨
    (∃ r l, Route E v r l ∧ l.Nodup ∧ l.length = L ∧ u ∉ l)

theorem terminal_hall (sym : ∀ a b, E a b → E b a)
    {L : Nat} (ht : Terminal E L) {u v : V} (hne : u ≠ v) (hnon : ¬ E u v) :
    ∃ f : CN E u v → V, Function.Injective f ∧
      ∀ w, E w.val (f w) ∧ f w ≠ u ∧ f w ≠ v ∧
        (¬ E u (f w)) ∧ (¬ E v (f w)) := by
  rcases ht.2 u v hne hnon with ⟨r,l,h,hn,hl,hv⟩ | ⟨r,l,h,hn,hl,hu⟩
  · exact matching_from_witness sym h hn hv (by simpa [hl] using ht.1)
  · obtain ⟨g,hg,hprop⟩ :=
      matching_from_witness sym h hn hu (by simpa [hl] using ht.1)
    let sw : CN E u v → CN E v u := fun w => ⟨w.val,w.property.2,w.property.1⟩
    refine ⟨fun w => g (sw w), ?_, ?_⟩
    · intro w z he
      exact Subtype.ext (congrArg Subtype.val (hg he))
    · intro w
      obtain ⟨ha,hv,hu,hv',hu'⟩ := hprop (sw w)
      exact ⟨ha,hu,hv,hu',hv'⟩

#print axioms no_successor_adjacency
#print axioms no_bypass
#print axioms pairs_pred_unique
#print axioms common_neighbor_successor
#print axioms matching_from_witness
#print axioms terminal_hall
end SuccessorHall126
