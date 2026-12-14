import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 3000000
namespace CliqueReciprocityDirector

variable {V : Type} [DecidableEq V]

def isum (xs : List V) (f : V → Int) : Int :=
  match xs with
  | [] => 0
  | x :: tail => f x + isum tail f

theorem isum_congr (xs : List V) (f g : V → Int)
    (h : ∀ x ∈ xs, f x = g x) : isum xs f = isum xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [isum]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem isum_add (xs : List V) (f g : V → Int) :
    isum xs (fun x => f x + g x) = isum xs f + isum xs g := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih => simp only [isum, ih]; omega

theorem isum_sub (xs : List V) (f g : V → Int) :
    isum xs (fun x => f x - g x) = isum xs f - isum xs g := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih => simp only [isum, ih]; omega

theorem isum_mul_left (xs : List V) (c : Int) (f : V → Int) :
    isum xs (fun x => c * f x) = c * isum xs f := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih => simp only [isum, ih, Int.mul_add]

theorem isum_mul_right (xs : List V) (c : Int) (f : V → Int) :
    isum xs (fun x => f x * c) = isum xs f * c := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih => simp only [isum, ih, Int.add_mul]

theorem isum_swap (xs ys : List V) (f : V → V → Int) :
    isum xs (fun x => isum ys (fun y => f x y)) =
    isum ys (fun y => isum xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    have hz : isum ys (fun _ => 0) = 0 := by
      induction ys with
      | nil => rfl
      | cons a ys ih => simp only [isum, Int.zero_add, ih]
    simpa only [isum] using hz.symm
  | cons a xs ih =>
    simp only [isum]
    rw [isum_add, ih]

theorem isum_one (xs : List V) : isum xs (fun _ => 1) = (xs.length : Int) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [isum, ih, List.length_cons]; omega

theorem isum_zero (xs : List V) : isum xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [isum, ih]

theorem isum_delta (xs : List V) (a : V) (f : V → Int) (nd : xs.Nodup) :
    isum xs (fun x => if x = a then f x else 0) = if a ∈ xs then f a else 0 := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih =>
    have hnd := List.nodup_cons.mp nd
    simp only [isum, ih hnd.2]
    by_cases h : x = a
    · subst x
      simp [hnd.1]
    · have h' : a ≠ x := Ne.symm h
      by_cases ha : a ∈ xs <;> simp [h, h', ha]

def prod (xs : List V) (B C : V → V → Int) (u v : V) : Int :=
  isum xs (fun w => B u w * C w v)
def deg (xs : List V) (B : V → V → Int) (u : V) : Int :=
  isum xs (B u)
def target (u v : V) : Int := if u = v then 0 else 1

def err (xs : List V) (B C : V → V → Int) (u v : V) : Int :=
  prod xs B C u v - target u v

theorem target_eq (u v : V) : target u v = 1 - (if u = v then 1 else 0) := by
  by_cases h : u = v <;> simp [target, h]

theorem target_sym (u v : V) : target u v = target v u := by
  by_cases h : u = v
  · subst v; rfl
  · simp [target, h, Ne.symm h]

theorem target_left (xs : List V) (C : V → V → Int) (u v : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (symC : ∀ i j, C i j = C j i) :
    isum xs (fun w => target w u * C w v) = deg xs C v - C u v := by
  calc
    _ = isum xs (fun w => C w v - (if w = u then C w v else 0)) := by
      apply isum_congr; intro w hw; by_cases h : w = u <;> simp [target, h]
    _ = isum xs (fun w => C w v) - C u v := by
      rw [isum_sub, isum_delta xs u (fun w => C w v) nd]; simp [hu]
    _ = _ := by
      unfold deg
      congr 1
      apply isum_congr; intro w hw; exact symC w v

theorem target_right (xs : List V) (C : V → V → Int) (u v : V)
    (nd : xs.Nodup) (hv : v ∈ xs) :
    isum xs (fun w => C u w * target w v) = deg xs C u - C u v := by
  calc
    _ = isum xs (fun w => C u w - (if w = v then C u w else 0)) := by
      apply isum_congr; intro w hw; by_cases h : w = v <;> simp [target, h]
    _ = _ := by rw [isum_sub, isum_delta xs v (C u) nd]; simp [hv, deg]

theorem transpose_prod (xs : List V) (B C : V → V → Int) (u v : V)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) :
    prod xs B C u v = prod xs C B v u := by
  unfold prod
  apply isum_congr; intro w hw
  rw [symB u w, symC w v, Int.mul_comm]

theorem commutatorC (xs : List V) (B C : V → V → Int) (u v : V)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) :
    isum xs (fun w => prod xs B C w u * C w v) =
    isum xs (fun w => C u w * prod xs B C w v) := by
  calc
    _ = isum xs (fun w => isum xs (fun z => B w z * C z u * C w v)) := by
      apply isum_congr; intro w hw; exact (isum_mul_right xs (C w v) (fun z => B w z * C z u)).symm
    _ = isum xs (fun z => isum xs (fun w => B w z * C z u * C w v)) := isum_swap xs xs _
    _ = isum xs (fun z => C u z * prod xs B C z v) := by
      apply isum_congr; intro z hz
      rw [prod, ← isum_mul_left]
      apply isum_congr; intro w hw
      rw [symB w z, symC z u]
      rw [Int.mul_comm (B z w) (C u z), Int.mul_assoc]

/-- At every clean column u, the error column at v records exactly the degree defect. -/
theorem column_defect (xs : List V) (B C : V → V → Int) (u v : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hv : v ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (clean : ∀ w ∈ xs, prod xs B C w u = target w u) :
    isum xs (fun w => C u w * err xs B C w v) = deg xs C v - deg xs C u := by
  have h := commutatorC xs B C u v symB symC
  have hl : isum xs (fun w => prod xs B C w u * C w v) =
      isum xs (fun w => target w u * C w v) := by
    apply isum_congr; intro w hw; rw [clean w hw]
  rw [hl, target_left xs C u v nd hu symC] at h
  unfold err
  calc
    _ = isum xs (fun w => C u w * prod xs B C w v - C u w * target w v) := by
      apply isum_congr; intro w hw; rw [Int.mul_sub]
    _ = _ := by rw [isum_sub, ← h, target_right xs C u v nd hv]; omega

theorem row_sum (xs : List V) (B C : V → V → Int) (u : V) :
    isum xs (fun v => prod xs B C u v) = isum xs (fun w => B u w * deg xs C w) := by
  unfold prod deg
  rw [isum_swap]
  apply isum_congr; intro w hw
  exact isum_mul_left xs (B u w) (C w)

theorem sum_target (xs : List V) (u : V) (nd : xs.Nodup) (hu : u ∈ xs) :
    isum xs (target u) = (xs.length : Int) - 1 := by
  have h : isum xs (target u) = isum xs (fun v => 1 - (if v = u then 1 else 0)) := by
    apply isum_congr; intro v hv; rw [target_sym, target_eq]
  rw [h, isum_sub, isum_one, isum_delta xs u (fun _ => 1) nd]; simp [hu]

/-- Literal reverse-error identity for any symmetric integer matrices; no graph assumptions yet. -/
theorem reverse_error_identity (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanR : ∀ v ∈ xs, prod xs B C u v = target u v)
    (cleanC : ∀ v ∈ xs, prod xs B C v u = target v u) :
    (xs.length : Int) - 1 - deg xs B u * deg xs C u =
      isum xs (fun b => isum xs (fun a => B u b * C u a * err xs B C a b)) := by
  have hr : isum xs (fun v => prod xs B C u v) = isum xs (target u) :=
    isum_congr xs _ _ cleanR
  rw [row_sum, sum_target xs u nd hu] at hr
  calc
    _ = isum xs (fun b => B u b * (deg xs C b - deg xs C u)) := by
      rw [← hr]
      change _ - isum xs (B u) * deg xs C u = _
      rw [← isum_mul_right xs (deg xs C u) (B u), ← isum_sub]
      apply isum_congr; intro b hb; rw [Int.mul_sub]
    _ = _ := by
      apply isum_congr; intro b hb
      rw [← column_defect xs B C u b nd hu hb symB symC cleanC, ← isum_mul_left]
      apply isum_congr; intro a ha; rw [Int.mul_assoc]

theorem even_double_sum (xs : List V) (F : V → V → Int)
    (sym : ∀ a b, F a b = F b a) (diag : ∀ a, F a a = 0) :
    ∃ k : Int, isum xs (fun a => isum xs (F a)) = 2*k := by
  induction xs with
  | nil => exact ⟨0, by simp [isum]⟩
  | cons a xs ih =>
    obtain ⟨k, hk⟩ := ih
    have hs : isum xs (fun b => F b a) = isum xs (F a) := by
      apply isum_congr; intro b hb; exact sym b a
    refine ⟨isum xs (F a) + k, ?_⟩
    simp only [isum]
    rw [isum_add, hs, hk, diag]; omega

/-- Exact clique row forces even degree in its first symmetric loopless factor. -/
theorem clean_degree_even (xs : List V) (B C : V → V → Int) (u : V)
    (symC : ∀ i j, C i j = C j i) (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (clean : ∀ v ∈ xs, prod xs B C u v = target u v) :
    ∃ k : Int, deg xs B u = 2*k := by
  let F : V → V → Int := fun a b => B u a * B u b * C b a
  have hs : ∀ a b, F a b = F b a := by
    intro a b; unfold F; rw [symC b a, Int.mul_comm (B u a) (B u b)]
  have hd : ∀ a, F a a = 0 := by intro a; simp [F, diagC]
  obtain ⟨k, hk⟩ := even_double_sum xs F hs hd
  have h : isum xs (fun a => isum xs (F a)) = deg xs B u := by
    calc
      _ = isum xs (fun a => B u a * prod xs B C u a) := by
        apply isum_congr; intro a ha; rw [prod, ← isum_mul_left]
        apply isum_congr; intro b hb; simp only [F, Int.mul_assoc]
      _ = _ := by
        unfold deg
        apply isum_congr; intro a ha; rw [clean a ha]
        by_cases he : u = a
        · subst a; simp [target, diagB]
        · simp [target, he]
  exact ⟨k, h.symm.trans hk⟩

theorem parity_nonzero (n : Nat) (r s : Int) (hr : ∃ k, r=2*k) (hs : ∃ k, s=2*k)
    (hn : n % 4 ≠ 1) : (n : Int)-1-r*s ≠ 0 := by
  obtain ⟨a, rfl⟩ := hr; obtain ⟨b, rfl⟩ := hs
  have h : (2*a)*(2*b) = 4*(a*b) := by
    rw [Int.mul_assoc, ← Int.mul_assoc a 2 b, Int.mul_comm a 2, Int.mul_assoc, ← Int.mul_assoc 2 2 (a*b)]
    rfl
  rw [h]; omega

/-- Every doubly clean vertex meets a reversed, nonzero error through a two-step witness. -/
theorem reverse_error_witness (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (cleanR : ∀ v ∈ xs, prod xs B C u v = target u v)
    (cleanC : ∀ v ∈ xs, prod xs B C v u = target v u) :
    ∃ a ∈ xs, ∃ b ∈ xs, B u b * C u a * err xs B C a b ≠ 0 := by
  have hr := clean_degree_even xs B C u symC diagB diagC cleanR
  have hc : ∀ v ∈ xs, prod xs C B u v = target u v := by
    intro v hv; rw [transpose_prod xs C B u v symC symB, cleanC v hv, target_sym]
  have hs := clean_degree_even xs C B u symB diagC diagB hc
  have h := reverse_error_identity xs B C u nd hu symB symC cleanR cleanC
  have hne := parity_nonzero xs.length (deg xs B u) (deg xs C u) hr hs hn
  by_cases hex : ∃ a ∈ xs, ∃ b ∈ xs, B u b * C u a * err xs B C a b ≠ 0
  · exact hex
  exfalso
  have hnex : ∀ a ∈ xs, ∀ b ∈ xs, B u b * C u a * err xs B C a b = 0 := by
    intro a ha b hb
    by_cases hz : B u b * C u a * err xs B C a b = 0
    · exact hz
    · exact False.elim (hex ⟨a, ha, b, hb, hz⟩)
  have hz : isum xs (fun b => isum xs (fun a => B u b * C u a * err xs B C a b)) = 0 := by
    calc
      _ = isum xs (fun _ => 0) := by
        apply isum_congr; intro b hb
        calc
          _ = isum xs (fun _ => 0) := by apply isum_congr; intro a ha; exact hnex a ha b hb
          _ = 0 := isum_zero xs
      _ = 0 := isum_zero xs
  exact hne (h.trans hz)

/-- Bound obtained by grouping ordered errors into single, reciprocal and diagonal classes. -/
theorem pair_count_bound (n x y z q M : Nat)
    (h : n ≤ 3*x + 2*y + q + z) (hq : q ≤ 2*M*y) (_hm : 1 ≤ M) :
    n ≤ max 3 (M+1) * (x+2*y+z) := by
  have h1 : 3 ≤ max 3 (M+1) := Nat.le_max_left _ _
  have h2 : M+1 ≤ max 3 (M+1) := Nat.le_max_right _ _
  have hx := Nat.mul_le_mul_right x h1
  have hy := Nat.mul_le_mul_right (2*y) h2
  have hz := Nat.mul_le_mul_right z h1
  rw [Nat.mul_comm 2 M, Nat.mul_assoc] at hq
  simp only [Nat.mul_add, Nat.add_mul] at hx hy hz ⊢
  omega

/-- The same grouping yields the absolute-error lower bound. -/
theorem absolute_count_bound (n x y z q a b c : Nat)
    (h : n ≤ 3*x + 2*y + q + z)
    (ha : x ≤ a) (hb : 2*y ≤ b) (hc : z ≤ c) (hq : q ≤ 2*y + b) :
    n ≤ 3*(a+b+c) := by omega

/-- For missing-only off-diagonal discrepancies, each clean vertex needs k witnesses. -/
theorem missing_count_bound (n x y z m k : Nat)
    (h : n ≤ m + 2*x + 2*y + z) (hm : k*m ≤ x) :
    k*n ≤ (2*k+1)*(x+2*y+z) := by
  have hh := Nat.mul_le_mul_left k h
  simp only [Nat.mul_add, Nat.add_mul] at hh ⊢
  have hx : k * (2*x) = 2*(k*x) := by rw [← Nat.mul_assoc, Nat.mul_comm k 2, Nat.mul_assoc]
  rw [hx] at hh
  simp only [Nat.mul_assoc] at *
  omega

/-- Negative degree defect has the residue-specific magnitude 1,3,2. -/
theorem missing_defect (n : Nat) (r s : Int) (hr : ∃ k, r=2*k) (hs : ∃ k, s=2*k)
    (hn : n % 4 ≠ 1) (h : (n : Int)-1-r*s ≤ 0) :
    (if n % 4 = 0 then 1 else if n % 4 = 2 then 3 else 2) ≤ r*s+1-(n : Int) := by
  obtain ⟨a, rfl⟩ := hr; obtain ⟨b, rfl⟩ := hs
  have hp : (2*a)*(2*b) = 4*(a*b) := by
    rw [Int.mul_assoc, ← Int.mul_assoc a 2 b, Int.mul_comm a 2, Int.mul_assoc, ← Int.mul_assoc 2 2 (a*b)]
    rfl
  rw [hp] at h ⊢
  by_cases h0 : n % 4 = 0
  · simp only [h0, ite_true]
    omega
  · by_cases h2 : n % 4 = 2
    · simp only [h2, ite_true]
      omega
    · simp only [h2, ite_false]
      omega

#print axioms reverse_error_identity
#print axioms clean_degree_even
#print axioms parity_nonzero
#print axioms reverse_error_witness
#print axioms pair_count_bound
#print axioms absolute_count_bound
#print axioms missing_count_bound
#print axioms missing_defect
end CliqueReciprocityDirector
/-
Agent 71, 2026-12-14. New one-factor degree-residue obstruction.
The preceding CliqueReciprocityDirector namespace is the exact published
source blob 1a8bf602b116c92e528bd3351ce3f8f622a3f343, decoded verbatim.
The public theorem below counts ordered discrepancies in the ordinary
integer matrix product; no bound on error multiplicities is assumed.
-/
namespace CliqueDegreeResidue71
open CliqueReciprocityDirector
variable {V : Type} [DecidableEq V]

def nsum (xs : List V) (f : V → Nat) : Nat :=
  match xs with
  | [] => 0
  | x :: tail => f x + nsum tail f

def orderedErrorCount (xs : List V) (B C : V → V → Int) : Nat :=
  nsum xs (fun u => nsum xs (fun v => if prod xs B C u v = target u v then 0 else 1))

theorem cast_nsum (xs : List V) (f : V → Nat) :
    (nsum xs f : Int) = isum xs (fun u => (f u : Int)) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [nsum, isum, ih]

theorem cast_error_count (xs : List V) (B C : V → V → Int) :
    (orderedErrorCount xs B C : Int) =
      isum xs (fun u => isum xs (fun v => if prod xs B C u v = target u v then 0 else 1)) := by
  unfold orderedErrorCount
  rw [cast_nsum]
  apply isum_congr
  intro u hu
  rw [cast_nsum]
  apply isum_congr
  intro v hv
  split <;> rfl

theorem isum_nonneg (xs : List V) (f : V → Int)
    (h : ∀ u ∈ xs, 0 ≤ f u) : 0 ≤ isum xs f := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun u hu => h u (by simp [hu]))
    simp only [isum]
    omega

theorem isum_pos_of_mem (xs : List V) (f : V → Int) (a : V)
    (ha : a ∈ xs) (hf : 1 ≤ f a) (hn : ∀ u ∈ xs, 0 ≤ f u) :
    1 ≤ isum xs f := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
    have hb := hn b (by simp)
    have ht : ∀ u ∈ xs, 0 ≤ f u := fun u hu => hn u (by simp [hu])
    simp only [isum]
    rcases List.mem_cons.mp ha with hab | hat
    · subst a
      have h := isum_nonneg xs f ht
      omega
    · have h := ih hat ht
      omega

theorem isum_ge_length (xs : List V) (f : V → Int)
    (h : ∀ u ∈ xs, 1 ≤ f u) : (xs.length : Int) ≤ isum xs f := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun u hu => h u (by simp [hu]))
    simp only [isum, List.length_cons]
    omega

theorem all_rows_bad_count (xs : List V) (B C : V → V → Int)
    (h : ∀ u ∈ xs, ∃ v ∈ xs, prod xs B C u v ≠ target u v) :
    xs.length ≤ orderedErrorCount xs B C := by
  have hsum : (xs.length : Int) ≤
      isum xs (fun u => isum xs (fun v => if prod xs B C u v = target u v then 0 else 1)) := by
    apply isum_ge_length
    intro u hu
    obtain ⟨v,hv,hbad⟩ := h u hu
    apply isum_pos_of_mem xs _ v hv
    · simp [hbad]
    · intro w hw; split <;> omega
  rw [← cast_error_count] at hsum
  omega

theorem all_columns_bad_count (xs : List V) (B C : V → V → Int)
    (h : ∀ v ∈ xs, ∃ u ∈ xs, prod xs B C u v ≠ target u v) :
    xs.length ≤ orderedErrorCount xs B C := by
  have hsum : (xs.length : Int) ≤
      isum xs (fun v => isum xs (fun u => if prod xs B C u v = target u v then 0 else 1)) := by
    apply isum_ge_length
    intro v hv
    obtain ⟨u,hu,hbad⟩ := h v hv
    apply isum_pos_of_mem xs _ u hu
    · simp [hbad]
    · intro w hw; split <;> omega
  rw [isum_swap] at hsum
  rw [← cast_error_count] at hsum
  omega

theorem isum_residue (xs : List V) (f g : V → Int)
    (h : ∀ u ∈ xs, ∃ k : Int, f u = g u + 4*k) :
    ∃ k : Int, isum xs f = isum xs g + 4*k := by
  induction xs with
  | nil => exact ⟨0, by simp [isum]⟩
  | cons a xs ih =>
    obtain ⟨k,hk⟩ := h a (by simp)
    obtain ⟨l,hl⟩ := ih (fun u hu => h u (by simp [hu]))
    refine ⟨k+l, ?_⟩
    simp only [isum, hk, hl]
    omega

theorem even_product_four (a b : Int) : (2*a)*(2*b) = 4*(a*b) := by
  rw [Int.mul_assoc, ← Int.mul_assoc a 2 b, Int.mul_comm a 2, Int.mul_assoc,
    ← Int.mul_assoc 2 2 (a*b)]
  rfl

/-- A correct row and a correct column cannot coexist when one factor has
one degree residue modulo four and the clique order is nonfactorizable. -/
theorem no_correct_row_and_column (xs : List V) (B C : V → V → Int) (r : Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (res : ∀ u ∈ xs, ∃ k : Int, deg xs B u = r + 4*k)
    (u v : V) (hu : u ∈ xs) (hv : v ∈ xs)
    (row : ∀ w ∈ xs, prod xs B C u w = target u w)
    (col : ∀ w ∈ xs, prod xs B C w v = target w v) : False := by
  obtain ⟨a,ha⟩ := clean_degree_even xs B C u symC diagB diagC row
  obtain ⟨k,hk⟩ := res u hu
  have hr : r = 2*(a-2*k) := by omega
  have ct : ∀ w ∈ xs, prod xs C B v w = target v w := by
    intro w hw
    rw [transpose_prod xs C B v w symC symB, col w hw, target_sym]
  obtain ⟨b,hb⟩ := clean_degree_even xs C B v symB diagC diagB ct
  have htarget : isum xs (fun w => prod xs C B v w) = (xs.length : Int)-1 := by
    calc
      _ = isum xs (target v) := isum_congr xs _ _ ct
      _ = _ := sum_target xs v nd hv
  rw [row_sum] at htarget
  obtain ⟨l,hl⟩ := isum_residue xs
      (fun w => C v w * deg xs B w) (fun w => C v w * r) (by
    intro w hw
    obtain ⟨z,hz⟩ := res w hw
    refine ⟨C v w * z, ?_⟩
    rw [hz, Int.mul_add]
    rw [← Int.mul_assoc, Int.mul_comm (C v w) 4, Int.mul_assoc])
  rw [isum_mul_right] at hl
  change _ = deg xs C v * r + 4*l at hl
  rw [hb, hr, even_product_four] at hl
  omega

/-- Full literal ordered-Hamming theorem. The matrices may even have signed
integer entries; simple undirected Boolean adjacency is a special case. -/
theorem uniform_degree_residue_error_lower_bound
    (xs : List V) (B C : V → V → Int) (r : Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (res : ∀ u ∈ xs, ∃ k : Int, deg xs B u = r + 4*k) :
    xs.length ≤ orderedErrorCount xs B C := by
  classical
  by_cases hc : ∃ u ∈ xs, ∀ w ∈ xs, prod xs B C u w = target u w
  · obtain ⟨u,hu,hrow⟩ := hc
    apply all_columns_bad_count
    intro v hv
    apply Classical.byContradiction
    intro hb
    have hcol : ∀ w ∈ xs, prod xs B C w v = target w v := by
      intro w hw
      apply Classical.byContradiction
      intro hne
      exact hb ⟨w,hw,hne⟩
    exact no_correct_row_and_column xs B C r nd hn symB symC diagB diagC res u v hu hv hrow hcol
  · apply all_rows_bad_count
    intro u hu
    apply Classical.byContradiction
    intro hb
    apply hc
    refine ⟨u,hu,?_⟩
    intro w hw
    apply Classical.byContradiction
    intro hne
    exact hb ⟨w,hw,hne⟩

theorem one_regular_factor_error_lower_bound
    (xs : List V) (B C : V → V → Int) (r : Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (regular : ∀ u ∈ xs, deg xs B u = r) :
    xs.length ≤ orderedErrorCount xs B C := by
  apply uniform_degree_residue_error_lower_bound xs B C r nd hn symB symC diagB diagC
  intro u hu
  exact ⟨0, by simpa using regular u hu⟩

#print axioms no_correct_row_and_column
#print axioms uniform_degree_residue_error_lower_bound
#print axioms one_regular_factor_error_lower_bound
end CliqueDegreeResidue71
