import Std

namespace JandhyalaStrip18

/-- A partition of total n with h positive rows, in prefix-sum encoding. -/
structure Shape (h n : Nat) (p : Nat → Nat) : Prop where
  zero : p 0 = 0
  last : p h = n
  inc : ∀ r, r < h → p r < p (r+1)
  conc : ∀ r, r+2 ≤ h → p r + p (r+2) ≤ 2*p (r+1)

/-- Unordered content selection encoded as a subsequence (all submultisets). -/
inductive Pick : List Nat → List Nat → Prop where
  | nil : Pick [] []
  | skip {a ys xs} : Pick ys xs → Pick ys (a::xs)
  | take {a ys xs} : Pick ys xs → Pick (a::ys) (a::xs)

theorem pick_self : ∀ xs, Pick xs xs := by
  intro xs
  induction xs with
  | nil => exact .nil
  | cons a xs ih => exact .take ih

theorem pick_empty : ∀ xs, Pick [] xs := by
  intro xs
  induction xs with
  | nil => exact .nil
  | cons a xs ih => exact .skip ih

/-- Equivalent to sorted-content dominance of the given partition, when p is
    the shape prefix; selecting a largest-r submultiset gives the converse. -/
def Bounds (p : Nat → Nat) (xs : List Nat) : Prop :=
  ∀ ys, Pick ys xs → ys.sum ≤ p ys.length

/-- Remove the highest label k from the bottom upward in horizontal-strip
    capacities. The remaining shape prefix is this exact formula. -/
def remove (p : Nat → Nat) (k r : Nat) : Nat := min (p r) (p (r+1)-k)

/-- Interlacing rows: parent r >= child r >= parent (r+1), 0-based. -/
def Interlaces (h : Nat) (p q : Nat → Nat) : Prop :=
  ∀ r, r < h →
    p (r+1)-p r ≥ q (r+1)-q r ∧ q (r+1)-q r ≥ p (r+2)-p (r+1)

theorem remove_interlaces {h n k : Nat} {p : Nat → Nat}
    (hp : Shape (h+1) n p) (hk : k ≤ p 1) : Interlaces h p (remove p k) := by
  intro r hr
  have pmon : ∀ a b, a ≤ b → b ≤ h+1 → p a ≤ p b := by
    intro a b hab hb
    induction b with
    | zero =>
      have ha : a = 0 := by omega
      simp [ha]
    | succ b ih =>
      by_cases he : a = b+1
      · simp [he]
      · have h' := ih (by omega) (by omega)
        have h'' := hp.inc b (by omega)
        omega
  have hk1 := pmon 1 (r+1) (by omega) (by omega)
  have hk2 := pmon 1 (r+2) (by omega) (by omega)
  have h01 := hp.inc r (by omega)
  have h12 := hp.inc (r+1) (by omega)
  have he : r+1+1 = r+2 := by omega
  rw [he] at h12
  have hconc := hp.conc r (by omega)
  unfold remove
  rw [he]
  omega

/-- One complete greedy removal step, including dominance of every residual
    content selection and the exact new number of positive rows. -/
theorem remove_step {k : Nat} {xs : List Nat} {p : Nat → Nat}
    (hp : Shape (xs.length+1) (k+xs.sum) p) (hb : Bounds p (k::xs)) :
    Shape xs.length xs.sum (remove p k) ∧
    Interlaces xs.length p (remove p k) ∧ Bounds (remove p k) xs := by
  have hk : k ≤ p 1 := by
    have H := hb [k] (.take (pick_empty xs))
    simpa using H
  have hi := remove_interlaces hp hk
  refine ⟨?_, hi, ?_⟩
  · constructor
    · simp [remove, hp.zero]
    · have hrest := hb xs (.skip (pick_self xs))
      have hn := hp.last
      unfold remove
      rw [hn]
      omega
    · intro r hr
      have H := hi r hr
      have hnext := hp.inc (r+1) (by omega)
      have he : r+1+1 = r+2 := by omega
      rw [he] at hnext
      omega
    · intro r hr
      have H := hi r (by omega)
      have H' := hi (r+1) (by omega)
      have he : r+1+1 = r+2 := by omega
      rw [he] at H'
      have H0 := hp.inc (r+1) (by omega)
      rw [he] at H0
      have Q0 : remove p k r ≤ remove p k (r+1) := by
        have H2 : p (r+2)-p (r+1) > 0 := by omega
        omega
      have Q1 : remove p k (r+1) ≤ remove p k (r+2) := by
        have H1 := hp.inc (r+2) (by omega)
        have he' : r+2+1 = r+1+2 := by omega
        rw [he'] at H1
        omega
      omega
  · intro ys hy
    have h1 := hb ys (.skip hy)
    have h2 := hb (k::ys) (.take hy)
    simp only [List.sum_cons, List.length_cons] at h2
    unfold remove
    omega

/-- A chain of nested shapes obtained by successively removing entire labels,
    from highest to lowest. Shape constraints include exact height and total;
    interlacing is the horizontal-strip condition. The content list is in
    decreasing label order, not decreasing size order. -/
inductive StripChain : List Nat → (Nat → Nat) → Prop where
  | nil {p : Nat → Nat} : Shape 0 0 p → StripChain [] p
  | cons {k : Nat} {xs : List Nat} {p q : Nat → Nat} :
      Shape (xs.length+1) (k+xs.sum) p → Shape xs.length xs.sum q →
      Interlaces xs.length p q → StripChain xs q → StripChain (k::xs) p

/-- All orders, no finite search. Proves existence of the actual nested
    horizontal-strip realization from the full subset dominance inequalities. -/
theorem strip_chain_of_bounds (xs : List Nat) (p : Nat → Nat)
    (hp : Shape xs.length xs.sum p) (hb : Bounds p xs) : StripChain xs p := by
  induction xs generalizing p with
  | nil => exact .nil hp
  | cons k xs ih =>
    have hp' : Shape (xs.length+1) (k+xs.sum) p := by simpa using hp
    obtain ⟨hq, hi, hqb⟩ := remove_step hp' hb
    exact .cons hp' hq hi (ih (remove p k) hq hqb)

#print axioms remove_interlaces
#print axioms remove_step
#print axioms strip_chain_of_bounds

end JandhyalaStrip18
