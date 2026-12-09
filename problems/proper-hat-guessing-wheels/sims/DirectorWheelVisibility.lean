import Std

namespace DirectorWheelVisibility
abbrev C (q : Nat) := Fin q
abbrev Q (q : Nat) := C q × C q × C q × C q
abbrev T (q : Nat) := C q × C q × C q
abbrev P (q : Nat) := C q × C q

def grid (l : List α) (m : List β) : List (α × β) :=
  l.flatMap (fun a => m.map (fun b => (a,b)))

theorem grid_mem (l : List α) (m : List β) (a : α) (b : β) :
    (a,b) ∈ grid l m ↔ a ∈ l ∧ b ∈ m := by
  simp [grid, List.mem_flatMap, List.mem_map]

theorem grid_nodup (l : List α) (m : List β) (hl : l.Nodup) (hm : m.Nodup) :
    (grid l m).Nodup := by
  change List.Pairwise (· ≠ ·) (grid l m)
  rw [grid, List.pairwise_flatMap]
  constructor
  · intro a _
    exact List.Pairwise.map (fun b => (a,b)) (fun _ _ h e => h (congrArg Prod.snd e)) hm
  · apply hl.imp
    intro a b hab u hu v hv e
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hu
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hv
    exact hab (congrArg Prod.fst e)

def pairs (q : Nat) : List (P q) :=
  (grid (List.finRange q) (List.finRange q)).filter (fun (a,b) => a != b)
def triples (q : Nat) : List (T q) :=
  (grid (List.finRange q) (grid (List.finRange q) (List.finRange q))).filter
    (fun (a,b,c) => a != b && a != c && b != c)
def quads (q : Nat) : List (Q q) :=
  (grid (List.finRange q) (grid (List.finRange q) (grid (List.finRange q) (List.finRange q)))).filter
    (fun (x,a,b,c) => x != a && x != b && x != c && a != b && a != c && b != c)

theorem pair_mem (a b : C q) : (a,b) ∈ pairs q ↔ a ≠ b := by
  simp [pairs, grid_mem]
theorem triple_mem (a b c : C q) : (a,b,c) ∈ triples q ↔ a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  simp [triples, grid_mem, and_assoc]
theorem quad_mem (x a b c : C q) : (x,a,b,c) ∈ quads q ↔
    x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  simp [quads, grid_mem, and_assoc]
theorem quads_nodup (q : Nat) : (quads q).Nodup := by
  apply List.Pairwise.filter
  repeat' apply grid_nodup
  all_goals exact List.nodup_finRange _

def remaining (x y z : C q) := (((List.finRange q).erase x).erase y).erase z

theorem remaining_mem (x y z w : C q) (_hxy : x ≠ y) (_hxz : x ≠ z) (_hyz : y ≠ z) :
    w ∈ remaining x y z ↔ w ≠ x ∧ w ≠ y ∧ w ≠ z := by
  have hn := List.nodup_finRange q
  constructor
  · intro hm
    have h1 := List.mem_of_mem_erase hm
    have h2 := List.mem_of_mem_erase h1
    refine ⟨?_,?_,?_⟩
    · intro e; subst w; exact hn.not_mem_erase h2
    · intro e; subst w; exact (hn.erase x).not_mem_erase h1
    · intro e; subst w; exact ((hn.erase x).erase y).not_mem_erase hm
  · rintro ⟨a,b,c⟩
    simp [remaining, List.mem_erase_of_ne a, List.mem_erase_of_ne b, List.mem_erase_of_ne c]

theorem remaining_len (x y z : C q) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    (remaining x y z).length = q-3 := by
  have hy : y ∈ (List.finRange q).erase x := by
    rw [List.mem_erase_of_ne (Ne.symm hxy)]; simp
  have hz : z ∈ ((List.finRange q).erase x).erase y := by
    rw [List.mem_erase_of_ne (Ne.symm hyz), List.mem_erase_of_ne (Ne.symm hxz)]; simp
  simp [remaining, List.length_erase_of_mem hz, List.length_erase_of_mem hy,
    List.length_erase_of_mem (List.mem_finRange x)]
  omega

theorem flatMap_len_le (l : List α) (f : α → List β) (k : Nat)
    (h : ∀ a ∈ l, (f a).length ≤ k) : (l.flatMap f).length ≤ l.length*k := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.succ_mul]
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    omega

