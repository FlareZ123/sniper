import Std

/-! A small algebraic checker for weighted evaluation certificates over F5.
No native_decide, external solver axiom, or sorry is used. -/
namespace GridDual8
abbrev F := Fin 5

theorem fadd_assoc : ∀ a b c : F, (a+b)+c=a+(b+c) := by decide
theorem fadd_comm : ∀ a b : F, a+b=b+a := by decide
theorem fadd_zero : ∀ a : F, a+0=a := by decide
theorem fzero_add : ∀ a : F, 0+a=a := by decide
theorem fmul_assoc : ∀ a b c : F, (a*b)*c=a*(b*c) := by decide
theorem fmul_comm : ∀ a b : F, a*b=b*a := by decide
theorem fmul_zero : ∀ a : F, a*0=0 := by decide
theorem fzero_mul : ∀ a : F, 0*a=0 := by decide
theorem fmul_add : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
theorem fadd_mul : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide

def sumF : List F → F
  | [] => 0
  | a::as => a + sumF as

theorem sum_map_add (xs : List α) (f g : α → F) :
    sumF (xs.map (fun x => f x + g x)) = sumF (xs.map f) + sumF (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, sumF, ih]
    calc
      (f a + g a) + (sumF (xs.map f) + sumF (xs.map g)) =
          f a + (g a + (sumF (xs.map f) + sumF (xs.map g))) := fadd_assoc _ _ _
      _ = f a + (sumF (xs.map f) + (g a + sumF (xs.map g))) := by
        rw [← fadd_assoc (g a) (sumF (xs.map f)) _, fadd_comm (g a) (sumF (xs.map f)), fadd_assoc]
      _ = (f a + sumF (xs.map f)) + (g a + sumF (xs.map g)) := (fadd_assoc _ _ _).symm

theorem sum_map_mul (xs : List α) (f : α → F) (c : F) :
    sumF (xs.map (fun x => c * f x)) = c * sumF (xs.map f) := by
  induction xs with
  | nil => exact (fmul_zero c).symm
  | cons a xs ih => simp only [List.map_cons, sumF, ih, fmul_add]

theorem sum_map_congr (xs : List α) (f g : α → F)
    (h : ∀ x ∈ xs, f x = g x) : sumF (xs.map f) = sumF (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, sumF]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem sum_map_zero (xs : List α) : sumF (xs.map (fun _ => 0)) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons, sumF, fzero_add, ih]

def value (monomials : List (β × F)) (eval : α → β → F) (x : α) : F :=
  sumF (monomials.map fun (m,c) => c * eval x m)

-- If the weighted moment of every allowed monomial vanishes, then so
-- does the weighted evaluation of every polynomial in their span.
theorem weighted_zero (rows : List (α × F)) (terms : List (β × F))
    (eval : α → β → F)
    (hz : ∀ m ∈ terms, sumF (rows.map (fun (x,w) => w * eval x m.1)) = 0) :
    sumF (rows.map (fun (x,w) => w * value terms eval x)) = 0 := by
  induction terms with
  | nil =>
    apply Eq.trans (sum_map_congr rows _ (fun _ => 0) (by intro x hx; exact fmul_zero x.2))
    exact sum_map_zero rows
  | cons t ts ih =>
    have hfirst := hz t (by simp)
    have hrest := ih (fun m hm => hz m (by simp [hm]))
    change sumF (rows.map (fun (x,w) => w * (t.2 * eval x t.1 + value ts eval x))) = 0
    rw [sum_map_congr rows _ (fun (x,w) => w * (t.2 * eval x t.1) + w * value ts eval x)
        (by intro x hx; exact fmul_add _ _ _), sum_map_add, hrest, fadd_zero]
    rw [sum_map_congr rows _ (fun (x,w) => t.2 * (w * eval x t.1)) (by
      intro x hx; calc
        x.2 * (t.2 * eval x.1 t.1) = (x.2*t.2) * eval x.1 t.1 := (fmul_assoc _ _ _).symm
        _ = (t.2*x.2) * eval x.1 t.1 := by rw [fmul_comm x.2 t.2]
        _ = t.2 * (x.2 * eval x.1 t.1) := fmul_assoc _ _ _), sum_map_mul, hfirst, fmul_zero]

-- Soundness of the entire linear-certificate method; terms may be any
-- finite list, repeated monomials and repeated rows are allowed.
theorem dual_contradiction (rows : List (α × F)) (terms : List (β × F))
    (eval : α → β → F) (target : α → F)
    (hz : ∀ m ∈ terms, sumF (rows.map (fun (x,w) => w * eval x m.1)) = 0)
    (ht : ∀ r ∈ rows, value terms eval r.1 = target r.1)
    (hn : sumF (rows.map (fun (x,w) => w * target x)) ≠ 0) : False := by
  apply hn
  rw [← weighted_zero rows terms eval hz]
  apply sum_map_congr
  intro r hr
  exact congrArg (r.2 * ·) (ht r hr).symm

#print axioms dual_contradiction
end GridDual8
