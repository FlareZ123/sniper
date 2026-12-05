import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace CentralLiftAgent83

-- Elementary symmetric coefficient, without modular reduction.
def esym : List Nat → Nat → Nat
  | _, 0 => 1
  | [], _+1 => 0
  | w::ws, k+1 => esym ws (k+1) + w * esym ws k

-- Dynamic coefficient table, with a bound on the degree.
def tab (p R : Nat) : List Nat → List Nat
  | [] => (1 % p) :: List.replicate R 0
  | w::ws => let t := tab p R ws
             (1 % p) :: List.zipWith (fun a b => (a+w*b)%p) t.tail t

theorem tab_get (p R : Nat) (ws : List Nat) (k : Nat) (h : k ≤ R) :
    (tab p R ws)[k]? = some (esym ws k % p) := by
  induction ws generalizing k with
  | nil =>
    cases k with
    | zero => rfl
    | succ k => simp [tab, esym, List.getElem?_replicate_of_lt (show k < R by omega)]
  | cons w ws ih =>
    cases k with
    | zero => rfl
    | succ k =>
      simp only [tab, List.getElem?_cons_succ, List.getElem?_zipWith, List.getElem?_tail]
      rw [ih (k+1) h, ih k (by omega)]
      simp only [esym, Option.some.injEq]
      rw [Nat.mod_add_mod, Nat.add_mod, Nat.mul_mod_mod, ← Nat.add_mod]

-- Ordered indexed choices, retaining duplicate values as distinct indices.
def sums : List Nat → Nat → List Nat
  | _, 0 => [0]
  | [], _+1 => []
  | x::xs, k+1 => sums xs (k+1) ++ (sums xs k).map (fun y => x+y)

theorem sum_pow_shift (w x : Nat) (ys : List Nat) :
    ((ys.map (fun y => w^(x+y))).sum) = w^x * (ys.map (fun y => w^y)).sum := by
  induction ys with
  | nil => simp
  | cons y ys ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih, Nat.pow_add, Nat.mul_add]

theorem esym_sums (w : Nat) (xs : List Nat) (k : Nat) :
    esym (xs.map (fun x => w^x)) k = ((sums xs k).map (fun s => w^s)).sum := by
  induction xs generalizing k with
  | nil => cases k <;> simp [esym, sums]
  | cons x xs ih =>
    cases k with
    | zero => simp [esym, sums]
    | succ k => simp [esym, sums, ih, List.map_append, List.sum_append, List.map_map, Function.comp_def, sum_pow_shift]

-- For the final ten witnesses, weights may be computed already reduced.
theorem esym_mod_weights (p : Nat) (ws : List Nat) (k : Nat) :
    esym (ws.map (fun w => w%p)) k % p = esym ws k % p := by
  induction ws generalizing k with
  | nil => simp
  | cons w ws ih =>
    cases k with
    | zero => simp [esym]
    | succ k =>
      simp only [List.map_cons, esym]
      rw [Nat.add_mod, Nat.mul_mod, ih (k+1), Nat.mod_mod, ih k, ← Nat.mul_mod, ← Nat.add_mod]

-- The carry digit is determined by the projected sum and actual lift sum.
theorem digit_sum_mod3 (b c : Nat) :
    (b + 4*c) % 3 = (b+c) % 3 := by omega

theorem recover_three_counts (a b c : Nat) :
    let n := a+b+c
    let T := (b+2*c)%3
    let U := (b+c)%3
    a%3 = (n+3-U)%3 ∧ b%3 = (2*(U+T))%3 ∧ c%3 = (2*(U+3-T))%3 := by
  dsimp
  omega

theorem pow_period (x : Nat) : 3^x % 127 = 3^(x%126) % 127 := by
  have h : (3^126 : Nat)%127 = 1 := by decide
  calc
    3^x % 127 = 3^(x%126 + 126*(x/126)) % 127 := by rw [Nat.mod_add_div]
    _ = _ := by
      rw [Nat.pow_add, Nat.pow_mul, Nat.mul_mod, Nat.pow_mod (3^126), h, Nat.one_pow]
      simp

