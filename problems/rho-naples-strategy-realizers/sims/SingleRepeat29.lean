import Std

namespace SingleRepeat29

/-- Parent links in the reverse insertion tree point to smaller sites.
    The never-requested site f is the initial successful boundary. -/
inductive Chain (parent : Nat → Nat) (f : Nat) : Nat → List Nat → Prop where
  | start : Chain parent f f []
  | extend {x y : Nat} {xs : List Nat} (h : parent x = y) (hlt : y < x)
      (tail : Chain parent f y xs) : Chain parent f x (x :: xs)

theorem chain_end_ge {parent : Nat → Nat} {f x : Nat} {xs : List Nat}
    (h : Chain parent f x xs) : f ≤ x := by
  induction h with
  | start => omega
  | extend _ hlt _ ih => omega

theorem chain_unique {parent : Nat → Nat} {f x : Nat} {xs ys : List Nat}
    (hx : Chain parent f x xs) (hy : Chain parent f x ys) : xs = ys := by
  induction hx generalizing ys with
  | start =>
    cases hy with
    | start => rfl
    | extend hp hlt tail =>
      have h := chain_end_ge tail
      omega
  | extend hp hlt tail ih =>
    cases hy with
    | start =>
      have h := chain_end_ge tail
      omega
    | extend hp' hlt' tail' =>
      have h := hp.symm.trans hp'
      subst h
      rw [ih tail']

theorem chain_mem_le {parent : Nat → Nat} {f x : Nat} {xs : List Nat}
    (h : Chain parent f x xs) : ∀ a ∈ xs, a ≤ x := by
  induction h with
  | start => simp
  | extend hp hlt tail ih =>
    intro a ha
    rw [List.mem_cons] at ha
    rcases ha with h | h
    · omega
    · have h' := ih a h
      omega

/-- A boundary-advancing choice can be made only when its unique left
    predecessor is the current boundary.  Events not extending it do
    not change the boundary. -/
def advance (parent : Nat → Nat) (b x : Nat) (allowed : Bool) : Nat :=
  if allowed && decide (parent x = b ∧ b < x) then x else b

def run (parent : Nat → Nat) (b : Nat) : List (Nat × Bool) → Nat
  | [] => b
  | (x,a) :: es => run parent (advance parent b x a) es

theorem run_has_chain {parent : Nat → Nat} {f b : Nat} {xs : List Nat}
    (hb : Chain parent f b xs) (es : List (Nat × Bool)) :
    ∃ ys, Chain parent f (run parent b es) ys := by
  induction es generalizing b xs with
  | nil => exact ⟨xs, hb⟩
  | cons e es ih =>
    rcases e with ⟨x,a⟩
    unfold run advance
    split
    · rename_i h
      have he := (Bool.and_eq_true_iff.mp h).2
      have hh := of_decide_eq_true he
      exact ih (.extend hh.1 hh.2 hb)
    · exact ih hb

/-- The selected chain uses only allowed events, plus the chain already
    present at the starting boundary. -/
theorem run_selected_chain {parent : Nat → Nat} {f b : Nat} {xs : List Nat}
    (hb : Chain parent f b xs) (es : List (Nat × Bool)) :
    ∃ ys, Chain parent f (run parent b es) ys ∧
      ∀ z ∈ ys, z ∈ xs ∨ (z,true) ∈ es := by
  induction es generalizing b xs with
  | nil => exact ⟨xs, hb, fun z hz => Or.inl hz⟩
  | cons e es ih =>
    rcases e with ⟨x,a⟩
    unfold run advance
    split
    · rename_i h
      obtain ⟨ha, he⟩ := Bool.and_eq_true_iff.mp h
      have hh := of_decide_eq_true he
      obtain ⟨ys, hy, hz⟩ := ih (.extend hh.1 hh.2 hb)
      refine ⟨ys,hy,?_⟩
      intro z hm
      rcases hz z hm with hm' | hm'
      · rw [List.mem_cons] at hm'
        rcases hm' with heq | hm'
        · subst z; subst a; exact Or.inr (by simp)
        · exact Or.inl hm'
      · exact Or.inr (List.mem_cons_of_mem _ hm')
    · obtain ⟨ys,hy,hz⟩ := ih hb
      refine ⟨ys,hy,?_⟩
      intro z hm
      rcases hz z hm with h | h
      · exact Or.inl h
      · exact Or.inr (List.mem_cons_of_mem _ h)

/-- If the left predecessor is below the target, and x reaches it,
    every other vertex of the selected chain lies strictly below it. -/
theorem first_crossing {parent : Nat → Nat} {f x target : Nat} {xs : List Nat}
    (hx : Chain parent f x xs) (hf : f < target)
    (hcross : target ≤ x) (hpred : parent x < target) :
    ∃ rest, xs = x :: rest ∧ ∀ z ∈ rest, z < target := by
  cases hx with
  | start => omega
  | extend hp hlt tail =>
    refine ⟨_, rfl, ?_⟩
    intro z hz
    have h := chain_mem_le tail z hz
    omega

/-- The extension at a cut-crossing endpoint is indispensable: any
    successful subchain supported inside the first-crossing chain has
    that endpoint and therefore is the identical chain. -/
theorem crossing_chain_minimal {parent : Nat → Nat} {f x y target : Nat}
    {xs ys : List Nat} (hx : Chain parent f x xs) (hy : Chain parent f y ys)
    (hf : f < target) (hcross : target ≤ x) (hpred : parent x < target)
    (hycross : target ≤ y) (hsub : ∀ z ∈ ys, z ∈ xs) : xs = ys := by
  obtain ⟨rest, he, hr⟩ := first_crossing hx hf hcross hpred
  have hym : y ∈ ys := by
    cases hy with
    | start => omega
    | extend _ _ _ => simp
  have hyx : y ∈ xs := hsub y hym
  rw [he, List.mem_cons] at hyx
  rcases hyx with h | h
  · subst y
    exact chain_unique hx hy
  · have hh := hr y h
    omega

/-- The two largest suffix path-count bounds after one insertion. -/
theorem fib_top_update (a b w1 w2 : Nat) (h1 : w1 ≤ a) (h2 : w2 ≤ a)
    (hs : w1+w2 ≤ a+b) :
    w1+w2 ≤ a+b ∧ (w1+w2)+w1 ≤ (a+b)+a ∧
      (w1+w2)+w2 ≤ (a+b)+a := by omega

#print axioms chain_unique
#print axioms chain_mem_le
#print axioms run_has_chain
#print axioms run_selected_chain
#print axioms first_crossing
#print axioms crossing_chain_minimal
#print axioms fib_top_update

end SingleRepeat29
