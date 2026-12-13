import Std
namespace StarMesh49

-- All numbers are exact rationals; the same algebraic identities hold over reals.
def U : List Rat -> Rat
  | [] => 0
  | x :: xs => U xs + x - U xs*x

def Good (xs : List Rat) := forall x, x ∈ xs -> 0 <= x ∧ x <= 1

theorem union_bounds (xs : List Rat) (h : Good xs) : 0 <= U xs ∧ U xs <= 1 := by
  induction xs with
  | nil => simp [U] <;> decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : Good xs := fun y hy => h y (by simp [hy])
    have hu := ih hxs
    have h1 := Rat.mul_nonneg hu.1 (show 0 <= 1-x by grind)
    have h2 := Rat.mul_nonneg (show 0 <= 1-U xs by grind) (show 0 <= 1-x by grind)
    simp only [U]
    grind

theorem gate_step (t x a b : Rat)
    (ht0 : 0 <= t) (ht1 : t <= 1) (hx0 : 0 <= x) (hx1 : x <= 1)
    (ha0 : 0 <= a) (hb : t*a <= b) :
    t * (a + x - a*x) <= b + t*x - b*t*x := by
  have htx : t*x <= 1 := by
    have := Rat.mul_le_mul_of_nonneg_right ht1 hx0
    grind
  have h1 : 0 <= (b-t*a)*(1-t*x) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 <= t*a*x*(1-t) := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg ht0 ha0) hx0) (by grind)
  grind

theorem gate (xs : List Rat) (t : Rat) (h : Good xs) (ht : 0 <= t ∧ t <= 1) :
    t * U xs <= U (xs.map (fun x => t*x)) := by
  induction xs with
  | nil => simp [U]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : Good xs := fun y hy => h y (by simp [hy])
    have hu := union_bounds xs hxs
    have hh := gate_step t x (U xs) (U (xs.map (fun x => t*x))) ht.1 ht.2 hx.1 hx.2 hu.1 (ih hxs)
    simpa [U, Rat.mul_assoc] using hh

theorem union_append (xs ys : List Rat) :
    U (xs ++ ys) = U xs + U ys - U xs * U ys := by
  induction xs with
  | nil => simp [U] <;> grind
  | cons x xs ih => simp only [List.cons_append, U, ih]; grind

theorem union_flatmap {α : Type} (xs : List α) (f : α -> List Rat) :
    U (xs.flatMap f) = U (xs.map (fun x => U (f x))) := by
  induction xs with
  | nil => simp [U]
  | cons x xs ih =>
    simp only [List.flatMap_cons, union_append, ih, List.map_cons, U]
    grind

theorem union_map_mono {α : Type} (xs : List α) (f g : α -> Rat)
    (h : forall x, x ∈ xs -> 0 <= f x ∧ f x <= g x ∧ g x <= 1) :
    U (xs.map f) <= U (xs.map g) := by
  induction xs with
  | nil => simp [U]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : forall y, y ∈ xs -> 0 <= f y ∧ f y <= g y ∧ g y <= 1 := fun y hy => h y (by simp [hy])
    have hg : Good (xs.map g) := by
      intro y hy
      obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hy
      have hh := hxs z hz
      exact ⟨by grind, hh.2.2⟩
    have hub := union_bounds (xs.map g) hg
    have hi := ih hxs
    have h1 := Rat.mul_nonneg (show 0 <= U (xs.map g) - U (xs.map f) by grind) (show 0 <= 1-f x by grind)
    have h2 := Rat.mul_nonneg (show 0 <= g x-f x by grind) (show 0 <= 1-U (xs.map g) by grind)
    simp only [List.map_cons, U]
    grind

-- Rectangle of independent mesh edges dominates the gated pair of spoke unions.
theorem rectangle (xs ys : List Rat) (hx : Good xs) (hy : Good ys) :
    U xs * U ys <= U (xs.flatMap (fun x => ys.map (fun y => x*y))) := by
  have huy := union_bounds ys hy
  have h := gate xs (U ys) hx huy
  have hm := union_map_mono xs (fun x => U ys*x) (fun x => U (ys.map (fun y => x*y))) (by
    intro x hmem
    have hh := hx x hmem
    have hxy : Good (ys.map (fun y => x*y)) := by
      intro z hz
      obtain ⟨y,hy',rfl⟩ := List.mem_map.mp hz
      have hyb := hy y hy'
      have hle := Rat.mul_le_mul_of_nonneg_right hh.2 hyb.1
      exact ⟨Rat.mul_nonneg hh.1 hyb.1, by grind⟩
    have hb := union_bounds _ hxy
    have hg := gate ys x hy hh
    exact ⟨Rat.mul_nonneg huy.1 hh.1, by grind, hb.2⟩)
  rw [union_flatmap]
  grind

-- One finite-step row-budget induction; telescope analytically for the infinite trace.
theorem row_budget_step (p exit lam h cap : Rat)
    (hp0 : 0 <= p) (hh : h <= cap)
    (he : exit <= lam-p)
    (hcap : lam-1 <= (1-p)*(cap-1)) :
    exit+p*h <= cap := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hh hp0
  grind

end StarMesh49
#print axioms StarMesh49.union_bounds
#print axioms StarMesh49.gate_step
#print axioms StarMesh49.gate
#print axioms StarMesh49.union_append
#print axioms StarMesh49.union_flatmap
#print axioms StarMesh49.union_map_mono
#print axioms StarMesh49.rectangle
#print axioms StarMesh49.row_budget_step
