import Std

namespace GapTransfer

abbrev Word := List Bool

/-- `false` is a, `true` is b. Carry an initial run into the first gap. -/
def encode (r : Nat) : Word → List Nat × Nat
  | [] => ([], r)
  | false :: w => encode (r+1) w
  | true :: w => let x := encode 0 w; (r :: x.1, x.2)

def decode (gs : List Nat) (j : Nat) : Word :=
  gs.flatMap (fun g => List.replicate g false ++ [true]) ++ List.replicate j false

theorem decode_encode (r : Nat) (w : Word) :
    decode (encode r w).1 (encode r w).2 = List.replicate r false ++ w := by
  induction w generalizing r with
  | nil => simp [encode, decode]
  | cons h w ih =>
    cases h with
    | false =>
      simpa [encode, List.replicate_succ', List.append_assoc] using ih (r+1)
    | true =>
      simp only [encode, decode, List.flatMap_cons, List.append_assoc]
      have h := ih 0
      simp only [decode, List.replicate_zero, List.nil_append] at h
      rw [h]
      rfl

theorem encode_append (r : Nat) (u v : Word) :
    encode r (u ++ v) =
      let x := encode r u
      let y := encode x.2 v
      (x.1 ++ y.1, y.2) := by
  induction u generalizing r with
  | nil => simp [encode]
  | cons h u ih =>
    cases h with
    | false => simpa [encode] using ih (r+1)
    | true =>
      simp only [List.cons_append, encode]
      rw [ih 0]

theorem encode_counts (r : Nat) (w : Word) :
    (encode r w).1.length = w.count true ∧
    (encode r w).1.sum + (encode r w).2 = r + w.count false := by
  induction w generalizing r with
  | nil => simp [encode]
  | cons h w ih =>
    cases h with
    | false =>
      simp only [encode, List.count_cons_self, List.count_cons_of_ne (by decide : false ≠ true)]
      have h := ih (r+1)
      constructor
      · exact h.1
      · omega
    | true =>
      simp only [encode, List.length_cons, List.sum_cons, List.count_cons_self,
        List.count_cons_of_ne (by decide : true ≠ false)]
      have h := ih 0
      constructor <;> omega

/-- A fixed initial carry and the terminal run remove all ambiguity in gap encoding. -/
theorem encode_injective (r : Nat) {u v : Word} (h : encode r u = encode r v) : u = v := by
  have hu := decode_encode r u
  have hv := decode_encode r v
  rw [h] at hu
  rw [hv] at hu
  exact List.append_cancel_left hu.symm

/-- The exact UD property, stated for arbitrary finite lists of literal words. -/
def UD (C : Word → Prop) : Prop :=
  ∀ xs ys : List Word, (∀ x ∈ xs, C x) → (∀ y ∈ ys, C y) →
    xs.flatten = ys.flatten → xs = ys

abbrev Macro := Nat × Word

def expand (A : Word) (ms : List Macro) : List Word :=
  ms.flatMap (fun d => List.replicate d.1 A ++ [d.2])

/-- Recover unary-block lengths and their following non-unary word. -/
def regroup (A : Word) (k : Nat) : List Word → List Macro
  | [] => []
  | c :: cs => if c = A then regroup A (k+1) cs else (k,c) :: regroup A 0 cs

theorem regroup_replicate (A c : Word) (h : c ≠ A) (cs : List Word) (k n : Nat) :
    regroup A k (List.replicate n A ++ c :: cs) = (k+n,c) :: regroup A 0 cs := by
  induction n generalizing k with
  | zero => simp [regroup, h]
  | succ n ih =>
    simp [List.replicate_succ, regroup, ih]
    omega

theorem regroup_expand (A : Word) (ms : List Macro) (h : ∀ d ∈ ms, d.2 ≠ A) :
    regroup A 0 (expand A ms) = ms := by
  induction ms with
  | nil => rfl
  | cons d ms ih =>
    have hd := h d (by simp)
    have hs : ∀ e ∈ ms, e.2 ≠ A := fun e he => h e (by simp [he])
    simp only [expand, List.flatMap_cons, List.append_assoc, List.singleton_append]
    rw [regroup_replicate A d.2 hd _ 0 d.1]
    simp only [Nat.zero_add, Prod.eta]
    exact congrArg (List.cons d) (ih hs)

theorem expand_mem (C : Word → Prop) (A : Word) (hA : C A) (ms : List Macro)
    (h : ∀ d ∈ ms, C d.2) : ∀ x ∈ expand A ms, C x := by
  intro x hx
  simp only [expand, List.mem_flatMap, List.mem_append, List.mem_replicate,
    List.mem_singleton] at hx
  rcases hx with ⟨d,hd,hd'⟩
  rcases hd' with ⟨_,rfl⟩ | rfl
  · exact hA
  · exact h d hd

theorem macro_UD (C : Word → Prop) (A : Word) (hA : C A) (hC : UD C)
    (ms ns : List Macro)
    (hm : ∀ d ∈ ms, C d.2 ∧ d.2 ≠ A)
    (hn : ∀ d ∈ ns, C d.2 ∧ d.2 ≠ A)
    (h : (expand A ms).flatten = (expand A ns).flatten) : ms = ns := by
  have he := hC (expand A ms) (expand A ns)
    (expand_mem C A hA ms fun d hd => (hm d hd).1)
    (expand_mem C A hA ns fun d hd => (hn d hd).1) h
  have h1 := regroup_expand A ms (fun d hd => (hm d hd).2)
  have h2 := regroup_expand A ns (fun d hd => (hn d hd).2)
  rw [he, h2] at h1
  exact h1.symm

/-- Exact injectivity of the carried-gap data for macro-word concatenations. -/
theorem macro_gap_UD (C : Word → Prop) (A : Word) (hA : C A) (hC : UD C)
    (ms ns : List Macro)
    (hm : ∀ d ∈ ms, C d.2 ∧ d.2 ≠ A)
    (hn : ∀ d ∈ ns, C d.2 ∧ d.2 ≠ A)
    (r : Nat)
    (h : encode r (expand A ms).flatten = encode r (expand A ns).flatten) : ms = ns :=
  macro_UD C A hA hC ms ns hm hn (encode_injective r h)

/-- A two-state exact cofactor version of the row-aligned rank-one update. -/
theorem adj_row_aligned (a b k : Int) :
    a * ((1+k*b) - k*b) + b * ((1+k*a) - k*a) = a+b := by grind

/-- A two-state cofactor cancellation for arbitrary rank-one update, as in the
    general adjugate identity with the row of the update on the left. -/
theorem adj_column_aligned (a b u v : Int) :
    a * ((1+v*b)-u*b) + b * ((1+u*a)-v*a) = a+b := by grind

#print axioms decode_encode
#print axioms encode_append
#print axioms encode_counts
#print axioms encode_injective
#print axioms regroup_replicate
#print axioms regroup_expand
#print axioms expand_mem
#print axioms macro_UD
#print axioms macro_gap_UD
#print axioms adj_row_aligned
#print axioms adj_column_aligned
end GapTransfer
