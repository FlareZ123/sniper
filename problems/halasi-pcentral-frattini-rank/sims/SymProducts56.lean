import Std

namespace SymProducts56
set_option linter.unusedSectionVars false

variable {V : Type} [Zero V]
abbrev Op (V : Type) := V → V

def evaluate (fs : List (Op V)) (x : V) : V := fs.foldr (fun f y => f y) x

def inKernel (S : Op V → Prop) (k : Nat) (x : V) : Prop :=
  ∀ fs : List (Op V), fs.length = k → (∀ f ∈ fs, S f) → evaluate fs x = 0

def symmetricAt (A : Op V → Prop) (k : Nat) : Prop :=
  ∀ fs gs : List (Op V), fs.length = k → (∀ f ∈ fs, A f) →
    fs.Perm gs → ∀ x : V, evaluate fs x = evaluate gs x

theorem eval_append (fs gs : List (Op V)) (x : V) :
    evaluate (fs ++ gs) x = evaluate fs (evaluate gs x) := by
  simp [evaluate, List.foldr_append]

def cut (S : Op V → Prop) (k : Nat) (x : V) (f : Op V) : Prop :=
  S f ∧ inKernel S k (f x)

theorem kernel_nested {S T : Op V → Prop} (hle : ∀ f, T f → S f)
    {k : Nat} {x : V} (hx : inKernel S k x) : inKernel T k x := by
  intro fs hlen hfs
  exact hx fs hlen (fun f hf => hle f (hfs f hf))

-- If all (k+1)-fold products are symmetric, all S-images of the cut vector
-- enter the common k-fold kernel of the cut subspace, for k > 0.
theorem cut_image_kernel {A S : Op V → Prop} {k : Nat}
    (hk : k > 0) (hAS : ∀ f, S f → A f)
    (hsym : symmetricAt A (k+1)) (x : V) {a : Op V} (ha : S a) :
    inKernel (cut S k x) k (a x) := by
  intro fs hlen hfs
  cases fs with
  | nil => simp at hlen; omega
  | cons b bs =>
    have hb := hfs b (by simp)
    have hall : ∀ f ∈ (b :: bs) ++ [a], A f := by
      intro f hf
      simp only [List.mem_append, List.mem_singleton] at hf
      rcases hf with hf | rfl
      · exact hAS f (hfs f hf).1
      · exact hAS f ha
    have hlen' : ((b :: bs) ++ [a]).length = k+1 := by simp at hlen ⊢; omega
    have hp : ((b :: bs) ++ [a]).Perm ((bs ++ [a]) ++ [b]) := by
      simpa using (List.perm_append_singleton b (bs ++ [a])).symm
    have he := hsym _ _ hlen' hall hp x
    rw [eval_append] at he
    rw [eval_append] at he
    change evaluate (b :: bs) (a x) = evaluate (bs ++ [a]) (b x) at he
    rw [he]
    apply hb.2
    · simp at hlen ⊢; omega
    · intro f hf
      simp only [List.mem_append, List.mem_singleton] at hf
      rcases hf with hf | rfl
      · exact (hfs f (by simp [hf])).1
      · exact ha

-- A nonzero (k+1)-word supplies a vector for which the cut is proper.
theorem nonzero_word_cut_proper {S : Op V → Prop} {k : Nat}
    (fs : List (Op V)) (hlen : fs.length = k+1) (hfs : ∀ f ∈ fs, S f)
    (x : V) (hnz : evaluate fs x ≠ 0) :
    ∃ b : Op V, S b ∧ ¬ inKernel S k (b x) := by
  obtain ⟨ys,b,rfl⟩ : ∃ ys b, fs = ys ++ [b] := by
    have hn : fs ≠ [] := by intro h; simp [h] at hlen
    exact ⟨fs.take (fs.length-1), fs.getLast hn, (List.take_append_getLast fs hn).symm⟩
  refine ⟨b,hfs b (by simp),?_⟩
  intro hk
  apply hnz
  rw [eval_append]
  change evaluate ys (b x) = 0
  apply hk
  · simp at hlen; omega
  · intro f hf
    exact hfs f (by simp [hf])

-- Rank-nullity and the image-kernel inclusion are the mathematical input.
-- This arithmetic induction certifies the cumulative dimension accounting.
theorem dimension_budget {T : Type} (d ker : T → Nat) (n : Nat)
    (terminal : T → Prop) (reach : T → T → Prop)
    (hrefl : ∀ t, reach t t)
    (htrans : ∀ a b c, reach a b → reach b c → reach a c)
    (hker : ∀ t, ker t ≤ n)
    (hstep : ∀ t, ¬ terminal t → ∃ u, reach t u ∧
      d u < d t ∧ ker t + (d t - d u) ≤ ker u)
    (t : T) : ∃ u, reach t u ∧ terminal u ∧ d u ≤ d t ∧
      d t - d u ≤ n - ker t := by
  induction h : d t using Nat.strongRecOn generalizing t with
  | ind m ih =>
    by_cases ht : terminal t
    · exact ⟨t,hrefl t,ht,by omega,by omega⟩
    · obtain ⟨u,htu,hdu,hgrow⟩ := hstep t ht
      obtain ⟨v,huv,hv,hdv,hbudget⟩ := ih (d u) (by omega) u rfl
      have hku := hker u
      have hkt := hker t
      exact ⟨v,htrans t u v htu huv,hv,by omega,by omega⟩

#print axioms eval_append
#print axioms kernel_nested
#print axioms cut_image_kernel
#print axioms nonzero_word_cut_proper
#print axioms dimension_budget
end SymProducts56