-- A player sees exactly two classes; its guessed class is fixed by them.
-- The fourth unseen class may take any of the q-3 other colors.
def cover2 (q : Nat) (f : C q → C q → C q) (emit : C q → C q → C q → C q → Q q) : List (Q q) :=
  (pairs q).flatMap (fun (x,y) =>
    if f x y = x ∨ f x y = y then [] else
      (remaining x y (f x y)).map (fun w => emit x y (f x y) w))

theorem cover2_len (q : Nat) (f : C q → C q → C q) (emit : C q → C q → C q → C q → Q q) :
    (cover2 q f emit).length ≤ (pairs q).length * (q-3) := by
  apply flatMap_len_le
  intro p hp
  obtain ⟨x,y⟩ := p
  simp only
  split
  · simp
  · rename_i h
    have hx : x ≠ f x y := fun e => h (Or.inl e.symm)
    have hy : y ≠ f x y := fun e => h (Or.inr e.symm)
    rw [List.length_map, remaining_len x y (f x y) ((pair_mem x y).mp hp) hx hy]
    exact Nat.le_refl _

theorem cover2_mem (f : C q → C q → C q) (emit : C q → C q → C q → C q → Q q)
    (x y z w : C q) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hwx : w ≠ x) (hwy : w ≠ y) (hwz : w ≠ z) (hf : f x y = z) :
    emit x y z w ∈ cover2 q f emit := by
  apply List.mem_flatMap.mpr
  refine ⟨(x,y),(pair_mem x y).mpr hxy,?_⟩
  simp only [hf]
  rw [ite_eq_right (fun h => h.elim (fun h => hxz h.symm) (fun h => hyz h.symm))]
  exact List.mem_map.mpr ⟨w,(remaining_mem x y z w hxy hxz hyz).mpr ⟨hwx,hwy,hwz⟩,rfl⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sizes9 : (quads 9).length = 3024 ∧ (triples 9).length = 504 ∧ (pairs 9).length = 72 := by decide

-- Restriction to hub x and rim a,b,a,b,c (all four classes distinct).
-- Rim 1 sees x,b,c; rim 2 sees x,a; rim 3 sees x,b;
-- rim 4 sees x,a,c; rim 5 sees x,a,b. Hub sees a,b,c.
theorem wheel5_no_nine
    (h f1 f4 f5 : C 9 → C 9 → C 9 → C 9) (f2 f3 : C 9 → C 9 → C 9)
    (win : ∀ x a b c : C 9,
      x ≠ a → x ≠ b → x ≠ c → a ≠ b → a ≠ c → b ≠ c →
      h a b c = x ∨ f1 x b c = a ∨ f2 x a = b ∨ f3 x b = a ∨ f4 x a c = b ∨ f5 x a b = c) : False := by
  let l0 := (triples 9).map (fun (a,b,c) => (h a b c,a,b,c))
  let l1 := (triples 9).map (fun (x,b,c) => (x,f1 x b c,b,c))
  let l2 := cover2 9 f2 (fun x a b c => (x,a,b,c))
  let l3 := cover2 9 f3 (fun x b a c => (x,a,b,c))
  let l4 := (triples 9).map (fun (x,a,c) => (x,a,f4 x a c,c))
  let l5 := (triples 9).map (fun (x,a,b) => (x,a,b,f5 x a b))
  have sub : quads 9 ⊆ l0 ++ l1 ++ l2 ++ l3 ++ l4 ++ l5 := by
    intro t ht
    obtain ⟨x,a,b,c⟩ := t
    obtain ⟨hxa,hxb,hxc,hab,hac,hbc⟩ := (quad_mem x a b c).mp ht
    simp only [List.mem_append]
    rcases win x a b c hxa hxb hxc hab hac hbc with e|e|e|e|e|e
    · exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (List.mem_map.mpr ⟨(a,b,c),(triple_mem a b c).mpr ⟨hab,hac,hbc⟩,by simp [e]⟩)))))
    · exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inr (List.mem_map.mpr ⟨(x,b,c),(triple_mem x b c).mpr ⟨hxb,hxc,hbc⟩,by simp [e]⟩)))))
    · exact Or.inl (Or.inl (Or.inl (Or.inr (cover2_mem f2 _ x a b c hxa hxb hab hxc.symm hac.symm hbc.symm e))))
    · exact Or.inl (Or.inl (Or.inr (cover2_mem f3 _ x b a c hxb hxa hab.symm hxc.symm hbc.symm hac.symm e)))
    · exact Or.inl (Or.inr (List.mem_map.mpr ⟨(x,a,c),(triple_mem x a c).mpr ⟨hxa,hxc,hac⟩,by simp [e]⟩))
    · exact Or.inr (List.mem_map.mpr ⟨(x,a,b),(triple_mem x a b).mpr ⟨hxa,hxb,hab⟩,by simp [e]⟩)
  have b := (quads_nodup 9).length_le_of_subset sub
  have b2 : l2.length ≤ 72 * 6 := by simpa [l2,sizes9.2.2] using cover2_len 9 f2 (fun x a b c => (x,a,b,c))
  have b3 : l3.length ≤ 72 * 6 := by simpa [l3,sizes9.2.2] using cover2_len 9 f3 (fun x b a c => (x,a,b,c))
  simp only [List.length_append,l0,l1,l4,l5,List.length_map,sizes9.1,sizes9.2.1] at b
  omega

