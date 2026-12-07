import Std

namespace DeficitTwo103

/-! Literal core injection. A realization has no exterior singleton-a factors;
    equality of trimmed cores gives an actual code factorization collision. -/
abbrev Word := List Bool
abbrev Code := List Word

def UD (C : Code) : Prop :=
  ∀ xs ys : Code, (∀ w ∈ xs, w ∈ C) → (∀ w ∈ ys, w ∈ C) →
    xs.flatten = ys.flatten → xs = ys

def trimFactors (xs : Code) : Code :=
  (((xs.dropWhile (· == [true])).reverse).dropWhile (· == [true])).reverse

theorem flatten_ones (n : Nat) : (List.replicate n ([true] : Word)).flatten = List.replicate n true := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, ih]

theorem drop_pad (xs : Code) (n r : Nat)
    (h : ∃ w ws, xs = w :: ws ∧ w ≠ [true]) :
    (List.replicate n ([true] : Word) ++ xs ++ List.replicate r [true]).dropWhile
      (· == [true]) = xs ++ List.replicate r [true] := by
  obtain ⟨w, ws, rfl, hw⟩ := h
  simp [hw]

theorem trim_pad (xs : Code) (n r : Nat)
    (h : ∃ w ws, xs = w :: ws ∧ w ≠ [true])
    (h' : ∃ w ws, xs.reverse = w :: ws ∧ w ≠ [true]) :
    trimFactors (List.replicate n ([true] : Word) ++ xs ++ List.replicate r [true]) = xs := by
  unfold trimFactors
  rw [drop_pad xs n r h, List.reverse_append, List.reverse_replicate]
  obtain ⟨w, ws, hrev, hw⟩ := h'
  rw [hrev]
  simp [hw]
  simpa using congrArg List.reverse hrev.symm

theorem core_injective (C : Code) (hu : UD C) (ha : ([true] : Word) ∈ C)
    (xs ys : Code) (hx : ∀ w ∈ xs, w ∈ C) (hy : ∀ w ∈ ys, w ∈ C)
    (hx1 : ∃ w ws, xs = w :: ws ∧ w ≠ [true])
    (hx2 : ∃ w ws, xs.reverse = w :: ws ∧ w ≠ [true])
    (hy1 : ∃ w ws, ys = w :: ws ∧ w ≠ [true])
    (hy2 : ∃ w ws, ys.reverse = w :: ws ∧ w ≠ [true])
    (core : Word) (l r l' r' : Nat)
    (hxf : xs.flatten = List.replicate l true ++ core ++ List.replicate r true)
    (hyf : ys.flatten = List.replicate l' true ++ core ++ List.replicate r' true) : xs = ys := by
  let X := List.replicate l' ([true] : Word) ++ xs ++ List.replicate r' [true]
  let Y := List.replicate l ([true] : Word) ++ ys ++ List.replicate r [true]
  have hX : ∀ w ∈ X, w ∈ C := by
    intro w hw
    simp only [X, List.mem_append, List.mem_replicate] at hw
    rcases hw with (⟨_, rfl⟩ | hm) | ⟨_, rfl⟩
    · exact ha
    · exact hx _ hm
    · exact ha
  have hY : ∀ w ∈ Y, w ∈ C := by
    intro w hw
    simp only [Y, List.mem_append, List.mem_replicate] at hw
    rcases hw with (⟨_, rfl⟩ | hm) | ⟨_, rfl⟩
    · exact ha
    · exact hy _ hm
    · exact ha
  have hrepl (i j : Nat) : List.replicate i true ++ List.replicate j true = List.replicate (i+j) true := by
    induction i with
    | zero => simp
    | succ i ih => simp [List.replicate_succ, ih, Nat.succ_add]
  have hflat : X.flatten = Y.flatten := by
    simp only [X, Y, List.flatten_append, flatten_ones, hxf, hyf]
    simp only [List.append_assoc]
    rw [← List.append_assoc (List.replicate l' true) (List.replicate l true),
      ← List.append_assoc (List.replicate l true) (List.replicate l' true)]
    simp only [hrepl, Nat.add_comm l l', Nat.add_comm r r']
  have hEq := hu X Y hX hY hflat
  have htrim := congrArg trimFactors hEq
  simpa only [X, Y, trim_pad xs l' r' hx1 hx2, trim_pad ys l r hy1 hy2] using htrim

/-! Exact integer certificate, arbitrary finite row and coordinate types. -/
def summ {α : Type} (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

theorem summ_mono {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : summ xs f ≤ summ xs g := by
  induction xs with
  | nil => simp [summ]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs := ih (fun y hy => h y (by simp [hy]))
    simp only [summ, List.map_cons, List.sum_cons] at *
    omega

theorem summ_mul {α : Type} (xs : List α) (f : α → Nat) (k : Nat) :
    summ xs (fun x => k * f x) = k * summ xs f := by
  induction xs with
  | nil => simp [summ]
  | cons x xs ih => simp [summ, Nat.mul_add] at *; rw [ih]

theorem summ_add {α : Type} (xs : List α) (f g : α → Nat) :
    summ xs (fun x => f x + g x) = summ xs f + summ xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [summ, List.map_cons, List.sum_cons] at *; omega

theorem summ_swap {α β : Type} (xs : List α) (ys : List β) (f : α → β → Nat) :
    summ xs (fun x => summ ys (f x)) = summ ys (fun y => summ xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    have hz : summ ys (fun _ => 0) = 0 := by
      induction ys with
      | nil => rfl
      | cons y ys ih => simpa [summ] using ih
    exact hz.symm
  | cons x xs ih =>
    calc
      summ (x :: xs) (fun x => summ ys (f x)) = summ ys (f x) + summ xs (fun x => summ ys (f x)) := by rfl
      _ = summ ys (f x) + summ ys (fun y => summ xs (fun x => f x y)) := by rw [ih]
      _ = summ ys (fun y => f x y + summ xs (fun x => f x y)) := (summ_add ys _ _).symm
      _ = summ ys (fun y => summ (x :: xs) (fun x => f x y)) := by rfl

theorem dual_sound {I J : Type} (cols : List I) (rows : List J)
    (A : J → I → Nat) (b : J → Nat) (c x : I → Nat) (u : J → Nat) (d B : Nat)
    (hd : 0 < d)
    (hrow : ∀ k ∈ rows, summ cols (fun i => A k i * x i) ≤ b k)
    (hcol : ∀ i ∈ cols, d * c i ≤ summ rows (fun k => u k * A k i))
    (hbound : summ rows (fun k => u k * b k) < d * (B+1)) :
    summ cols (fun i => c i * x i) ≤ B := by
  have h1 : summ cols (fun i => d * (c i * x i)) ≤
      summ cols (fun i => summ rows (fun k => u k * (A k i * x i))) := by
    apply summ_mono
    intro i hi
    have h := Nat.mul_le_mul_right (x i) (hcol i hi)
    rw [Nat.mul_assoc] at h
    have heq : summ rows (fun k => u k * (A k i * x i)) = x i * summ rows (fun k => u k * A k i) := by
      rw [← summ_mul]
      congr 1
      funext k
      ac_rfl
    rw [heq, Nat.mul_comm (x i)]
    exact h
  rw [summ_mul, summ_swap] at h1
  have h2 : summ rows (fun k => summ cols (fun i => u k * (A k i * x i))) ≤ summ rows (fun k => u k * b k) := by
    apply summ_mono
    intro k hk
    rw [summ_mul]
    exact Nat.mul_le_mul_left _ (hrow k hk)
  have hlt : d * summ cols (fun i => c i * x i) < d * (B+1) := Nat.lt_of_le_of_lt (Nat.le_trans h1 h2) hbound
  have hlt' := (Nat.mul_lt_mul_left hd).mp hlt
  omega

/-! Stock cutoff: h₂≥h and h₃≥2h exclude all S≥8. -/
theorem quad_double (s : Nat) : (s+1)*(s+1)+5*(s+1)+8 ≤ 2*(s*s+5*s+8) := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem stock_quad (n : Nat) : (n+8)*(n+8)+5*(n+8)+8 < 2^(n+7) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h := quad_double (n+8)
    have h' := Nat.mul_lt_mul_of_pos_left ih (by decide : 0 < 2)
    have h'' := Nat.lt_of_le_of_lt h h'
    rw [show n+1+8 = n+8+1 by omega, show n+1+7 = (n+7)+1 by omega, Nat.pow_succ, Nat.mul_comm (2^(n+7))]
    exact h''

theorem stock_cutoff (s h : Nat) (hs : 8 ≤ s) (hh : 1 ≤ h) :
    s*s+5*s+8 < 2*(1+2^(s-2)*h) := by
  obtain ⟨n, hn⟩ : ∃ n, s = n+8 := ⟨s-8, by omega⟩
  subst s
  have he : n+8-2 = n+6 := by omega
  rw [he]
  have hpow : 2^(n+7) = 2*2^(n+6) := by rw [show n+7=(n+6)+1 by omega, Nat.pow_succ, Nat.mul_comm]
  have h1 : 2^(n+6) ≤ 2^(n+6)*h := by simpa using Nat.mul_le_mul_left (2^(n+6)) hh
  have h2 := stock_quad n
  rw [hpow] at h2
  exact Nat.lt_of_lt_of_le h2 (Nat.mul_le_mul_left 2 (Nat.le_trans h1 (by omega)))

#print axioms core_injective
#print axioms dual_sound
#print axioms stock_cutoff
end DeficitTwo103
