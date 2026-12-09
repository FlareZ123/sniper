import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace C4Game

abbrev V := Fin 8
abbrev Graph := V → V → Bool

def Simple (g : Graph) : Prop := (∀ a, g a a = false) ∧ (∀ a b, g a b = g b a)
def C4Free (g : Graph) : Prop := ∀ a b c d, a ≠ c → b ≠ d → g a b = true → g b c = true → g c d = true → g d a = true → False

def add (g : Graph) (a b : V) : Graph := fun x y => ((x == a && y == b) || (x == b && y == a)) || g x y

def Walk3 (g : Graph) (a b : V) : Prop := ∃ x y : V, g a x = true ∧ g x y = true ∧ g y b = true

def Legal (g : Graph) (a b : V) : Prop := a ≠ b ∧ g a b = false ∧ ¬ Walk3 g a b
instance (g : Graph) (a b : V) : Decidable (Walk3 g a b) := inferInstanceAs (Decidable (∃ x y : V, g a x = true ∧ g x y = true ∧ g y b = true))
instance (g : Graph) (a b : V) : Decidable (Legal g a b) := inferInstanceAs (Decidable (a ≠ b ∧ g a b = false ∧ ¬ Walk3 g a b))

theorem add_iff (g : Graph) (a b x y : V) : add g a b x y = true ↔ (x = a ∧ y = b) ∨ (x = b ∧ y = a) ∨ g x y = true := by
  simp [add,Bool.or_eq_true,Bool.and_eq_true,or_assoc]

theorem add_symm (g : Graph) (a b : V) : add g a b = add g b a := by
  funext x y
  simp [add,Bool.or_comm]

theorem simple_add (g : Graph) (a b : V) (hs : Simple g) (hab : a ≠ b) : Simple (add g a b) := by
  constructor
  · intro x
    apply Bool.eq_false_iff.mpr
    intro h
    rcases (add_iff g a b x x).mp h with ⟨h1,h2⟩|⟨h1,h2⟩|h
    · exact hab (h1.symm.trans h2)
    · exact hab (h2.symm.trans h1)
    · rw [hs.1 x] at h; contradiction
  · intro x y
    apply Bool.eq_iff_iff.mpr
    simp only [add_iff]
    rw [hs.2 x y]
    constructor <;> (rintro (⟨h1,h2⟩|⟨h1,h2⟩|h))
    all_goals first | exact Or.inr (Or.inl ⟨h2,h1⟩) | exact Or.inl ⟨h2,h1⟩ | exact Or.inr (Or.inr h)

theorem walk_rev (g : Graph) (hs : Simple g) (a b : V) : Walk3 g a b ↔ Walk3 g b a := by
  constructor <;> (rintro ⟨x,y,h1,h2,h3⟩; exact ⟨y,x,by rw [hs.2]; exact h3,by rw [hs.2]; exact h2,by rw [hs.2]; exact h1⟩)

theorem legal_rev (g : Graph) (hs : Simple g) (a b : V) : Legal g a b ↔ Legal g b a := by
  unfold Legal
  rw [← hs.2 a b,← walk_rev g hs a b]
  exact and_congr_left' ne_comm

