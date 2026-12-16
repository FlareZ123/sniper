import Std

namespace CompressedResidual104

abbrev Series := Int → Int → Int
abbrev Shifts := List (Nat × Nat)

def support (f : Series) : Prop := ∀ a b, a < 0 ∨ b < 0 → f a b = 0

def conv : Shifts → Series → Series
  | [], _, _, _ => 0
  | (i,j)::ts, f, a, b => f (a-(i:Int)) (b-(j:Int)) + conv ts f a b

def z (f : Series) : Series := fun a b => f (a-1) b + f a (b-1)

theorem conv_add (ts : Shifts) (f g : Series) (a b : Int) :
    conv ts (fun i j => f i j + g i j) a b = conv ts f a b + conv ts g a b := by
  induction ts with
  | nil => simp [conv]
  | cons t ts ih =>
    rcases t with ⟨i,j⟩
    simp only [conv, ih]
    omega

theorem conv_sub (ts : Shifts) (f g : Series) (a b : Int) :
    conv ts (fun i j => f i j - g i j) a b = conv ts f a b - conv ts g a b := by
  induction ts with
  | nil => simp [conv]
  | cons t ts ih =>
    rcases t with ⟨i,j⟩
    simp only [conv, ih]
    omega

theorem conv_z (ts : Shifts) (f : Series) (a b : Int) :
    conv ts (z f) a b = z (conv ts f) a b := by
  induction ts generalizing a b with
  | nil => simp [conv,z]
  | cons t ts ih =>
    rcases t with ⟨i,j⟩
    simp only [conv, z, ih]
    have h1 : a - ↑i - 1 = a - 1 - ↑i := by omega
    have h2 : b - ↑j - 1 = b - 1 - ↑j := by omega
    rw [h1,h2]
    omega

theorem conv_support (ts : Shifts) (f : Series) (hf : support f) : support (conv ts f) := by
  intro a b hab
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    rcases t with ⟨i,j⟩
    have hs : a - ↑i < 0 ∨ b - ↑j < 0 := by omega
    simp only [conv, hf _ _ hs, ih, Int.zero_add]

theorem conv_nonneg_at (ts : Shifts) (f : Series) (a b : Int)
    (h : ∀ t ∈ ts, 0 ≤ f (a-(t.1:Int)) (b-(t.2:Int))) : 0 ≤ conv ts f a b := by
  induction ts with
  | nil => simp [conv]
  | cons t ts ih =>
    rcases t with ⟨i,j⟩
    simp only [conv]
    apply Int.add_nonneg
    · exact h (i,j) (by simp)
    · exact ih (fun t ht => h t (by simp [ht]))

theorem graded_nonnegative (ts : Shifts) (f g : Series)
    (ht : ∀ t ∈ ts, 0 < t.1+t.2) (hf : support f)
    (hg : ∀ a b, 0 ≤ g a b)
    (rec : ∀ a b, f a b = g a b + conv ts f a b) : ∀ a b, 0 ≤ f a b := by
  have hn : ∀ n : Nat, ∀ a b : Int, 0 ≤ a → 0 ≤ b → a.toNat+b.toNat=n → 0 ≤ f a b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro a b ha hb hn
      rw [rec]
      apply Int.add_nonneg (hg _ _)
      apply conv_nonneg_at
      intro t hmem
      rcases t with ⟨i,j⟩
      let x : Int := a-↑i
      let y : Int := b-↑j
      change 0 ≤ f x y
      by_cases hx : 0 ≤ x
      · by_cases hy : 0 ≤ y
        · have hp := ht (i,j) hmem
          have hlt : x.toNat+y.toNat < n := by dsimp [x,y] at *; omega
          exact ih _ hlt x y hx hy rfl
        · simp [hf x y (by omega)]
      · simp [hf x y (by omega)]
  intro a b
  by_cases ha : 0 ≤ a
  · by_cases hb : 0 ≤ b
    · exact hn _ a b ha hb rfl
    · simp [hf a b (by omega)]
  · simp [hf a b (by omega)]

theorem z_unique_zero (f : Series) (hf : support f) (rec : ∀ a b, f a b = z f a b) :
    ∀ a b, f a b = 0 := by
  have pos : ∀ a b, 0 ≤ f a b := graded_nonnegative [(1,0),(0,1)] f (fun _ _ => 0)
    (by simp) hf (by simp) (by intro a b; simpa [conv,z] using rec a b)
  have hneg : support (fun a b => -f a b) := by intro a b hab; simp [hf a b hab]
  have neg : ∀ a b, 0 ≤ -f a b := graded_nonnegative [(1,0),(0,1)] (fun a b => -f a b) (fun _ _ => 0)
    (by simp) hneg (by simp) (by intro a b; simp [conv]; have h := rec a b; unfold z at h; omega)
  intro a b
  have p := pos a b
  have q := neg a b
  omega

-- All premises are coefficient identities. The handwritten compressed-trie
-- argument supplies `forest`; the stock recurrences are definitions.
theorem lift (ts : Shifts) (F P N L S D E one : Series)
    (ht : ∀ t ∈ ts, 0 < t.1+t.2)
    (forest : ∀ a b, F a b + N a b = P a b + z N a b + conv ts F a b - L a b)
    (source : ∀ a b, S a b = one a b - F a b + z S a b)
    (base : ∀ a b, D a b = one a b - P a b - conv ts one a b + z D a b)
    (holes : ∀ a b, E a b = L a b + z E a b)
    (hS : support S) (hD : support D) (hN : support N) (hE : support E)
    (hDpos : ∀ a b, 0 ≤ D a b) (hNpos : ∀ a b, 0 ≤ N a b)
    (hLpos : ∀ a b, 0 ≤ L a b) : ∀ a b, 0 ≤ S a b := by
  let H : Series := fun a b => S a b - conv ts S a b - D a b - N a b - E a b
  have hCS := conv_support ts S hS
  have hH : support H := by
    intro a b hab
    simp [H,hS a b hab,hCS a b hab,hD a b hab,hN a b hab,hE a b hab]
  have hfix : ∀ a b, H a b = z H a b := by
    intro a b
    have hc : conv ts S a b = conv ts one a b - conv ts F a b + z (conv ts S) a b := by
      have heq : S = fun a b => one a b - F a b + z S a b := by
        funext a b; exact source a b
      calc
        conv ts S a b = conv ts (fun a b => one a b - F a b + z S a b) a b := congrArg (fun f => conv ts f a b) heq
        _ = _ := by rw [conv_add,conv_sub,conv_z]
    have hf := forest a b
    have hs := source a b
    have hd := base a b
    have he := holes a b
    simp only [H,z] at *
    omega
  have hzero := z_unique_zero H hH hfix
  have hEpos : ∀ a b, 0 ≤ E a b := graded_nonnegative [(1,0),(0,1)] E L
    (by simp) hE hLpos (by intro a b; simpa [conv,z] using holes a b)
  apply graded_nonnegative ts S (fun a b => D a b+N a b+E a b) ht hS
  · intro a b
    exact Int.add_nonneg (Int.add_nonneg (hDpos a b) (hNpos a b)) (hEpos a b)
  · intro a b
    have hz := hzero a b
    dsimp [H] at hz
    omega

#print axioms conv_add
#print axioms conv_sub
#print axioms conv_z
#print axioms conv_support
#print axioms graded_nonnegative
#print axioms z_unique_zero
#print axioms lift
end CompressedResidual104
