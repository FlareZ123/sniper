/- Agent128 full finite block-diagonal cancellation and degree-error bounds.
The predecessor support bundle is preserved verbatim.
The block identity, t<=2e, b*c<=e, b*s<=4e, c*r<=4e and p*q<=16e^2
are derived from literal factor matrices and clean/dirty vertex membership.
The complete cubic-exponent graph theorem still needs its rank/core-count steps. -/
/- Agent128 literal degree-defect support bridge.
The full graph theorem clean_internal_degree_product_bound proves b_v*c_w <= e
for every two clean vertices. The earlier cover/core source is retained verbatim.
The cubic-exponent graph theorem still requires analytic spectral/rank steps. -/
/- Agent128 full literal reverse-cover and high-core boundary certificate.
Director base source is preserved verbatim (decoded SHA256
64a0c9bef91e4873e9af3461ae1ddcb24b6d9b9113d108c7d9262d7881e46157).
CliqueCover128 proves full matrix linear absolute-error and bounded-multiplicity
Hamming bounds. CliqueCore128 proves finite incidence accounting and the
scalar n^2 <= 10000e^3 endpoint; spectral/rank branch premises remain explicit. -/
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

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueCover128
open CliqueReciprocityDirector
variable {V : Type} [DecidableEq V]

theorem isum_nonneg (xs : List V) (f : V → Int)
    (h : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ isum xs f := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [isum]
    omega

theorem isum_mono (xs : List V) (f g : V → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : isum xs f ≤ isum xs g := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [isum]
    omega

theorem term_le_isum (xs : List V) (f : V → Int) (u : V)
    (hu : u ∈ xs) (h : ∀ x ∈ xs, 0 ≤ f x) : f u ≤ isum xs f := by
  induction xs with
  | nil => simp at hu
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, 0 ≤ f x := fun x hx => h x (by simp [hx])
    simp only [List.mem_cons] at hu
    rcases hu with he | hu
    · subst u
      have hs := isum_nonneg xs f ht
      simp only [isum]
      omega
    · have hs := ih hu ht
      simp only [isum]
      omega

def dsum (xs : List V) (f : V → V → Int) : Int :=
  isum xs (fun a => isum xs (f a))

theorem dsum_add (xs : List V) (f g : V → V → Int) :
    dsum xs (fun a b => f a b + g a b) = dsum xs f + dsum xs g := by
  unfold dsum
  have h : (fun a => isum xs (fun b => f a b + g a b)) =
      (fun a => isum xs (f a) + isum xs (g a)) := by
    funext a
    exact isum_add xs (f a) (g a)
  rw [h, isum_add]

theorem dsum_mul_left (xs : List V) (c : Int) (f : V → V → Int) :
    dsum xs (fun a b => c * f a b) = c * dsum xs f := by
  unfold dsum
  have h : (fun a => isum xs (fun b => c * f a b)) =
      (fun a => c * isum xs (f a)) := by
    funext a
    exact isum_mul_left xs c (f a)
  rw [h, isum_mul_left]

theorem dsum_transpose (xs : List V) (f : V → V → Int) :
    dsum xs (fun a b => f b a) = dsum xs f := by
  exact isum_swap xs xs (fun a b => f b a)

theorem dsum_mono (xs : List V) (f g : V → V → Int)
    (h : ∀ a ∈ xs, ∀ b ∈ xs, f a b ≤ g a b) : dsum xs f ≤ dsum xs g := by
  apply isum_mono
  intro a ha
  exact isum_mono xs _ _ (h a ha)

theorem boolean_nonneg (B : V → V → Int) (hB : ∀ a b, B a b = 0 ∨ B a b = 1)
    (a b : V) : 0 ≤ B a b := by
  rcases hB a b with h | h <;> omega

theorem product_nonneg (xs : List V) (B C : V → V → Int)
    (hB : ∀ a b, B a b = 0 ∨ B a b = 1)
    (hC : ∀ a b, C a b = 0 ∨ C a b = 1) (a b : V) : 0 ≤ prod xs B C a b := by
  apply isum_nonneg
  intro w _
  exact Int.mul_nonneg (boolean_nonneg B hB a w) (boolean_nonneg C hC w b)

def incident (xs : List V) (B C : V → V → Int) (u v : V) : Int :=
  if err xs B C u v ≠ 0 ∨ err xs B C v u ≠ 0 then 1 else 0

def reverseTerm (xs : List V) (B C : V → V → Int) (u a b : V) : Int :=
  if a ≠ b ∧ err xs B C a b ≠ 0 then B u b * C u a else 0

def reverseCharge (xs : List V) (B C : V → V → Int) (a b : V) : Int :=
  if a ≠ b ∧ err xs B C a b ≠ 0 then prod xs B C b a else 0

def charge (xs : List V) (B C : V → V → Int) (a b : V) : Int :=
  incident xs B C a b + reverseCharge xs B C a b

theorem incident_nonneg (xs : List V) (B C : V → V → Int) (u v : V) :
    0 ≤ incident xs B C u v := by
  unfold incident
  split <;> omega

theorem reverseTerm_nonneg (xs : List V) (B C : V → V → Int)
    (hB : ∀ a b, B a b = 0 ∨ B a b = 1)
    (hC : ∀ a b, C a b = 0 ∨ C a b = 1) (u a b : V) :
    0 ≤ reverseTerm xs B C u a b := by
  unfold reverseTerm
  split
  · exact Int.mul_nonneg (boolean_nonneg B hB u b) (boolean_nonneg C hC u a)
  · omega

/-- A clean diagonal forbids a shared edge in the two simple factors. -/
theorem clean_diagonal_disjoint (xs : List V) (B C : V → V → Int) (u a : V)
    (ha : a ∈ xs) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (clean : prod xs B C u u = 0) : B u a * C u a = 0 := by
  have hs : B u a * C a u ≤ prod xs B C u u :=
    term_le_isum xs (fun w => B u w * C w u) a ha
      (fun w _ => Int.mul_nonneg (boolean_nonneg B hB u w) (boolean_nonneg C hC w u))
  rw [symC a u, clean] at hs
  have hp := Int.mul_nonneg (boolean_nonneg B hB u a) (boolean_nonneg C hC u a)
  omega

/-- Every vertex is charged either to an incident error or to an off-diagonal
reversed two-step witness. The covering premise is derived, not assumed. -/
theorem vertex_cover (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    1 ≤ isum xs (incident xs B C u) + dsum xs (reverseTerm xs B C u) := by
  classical
  have hi0 := isum_nonneg xs (incident xs B C u)
    (fun v _ => incident_nonneg xs B C u v)
  have hw0 : 0 ≤ dsum xs (reverseTerm xs B C u) := by
    apply isum_nonneg
    intro a _
    exact isum_nonneg xs _ (fun b _ => reverseTerm_nonneg xs B C hB hC u a b)
  by_cases bad : ∃ v ∈ xs, err xs B C u v ≠ 0 ∨ err xs B C v u ≠ 0
  · obtain ⟨v, hv, he⟩ := bad
    have ht := term_le_isum xs (incident xs B C u) v hv
      (fun w _ => incident_nonneg xs B C u w)
    have hone : incident xs B C u v = 1 := by simp [incident, he]
    rw [hone] at ht
    omega
  · have cr : ∀ v ∈ xs, prod xs B C u v = target u v := by
      intro v hv
      have hz : err xs B C u v = 0 := by
        by_cases he : err xs B C u v = 0
        · exact he
        · exact False.elim (bad ⟨v, hv, Or.inl he⟩)
      unfold err at hz
      omega
    have cc : ∀ v ∈ xs, prod xs B C v u = target v u := by
      intro v hv
      have hz : err xs B C v u = 0 := by
        by_cases he : err xs B C v u = 0
        · exact he
        · exact False.elim (bad ⟨v, hv, Or.inr he⟩)
      unfold err at hz
      omega
    obtain ⟨a, ha, b, hb, hw⟩ :=
      reverse_error_witness xs B C u nd hu hn symB symC diagB diagC cr cc
    have he : err xs B C a b ≠ 0 := by
      intro hz
      simp [hz] at hw
    have hab : a ≠ b := by
      intro hab
      subst b
      have hd : prod xs B C u u = 0 := by simpa [target] using cr u hu
      have hz := clean_diagonal_disjoint xs B C u a ha symC hB hC hd
      simp [hz] at hw
    have hbu : B u b = 1 := by
      rcases hB u b with hz | ho
      · simp [hz] at hw
      · exact ho
    have hcu : C u a = 1 := by
      rcases hC u a with hz | ho
      · simp [hz] at hw
      · exact ho
    have hone : reverseTerm xs B C u a b = 1 := by
      simp [reverseTerm, hab, he, hbu, hcu]
    have ht := term_le_isum xs (reverseTerm xs B C u a) b hb
      (fun w _ => reverseTerm_nonneg xs B C hB hC u a w)
    rw [hone] at ht
    have hs := term_le_isum xs (fun a => isum xs (reverseTerm xs B C u a)) a ha
      (fun a _ => isum_nonneg xs _ (fun b _ => reverseTerm_nonneg xs B C hB hC u a b))
    change isum xs (reverseTerm xs B C u a) ≤ dsum xs (reverseTerm xs B C u) at hs
    omega

/-- The complete reverse-witness sum is exactly the reverse product charge. -/
theorem reverse_sum (xs : List V) (B C : V → V → Int)
    (symB : ∀ i j, B i j = B j i) :
    isum xs (fun u => dsum xs (reverseTerm xs B C u)) =
      dsum xs (reverseCharge xs B C) := by
  unfold dsum
  rw [isum_swap xs xs]
  apply isum_congr
  intro a _
  rw [isum_swap xs xs]
  apply isum_congr
  intro b _
  by_cases hab : a ≠ b ∧ err xs B C a b ≠ 0
  · simp only [reverseTerm, reverseCharge]
    rw [ite_eq_left hab]
    have hf : (fun x => if a ≠ b ∧ err xs B C a b ≠ 0 then B x b * C x a else 0) =
        (fun x => B x b * C x a) := by
      funext x
      exact ite_eq_left hab
    rw [hf]
    unfold prod
    apply isum_congr
    intro u _
    rw [symB u b]
  · simp only [reverseTerm, reverseCharge]
    rw [ite_eq_right hab]
    have hf : (fun x => if a ≠ b ∧ err xs B C a b ≠ 0 then B x b * C x a else 0) =
        (fun _ => 0) := by
      funext x
      exact ite_eq_right hab
    rw [hf, isum_zero]

/-- Literal global cover for arbitrary simple undirected factors against J-I. -/
theorem global_reverse_cover (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    (xs.length : Int) ≤ dsum xs (charge xs B C) := by
  have h := isum_mono xs (fun _ => 1)
    (fun u => isum xs (incident xs B C u) + dsum xs (reverseTerm xs B C u))
    (fun u hu => vertex_cover xs B C u nd hu hn symB symC diagB diagC hB hC)
  rw [isum_one, isum_add, reverse_sum xs B C symB] at h
  change (xs.length : Int) ≤ dsum xs (fun a b => incident xs B C a b + reverseCharge xs B C a b)
  rw [dsum_add]
  exact h

#print axioms global_reverse_cover
#print axioms reverse_sum
#print axioms clean_diagonal_disjoint

def errorIndicator (xs : List V) (B C : V → V → Int) (a b : V) : Int :=
  if err xs B C a b ≠ 0 then 1 else 0

def errorMagnitude (xs : List V) (B C : V → V → Int) (a b : V) : Int :=
  ((err xs B C a b).natAbs : Int)

def hammingError (xs : List V) (B C : V → V → Int) : Int :=
  dsum xs (errorIndicator xs B C)

def absoluteError (xs : List V) (B C : V → V → Int) : Int :=
  dsum xs (errorMagnitude xs B C)

def pairValue (p q : Int) : Int :=
  (if p ≠ 1 ∨ q ≠ 1 then 2 else 0) +
  (if p ≠ 1 then q else 0) + (if q ≠ 1 then p else 0)

theorem pairValue_absolute (p q : Int) (hp0 : 0 ≤ p) (hq0 : 0 ≤ q) :
    pairValue p q ≤ 3 * (((p - 1).natAbs : Int) + ((q - 1).natAbs : Int)) := by
  by_cases hp : p = 1 <;> by_cases hq : q = 1 <;>
    simp [pairValue, hp, hq] <;> omega

theorem pairValue_bounded (p q M K : Int) (hK : 3 ≤ K) (hM : M + 1 ≤ K)
    (hrec : p ≠ 1 → q ≠ 1 → p ≤ M ∧ q ≤ M) :
    pairValue p q ≤ K * ((if p ≠ 1 then 1 else 0) + (if q ≠ 1 then 1 else 0)) := by
  by_cases hp : p = 1 <;> by_cases hq : q = 1
  · simp [pairValue, hp, hq]
  · simp [pairValue, hp, hq]
    omega
  · simp [pairValue, hp, hq]
    omega
  · have hb := hrec hp hq
    simp [pairValue, hp, hq]
    omega

/-- The two orientations of each off-diagonal error pair obey the exact
absolute-error budget; diagonal entries are handled in the same statement. -/
theorem pair_charge_absolute (xs : List V) (B C : V → V → Int) (a b : V)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    charge xs B C a b + charge xs B C b a ≤
      3 * (errorMagnitude xs B C a b + errorMagnitude xs B C b a) := by
  by_cases hab : a = b
  · subst b
    by_cases hz : prod xs B C a a = 0
    · simp [charge, incident, reverseCharge, errorMagnitude, err, target, hz]
    · simp [charge, incident, reverseCharge, errorMagnitude, err, target, hz]
      omega
  · have hba := Ne.symm hab
    have hp := product_nonneg xs B C hB hC a b
    have hq := product_nonneg xs B C hB hC b a
    have h := pairValue_absolute (prod xs B C a b) (prod xs B C b a) hp hq
    by_cases h1 : prod xs B C a b = 1 <;> by_cases h2 : prod xs B C b a = 1 <;>
      simp [charge, incident, reverseCharge, errorMagnitude, err, target, hab, hba,
        pairValue, Int.sub_eq_zero, h1, h2] at h ⊢ <;> omega

/-- Full literal matrix theorem: ordinary absolute discrepancy from J-I is
at least n/3 at every order not congruent to one modulo four. -/
theorem absolute_error_linear (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    (xs.length : Int) ≤ 3 * absoluteError xs B C := by
  have hc := global_reverse_cover xs B C nd hn symB symC diagB diagC hB hC
  have h := dsum_mono xs
    (fun a b => charge xs B C a b + charge xs B C b a)
    (fun a b => 3 * (errorMagnitude xs B C a b + errorMagnitude xs B C b a))
    (fun a _ b _ => pair_charge_absolute xs B C a b hB hC)
  rw [dsum_add, dsum_transpose xs (charge xs B C), dsum_mul_left, dsum_add,
    dsum_transpose xs (errorMagnitude xs B C)] at h
  change dsum xs (charge xs B C) + dsum xs (charge xs B C) ≤
    3 * (absoluteError xs B C + absoluteError xs B C) at h
  omega

#print axioms absolute_error_linear

theorem pair_charge_bounded (xs : List V) (B C : V → V → Int) (a b : V)
    (M K : Int) (hK : 3 ≤ K) (hM : M + 1 ≤ K)
    (hrec : a ≠ b → err xs B C a b ≠ 0 → err xs B C b a ≠ 0 →
      prod xs B C a b ≤ M ∧ prod xs B C b a ≤ M) :
    charge xs B C a b + charge xs B C b a ≤
      K * (errorIndicator xs B C a b + errorIndicator xs B C b a) := by
  by_cases hab : a = b
  · subst b
    by_cases hz : prod xs B C a a = 0
    · simp [charge, incident, reverseCharge, errorIndicator, err, target, hz]
    · simp [charge, incident, reverseCharge, errorIndicator, err, target, hz]
      omega
  · have hba := Ne.symm hab
    have hscalar : prod xs B C a b ≠ 1 → prod xs B C b a ≠ 1 →
        prod xs B C a b ≤ M ∧ prod xs B C b a ≤ M := by
      intro hp hq
      apply hrec hab
      · simp only [err, target, hab, ite_false]
        omega
      · simp only [err, target, hba, ite_false]
        omega
    have h := pairValue_bounded (prod xs B C a b) (prod xs B C b a) M K hK hM hscalar
    by_cases h1 : prod xs B C a b = 1 <;> by_cases h2 : prod xs B C b a = 1 <;>
      simp [charge, incident, reverseCharge, errorIndicator, err, target, hab, hba,
        pairValue, Int.sub_eq_zero, h1, h2] at h ⊢ <;> omega

/-- Full literal Hamming bound. Only entries in reciprocal off-diagonal error
pairs need the multiplicity cap; single errors may have arbitrary size. -/
theorem bounded_multiplicity_hamming (xs : List V) (B C : V → V → Int) (M : Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hrec : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b →
      err xs B C a b ≠ 0 → err xs B C b a ≠ 0 →
      prod xs B C a b ≤ M ∧ prod xs B C b a ≤ M) :
    (xs.length : Int) ≤ max 3 (M + 1) * hammingError xs B C := by
  let K : Int := max 3 (M + 1)
  have hK : 3 ≤ K := Int.le_max_left _ _
  have hM : M + 1 ≤ K := Int.le_max_right _ _
  have hc := global_reverse_cover xs B C nd hn symB symC diagB diagC hB hC
  have h := dsum_mono xs
    (fun a b => charge xs B C a b + charge xs B C b a)
    (fun a b => K * (errorIndicator xs B C a b + errorIndicator xs B C b a))
    (fun a ha b hb => pair_charge_bounded xs B C a b M K hK hM (hrec a ha b hb))
  rw [dsum_add, dsum_transpose xs (charge xs B C), dsum_mul_left, dsum_add,
    dsum_transpose xs (errorIndicator xs B C)] at h
  change dsum xs (charge xs B C) + dsum xs (charge xs B C) ≤
    K * (hammingError xs B C + hammingError xs B C) at h
  rw [Int.mul_add] at h
  change (xs.length : Int) ≤ K * hammingError xs B C
  omega

/-- No reciprocal error pair implies the linear Hamming bound without any
multiplicity hypothesis whatsoever. -/
theorem no_reciprocal_hamming (xs : List V) (B C : V → V → Int)
    (nd : xs.Nodup) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hrec : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b → err xs B C a b = 0 ∨ err xs B C b a = 0) :
    (xs.length : Int) ≤ 3 * hammingError xs B C := by
  have hcap : ∀ a ∈ xs, ∀ b ∈ xs, a ≠ b →
      err xs B C a b ≠ 0 → err xs B C b a ≠ 0 →
      prod xs B C a b ≤ 1 ∧ prod xs B C b a ≤ 1 := by
    intro a ha b hb hab he hf
    rcases hrec a ha b hb hab with hz | hz
    · exact False.elim (he hz)
    · exact False.elim (hf hz)
  have h := bounded_multiplicity_hamming xs B C 1 nd hn symB symC diagB diagC hB hC hcap
  have hk : max (3 : Int) (1 + 1) = 3 := by decide
  rw [hk] at h
  exact h

#print axioms bounded_multiplicity_hamming
#print axioms no_reciprocal_hamming
end CliqueCover128

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 6000000

namespace CliqueCore128
open CliqueReciprocityDirector CliqueCover128
variable {V : Type} [DecidableEq V]

def mask (S : V → Bool) (u : V) : Int := if S u then 1 else 0
def size (xs : List V) (S : V → Bool) : Int := isum xs (mask S)
def cut (xs : List V) (B : V → V → Int) (U H : V → Bool) : Int :=
  dsum xs (fun u a => mask U u * mask H a * B u a)

theorem mask_union (S T : V → Bool) (u : V) :
    mask (fun v => S v || T v) u = mask S u + mask (fun v => T v && !S v) u := by
  cases hs : S u <;> cases ht : T u <;> simp [mask, hs, ht]

theorem cut_union (xs : List V) (B : V → V → Int) (U S T : V → Bool) :
    cut xs B U (fun v => S v || T v) =
      cut xs B U S + cut xs B U (fun v => T v && !S v) := by
  unfold cut
  rw [← dsum_add]
  apply isum_congr
  intro u _
  apply isum_congr
  intro a _
  change mask U u * mask (fun v => S v || T v) a * B u a =
    mask U u * mask S a * B u a + mask U u * mask (fun v => T v && !S v) a * B u a
  rw [mask_union, Int.mul_add, Int.add_mul]

theorem cut_symmetry (xs : List V) (B : V → V → Int) (U D : V → Bool)
    (symB : ∀ i j, B i j = B j i) : cut xs B U D = cut xs B D U := by
  unfold cut dsum
  rw [isum_swap]
  apply isum_congr
  intro a _
  apply isum_congr
  intro u _
  rw [symB u a, Int.mul_comm (mask U u) (mask D a)]

theorem cut_degree_bound (xs : List V) (B : V → V → Int) (U D : V → Bool)
    (r : Int) (symB : ∀ i j, B i j = B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (cap : ∀ a ∈ xs, D a = true → deg xs B a ≤ r) :
    cut xs B U D ≤ r * size xs D := by
  rw [cut_symmetry xs B U D symB]
  unfold cut dsum size
  rw [← isum_mul_left]
  apply isum_mono
  intro a ha
  cases hd : D a with
  | false => simp [mask, hd, isum_zero]
  | true =>
    have hs : isum xs (fun u => mask U u * B a u) ≤ deg xs B a := by
      apply isum_mono
      intro u _
      cases hu : U u with
      | false => simpa [mask, hu] using nonnegB a u
      | true => simp [mask, hu]
    have hc := cap a ha hd
    have he : isum xs (fun u => mask D a * mask U u * B a u) =
        isum xs (fun u => mask U u * B a u) := by simp [mask, hd]
    rw [he]
    have hm : r * mask D a = r := by simp [mask, hd]
    rw [hm]
    omega

theorem difference_size_le (xs : List V) (S T : V → Bool) :
    size xs (fun v => T v && !S v) ≤ size xs T := by
  apply isum_mono
  intro a _
  cases hs : S a <;> cases ht : T a <;> simp [mask, hs, ht]

/-- Literal finite incidence identity behind X-X_B <= r |H_C \\ H_B|.
No clean-vertex or spectral assumptions are used in this combinatorial step. -/
theorem core_incidence_difference (xs : List V) (B : V → V → Int)
    (U HB HC : V → Bool) (r : Int)
    (symB : ∀ i j, B i j = B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (lowB : ∀ a ∈ xs, HB a = false → deg xs B a ≤ r) :
    cut xs B U (fun v => HB v || HC v) - cut xs B U HB ≤
      r * size xs (fun v => HC v && !HB v) := by
  have cap : ∀ a ∈ xs, (HC a && !HB a) = true → deg xs B a ≤ r := by
    intro a ha hd
    cases hb : HB a with
    | false => exact lowB a ha hb
    | true => simp [hb] at hd
  have h := cut_degree_bound xs B U (fun v => HC v && !HB v) r symB nonnegB cap
  rw [cut_union]
  omega

/-- The asymmetric union-core budget with the full other-factor core size. -/
theorem core_incidence_bound (xs : List V) (B : V → V → Int)
    (U HB HC : V → Bool) (r : Int) (hr : 0 ≤ r)
    (symB : ∀ i j, B i j = B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (lowB : ∀ a ∈ xs, HB a = false → deg xs B a ≤ r) :
    cut xs B U (fun v => HB v || HC v) - cut xs B U HB ≤ r * size xs HC := by
  have h := core_incidence_difference xs B U HB HC r symB nonnegB lowB
  have hs := difference_size_le xs HB HC
  have hm := Int.mul_le_mul_of_nonneg_left hs hr
  omega

/-- If |H_C| <= e, the exact finite union-core loss is at most r e. -/
theorem core_incidence_error_budget (xs : List V) (B : V → V → Int)
    (U HB HC : V → Bool) (r e : Int) (hr : 0 ≤ r)
    (symB : ∀ i j, B i j = B j i)
    (nonnegB : ∀ i j, 0 ≤ B i j)
    (lowB : ∀ a ∈ xs, HB a = false → deg xs B a ≤ r)
    (hsize : size xs HC ≤ e) :
    cut xs B U (fun v => HB v || HC v) - cut xs B U HB ≤ r * e := by
  have h := core_incidence_bound xs B U HB HC r hr symB nonnegB lowB
  have hm := Int.mul_le_mul_of_nonneg_left hsize hr
  omega

#print axioms core_incidence_difference
#print axioms core_incidence_bound
#print axioms core_incidence_error_budget

/-- Moving from the union core to H_B loses at most re; if m >= 12e,
the factor-two incidence loss is explicit. -/
theorem core_weight_transfer (r m e X XB : Int) (hr : 0 ≤ r)
    (hm : 12 * e ≤ m) (hX : r * m ≤ 6 * X) (hloss : X - XB ≤ r * e) :
    r * m ≤ 12 * XB := by
  have hscale := Int.mul_le_mul_of_nonneg_left hm hr
  grind

/-- Arithmetic boundary of the large structural branch. Here w is b^2,
but only w >= 1 is needed. The rank-derived scalar premise stays explicit. -/
theorem large_branch_square (e m p w : Int) (he : 1 ≤ e) (hp : 1 ≤ p) (hw : 1 ≤ w)
    (hm : m ≤ 6 * e * p)
    (htrace : m * m * p * w ≤ 1296 * e * e * m * w + 1728 * e * e * e * p) :
    m * m ≤ 9504 * e * e * e := by
  have he0 : 0 ≤ e := by omega
  have hp0 : 0 ≤ p := by omega
  have hw0 : 0 ≤ w := by omega
  have he2 := Int.mul_nonneg he0 he0
  have he3 := Int.mul_nonneg he2 he0
  have hc : 0 ≤ 1296 * (e * e) * w :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) he2) hw0
  have hscale := Int.mul_le_mul_of_nonneg_right hm hc
  have hd : 0 ≤ 1728 * (e * e * e * p) :=
    Int.mul_nonneg (by decide) (Int.mul_nonneg he3 hp0)
  have hpad := Int.mul_le_mul_of_nonneg_left hw hd
  have hcombined : (m * m) * (p * w) ≤ (9504 * e * e * e) * (p * w) := by
    grind
  exact Int.le_of_mul_le_mul_right hcombined (Int.mul_pos (by omega) (by omega))

/-- Arithmetic boundary of the small structural branch, with the division
by p cleared exactly before applying the lemma. -/
theorem small_branch_square (e m p : Int) (he : 1 ≤ e) (hm0 : 0 ≤ m) (hp : 1 ≤ p)
    (hsmall : m * p ≤ 36 * e * e) (hm : m ≤ 6 * e * p) :
    m * m ≤ 216 * e * e * e := by
  have he0 : 0 ≤ e := by omega
  have hc : 0 ≤ 36 * e * e :=
    Int.mul_nonneg (Int.mul_nonneg (by decide) he0) he0
  have h := Int.mul_le_mul hsmall hm hm0 hc
  have hcombined : (m * m) * p ≤ (216 * e * e * e) * p := by grind
  exact Int.le_of_mul_le_mul_right hcombined (by omega)

theorem short_branch_square (e m : Int) (he : 1 ≤ e) (hm0 : 0 ≤ m)
    (hm : m ≤ 12 * e) : m * m ≤ 9504 * e * e * e := by
  have he0 : 0 ≤ e := by omega
  have he2 := Int.mul_nonneg he0 he0
  have he3 := Int.mul_nonneg he2 he0
  have hp := Int.mul_self_le_mul_self hm0 hm
  have hcube := Int.mul_le_mul_of_nonneg_left he he2
  grind

/-- Exact polynomial endpoint certificate, avoiding all square-root
rounding: m^2 <= 9504e^3 and t <= 2e imply (m+t)^2 <= 10000e^3. -/
theorem total_square_bound (e m t n : Int) (he : 1 ≤ e) (ht0 : 0 ≤ t)
    (ht : t ≤ 2 * e) (hn : n = m + t)
    (hm2 : m * m ≤ 9504 * e * e * e) : n * n ≤ 10000 * e * e * e := by
  have he0 : 0 ≤ e := by omega
  have he2 := Int.mul_nonneg he0 he0
  have he3 := Int.mul_nonneg he2 he0
  have hcube := Int.mul_le_mul_of_nonneg_left he he2
  have ht2 := Int.mul_self_le_mul_self ht0 ht
  have hyoung := Int.sq_nonneg (m - 49 * t)
  have hyid : (m - 49 * t) ^ 2 = m * m - 98 * (m * t) + 2401 * (t * t) := by grind
  have hnid : n * n = m * m + 2 * (m * t) + t * t := by rw [hn]; grind
  have htid : 2 * e * (2 * e) = 4 * (e * e) := by grind
  have hc9504 : 9504 * e * e * e = 9504 * (e * e * e) := by grind
  have hc10000 : 10000 * e * e * e = 10000 * (e * e * e) := by grind
  rw [hyid] at hyoung
  rw [htid] at ht2
  rw [hc9504] at hm2
  simp only [Int.mul_one] at hcube
  rw [hnid, hc10000]
  omega

/-- Any of the three exact scalar branches yields the announced n^2 bound.
The structural/rank reduction supplying the branch is an explicit premise. -/
theorem structural_branch_certificate (e m t n p w : Int)
    (he : 1 ≤ e) (hm0 : 0 ≤ m) (ht0 : 0 ≤ t) (hp : 1 ≤ p) (hw : 1 ≤ w)
    (ht : t ≤ 2 * e) (hn : n = m + t) (hm : m ≤ 6 * e * p)
    (hbranch : m ≤ 12 * e ∨ m * p ≤ 36 * e * e ∨
      m * m * p * w ≤ 1296 * e * e * m * w + 1728 * e * e * e * p) :
    n * n ≤ 10000 * e * e * e := by
  have he0 : 0 ≤ e := by omega
  have he3 := Int.mul_nonneg (Int.mul_nonneg he0 he0) he0
  have hsquare : m * m ≤ 9504 * e * e * e := by
    rcases hbranch with hs | hs | hl
    · exact short_branch_square e m he hm0 hs
    · have hsmall := small_branch_square e m p he hm0 hp hs hm
      grind
    · exact large_branch_square e m p w he hp hw hm hl
  exact total_square_bound e m t n he ht0 ht hn hsquare

#print axioms core_weight_transfer
#print axioms large_branch_square
#print axioms small_branch_square
#print axioms short_branch_square
#print axioms total_square_bound
#print axioms structural_branch_certificate
end CliqueCore128

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 8000000

namespace CliqueSupport128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128
variable {V : Type} [DecidableEq V]

def CleanAt (xs : List V) (B C : V → V → Int) (u : V) : Prop :=
  (∀ j ∈ xs, prod xs B C u j = target u j) ∧
  (∀ j ∈ xs, prod xs B C j u = target j u)

def CleanOn (xs : List V) (B C : V → V → Int) (U : V → Bool) : Prop :=
  ∀ u ∈ xs, U u = true → CleanAt xs B C u

def innerDegree (xs : List V) (B : V → V → Int) (U : V → Bool) (v : V) : Int :=
  isum xs (fun u => mask U u * B v u)

def rowSupport (xs : List V) (B C : V → V → Int) (a : V) (j : V) : Bool :=
  decide (err xs B C a j ≠ 0)

def degreeDefectSet (xs : List V) (B : V → V → Int) (v a : V) : Bool :=
  decide (deg xs B a ≠ deg xs B v)

theorem mask_nonneg (S : V → Bool) (u : V) : 0 ≤ mask S u := by
  cases h : S u <;> simp [mask, h]

theorem innerDegree_nonneg (xs : List V) (B : V → V → Int) (U : V → Bool) (v : V)
    (nonnegB : ∀ i j, 0 ≤ B i j) : 0 ≤ innerDegree xs B U v := by
  apply isum_nonneg
  intro u _
  exact Int.mul_nonneg (mask_nonneg U u) (nonnegB v u)

theorem exists_term_ne (xs : List V) (f : V → Int) (h : isum xs f ≠ 0) :
    ∃ a ∈ xs, f a ≠ 0 := by
  induction xs with
  | nil => simp [isum] at h
  | cons a xs ih =>
    by_cases ha : f a = 0
    · have ht : isum xs f ≠ 0 := by simpa [isum, ha] using h
      obtain ⟨b, hb, hf⟩ := ih ht
      exact ⟨b, by simp [hb], hf⟩
    · exact ⟨a, by simp, ha⟩

theorem err_transpose (xs : List V) (B C : V → V → Int) (a b : V)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i) :
    err xs C B a b = err xs B C b a := by
  unfold err
  rw [transpose_prod xs C B a b symC symB, target_sym a b]

/-- A clean row gives the literal row-support degree-defect identity. -/
theorem row_degree_defect (xs : List V) (B C : V → V → Int) (u a : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (ha : a ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanR : ∀ j ∈ xs, prod xs B C u j = target u j) :
    isum xs (fun j => err xs B C a j * B u j) = deg xs B a - deg xs B u := by
  have cleanT : ∀ j ∈ xs, prod xs C B j u = target j u := by
    intro j hj
    rw [transpose_prod xs C B j u symC symB, cleanR j hj, target_sym]
  have h := column_defect xs C B u a nd hu ha symC symB cleanT
  calc
    _ = isum xs (fun j => B u j * err xs C B j a) := by
      apply isum_congr
      intro j _
      rw [err_transpose xs B C j a symB symC, Int.mul_comm]
    _ = _ := h

theorem clean_B_degrees_equal (xs : List V) (B C : V → V → Int) (u v : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hv : v ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanU : ∀ j ∈ xs, prod xs B C u j = target u j)
    (cleanV : ∀ j ∈ xs, prod xs B C v j = target v j) : deg xs B u = deg xs B v := by
  have h := row_degree_defect xs B C u v nd hu hv symB symC cleanU
  have hz : isum xs (fun j => err xs B C v j * B u j) = 0 := by
    calc
      _ = isum xs (fun _ => 0) := by
        apply isum_congr
        intro j hj
        simp [err, cleanV j hj]
      _ = 0 := isum_zero xs
  rw [hz] at h
  omega

/-- Every clean vertex meets the error row support of every nonzero
first-factor degree defect. -/
theorem row_support_dominates (xs : List V) (B C : V → V → Int) (u a : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (ha : a ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (cleanR : ∀ j ∈ xs, prod xs B C u j = target u j)
    (hdefect : deg xs B a ≠ deg xs B u) :
    ∃ j ∈ xs, rowSupport xs B C a j = true ∧ B u j = 1 := by
  have h := row_degree_defect xs B C u a nd hu ha symB symC cleanR
  have hne : isum xs (fun j => err xs B C a j * B u j) ≠ 0 := by rw [h]; omega
  obtain ⟨j, hj, hjne⟩ := exists_term_ne xs _ hne
  have he : err xs B C a j ≠ 0 := by
    intro hz
    simp [hz] at hjne
  have hb : B u j = 1 := by
    rcases hB u j with hz | ho
    · simp [hz] at hjne
    · exact ho
  exact ⟨j, hj, by simp [rowSupport, he], hb⟩

/-- A literal domination/product count: a B-dominating set disjoint from
the clean column v has size at least the C-degree of v inside U. -/
theorem domination_product_charge (xs : List V) (B C : V → V → Int)
    (U F : V → Bool) (v : V)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (nonnegB : ∀ i j, 0 ≤ B i j) (nonnegC : ∀ i j, 0 ≤ C i j)
    (dominates : ∀ u ∈ xs, U u = true → ∃ j ∈ xs, F j = true ∧ B u j = 1)
    (cleanC : ∀ j ∈ xs, prod xs B C j v = target j v)
    (disjoint : ∀ j ∈ xs, F j = true → j ≠ v) :
    innerDegree xs C U v ≤ size xs F := by
  have hpoint : ∀ u ∈ xs, mask U u * C v u ≤
      isum xs (fun j => mask F j * B j u * C u v) := by
    intro u hu
    have nonneg : ∀ j ∈ xs, 0 ≤ mask F j * B j u * C u v := by
      intro j _
      exact Int.mul_nonneg (Int.mul_nonneg (mask_nonneg F j) (nonnegB j u)) (nonnegC u v)
    cases hU : U u with
    | false => simpa [mask, hU] using isum_nonneg xs _ nonneg
    | true =>
      obtain ⟨j, hj, hF, hB⟩ := dominates u hu hU
      have h := term_le_isum xs (fun j => mask F j * B j u * C u v) j hj nonneg
      have he : mask F j * B j u * C u v = C v u := by
        rw [symB j u, hB, symC u v]
        simp [mask, hF]
      rw [he] at h
      simpa [mask, hU] using h
  have lower := isum_mono xs (fun u => mask U u * C v u)
    (fun u => isum xs (fun j => mask F j * B j u * C u v)) hpoint
  have total : dsum xs (fun u j => mask F j * B j u * C u v) = size xs F := by
    unfold dsum
    rw [isum_swap]
    apply isum_congr
    intro j hj
    calc
      _ = mask F j * prod xs B C j v := by
        unfold prod
        rw [← isum_mul_left]
        apply isum_congr
        intro u _
        rw [Int.mul_assoc]
      _ = mask F j := by
        cases hF : F j with
        | false => simp [mask, hF]
        | true =>
          have hjv := disjoint j hj hF
          rw [cleanC j hj]
          simp [target, hjv]
  change innerDegree xs C U v ≤ dsum xs (fun u j => mask F j * B j u * C u v) at lower
  rw [total] at lower
  exact lower

theorem rowSupport_size (xs : List V) (B C : V → V → Int) (a : V) :
    size xs (rowSupport xs B C a) = isum xs (errorIndicator xs B C a) := by
  apply isum_congr
  intro j _
  by_cases h : err xs B C a j = 0 <;> simp [mask, rowSupport, errorIndicator, h]

/-- A nonzero B-degree defect forces at least c_v distinct errors in
that literal ordered row, for every clean vertex v. -/
theorem defect_row_support_bound (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v a : V) (nd : xs.Nodup) (hv : v ∈ xs) (ha : a ∈ xs)
    (hUv : U v = true) (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hdefect : deg xs B a ≠ deg xs B v) :
    innerDegree xs C U v ≤ isum xs (errorIndicator xs B C a) := by
  have cv := hclean v hv hUv
  have dom : ∀ u ∈ xs, U u = true →
      ∃ j ∈ xs, rowSupport xs B C a j = true ∧ B u j = 1 := by
    intro u hu hUu
    have cu := hclean u hu hUu
    have heq := clean_B_degrees_equal xs B C u v nd hu hv symB symC cu.1 cv.1
    have hd : deg xs B a ≠ deg xs B u := by omega
    exact row_support_dominates xs B C u a nd hu ha symB symC hB cu.1 hd
  have disjoint : ∀ j ∈ xs, rowSupport xs B C a j = true → j ≠ v := by
    intro j _ hF heq
    subst j
    have hz : err xs B C a v = 0 := by simp [err, cv.2 a ha]
    simp [rowSupport, hz] at hF
  have h := domination_product_charge xs B C U (rowSupport xs B C a) v symB symC
    (boolean_nonneg B hB) (boolean_nonneg C hC) dom cv.2 disjoint
  rw [rowSupport_size] at h
  exact h

#print axioms row_degree_defect
#print axioms clean_B_degrees_equal
#print axioms row_support_dominates
#print axioms domination_product_charge
#print axioms defect_row_support_bound

theorem errorIndicator_nonneg (xs : List V) (B C : V → V → Int) (a b : V) :
    0 ≤ errorIndicator xs B C a b := by
  unfold errorIndicator
  split <;> omega

/-- Every chosen B-degree-defect row contributes at least c_v errors;
the row supports are summed literally, so no disjointness premise is assumed. -/
theorem defect_support_charge (xs : List V) (B C : V → V → Int)
    (U D : V → Bool) (v : V) (nd : xs.Nodup) (hv : v ∈ xs)
    (hUv : U v = true) (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1)
    (hD : ∀ a ∈ xs, D a = true → deg xs B a ≠ deg xs B v) :
    size xs D * innerDegree xs C U v ≤ hammingError xs B C := by
  have hp : ∀ a ∈ xs, mask D a * innerDegree xs C U v ≤
      isum xs (errorIndicator xs B C a) := by
    intro a ha
    cases hd : D a with
    | false =>
      have h := isum_nonneg xs (errorIndicator xs B C a)
        (fun j _ => errorIndicator_nonneg xs B C a j)
      simpa [mask, hd] using h
    | true =>
      have h := defect_row_support_bound xs B C U v a nd hv ha hUv hclean symB symC hB hC (hD a ha hd)
      simpa [mask, hd] using h
  have h := isum_mono xs (fun a => mask D a * innerDegree xs C U v)
    (fun a => isum xs (errorIndicator xs B C a)) hp
  rw [isum_mul_right] at h
  exact h

/-- The high-B-degree set is a special case of the full defect support charge. -/
theorem high_B_core_support_charge (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v : V) (nd : xs.Nodup) (hv : v ∈ xs)
    (hUv : U v = true) (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    size xs (fun a => decide (deg xs B v < deg xs B a)) * innerDegree xs C U v ≤
      hammingError xs B C := by
  apply defect_support_charge xs B C U _ v nd hv hUv hclean symB symC hB hC
  intro a _ hD
  have hlt : deg xs B v < deg xs B a := by simpa using hD
  omega

/-- Exact degree-defect sum from a clean product column. -/
theorem degree_defect_sum (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (cleanC : ∀ j ∈ xs, prod xs B C j u = target j u) :
    isum xs (fun a => C u a * (deg xs B a - deg xs B u)) =
      (xs.length : Int) - 1 - deg xs B u * deg xs C u := by
  have cleanT : ∀ j ∈ xs, prod xs C B u j = target u j := by
    intro j hj
    rw [transpose_prod xs C B u j symC symB, cleanC j hj, target_sym]
  have hr : isum xs (fun j => prod xs C B u j) = (xs.length : Int) - 1 := by
    calc
      _ = isum xs (target u) := isum_congr xs _ _ cleanT
      _ = _ := sum_target xs u nd hu
  rw [row_sum] at hr
  calc
    _ = isum xs (fun a => C u a * deg xs B a) -
        isum xs (fun a => C u a * deg xs B u) := by
      rw [← isum_sub]
      apply isum_congr
      intro a _
      rw [Int.mul_sub]
    _ = (xs.length : Int) - 1 - deg xs C u * deg xs B u := by
      rw [hr, isum_mul_right]
      rfl
    _ = _ := by rw [Int.mul_comm (deg xs C u) (deg xs B u)]

/-- At nonfactorizable orders the full B-degree-defect set C-dominates
every clean vertex. This avoids any need to choose a sign subclass. -/
theorem defect_set_neighbor (xs : List V) (B C : V → V → Int) (u : V)
    (nd : xs.Nodup) (hu : u ∈ xs) (hn : xs.length % 4 ≠ 1)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) (cleanU : CleanAt xs B C u) :
    ∃ a ∈ xs, C u a = 1 ∧ deg xs B a ≠ deg xs B u := by
  have cleanT : ∀ j ∈ xs, prod xs C B u j = target u j := by
    intro j hj
    rw [transpose_prod xs C B u j symC symB, cleanU.2 j hj, target_sym]
  have hr := clean_degree_even xs B C u symC diagB diagC cleanU.1
  have hs := clean_degree_even xs C B u symB diagC diagB cleanT
  have hne := parity_nonzero xs.length (deg xs B u) (deg xs C u) hr hs hn
  have hsum := degree_defect_sum xs B C u nd hu symB symC cleanU.2
  have hsumne : isum xs (fun a => C u a * (deg xs B a - deg xs B u)) ≠ 0 := by
    rw [hsum]
    exact hne
  obtain ⟨a, ha, hterm⟩ := exists_term_ne xs _ hsumne
  have hc : C u a = 1 := by
    rcases hC u a with hz | ho
    · simp [hz] at hterm
    · exact ho
  have hd : deg xs B a ≠ deg xs B u := by
    intro hz
    simp [hz] at hterm
  exact ⟨a, ha, hc, hd⟩

theorem defect_set_dominates (xs : List V) (B C : V → V → Int) (U : V → Bool) (v : V)
    (nd : xs.Nodup) (hv : v ∈ xs) (hUv : U v = true) (hn : xs.length % 4 ≠ 1)
    (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    ∀ u ∈ xs, U u = true → ∃ a ∈ xs, degreeDefectSet xs B v a = true ∧ C u a = 1 := by
  intro u hu hUu
  have cu := hclean u hu hUu
  have cv := hclean v hv hUv
  obtain ⟨a, ha, hc, hd⟩ := defect_set_neighbor xs B C u nd hu hn symB symC diagB diagC hC cu
  have heq := clean_B_degrees_equal xs B C u v nd hu hv symB symC cu.1 cv.1
  have hdv : deg xs B a ≠ deg xs B v := by omega
  exact ⟨a, ha, by simp [degreeDefectSet, hdv], hc⟩

/-- Full graph-to-support bridge: for any two clean vertices v,w,
their respective internal B- and C-degrees have product at most e.
Choosing vertices realizing the two maxima gives b*c <= e. -/
theorem clean_internal_degree_product_bound (xs : List V) (B C : V → V → Int)
    (U : V → Bool) (v w : V) (nd : xs.Nodup) (hv : v ∈ xs) (hw : w ∈ xs)
    (hUv : U v = true) (hUw : U w = true) (hn : xs.length % 4 ≠ 1)
    (hclean : CleanOn xs B C U)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (diagB : ∀ i, B i i = 0) (diagC : ∀ i, C i i = 0)
    (hB : ∀ i j, B i j = 0 ∨ B i j = 1)
    (hC : ∀ i j, C i j = 0 ∨ C i j = 1) :
    innerDegree xs B U v * innerDegree xs C U w ≤ hammingError xs B C := by
  let D : V → Bool := degreeDefectSet xs B w
  have cv := hclean v hv hUv
  have cw := hclean w hw hUw
  have dom : ∀ u ∈ xs, U u = true → ∃ a ∈ xs, D a = true ∧ C u a = 1 :=
    defect_set_dominates xs B C U w nd hw hUw hn hclean symB symC diagB diagC hC
  have cleanT : ∀ j ∈ xs, prod xs C B j v = target j v := by
    intro j hj
    rw [transpose_prod xs C B j v symC symB, cv.1 j hj, target_sym]
  have disjoint : ∀ j ∈ xs, D j = true → j ≠ v := by
    intro j _ hD hjv
    subst j
    have heq := clean_B_degrees_equal xs B C v w nd hv hw symB symC cv.1 cw.1
    simp [D, degreeDefectSet, heq] at hD
  have lower := domination_product_charge xs C B U D v symC symB
    (boolean_nonneg C hC) (boolean_nonneg B hB) dom cleanT disjoint
  have selected : ∀ a ∈ xs, D a = true → deg xs B a ≠ deg xs B w := by
    intro a _ hD
    simpa [D, degreeDefectSet] using hD
  have upper := defect_support_charge xs B C U D w nd hw hUw hclean symB symC hB hC selected
  have hc0 := innerDegree_nonneg xs C U w (boolean_nonneg C hC)
  have hmul := Int.mul_le_mul_of_nonneg_right lower hc0
  omega

#print axioms defect_support_charge
#print axioms high_B_core_support_charge
#print axioms degree_defect_sum
#print axioms defect_set_neighbor
#print axioms defect_set_dominates
#print axioms clean_internal_degree_product_bound
end CliqueSupport128

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 10000000

namespace CliqueBlock128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128
variable {V : Type} [DecidableEq V]

theorem isum_append (us ts : List V) (f : V → Int) :
    isum (us ++ ts) f = isum us f + isum ts f := by
  induction us with
  | nil => simp [isum]
  | cons u us ih => simp only [List.cons_append, isum, ih]; omega

theorem isum_eq_zero (xs : List V) (f : V → Int) (h : ∀ a ∈ xs, f a = 0) :
    isum xs f = 0 := by
  calc
    _ = isum xs (fun _ => 0) := isum_congr xs f _ h
    _ = 0 := isum_zero xs

theorem prod_append (us ts : List V) (A B : V → V → Int) (u v : V) :
    prod (us ++ ts) A B u v = prod us A B u v + prod ts A B u v :=
  isum_append us ts _

theorem deg_append (us ts : List V) (B : V → V → Int) (u : V) :
    deg (us ++ ts) B u = deg us B u + deg ts B u :=
  isum_append us ts _

theorem product_nonneg_general (xs : List V) (A B : V → V → Int)
    (hA : ∀ u v, 0 ≤ A u v) (hB : ∀ u v, 0 ≤ B u v) (u v : V) :
    0 ≤ prod xs A B u v :=
  isum_nonneg xs _ (fun a _ => Int.mul_nonneg (hA u a) (hB a v))

theorem prod_assoc_lists (xs ys : List V) (A B C : V → V → Int) :
    prod xs A (prod ys B C) = prod ys (prod xs A B) C := by
  funext u v
  unfold prod
  calc
    _ = isum xs (fun x => isum ys (fun y => A u x * (B x y * C y v))) := by
      apply isum_congr
      intro x _
      exact (isum_mul_left ys (A u x) (fun y => B x y * C y v)).symm
    _ = isum ys (fun y => isum xs (fun x => A u x * (B x y * C y v))) := isum_swap xs ys _
    _ = _ := by
      apply isum_congr
      intro y _
      rw [← isum_mul_right]
      apply isum_congr
      intro x _
      rw [Int.mul_assoc]

theorem prod_sub_right (xs : List V) (A B C : V → V → Int) :
    prod xs A (fun u v => B u v - C u v) =
      (fun u v => prod xs A B u v - prod xs A C u v) := by
  funext u v
  unfold prod
  rw [← isum_sub]
  apply isum_congr
  intro a _
  rw [Int.mul_sub]

theorem prod_sub_left (xs : List V) (A B C : V → V → Int) :
    prod xs (fun u v => A u v - B u v) C =
      (fun u v => prod xs A C u v - prod xs B C u v) := by
  funext u v
  unfold prod
  rw [← isum_sub]
  apply isum_congr
  intro a _
  rw [Int.sub_mul]

/-- Exact mixed-index sandwich reassociation; no matrix hypotheses. -/
theorem sandwich_reassociate (ts xs : List V) (B C : V → V → Int) :
    prod ts (prod ts C (prod xs B C)) B =
      prod xs (prod ts C B) (prod ts C B) := by
  rw [prod_assoc_lists ts xs C B C]
  exact (prod_assoc_lists xs ts (prod ts C B) C B).symm

/-- Weighted J-I identity on a duplicate-free list. -/
theorem weighted_target (xs : List V) (f g : V → Int) (nd : xs.Nodup) :
    dsum xs (fun a b => f a * target a b * g b) =
      isum xs f * isum xs g - isum xs (fun a => f a * g a) := by
  have inner : ∀ a ∈ xs, isum xs (fun b => f a * target a b * g b) =
      f a * isum xs g - f a * g a := by
    intro a ha
    calc
      _ = isum xs (fun b => f a * g b - (if b = a then f a * g b else 0)) := by
        apply isum_congr
        intro b _
        by_cases hab : a = b
        · subst b; simp [target]
        · simp [target, hab, Ne.symm hab]
      _ = _ := by
        rw [isum_sub, isum_mul_left, isum_delta xs a (fun b => f a * g b) nd]
        simp [ha]
  calc
    _ = isum xs (fun a => f a * isum xs g - f a * g a) := isum_congr xs _ _ inner
    _ = _ := by rw [isum_sub, isum_mul_right]

/-- A sandwich with J-I, written as literal ordinary matrix products. -/
theorem target_sandwich (ts : List V) (B C : V → V → Int) (u : V)
    (nd : ts.Nodup) (symB : ∀ a b, B a b = B b a) :
    prod ts (prod ts C target) B u u =
      deg ts C u * deg ts B u - prod ts C B u u := by
  have he : prod ts (prod ts C target) B u u =
      dsum ts (fun a b => C u a * target a b * B u b) := by
    unfold prod dsum
    rw [isum_swap]
    apply isum_congr
    intro b _
    rw [← isum_mul_right]
    apply isum_congr
    intro a _
    rw [symB b u]
  rw [he, weighted_target ts (C u) (B u) nd]
  congr 1
  apply isum_congr
  intro a _
  rw [symB u a]

#print axioms sandwich_reassociate
#print axioms target_sandwich

theorem sandwich_restrict (us ts : List V) (A E B : V → V → Int) (u v : V)
    (zeroR : ∀ a ∈ us, ∀ b ∈ us ++ ts, E a b = 0)
    (zeroC : ∀ b ∈ us, ∀ a ∈ us ++ ts, E a b = 0) :
    prod (us ++ ts) (prod (us ++ ts) A E) B u v =
      prod ts (prod ts A E) B u v := by
  have hcol : ∀ b ∈ us, prod (us ++ ts) A E u b = 0 := by
    intro b hb
    apply isum_eq_zero
    intro a ha
    rw [zeroC b hb a ha, Int.mul_zero]
  have hrow : ∀ b ∈ us ++ ts, prod us A E u b = 0 := by
    intro b hb
    apply isum_eq_zero
    intro a ha
    rw [zeroR a ha b hb, Int.mul_zero]
  have hu0 : prod us (prod (us ++ ts) A E) B u v = 0 := by
    apply isum_eq_zero
    intro b hb
    rw [hcol b hb, Int.zero_mul]
  rw [prod_append, hu0, Int.zero_add]
  apply isum_congr
  intro b hb
  have hbfull : b ∈ us ++ ts := List.mem_append_right us hb
  rw [prod_append, hrow b hbfull, Int.zero_add]

/-- Restriction of the exact reverse-error identity to the dirty block. -/
theorem clean_error_sandwich (us ts : List V) (B C : V → V → Int) (u : V)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (clean : ∀ v ∈ us, CleanAt (us ++ ts) B C v) :
    ((us ++ ts).length : Int) - 1 - deg (us ++ ts) B u * deg (us ++ ts) C u =
      prod ts (prod ts C (err (us ++ ts) B C)) B u u := by
  have cu := clean u hu
  have h := reverse_error_identity (us ++ ts) B C u nd
    (List.mem_append_left ts hu) symB symC cu.1 cu.2
  have full : isum (us ++ ts) (fun b => isum (us ++ ts)
      (fun a => B u b * C u a * err (us ++ ts) B C a b)) =
      prod (us ++ ts) (prod (us ++ ts) C (err (us ++ ts) B C)) B u u := by
    unfold prod
    apply isum_congr
    intro b _
    rw [← isum_mul_right]
    apply isum_congr
    intro a _
    rw [symB b u]
    grind
  have zeroR : ∀ a ∈ us, ∀ b ∈ us ++ ts, err (us ++ ts) B C a b = 0 := by
    intro a ha b hb
    simp [err, (clean a ha).1 b hb]
  have zeroC : ∀ b ∈ us, ∀ a ∈ us ++ ts, err (us ++ ts) B C a b = 0 := by
    intro b hb a ha
    simp [err, (clean b hb).2 a ha]
  rw [full, sandwich_restrict us ts C (err (us ++ ts) B C) B u u zeroR zeroC] at h
  exact h

theorem clean_diagonal_parts (us ts : List V) (B C : V → V → Int) (u : V)
    (hu : u ∈ us ++ ts)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (cleanU : CleanAt (us ++ ts) B C u) :
    prod us C B u u = 0 ∧ prod ts C B u u = 0 := by
  have hz : prod (us ++ ts) C B u u = 0 := by
    rw [transpose_prod (us ++ ts) C B u u symC symB, cleanU.1 u hu]
    simp [target]
  rw [prod_append] at hz
  have hU := product_nonneg_general us C B nonnegC nonnegB u u
  have hT := product_nonneg_general ts C B nonnegC nonnegB u u
  omega

/-- Exact scalar block cancellation, before dropping any nonnegative terms.
D is the literal product C[*,T]B[T,*]. -/
theorem block_sandwich_identity (us ts : List V) (B C : V → V → Int) (u : V)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (clean : ∀ v ∈ us, CleanAt (us ++ ts) B C v) :
    ((us ++ ts).length : Int) - 1 - deg (us ++ ts) B u * deg (us ++ ts) C u =
      prod us (prod ts C B) (prod ts C B) u u +
      prod ts (prod ts C B) (prod ts C B) u u - deg ts C u * deg ts B u := by
  have h := clean_error_sandwich us ts B C u nd hu symB symC clean
  have ndT : ts.Nodup := (List.nodup_append.mp nd).2.1
  have hz := (clean_diagonal_parts us ts B C u (List.mem_append_left ts hu)
    symB symC nonnegB nonnegC (clean u hu)).2
  change _ = prod ts (prod ts C (fun a b => prod (us ++ ts) B C a b - target a b)) B u u at h
  rw [prod_sub_right, prod_sub_left, sandwich_reassociate] at h
  change _ = prod (us ++ ts) (prod ts C B) (prod ts C B) u u -
    prod ts (prod ts C target) B u u at h
  rw [prod_append, target_sandwich ts B C u ndT symB, hz] at h
  simpa only [Int.sub_zero] using h

#print axioms clean_error_sandwich
#print axioms block_sandwich_identity

theorem border_entry (us ts : List V) (B C : V → V → Int) (u v : V)
    (hv : v ∈ us ++ ts)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (cleanU : CleanAt (us ++ ts) B C u) :
    prod ts C B u v = target u v - prod us C B u v := by
  have h : prod (us ++ ts) C B u v = target u v := by
    rw [transpose_prod (us ++ ts) C B u v symC symB, cleanU.2 v hv, target_sym]
  rw [prod_append] at h
  omega

/-- Exact expansion of the clean-block diagonal square D^2. -/
theorem border_square_expansion (us ts : List V) (B C : V → V → Int) (u : V)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us)
    (symB : ∀ a b, B a b = B b a) (symC : ∀ a b, C a b = C b a)
    (nonnegB : ∀ a b, 0 ≤ B a b) (nonnegC : ∀ a b, 0 ≤ C a b)
    (clean : ∀ v ∈ us, CleanAt (us ++ ts) B C v) :
    prod us (prod ts C B) (prod ts C B) u u =
      (us.length : Int) - 1 - isum us (fun v => prod us C B u v) -
      isum us (fun v => prod us C B v u) + prod us (prod us C B) (prod us C B) u u := by
  have ndU : us.Nodup := (List.nodup_append.mp nd).1
  have huFull : u ∈ us ++ ts := List.mem_append_left ts hu
  have hdiag := (clean_diagonal_parts us ts B C u huFull
    symB symC nonnegB nonnegC (clean u hu)).1
  have he : prod us (prod ts C B) (prod ts C B) u u =
      isum us (fun v => target u v - prod us C B u v - prod us C B v u +
        prod us C B u v * prod us C B v u) := by
    apply isum_congr
    intro v hv
    have hvFull : v ∈ us ++ ts := List.mem_append_left ts hv
    rw [border_entry us ts B C u v hvFull symB symC (clean u hu),
      border_entry us ts B C v u huFull symB symC (clean v hv)]
    by_cases huv : u = v
    · subst v
      simp [target, hdiag]
    · simp [target, huv, Ne.symm huv]
      grind
  rw [he, isum_add, isum_sub, isum_sub, sum_target us u ndU hu]
  rfl

theorem internal_row_bound (us : List V) (A B : V → V → Int) (u : V) (b : Int)
    (nonnegA : ∀ i j, 0 ≤ A i j) (capB : ∀ v ∈ us, deg us B v ≤ b) :
    isum us (fun v => prod us A B u v) ≤ b * deg us A u := by
  rw [row_sum]
  have h := isum_mono us (fun w => A u w * deg us B w) (fun w => A u w * b)
    (fun w hw => Int.mul_le_mul_of_nonneg_left (capB w hw) (nonnegA u w))
  rw [isum_mul_right] at h
  rw [Int.mul_comm b (deg us A u)]
  exact h

theorem internal_column_bound (us : List V) (B C : V → V → Int) (u : V) (c : Int)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (nonnegB : ∀ i j, 0 ≤ B i j) (capC : ∀ v ∈ us, deg us C v ≤ c) :
    isum us (fun v => prod us C B v u) ≤ c * deg us B u := by
  have he : isum us (fun v => prod us C B v u) = isum us (fun v => prod us B C u v) := by
    apply isum_congr
    intro v _
    exact transpose_prod us C B v u symC symB
  rw [he]
  exact internal_row_bound us B C u c nonnegB capC

theorem block_scalar_cancel (m t r s bu cu x z b c R C H K : Int)
    (hr : r = bu + x) (hs : s = cu + z)
    (heq : m + t - 1 - r * s = m - 1 - R - C + H + K - z * x)
    (hH : 0 ≤ H) (hK : 0 ≤ K) (hR : R ≤ b * cu) (hC : C ≤ c * bu) :
    (r - b) * cu + (s - c) * bu - bu * cu ≤ t := by
  have hid : t - ((r - b) * cu + (s - c) * bu - bu * cu) =
      H + K + (b * cu - R) + (c * bu - C) := by grind
  omega

/-- Full literal block-diagonal cancellation bound. The clean and dirty
vertex lists form the entire vertex enumeration; no block identities or
walk-count inequalities are supplied as premises. -/
theorem block_degree_bound (us ts : List V) (B C : V → V → Int) (u : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (nonnegB : ∀ a d, 0 ≤ B a d) (nonnegC : ∀ a d, 0 ≤ C a d)
    (clean : ∀ v ∈ us, CleanAt (us ++ ts) B C v)
    (capB : ∀ v ∈ us, deg us B v ≤ b) (capC : ∀ v ∈ us, deg us C v ≤ c) :
    (deg (us ++ ts) B u - b) * deg us C u +
      (deg (us ++ ts) C u - c) * deg us B u - deg us B u * deg us C u ≤ (ts.length : Int) := by
  let H : V → V → Int := prod us C B
  let D : V → V → Int := prod ts C B
  have h := block_sandwich_identity us ts B C u nd hu symB symC nonnegB nonnegC clean
  rw [border_square_expansion us ts B C u nd hu symB symC nonnegB nonnegC clean] at h
  have hlen : ((us ++ ts).length : Int) = (us.length : Int) + (ts.length : Int) := by simp
  rw [hlen] at h
  have hH : ∀ a d, 0 ≤ H a d := product_nonneg_general us C B nonnegC nonnegB
  have hD : ∀ a d, 0 ≤ D a d := product_nonneg_general ts C B nonnegC nonnegB
  have hHH := product_nonneg_general us H H hH hH u u
  have hDD := product_nonneg_general ts D D hD hD u u
  have hrow := internal_row_bound us C B u b nonnegC capB
  have hcol := internal_column_bound us B C u c symB symC nonnegB capC
  exact block_scalar_cancel (us.length : Int) (ts.length : Int)
    (deg (us ++ ts) B u) (deg (us ++ ts) C u) (deg us B u) (deg us C u)
    (deg ts B u) (deg ts C u) b c (isum us (H u)) (isum us (fun v => H v u))
    (prod us H H u u) (prod ts D D u u) (deg_append us ts B u) (deg_append us ts C u)
    h hHH hDD hrow hcol

#print axioms border_square_expansion
#print axioms block_degree_bound

theorem clean_transpose_block (us ts : List V) (B C : V → V → Int)
    (symB : ∀ i j, B i j = B j i) (symC : ∀ i j, C i j = C j i)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u) :
    ∀ u ∈ us, CleanAt (us ++ ts) C B u := by
  intro u hu
  constructor
  · intro j hj
    rw [transpose_prod (us ++ ts) C B u j symC symB, (clean u hu).2 j hj, target_sym]
  · intro j hj
    rw [transpose_prod (us ++ ts) C B j u symC symB, (clean u hu).1 j hj, target_sym]

/-- At an internal B-degree maximum, the full C-degree obeys the exact
cleared bound b*s <= 2*b*c+t. -/
theorem total_C_degree_bound (us ts : List V) (B C : V → V → Int) (u : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (nonnegB : ∀ a d, 0 ≤ B a d) (nonnegC : ∀ a d, 0 ≤ C a d)
    (clean : ∀ v ∈ us, CleanAt (us ++ ts) B C v)
    (capB : ∀ v ∈ us, deg us B v ≤ b) (capC : ∀ v ∈ us, deg us C v ≤ c)
    (maximumB : deg us B u = b) :
    b * deg (us ++ ts) C u ≤ 2 * b * c + (ts.length : Int) := by
  have h := block_degree_bound us ts B C u b c nd hu symB symC nonnegB nonnegC clean capB capC
  rw [maximumB] at h
  have hcu0 : 0 ≤ deg us C u := isum_nonneg us (C u) (fun v _ => nonnegC u v)
  have hb0 : 0 ≤ b := by
    rw [← maximumB]
    exact isum_nonneg us (B u) (fun v _ => nonnegB u v)
  have hx0 : 0 ≤ deg ts B u := isum_nonneg ts (B u) (fun v _ => nonnegB u v)
  have hr := deg_append us ts B u
  rw [maximumB] at hr
  have hrb : 0 ≤ deg (us ++ ts) B u - b := by omega
  have hpositive := Int.mul_nonneg hrb hcu0
  have hcap := Int.mul_le_mul_of_nonneg_left (capC u hu) hb0
  grind

/-- Both total-degree bounds at one clean reference vertex, with actual
vertices attaining the two internal maxima. -/
theorem total_degree_bounds (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hv : v ∈ us) (hw : w ∈ us)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (nonnegB : ∀ a d, 0 ≤ B a d) (nonnegC : ∀ a d, 0 ≤ C a d)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (capB : ∀ u ∈ us, deg us B u ≤ b) (capC : ∀ u ∈ us, deg us C u ≤ c)
    (maximumB : deg us B v = b) (maximumC : deg us C w = c) :
    b * deg (us ++ ts) C v ≤ 2 * b * c + (ts.length : Int) ∧
    c * deg (us ++ ts) B v ≤ 2 * b * c + (ts.length : Int) := by
  constructor
  · exact total_C_degree_bound us ts B C v b c nd hv symB symC nonnegB nonnegC clean capB capC maximumB
  · have swapped := clean_transpose_block us ts B C symB symC clean
    have h := total_C_degree_bound us ts C B w c b nd hw symC symB nonnegC nonnegB swapped capC capB maximumC
    have heq := clean_B_degrees_equal (us ++ ts) B C v w nd
      (List.mem_append_left ts hv) (List.mem_append_left ts hw) symB symC (clean v hv).1 (clean w hw).1
    grind

#print axioms total_C_degree_bound
#print axioms total_degree_bounds

def cleanSelector (us : List V) (u : V) : Bool := decide (u ∈ us)

theorem selected_sum_partition (us ts : List V) (f : V → Int) (nd : (us ++ ts).Nodup) :
    isum (us ++ ts) (fun u => mask (cleanSelector us) u * f u) = isum us f := by
  have hdis := (List.nodup_append.mp nd).2.2
  have hU : isum us (fun u => mask (cleanSelector us) u * f u) = isum us f := by
    apply isum_congr
    intro u hu
    simp [mask, cleanSelector, hu]
  have hT : isum ts (fun u => mask (cleanSelector us) u * f u) = 0 := by
    apply isum_eq_zero
    intro u hu
    have hnot : u ∉ us := by
      intro hus
      exact hdis u hus u hu rfl
    simp [mask, cleanSelector, hnot]
  rw [isum_append, hU, hT, Int.add_zero]

theorem innerDegree_partition (us ts : List V) (B : V → V → Int) (v : V)
    (nd : (us ++ ts).Nodup) :
    innerDegree (us ++ ts) B (cleanSelector us) v = deg us B v :=
  selected_sum_partition us ts (B v) nd

/-- Full support charge in the clean/dirty block notation, with no
unproved correspondence between selected degrees and block degrees. -/
theorem partition_internal_product_bound (us ts : List V) (B C : V → V → Int) (v w : V)
    (nd : (us ++ ts).Nodup) (hv : v ∈ us) (hw : w ∈ us) (hn : (us ++ ts).length % 4 ≠ 1)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (diagB : ∀ a, B a a = 0) (diagC : ∀ a, C a a = 0)
    (hB : ∀ a d, B a d = 0 ∨ B a d = 1) (hC : ∀ a d, C a d = 0 ∨ C a d = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u) :
    deg us B v * deg us C w ≤ hammingError (us ++ ts) B C := by
  have hclean : CleanOn (us ++ ts) B C (cleanSelector us) := by
    intro u _ hU
    have hu : u ∈ us := by simpa [cleanSelector] using hU
    exact clean u hu
  have hUv : cleanSelector us v = true := by simp [cleanSelector, hv]
  have hUw : cleanSelector us w = true := by simp [cleanSelector, hw]
  have h := clean_internal_degree_product_bound (us ++ ts) B C (cleanSelector us) v w nd
    (List.mem_append_left ts hv) (List.mem_append_left ts hw) hUv hUw hn hclean
    symB symC diagB diagC hB hC
  rw [innerDegree_partition us ts B v nd, innerDegree_partition us ts C w nd] at h
  exact h

/-- The exact endpoint count t <= 2e, derived from the literal dirty-vertex
definition rather than supplied as a scalar bound. -/
theorem dirty_vertex_bound (us ts : List V) (B C : V → V → Int)
    (dirty : ∀ u ∈ ts, ∃ v ∈ us ++ ts,
      err (us ++ ts) B C u v ≠ 0 ∨ err (us ++ ts) B C v u ≠ 0) :
    (ts.length : Int) ≤ 2 * hammingError (us ++ ts) B C := by
  have hlocal : ∀ u ∈ ts, 1 ≤ isum (us ++ ts) (incident (us ++ ts) B C u) := by
    intro u hu
    obtain ⟨v, hv, he⟩ := dirty u hu
    have h := term_le_isum (us ++ ts) (incident (us ++ ts) B C u) v hv
      (fun a _ => incident_nonneg (us ++ ts) B C u a)
    have hone : incident (us ++ ts) B C u v = 1 := by simp [incident, he]
    rw [hone] at h
    exact h
  have h1 := isum_mono ts (fun _ => 1)
    (fun u => isum (us ++ ts) (incident (us ++ ts) B C u)) hlocal
  rw [isum_one] at h1
  have hcleanNonneg : 0 ≤ isum us (fun u => isum (us ++ ts) (incident (us ++ ts) B C u)) :=
    isum_nonneg us _ (fun u _ => isum_nonneg (us ++ ts) _
      (fun a _ => incident_nonneg (us ++ ts) B C u a))
  have hsplit : dsum (us ++ ts) (incident (us ++ ts) B C) =
      isum us (fun u => isum (us ++ ts) (incident (us ++ ts) B C u)) +
      isum ts (fun u => isum (us ++ ts) (incident (us ++ ts) B C u)) :=
    isum_append us ts _
  have pairBound : ∀ u ∈ us ++ ts, ∀ v ∈ us ++ ts,
      incident (us ++ ts) B C u v ≤
      errorIndicator (us ++ ts) B C u v + errorIndicator (us ++ ts) B C v u := by
    intro u _ v _
    by_cases he : err (us ++ ts) B C u v = 0 <;>
      by_cases hf : err (us ++ ts) B C v u = 0 <;> simp [incident, errorIndicator, he, hf]
  have h2 := dsum_mono (us ++ ts) (incident (us ++ ts) B C)
    (fun u v => errorIndicator (us ++ ts) B C u v + errorIndicator (us ++ ts) B C v u) pairBound
  rw [dsum_add, dsum_transpose (us ++ ts) (errorIndicator (us ++ ts) B C)] at h2
  change dsum (us ++ ts) (incident (us ++ ts) B C) ≤
    hammingError (us ++ ts) B C + hammingError (us ++ ts) B C at h2
  omega

/-- All graph-to-scalar degree estimates used by the two-thirds argument:
b*c <= e, b*s <= 4e and c*r <= 4e. No support or block count is assumed. -/
theorem full_degree_error_bounds (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hv : v ∈ us) (hw : w ∈ us) (hn : (us ++ ts).length % 4 ≠ 1)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (diagB : ∀ a, B a a = 0) (diagC : ∀ a, C a a = 0)
    (hB : ∀ a d, B a d = 0 ∨ B a d = 1) (hC : ∀ a d, C a d = 0 ∨ C a d = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (dirty : ∀ u ∈ ts, ∃ a ∈ us ++ ts,
      err (us ++ ts) B C u a ≠ 0 ∨ err (us ++ ts) B C a u ≠ 0)
    (capB : ∀ u ∈ us, deg us B u ≤ b) (capC : ∀ u ∈ us, deg us C u ≤ c)
    (maximumB : deg us B v = b) (maximumC : deg us C w = c) :
    b * c ≤ hammingError (us ++ ts) B C ∧
    b * deg (us ++ ts) C v ≤ 4 * hammingError (us ++ ts) B C ∧
    c * deg (us ++ ts) B v ≤ 4 * hammingError (us ++ ts) B C := by
  have hp := partition_internal_product_bound us ts B C v w nd hv hw hn
    symB symC diagB diagC hB hC clean
  rw [maximumB, maximumC] at hp
  have ht := dirty_vertex_bound us ts B C dirty
  have hd := total_degree_bounds us ts B C v w b c nd hv hw symB symC
    (boolean_nonneg B hB) (boolean_nonneg C hC) clean capB capC maximumB maximumC
  have hcoef : 2 * b * c = 2 * (b * c) := by grind
  rw [hcoef] at hd
  omega

#print axioms partition_internal_product_bound
#print axioms dirty_vertex_bound
#print axioms full_degree_error_bounds

/-- Full-graph cleared form of p*q <= 16e^2, where p=b*c and q=r*s. -/
theorem full_total_degree_product_bound (us ts : List V) (B C : V → V → Int) (v w : V) (b c : Int)
    (nd : (us ++ ts).Nodup) (hv : v ∈ us) (hw : w ∈ us) (hn : (us ++ ts).length % 4 ≠ 1)
    (symB : ∀ a d, B a d = B d a) (symC : ∀ a d, C a d = C d a)
    (diagB : ∀ a, B a a = 0) (diagC : ∀ a, C a a = 0)
    (hB : ∀ a d, B a d = 0 ∨ B a d = 1) (hC : ∀ a d, C a d = 0 ∨ C a d = 1)
    (clean : ∀ u ∈ us, CleanAt (us ++ ts) B C u)
    (dirty : ∀ u ∈ ts, ∃ a ∈ us ++ ts,
      err (us ++ ts) B C u a ≠ 0 ∨ err (us ++ ts) B C a u ≠ 0)
    (capB : ∀ u ∈ us, deg us B u ≤ b) (capC : ∀ u ∈ us, deg us C u ≤ c)
    (maximumB : deg us B v = b) (maximumC : deg us C w = c) :
    (b * c) * (deg (us ++ ts) B v * deg (us ++ ts) C v) ≤
      16 * hammingError (us ++ ts) B C * hammingError (us ++ ts) B C := by
  have hd := full_degree_error_bounds us ts B C v w b c nd hv hw hn symB symC
    diagB diagC hB hC clean dirty capB capC maximumB maximumC
  have hb0 : 0 ≤ b := by
    rw [← maximumB]
    exact isum_nonneg us (B v) (fun u _ => boolean_nonneg B hB v u)
  have hs0 : 0 ≤ deg (us ++ ts) C v :=
    isum_nonneg (us ++ ts) (C v) (fun u _ => boolean_nonneg C hC v u)
  have he0 : 0 ≤ hammingError (us ++ ts) B C :=
    isum_nonneg (us ++ ts) _ (fun a _ => isum_nonneg (us ++ ts) _
      (fun d _ => errorIndicator_nonneg (us ++ ts) B C a d))
  have h := Int.mul_le_mul hd.2.2 hd.2.1 (Int.mul_nonneg hb0 hs0)
    (Int.mul_nonneg (by decide) he0)
  grind

#print axioms full_total_degree_product_bound
end CliqueBlock128


/- New complete literal-matrix pure-bipartite obstruction. -/

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 100000

namespace CliqueBipartiteObstruction128
open CliqueReciprocityDirector CliqueCover128 CliqueCore128 CliqueSupport128 CliqueBlock128
variable {V : Type} [DecidableEq V]

/-- A symmetric zero-diagonal matrix cannot have a nonzero entry if
    its J-I product is constant along each row. This is integral algebra,
    with no positivity or Boolean-entry assumption. -/
theorem row_constant_target_forces_zero
    (us : List V) (C : V → V → Int) (y : V → Int)
    (symC : ∀u v, C u v = C v u)
    (diagC : ∀u, C u u = 0)
    (row : ∀u ∈ us, ∀v ∈ us, deg us C v - C u v = y u) :
    ∀u ∈ us, ∀v ∈ us, C u v = 0 := by
  intro u hu v hv
  have huu := row u hu u hu
  have hvv := row v hv v hv
  have huv := row u hu v hv
  have hvu := row v hv u hu
  rw [diagC u] at huu
  rw [diagC v] at hvv
  rw [symC v u] at hvu
  omega

/-- If B has no edges within either side of a nonempty proper partition,
    the vertices of one whole side cannot all have exact rows and columns
    in BC against J-I. The conclusion holds for arbitrary integral factors
    under symmetry and a zero diagonal for C; no degree restriction, error
    count, residue condition, or binary-entry hypothesis is needed. -/
theorem pure_bipartite_factor_impossible
    (us ts : List V) (B C : V → V → Int) (u a : V)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us) (ha : a ∈ ts)
    (symB : ∀i j, B i j = B j i)
    (symC : ∀i j, C i j = C j i)
    (diagC : ∀i, C i i = 0)
    (zeroUU : ∀i ∈ us, ∀j ∈ us, B i j = 0)
    (zeroTT : ∀i ∈ ts, ∀j ∈ ts, B i j = 0)
    (clean : ∀i ∈ us, CleanAt (us ++ ts) B C i) : False := by
  have ndU : us.Nodup := (List.nodup_append.mp nd).1
  have dis := (List.nodup_append.mp nd).2.2
  have cross : ∀i ∈ ts, ∀j ∈ us, prod us B C i j = 1 := by
    intro i hi j hj
    have hij : i ≠ j := by
      intro h
      exact dis j hj i hi h.symm
    have hz : prod ts B C i j = 0 := by
      apply isum_eq_zero
      intro k hk
      rw [zeroTT i hi k hk, Int.zero_mul]
    have h := (clean j hj).2 i (List.mem_append_right us hi)
    rw [prod_append, hz, Int.add_zero] at h
    simpa [target, hij] using h
  have corner : ∀i ∈ us, ∀j ∈ us, prod ts C B i j = target i j := by
    intro i hi j hj
    have hz : prod us C B i j = 0 := by
      apply isum_eq_zero
      intro k hk
      rw [zeroUU k hk j hj, Int.mul_zero]
    have h : prod (us ++ ts) C B i j = target i j := by
      rw [transpose_prod (us ++ ts) C B i j symC symB]
      rw [(clean i hi).2 j (List.mem_append_left ts hj), target_sym]
    rw [prod_append, hz, Int.zero_add] at h
    exact h
  have row : ∀i ∈ us, ∀j ∈ us,
      deg us C j - C i j = deg ts C i := by
    intro i hi j hj
    have assoc := congrFun (congrFun (prod_assoc_lists ts us C B C) i) j
    have left : prod ts C (prod us B C) i j = deg ts C i := by
      apply isum_congr
      intro k hk
      rw [cross k hk j hj, Int.mul_one]
    have right : prod us (prod ts C B) C i j = deg us C j - C i j := by
      calc
        _ = isum us (fun k => target k i * C k j) := by
          apply isum_congr
          intro k hk
          rw [corner i hi k hk, target_sym i k]
        _ = _ := target_left us C i j ndU hi symC
    rw [left, right] at assoc
    exact assoc.symm
  have cZero := row_constant_target_forces_zero us C (deg ts C) symC diagC row
  have hz : prod us B C a u = 0 := by
    apply isum_eq_zero
    intro k hk
    rw [cZero k hk u hu, Int.mul_zero]
  have hone := cross a ha u hu
  omega

/-- Contrapositive in the actual error model: at least one vertex on U
    must be incident to an erroneous ordered matrix position. -/
theorem pure_bipartite_has_error_incident_to_side
    (us ts : List V) (B C : V → V → Int) (u a : V)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us) (ha : a ∈ ts)
    (symB : ∀i j, B i j = B j i)
    (symC : ∀i j, C i j = C j i)
    (diagC : ∀i, C i i = 0)
    (zeroUU : ∀i ∈ us, ∀j ∈ us, B i j = 0)
    (zeroTT : ∀i ∈ ts, ∀j ∈ ts, B i j = 0) :
    ∃i ∈ us, ∃j ∈ us ++ ts,
      err (us ++ ts) B C i j ≠ 0 ∨ err (us ++ ts) B C j i ≠ 0 := by
  classical
  by_cases ex : ∃i ∈ us, ∃j ∈ us ++ ts,
      err (us ++ ts) B C i j ≠ 0 ∨ err (us ++ ts) B C j i ≠ 0
  · exact ex
  · apply False.elim
    apply pure_bipartite_factor_impossible us ts B C u a nd hu ha symB symC diagC zeroUU zeroTT
    intro i hi
    constructor
    · intro j hj
      have h : err (us ++ ts) B C i j = 0 := by
        by_cases h : err (us ++ ts) B C i j = 0
        · exact h
        · exact False.elim (ex ⟨i, hi, j, hj, Or.inl h⟩)
      unfold err at h
      omega
    · intro j hj
      have h : err (us ++ ts) B C j i = 0 := by
        by_cases h : err (us ++ ts) B C j i = 0
        · exact h
        · exact False.elim (ex ⟨i, hi, j, hj, Or.inr h⟩)
      unfold err at h
      omega

/-- For a simple factor, a clean independent side forces an actual edge
    inside the complementary core, with distinct endpoints. -/
theorem clean_independent_side_forces_core_edge
    (us ts : List V) (B C : V → V → Int) (u a : V)
    (nd : (us ++ ts).Nodup) (hu : u ∈ us) (ha : a ∈ ts)
    (symB : ∀i j, B i j = B j i)
    (symC : ∀i j, C i j = C j i)
    (diagB : ∀i, B i i = 0) (diagC : ∀i, C i i = 0)
    (zeroUU : ∀i ∈ us, ∀j ∈ us, B i j = 0)
    (clean : ∀i ∈ us, CleanAt (us ++ ts) B C i) :
    ∃i ∈ ts, ∃j ∈ ts, i ≠ j ∧ B i j ≠ 0 := by
  classical
  by_cases ex : ∃i ∈ ts, ∃j ∈ ts, i ≠ j ∧ B i j ≠ 0
  · exact ex
  · apply False.elim
    apply pure_bipartite_factor_impossible us ts B C u a nd hu ha symB symC diagC zeroUU
    · intro i hi j hj
      by_cases heq : i = j
      · subst j; exact diagB i
      · by_cases hz : B i j = 0
        · exact hz
        · exact False.elim (ex ⟨i, hi, j, hj, heq, hz⟩)
    · exact clean

end CliqueBipartiteObstruction128

#check CliqueBipartiteObstruction128.pure_bipartite_has_error_incident_to_side
#print axioms CliqueBipartiteObstruction128.row_constant_target_forces_zero
#print axioms CliqueBipartiteObstruction128.pure_bipartite_factor_impossible
#print axioms CliqueBipartiteObstruction128.pure_bipartite_has_error_incident_to_side
#check CliqueBipartiteObstruction128.clean_independent_side_forces_core_edge
#print axioms CliqueBipartiteObstruction128.clean_independent_side_forces_core_edge
