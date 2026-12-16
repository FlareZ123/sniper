import WheelAgent11

namespace WheelExactAgent65

-- Actual W4: x is hub, a,b,c,d are cyclic rim coordinates.
-- This is exactly the eight edge inequalities, no further constraint.
def Proper {q : Nat} (x a b c d : Fin q) : Prop :=
  (a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ a) ∧
  (x ≠ a ∧ x ≠ b ∧ x ≠ c ∧ x ≠ d)

-- Strategies have exactly the visible ordered neighbor coordinates as input.
-- No functions see the vertex's own color.
def Wins (q : Nat) : Prop :=
  ∃ (hub : Fin q → Fin q → Fin q → Fin q → Fin q)
    (f1 f2 f3 f4 : Fin q → Fin q → Fin q → Fin q),
    ∀ x a b c d : Fin q, Proper x a b c d →
      hub a b c d = x ∨ f1 x b d = a ∨ f2 x a c = b ∨
      f3 x b d = c ∨ f4 x a c = d

-- A palette injection and partial inverse with an arbitrary in-palette
-- fallback (needed only if the larger strategy guesses outside the subset).
def emb {m n : Nat} (hmn : m ≤ n) (x : Fin m) : Fin n :=
  ⟨x.val, Nat.lt_of_lt_of_le x.isLt hmn⟩

def unemb {m n : Nat} (hm : 0 < m) (x : Fin n) : Fin m :=
  if h : x.val < m then ⟨x.val,h⟩ else ⟨0,hm⟩

theorem emb_injective {m n : Nat} (hmn : m ≤ n) {x y : Fin m}
    (h : emb hmn x = emb hmn y) : x = y := by
  apply Fin.ext
  exact congrArg (fun z : Fin n => z.val) h

theorem emb_ne {m n : Nat} (hmn : m ≤ n) {x y : Fin m}
    (h : x ≠ y) : emb hmn x ≠ emb hmn y :=
  fun e => h (emb_injective hmn e)

theorem unemb_emb {m n : Nat} (hm : 0 < m) (hmn : m ≤ n) (x : Fin m) :
    unemb hm (emb hmn x) = x := by
  unfold unemb emb
  simp [x.isLt]

-- Any deterministic strategy on n colors restricts to m positive colors.
-- The disjunction of local successes is preserved under the partial inverse.
theorem palette_restriction {m n : Nat} (hm : 0 < m) (hmn : m ≤ n)
    (hn : Wins n) : Wins m := by
  obtain ⟨hub,f1,f2,f3,f4,win⟩ := hn
  let E := emb hmn
  let D := unemb (n := n) hm
  refine ⟨fun a b c d => D (hub (E a) (E b) (E c) (E d)),
    fun x b d => D (f1 (E x) (E b) (E d)),
    fun x a c => D (f2 (E x) (E a) (E c)),
    fun x b d => D (f3 (E x) (E b) (E d)),
    fun x a c => D (f4 (E x) (E a) (E c)), ?_⟩
  intro x a b c d hp
  obtain ⟨⟨hab,hbc,hcd,hda⟩,⟨hxa,hxb,hxc,hxd⟩⟩ := hp
  have hproper : Proper (E x) (E a) (E b) (E c) (E d) :=
    ⟨⟨emb_ne hmn hab,emb_ne hmn hbc,emb_ne hmn hcd,emb_ne hmn hda⟩,
     ⟨emb_ne hmn hxa,emb_ne hmn hxb,emb_ne hmn hxc,emb_ne hmn hxd⟩⟩
  rcases win (E x) (E a) (E b) (E c) (E d) hproper with h|h|h|h|h
  · left; exact (congrArg D h).trans (unemb_emb hm hmn x)
  · right; left; exact (congrArg D h).trans (unemb_emb hm hmn a)
  · right; right; left; exact (congrArg D h).trans (unemb_emb hm hmn b)
  · right; right; right; left; exact (congrArg D h).trans (unemb_emb hm hmn c)
  · right; right; right; right; exact (congrArg D h).trans (unemb_emb hm hmn d)

-- Independently formulated interface; the two original theorems are
-- connected without strengthening the properness hypothesis or weakening
-- the local domain of the arbitrary strategies.
theorem wins_seven : Wins 7 := by
  refine ⟨WheelAgent11.hubGuess, WheelAgent11.rimGuess 0,
    WheelAgent11.rimGuess 1, WheelAgent11.rimGuess 2,
    WheelAgent11.rimGuess 3, ?_⟩
  intro x a b c d hp
  rcases WheelAgent11.full_winning x a b c d hp with h|h
  · exact Or.inr h
  · exact Or.inl h

theorem not_wins_eight : ¬ Wins 8 := by
  rintro ⟨hub,f1,f2,f3,f4,win⟩
  exact WheelUpperAgent11.no_eight hub f1 f2 f3 f4 win

theorem exact_maximum : Wins 7 ∧ ∀ q : Nat, 7 < q → ¬ Wins q := by
  refine ⟨wins_seven, ?_⟩
  intro q hq hwin
  exact not_wins_eight (palette_restriction (by decide : 0 < 8) hq hwin)

theorem positive_palette_classification (q : Nat) (hq : 0 < q) :
    Wins q ↔ q ≤ 7 := by
  constructor
  · intro hwin
    by_cases hle : q ≤ 7
    · exact hle
    · exact False.elim (exact_maximum.2 q (by omega) hwin)
  · intro hle
    exact palette_restriction hq hle wins_seven

#print axioms palette_restriction
#print axioms wins_seven
#print axioms not_wins_eight
#print axioms exact_maximum
#print axioms positive_palette_classification

end WheelExactAgent65
