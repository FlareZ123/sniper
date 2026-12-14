import Std
namespace Bridge104

-- A genuine double row has two distinct labels, each occurring twice.
def DoubleRow {α : Type} (a b c d : α) : Prop :=
  (a=b ∧ c=d ∧ a≠c) ∨ (a=c ∧ b=d ∧ a≠b) ∨ (a=d ∧ b=c ∧ a≠b)

theorem fourth_unique {α : Type} (a b c d e : α)
    (hd : DoubleRow a b c d) (he : DoubleRow a b c e) : d=e := by
  unfold DoubleRow at hd he
  rcases hd with hd|hd|hd <;> rcases he with he|he|he <;> grind

theorem fixed_fiber {α : Type} (A B C D : α → Prop) (a b c : α)
    (ha : A a) (hb : B b) (hc : C c)
    (h : ∀ a', A a' → ∀ b', B b' → ∀ c', C c' → ∀ d', D d' → DoubleRow a' b' c' d') :
    ∀ d e, D d → D e → d=e := by
  intro d e hd he
  exact fourth_unique a b c d e (h a ha b hb c hc d hd) (h a ha b hb c hc e he)

-- If every Cartesian choice has two double rows, two rows are always double.
theorem two_always {α β γ : Type} [Nonempty α] [Nonempty β] [Nonempty γ]
    (P : α → Prop) (Q : β → Prop) (R : γ → Prop)
    (h : ∀ a b c, (P a ∧ Q b) ∨ (P a ∧ R c) ∨ (Q b ∧ R c)) :
    ((∀ a, P a) ∧ (∀ b, Q b)) ∨ ((∀ a, P a) ∧ (∀ c, R c)) ∨
    ((∀ b, Q b) ∧ (∀ c, R c)) := by
  classical
  by_cases hp : ∀ a, P a
  · by_cases hq : ∀ b, Q b
    · exact Or.inl ⟨hp,hq⟩
    · right; left; refine ⟨hp,?_⟩
      obtain ⟨b,hb⟩ := Classical.not_forall.mp hq
      obtain ⟨a⟩ := (inferInstance : Nonempty α)
      intro c
      rcases h a b c with h₁|h₂|h₃
      · exact False.elim (hb h₁.2)
      · exact h₂.2
      · exact h₃.2
  · obtain ⟨a,ha⟩ := Classical.not_forall.mp hp
    right; right
    refine ⟨?_,?_⟩
    · obtain ⟨c⟩ := (inferInstance : Nonempty γ)
      intro b
      rcases h a b c with h₁|h₂|h₃
      · exact h₁.2
      · exact False.elim (ha h₂.1)
      · exact h₃.1
    · obtain ⟨b⟩ := (inferInstance : Nonempty β)
      intro c
      rcases h a b c with h₁|h₂|h₃
      · exact False.elim (ha h₁.1)
      · exact h₂.2
      · exact h₃.2

-- Single bit lane of the exact 64-bit F5 elimination adder.
def xorB (a b : Bool) : Bool := a != b
def bit (x i : Nat) : Bool := x / 2^i % 2 == 1
def val (x : Bool) : Nat := if x then 1 else 0
def add5Lane (a b : Nat) : Nat :=
  let a0 := bit a 0; let a1 := bit a 1; let a2 := bit a 2
  let b0 := bit b 0; let b1 := bit b 1; let b2 := bit b 2
  let s0 := xorB a0 b0; let c0 := a0 && b0
  let s1 := xorB (xorB a1 b1) c0
  let c1 := (a1 && b1) || (c0 && xorB a1 b1)
  let s2 := xorB (xorB a2 b2) c1
  let s3 := (a2 && b2) || (c1 && xorB a2 b2)
  let f := s3 || (s2 && (s1 || s0))
  let t0 := xorB s0 f; let h0 := s0 && f
  let t1 := xorB (xorB s1 f) h0
  let h1 := (s1 && f) || (h0 && xorB s1 f)
  val t0 + 2*val t1 + 4*val (xorB s2 h1)

theorem bitplane_add : ∀ a b : Fin 5, add5Lane a.val b.val = (a.val+b.val)%5 := by decide

-- The rank-three normal form has nonparallel projected double-row differences.
def coord (x k : Nat) : Nat := x / 5^k % 5
def diff (x y : Nat) : Nat := (List.range 3).foldl (fun s i => s + ((coord x i + 5 - coord y i)%5)*5^i) 0
def scale (x k : Nat) : Nat := (List.range 3).foldl (fun s i => s + (coord x i*k%5)*5^i) 0

theorem old_directions_nonparallel :
    diff 23 17 ≠ 0 ∧ diff 80 55 ≠ 0 ∧
    (List.range 5).all (fun k => scale (diff 23 17) k != diff 80 55) = true := by decide

#print axioms fourth_unique
#print axioms fixed_fiber
#print axioms two_always
#print axioms bitplane_add
#print axioms old_directions_nonparallel
end Bridge104