theorem sum_mod_map (p : Nat) (xs : List Nat) (f g : Nat → Nat)
    (h : ∀ x, f x % p = g x % p) :
    (xs.map f).sum % p = (xs.map g).sum % p := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.add_mod (f x), Nat.add_mod (g x), h x, ih]

theorem perm_sum {xs ys : List Nat} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp [Nat.add_left_comm]
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sum_rep (n x : Nat) : (List.replicate n x).sum = n*x := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

theorem sum_repeated (n : Nat) (xs : List Nat) (f : Nat → Nat) :
    ((xs.flatMap (fun x => List.replicate n x)).map f).sum = n*(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [List.flatMap_cons, List.map_append, List.sum_append, List.map_replicate, ih, Nat.mul_add]

-- A list of indexed subset sums is uniform if its residues form exactly C
-- copies of each residue. This permutation formulation retains multiplicity.
def Uniform126 (xs : List Nat) (k C : Nat) : Prop :=
    ((sums xs k).map (fun x => x%126)).Perm
      ((List.range 126).flatMap (fun y => List.replicate C y))

theorem uniform_coeff_zero (xs : List Nat) (k C : Nat) (h : Uniform126 xs k C) :
    esym (xs.map (fun x => 3^x)) k % 127 = 0 := by
  rw [esym_sums]
  rw [sum_mod_map 127 (sums xs k) (fun x => 3^x) (fun x => 3^(x%126)) pow_period]
  have he := perm_sum (h.map (fun x => 3^x))
  rw [List.map_map] at he
  change ((sums xs k).map (fun x => 3^(x%126))).sum = _ at he
  rw [he, sum_repeated, Nat.mul_mod]
  have hz : ((List.range 126).map (fun x => 3^x)).sum % 127 = 0 := by decide
  simp [hz]

def coeff127 (xs : List Nat) : Nat :=
    (tab 127 32 (xs.map (fun x => 3^x%127))).getD 32 0

theorem coeff127_correct (xs : List Nat) :
    coeff127 xs = esym (xs.map (fun x => 3^x)) 32 % 127 := by
  unfold coeff127
  rw [List.getD_eq_getElem?_getD, tab_get 127 32 _ 32 (by decide)]
  simp only [Option.getD_some]
  rw [← esym_mod_weights 127 (xs.map (fun x => 3^x)) 32, List.map_map]
  rfl

theorem coeff127_obstruction (xs : List Nat) (hn : coeff127 xs ≠ 0) :
    ∀ C, ¬Uniform126 xs 32 C := by
  intro C h
  exact hn ((coeff127_correct xs).trans (uniform_coeff_zero xs 32 C h))

-- The exhaustive lift certificate returns precisely these ten lists of
-- indexed residues. No claim about its completeness is encoded in this file.
def finalProfiles : List (List Nat) := [
  [0, 0, 2, 4, 8, 9, 10, 12, 14, 16, 20, 21, 22, 24, 26, 27, 28, 32, 33, 34, 38, 39, 40, 42, 42, 44, 45, 46, 48, 50, 52, 56, 57, 58, 62, 64, 68, 70, 72, 72, 74, 76, 80, 82, 86, 88, 92, 94, 98, 99, 100, 102, 104, 105, 105, 106, 110, 112, 116, 118, 120, 122, 123, 124],
  [0, 0, 2, 4, 8, 10, 14, 15, 16, 18, 20, 22, 26, 28, 30, 32, 34, 38, 39, 40, 42, 44, 46, 48, 50, 51, 52, 54, 56, 58, 62, 63, 63, 63, 64, 66, 68, 70, 74, 75, 76, 78, 80, 82, 84, 86, 87, 88, 92, 94, 98, 99, 100, 104, 106, 110, 111, 112, 114, 116, 118, 122, 123, 124],
  [0, 0, 0, 2, 4, 8, 9, 10, 12, 14, 15, 16, 20, 21, 22, 26, 28, 32, 34, 36, 38, 40, 42, 44, 45, 46, 48, 50, 52, 56, 57, 58, 62, 63, 63, 64, 66, 68, 69, 70, 74, 75, 76, 80, 82, 86, 88, 92, 94, 98, 100, 102, 104, 106, 110, 112, 114, 114, 116, 118, 122, 123, 123, 124],
  [0, 2, 3, 4, 8, 10, 14, 16, 18, 20, 22, 24, 26, 27, 28, 30, 32, 33, 34, 38, 40, 44, 46, 50, 51, 52, 54, 56, 57, 57, 58, 62, 63, 63, 63, 64, 68, 70, 74, 76, 78, 80, 82, 84, 84, 84, 86, 88, 90, 92, 94, 98, 100, 104, 106, 110, 112, 114, 116, 118, 122, 123, 123, 124],
  [0, 0, 0, 2, 3, 4, 8, 10, 12, 14, 16, 20, 22, 24, 26, 28, 32, 33, 34, 38, 40, 44, 46, 48, 50, 52, 56, 57, 58, 62, 63, 63, 64, 68, 69, 70, 72, 74, 76, 78, 80, 81, 82, 84, 86, 88, 92, 93, 94, 98, 99, 100, 102, 104, 105, 106, 110, 112, 114, 116, 118, 122, 123, 124],
  [0, 0, 0, 2, 4, 8, 10, 14, 16, 20, 21, 22, 24, 26, 28, 30, 32, 33, 34, 38, 39, 40, 44, 45, 46, 48, 50, 52, 56, 58, 62, 63, 63, 64, 68, 69, 70, 72, 74, 76, 78, 80, 82, 86, 88, 92, 93, 94, 96, 98, 99, 100, 102, 104, 105, 106, 110, 112, 116, 118, 120, 122, 123, 124],
  [2, 4, 8, 10, 14, 15, 16, 18, 20, 21, 21, 22, 26, 28, 32, 33, 34, 38, 40, 42, 44, 46, 50, 51, 52, 54, 56, 58, 62, 63, 63, 64, 66, 68, 70, 72, 74, 76, 78, 80, 81, 81, 82, 84, 84, 86, 87, 88, 90, 92, 94, 98, 100, 104, 106, 110, 111, 112, 114, 116, 118, 120, 122, 124],
  [0, 0, 0, 2, 4, 6, 8, 10, 14, 16, 20, 22, 26, 28, 32, 34, 38, 39, 40, 44, 45, 46, 50, 52, 54, 56, 58, 62, 63, 64, 66, 68, 70, 74, 76, 80, 82, 86, 88, 92, 93, 94, 98, 99, 100, 102, 104, 105, 105, 105, 106, 110, 111, 112, 114, 114, 116, 117, 118, 120, 120, 122, 123, 124],
  [0, 0, 2, 4, 6, 8, 10, 12, 14, 15, 16, 20, 22, 26, 28, 32, 33, 34, 36, 38, 39, 40, 44, 46, 50, 52, 56, 58, 60, 62, 63, 63, 63, 64, 66, 68, 70, 72, 74, 76, 80, 81, 82, 84, 86, 87, 88, 92, 93, 94, 98, 100, 104, 105, 106, 110, 111, 112, 114, 116, 118, 120, 122, 124],
  [0, 0, 2, 4, 8, 9, 10, 12, 14, 15, 16, 18, 20, 21, 22, 24, 26, 28, 30, 32, 33, 34, 38, 39, 39, 40, 42, 44, 46, 50, 52, 56, 58, 62, 63, 63, 63, 64, 68, 69, 70, 74, 76, 80, 82, 86, 87, 88, 90, 92, 94, 98, 100, 104, 106, 110, 112, 114, 116, 118, 120, 120, 122, 124]]

theorem final_coefficients : finalProfiles.map coeff127 = [28,89,31,32,123,14,84,96,112,53] := by decide

theorem final_profiles_excluded (xs : List Nat) (h : xs ∈ finalProfiles) :
    ∀ C, ¬Uniform126 xs 32 C := by
  apply coeff127_obstruction
  have hm : coeff127 xs ∈ finalProfiles.map coeff127 := List.mem_map.mpr ⟨xs,h,rfl⟩
  rw [final_coefficients] at hm
  simp at hm
  omega

#print axioms tab_get
#print axioms recover_three_counts
#print axioms uniform_coeff_zero
#print axioms final_coefficients
#print axioms final_profiles_excluded
end CentralLiftAgent83