theorem source_legal (g : Graph) (a b : V) (hs : Simple g) (hfree : C4Free g) : Legal g a b ↔ a ≠ b ∧ g a b = false ∧ C4Free (add g a b) := by
  constructor
  · rintro ⟨hab,hna,hnw⟩
    refine ⟨hab,hna,?_⟩
    have hsa := simple_add g a b hs hab
    have noLoop (x y : V) (h : add g a b x y = true) : x ≠ y := by
      intro he; subst y; rw [hsa.1 x] at h; contradiction
    have newpath (x y z w : V) (hxz : x ≠ z) (hyw : y ≠ w) (hxy : add g a b x y = true) (hyz : add g a b y z = true) (hzw : add g a b z w = true) (hwx : add g a b w x = true) (hold : g x y = false) : False := by
      have hyz' := noLoop y z hyz
      have hzw' := noLoop z w hzw
      have hwx' := noLoop w x hwx
      rcases (add_iff g a b x y).mp hxy with ⟨hx,hy⟩|⟨hx,hy⟩|h
      · subst x; subst y
        have hz1 : g b z = true := by
          rcases (add_iff g a b b z).mp hyz with ⟨h,_⟩|⟨_,h⟩|h
          · exact False.elim (hab h.symm)
          · exact False.elim (hxz h.symm)
          · exact h
        have hz2 : g z w = true := by
          rcases (add_iff g a b z w).mp hzw with ⟨h,_⟩|⟨h,_⟩|h
          · exact False.elim (hxz h.symm)
          · exact False.elim (hyz' h.symm)
          · exact h
        have hz3 : g w a = true := by
          rcases (add_iff g a b w a).mp hwx with ⟨_,h⟩|⟨h,_⟩|h
          · exact False.elim (hab h)
          · exact False.elim (hyw h.symm)
          · exact h
        exact hnw ((walk_rev g hs a b).mpr ⟨z,w,hz1,hz2,hz3⟩)
      · subst x; subst y
        have hz1 : g a z = true := by
          rcases (add_iff g a b a z).mp hyz with ⟨_,h⟩|⟨h,_⟩|h
          · exact False.elim (hxz h.symm)
          · exact False.elim (hab h)
          · exact h
        have hz2 : g z w = true := by
          rcases (add_iff g a b z w).mp hzw with ⟨h,_⟩|⟨h,_⟩|h
          · exact False.elim (hyz' h.symm)
          · exact False.elim (hxz h.symm)
          · exact h
        have hz3 : g w b = true := by
          rcases (add_iff g a b w b).mp hwx with ⟨h,_⟩|⟨_,h⟩|h
          · exact False.elim (hyw h.symm)
          · exact False.elim (hab h.symm)
          · exact h
        exact hnw ⟨z,w,hz1,hz2,hz3⟩
      · rw [hold] at h; contradiction
    intro x y z w hxz hyw hxy hyz hzw hwx
    by_cases h1 : g x y = false
    · exact newpath x y z w hxz hyw hxy hyz hzw hwx h1
    by_cases h2 : g y z = false
    · exact newpath y z w x hyw (Ne.symm hxz) hyz hzw hwx hxy h2
    by_cases h3 : g z w = false
    · exact newpath z w x y (Ne.symm hxz) (Ne.symm hyw) hzw hwx hxy hyz h3
    by_cases h4 : g w x = false
    · exact newpath w x y z (Ne.symm hyw) hxz hwx hxy hyz hzw h4
    exact hfree x y z w hxz hyw (by simpa using h1) (by simpa using h2) (by simpa using h3) (by simpa using h4)
  · rintro ⟨hab,hna,hnew⟩
    refine ⟨hab,hna,?_⟩
    rintro ⟨x,y,h1,h2,h3⟩
    have hay : a ≠ y := by intro h; subst y; rw [hna] at h3; contradiction
    have hxb : x ≠ b := by intro h; subst x; rw [hna] at h1; contradiction
    exact hnew a x y b hay hxb ((add_iff g a b a x).mpr (Or.inr (Or.inr h1))) ((add_iff g a b x y).mpr (Or.inr (Or.inr h2))) ((add_iff g a b y b).mpr (Or.inr (Or.inr h3))) ((add_iff g a b b a).mpr (Or.inr (Or.inl ⟨rfl,rfl⟩)))

-- A finite proof of the exact Grundy recursion. Fuel zero requires a genuine terminal,
-- not merely a truncated game. Every successor must be accounted for at each step.
def HasValue : Nat → Graph → Nat → Prop
  | 0,g,n => n=0 ∧ ∀ a b, ¬ Legal g a b
  | f+1,g,n => (∀ a b, Legal g a b → ∃ k, HasValue f (add g a b) k ∧ k ≠ n) ∧
               (∀ k, k < n → ∃ a b, Legal g a b ∧ HasValue f (add g a b) k)

def Grundy (g : Graph) (n : Nat) : Prop := ∃ f, HasValue f g n

theorem value_unique (f f' : Nat) (g : Graph) (n m : Nat) (h : HasValue f g n) (h' : HasValue f' g m) : n=m := by
  induction f generalizing f' g n m with
  | zero =>
    have hn := h.1
    cases f' with
    | zero => exact hn.trans h'.1.symm
    | succ f' =>
      by_cases hm : m=0
      · exact hn.trans hm.symm
      · obtain ⟨a,b,hl,_⟩ := h'.2 0 (by omega)
        exact False.elim (h.2 a b hl)
  | succ f ih =>
    cases f' with
    | zero =>
      by_cases hn : n=0
      · exact hn.trans h'.1.symm
      · obtain ⟨a,b,hl,_⟩ := h.2 0 (by omega)
        exact False.elim (h'.2 a b hl)
    | succ f' =>
      by_cases hn : n<m
      · obtain ⟨a,b,hl,hv⟩ := h'.2 n hn
        obtain ⟨k,hk,hne⟩ := h.1 a b hl
        exact False.elim (hne (ih f' _ _ _ hk hv))
      by_cases hm : m<n
      · obtain ⟨a,b,hl,hv⟩ := h.2 m hm
        obtain ⟨k,hk,hne⟩ := h'.1 a b hl
        exact False.elim (hne (ih f' _ _ _ hv hk).symm)
      omega

theorem grundy_unique (g : Graph) (n m : Nat) (h : Grundy g n) (h' : Grundy g m) : n=m := by
  obtain ⟨f,h⟩ := h; obtain ⟨f',h'⟩ := h'
  exact value_unique f f' g n m h h'

end C4Game