-- Literal W_5: hub x, cyclic rim a,b,c,d,e. All rules are arbitrary.
def Proper (x a b c d e : C q) : Prop :=
  a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ e ∧ e ≠ a ∧
  x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ x ≠ d ∧ x ≠ e

def Wins (q : Nat) : Prop :=
  ∃ (h : C q → C q → C q → C q → C q → C q)
    (f1 f2 f3 f4 f5 : C q → C q → C q → C q),
    ∀ x a b c d e : C q, Proper x a b c d e →
      h a b c d e = x ∨ f1 x b e = a ∨ f2 x a c = b ∨
      f3 x b d = c ∨ f4 x c e = d ∨ f5 x d a = e

theorem no_nine : ¬ Wins 9 := by
  rintro ⟨h,f1,f2,f3,f4,f5,win⟩
  apply wheel5_no_nine (fun a b c => h a b a b c) f1 f4 (fun x a b => f5 x b a)
    (fun x a => f2 x a a) (fun x b => f3 x b b)
  intro x a b c hxa hxb hxc hab hac hbc
  exact win x a b a b c ⟨hab,hab.symm,hab,hbc,hac.symm,hxa,hxb,hxa,hxb,hxc⟩

-- Restriction to nine colors: guesses outside the subpalette are sent to 0.
theorem no_larger (q : Nat) (hq : 9 ≤ q) : ¬ Wins q := by
  rintro ⟨h,f1,f2,f3,f4,f5,win⟩
  let i : C 9 → C q := fun a => ⟨a.val, Nat.lt_of_lt_of_le a.isLt hq⟩
  let r : C q → C 9 := fun a => if ha : a.val < 9 then ⟨a.val,ha⟩ else 0
  have ri (a : C 9) : r (i a) = a := by
    simp [r,i,a.isLt]
  have inj (a b : C 9) (he : i a = i b) : a = b := by
    simpa only [ri] using congrArg r he
  apply no_nine
  refine ⟨fun a b c d e => r (h (i a) (i b) (i c) (i d) (i e)),
    fun x b e => r (f1 (i x) (i b) (i e)),
    fun x a c => r (f2 (i x) (i a) (i c)),
    fun x b d => r (f3 (i x) (i b) (i d)),
    fun x c e => r (f4 (i x) (i c) (i e)),
    fun x d a => r (f5 (i x) (i d) (i a)), ?_⟩
  intro x a b c d e hp
  obtain ⟨hab,hbc,hcd,hde,hea,hxa,hxb,hxc,hxd,hxe⟩ := hp
  have hp' : Proper (i x) (i a) (i b) (i c) (i d) (i e) :=
    ⟨fun h => hab (inj _ _ h), fun h => hbc (inj _ _ h),
     fun h => hcd (inj _ _ h), fun h => hde (inj _ _ h),
     fun h => hea (inj _ _ h), fun h => hxa (inj _ _ h),
     fun h => hxb (inj _ _ h), fun h => hxc (inj _ _ h),
     fun h => hxd (inj _ _ h), fun h => hxe (inj _ _ h)⟩
  rcases win (i x) (i a) (i b) (i c) (i d) (i e) hp' with hw|hw|hw|hw|hw|hw
  · exact Or.inl (by simpa only [ri] using congrArg r hw)
  · exact Or.inr (Or.inl (by simpa only [ri] using congrArg r hw))
  · exact Or.inr (Or.inr (Or.inl (by simpa only [ri] using congrArg r hw)))
  · exact Or.inr (Or.inr (Or.inr (Or.inl (by simpa only [ri] using congrArg r hw))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (by simpa only [ri] using congrArg r hw)))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (by simpa only [ri] using congrArg r hw)))))

#print axioms wheel5_no_nine
#print axioms no_nine
#print axioms no_larger
end DirectorWheelVisibility
