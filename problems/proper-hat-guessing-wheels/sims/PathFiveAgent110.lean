import Std

/-! The minimum length of an eight-colour proper path admitting two
  guesses per vertex is five. Literal rules and arbitrary-rule P4 obstruction. -/
namespace PathFiveAgent110
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 8
abbrev EndRule := C → List C
abbrev Rule := C → C → List C
def colors := List.finRange 8

def L : Array Nat := #[204,240,43,51,204,212,15,51]
def R : Array Nat := #[86,180,139,71,105,139,180,120]
def UL : Array Nat := #[49,14,7,200,19,224,112,140]
def UR : Array Nat := #[161,82,44,28,152,38,67,193]
def has (m : Array Nat) (i x : C) : Bool := (m.getD i.val 0).testBit x.val

def ep (U : Array Nat) (b : C) : List C := colors.filter (fun x => has U b x && x != b)
def near (A U : Array Nat) (a c : C) : List C :=
  colors.filter (fun x => x != c && !(has A c x) && !(has U x a))
def mid (b d : C) : List C := colors.filter (fun x => has L x b && has R x d)

def F : EndRule := ep UL
def G : Rule := near L UL
def J : Rule := fun c e => near R UR e c
def H : EndRule := ep UR

theorem capF : ∀ b : C, (F b).length ≤ 2 := by decide
theorem capG : ∀ a c : C, (G a c).length ≤ 2 := by decide
theorem capM : ∀ b d : C, (mid b d).length ≤ 2 := by decide
theorem capJ : ∀ c e : C, (J c e).length ≤ 2 := by decide
theorem capH : ∀ d : C, (H d).length ≤ 2 := by decide

theorem left_reach : ∀ a b c : C, a ≠ b → b ≠ c → a ∉ F b → b ∉ G a c → has L c b = true := by decide
theorem right_reach : ∀ c d e : C, c ≠ d → d ≠ e → e ∉ H d → d ∉ J c e → has R c d = true := by decide
theorem middle_hit : ∀ b c d : C, has L c b = true → has R c d = true → c ∈ mid b d := by decide

theorem path5_winning (a b c d e : C) (hab : a ≠ b) (hbc : b ≠ c)
    (hcd : c ≠ d) (hde : d ≠ e) :
    a ∈ F b ∨ b ∈ G a c ∨ c ∈ mid b d ∨ d ∈ J c e ∨ e ∈ H d := by
  by_cases ha : a ∈ F b
  · exact Or.inl ha
  by_cases hb : b ∈ G a c
  · exact Or.inr (Or.inl hb)
  by_cases he : e ∈ H d
  · exact Or.inr (Or.inr (Or.inr (Or.inr he)))
  by_cases hd : d ∈ J c e
  · exact Or.inr (Or.inr (Or.inr (Or.inl hd)))
  exact Or.inr (Or.inr (Or.inl (middle_hit b c d (left_reach a b c hab hbc ha hb)
    (right_reach c d e hcd hde he hd))))

theorem path5_strategy : ∃ f h : EndRule, ∃ g m j : Rule,
    (∀ b, (f b).length ≤ 2) ∧ (∀ b, (h b).length ≤ 2) ∧
    (∀ a c, (g a c).length ≤ 2) ∧ (∀ b d, (m b d).length ≤ 2) ∧
    (∀ c e, (j c e).length ≤ 2) ∧
    ∀ a b c d e : C, a ≠ b → b ≠ c → c ≠ d → d ≠ e →
      a ∈ f b ∨ b ∈ g a c ∨ c ∈ m b d ∨ d ∈ j c e ∨ e ∈ h d := by
  exact ⟨F,H,G,mid,J,capF,capH,capG,capM,capJ,path5_winning⟩

-- Arbitrary-rule obstruction. Each endpoint has >=5 possible losing colours.
def safe (f : EndRule) (b : C) : List C :=
  colors.filter (fun a => decide (a ≠ b ∧ a ∉ f b))

theorem safe_dense (f : EndRule) (hf : ∀ b, (f b).length ≤ 2) (b : C) :
    (safe f b).Nodup ∧ 5 ≤ (safe f b).length := by
  refine ⟨List.Pairwise.filter _ (List.nodup_finRange _), ?_⟩
  have sub : colors ⊆ [b] ++ f b ++ safe f b := by
    intro a ha
    by_cases h : a = b
    · simp [h]
    by_cases hF : a ∈ f b
    · simp [hF]
    simp [safe, colors, h, hF, List.mem_finRange]
  have h := (List.nodup_finRange 8).length_le_of_subset sub
  simp only [List.length_finRange,List.length_append,List.length_cons,List.length_nil] at h
  have hh := hf b
  omega

def blocked (f : EndRule) (g : Rule) (c : C) : List C :=
  colors.filter (fun b => decide (b ≠ c ∧ ∀ a : C, a ∈ safe f b → b ∈ g a c))

theorem flat_lower {α β : Type} (xs : List α) (f : α → List β) (k : Nat)
    (h : ∀ a ∈ xs, k ≤ (f a).length) : k * xs.length ≤ (xs.flatMap f).length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

theorem flat_upper {α β : Type} (xs : List α) (f : α → List β) (k : Nat)
    (h : ∀ a ∈ xs, (f a).length ≤ k) : (xs.flatMap f).length ≤ k * xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (fun b hb => h b (by simp [hb]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

def pairs {α β : Type} (bs : List β) (S : β → List α) : List (α × β) :=
  bs.flatMap (fun b => (S b).map (fun a => (a,b)))

theorem pairs_nodup {α β : Type} (bs : List β) (S : β → List α)
    (hb : bs.Nodup) (hS : ∀ b, (S b).Nodup) : (pairs bs S).Nodup := by
  induction bs with
  | nil => simp [pairs]
  | cons b bs ih =>
    obtain ⟨hb0,hbs⟩ := List.nodup_cons.mp hb
    have H : ((S b).map (fun a => (a,b))).Nodup := by
      rw [List.Nodup, List.pairwise_map]
      apply List.Pairwise.imp (R := fun a a' => a ≠ a') (S := fun a a' => (a,b) ≠ (a',b)) _ (hS b)
      intro a a' hn he
      exact hn (congrArg Prod.fst he)
    rw [pairs, List.flatMap_cons, List.nodup_append]
    refine ⟨H, ih hbs, ?_⟩
    intro u hu v hv eq
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hu
    obtain ⟨b',hb',hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨a',ha',rfl⟩ := List.mem_map.mp hv
    have he : b = b' := congrArg Prod.snd eq
    exact hb0 (he ▸ hb')

theorem blocked_bound (f : EndRule) (g : Rule)
    (hf : ∀ b, (f b).length ≤ 2) (hg : ∀ a c, (g a c).length ≤ 2) (c : C) :
    (blocked f g c).length ≤ 3 := by
  let B := blocked f g c
  let S := safe f
  let cover := colors.flatMap (fun a => (g a c).map (fun b => (a,b)))
  have hb : B.Nodup := List.Pairwise.filter _ (List.nodup_finRange _)
  have hS := safe_dense f hf
  have sub : pairs B S ⊆ cover := by
    intro x hx
    obtain ⟨b,hb',hm⟩ := List.mem_flatMap.mp hx
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hm
    have hh : b ≠ c ∧ ∀ a : C, a ∈ safe f b → b ∈ g a c := by
      simpa [B,blocked,colors,List.mem_finRange] using hb'
    exact List.mem_flatMap.mpr ⟨a,List.mem_finRange a,List.mem_map.mpr ⟨b,hh.2 a ha,rfl⟩⟩
  have low := flat_lower B (fun b => (S b).map (fun a => (a,b))) 5 (by simpa using fun b (_ : b ∈ B) => (hS b).2)
  have up := flat_upper colors (fun a => (g a c).map (fun b => (a,b))) 2 (by simpa using fun a (_ : a ∈ colors) => hg a c)
  have med := (pairs_nodup B S hb (fun b => (hS b).1)).length_le_of_subset sub
  have hc : colors.length = 8 := by decide
  change 5 * B.length ≤ (pairs B S).length at low
  change cover.length ≤ 2 * colors.length at up
  change B.length ≤ 3
  omega

def allPairs : List (C × C) :=
  colors.flatMap (fun c => (colors.filter (fun b => b != c)).map (fun b => (b,c)))
def leftBad (f : EndRule) (g : Rule) : List (C × C) := pairs colors (blocked f g)
def rightBad (h : EndRule) (j : Rule) : List (C × C) :=
  colors.flatMap (fun b => (blocked h (fun d b => j b d) b).map (fun c => (b,c)))

theorem allPairs_size : allPairs.length = 56 := by decide
theorem allPairs_nodup : allPairs.Nodup := by decide

theorem path4_losing (f h : EndRule) (g j : Rule)
    (hf : ∀ b, (f b).length ≤ 2) (hh : ∀ c, (h c).length ≤ 2)
    (hg : ∀ a c, (g a c).length ≤ 2) (hj : ∀ b d, (j b d).length ≤ 2) :
    ∃ a b c d : C, a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ a ∉ f b ∧ b ∉ g a c ∧
      c ∉ j b d ∧ d ∉ h c := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : allPairs ⊆ leftBad f g ++ rightBad h j := by
    intro x hx
    obtain ⟨c,hc,hm⟩ := List.mem_flatMap.mp hx
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hm
    have hbc : b ≠ c := by simpa [colors,List.mem_finRange] using hb
    by_cases hl : b ∈ blocked f g c
    · exact List.mem_append_left _ (List.mem_flatMap.mpr ⟨c,hc,List.mem_map.mpr ⟨b,hl,rfl⟩⟩)
    by_cases hr : c ∈ blocked h (fun d b => j b d) b
    · exact List.mem_append_right _ (List.mem_flatMap.mpr ⟨b,List.mem_finRange b,List.mem_map.mpr ⟨c,hr,rfl⟩⟩)
    have hleft : ∃ a : C, a ∈ safe f b ∧ b ∉ g a c := by
      apply Classical.byContradiction
      intro hno
      apply hl
      have H : ∀ a : C, a ∈ safe f b → b ∈ g a c := by
        intro a ha
        exact Classical.byContradiction (fun hmiss => hno ⟨a,ha,hmiss⟩)
      simp [blocked,colors,List.mem_finRange,hbc]
      exact H
    have hright : ∃ d : C, d ∈ safe h c ∧ c ∉ j b d := by
      apply Classical.byContradiction
      intro hno
      apply hr
      have H : ∀ d : C, d ∈ safe h c → c ∈ j b d := by
        intro d hd
        exact Classical.byContradiction (fun hmiss => hno ⟨d,hd,hmiss⟩)
      simp [blocked,colors,List.mem_finRange,hbc.symm]
      exact H
    obtain ⟨a,ha,hga⟩ := hleft
    obtain ⟨d,hd,hjd⟩ := hright
    have ha' : a ≠ b ∧ a ∉ f b := by simpa [safe,colors,List.mem_finRange] using ha
    have hd' : d ≠ c ∧ d ∉ h c := by simpa [safe,colors,List.mem_finRange] using hd
    exact False.elim (hn ⟨a,b,c,d,ha'.1,hbc,hd'.1.symm,ha'.2,hga,hjd,hd'.2⟩)
  have l := flat_upper colors (fun c => (blocked f g c).map (fun b => (b,c))) 3
    (by simpa using fun c (_ : c ∈ colors) => blocked_bound f g hf hg c)
  have r := flat_upper colors (fun b => (blocked h (fun d b => j b d) b).map (fun c => (b,c))) 3
    (by simpa using fun b (_ : b ∈ colors) => blocked_bound h (fun d b => j b d) hh (fun a c => hj c a) b)
  change (leftBad f g).length ≤ 3 * colors.length at l
  change (rightBad h j).length ≤ 3 * colors.length at r
  have k := allPairs_nodup.length_le_of_subset sub
  rw [allPairs_size,List.length_append] at k
  have hc : colors.length = 8 := by decide
  omega

#print axioms path5_strategy
#print axioms blocked_bound
#print axioms path4_losing
end PathFiveAgent110
