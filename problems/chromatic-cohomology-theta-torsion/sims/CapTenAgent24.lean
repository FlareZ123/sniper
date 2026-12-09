import Std
import Lean

namespace CapTenAgent24

abbrev Face := List Nat

def baseTriangles : List Face :=
  [[0,1,2], [0,1,3], [0,2,4], [0,3,5], [0,4,5],
   [1,2,5], [1,3,4], [1,4,5], [2,3,4], [2,3,5]]

def baseEdges : List Face :=
  [[0,1], [0,2], [0,3], [0,4], [0,5],
   [1,2], [1,3], [1,4], [1,5],
   [2,3], [2,4], [2,5], [3,4], [3,5], [4,5]]

def cone (a : Nat) (xs : List Face) : List Face :=
  xs.map (fun x => x ++ [a])

def edges : List Face :=
  baseEdges ++ cone 6 ((List.range 6).map (fun v => [v])) ++
  cone 7 ((List.range 6).map (fun v => [v]))

def triangles : List Face :=
  baseTriangles ++ cone 6 baseEdges ++ cone 7 baseEdges

def tetrahedra : List Face :=
  cone 6 baseTriangles ++ cone 7 baseTriangles

def bdEntry (s f : Face) : Int :=
  ((List.range s.length).map (fun k =>
    if s.eraseIdx k == f then
      if k % 2 == 0 then (1 : Int) else -1
    else 0)).sum

def bd (src : List Face) (cs : List Int) (dst : List Face) : List Int :=
  dst.map (fun f => ((src.zip cs).map (fun (s,c) => c * bdEntry s f)).sum)

def col (s : Face) (dst : List Face) : List Int :=
  dst.map (bdEntry s)

def dot (xs ys : List Int) : Int := (List.zipWith (· * ·) xs ys).sum

def z : List Int := col [0,1,4] baseEdges

def y : List Int := [1,1,1,1,-1,-1,-1,1,1,-1]

def Z : List Int := List.replicate 10 0 ++ z ++ z.map Neg.neg

def T : List Int := y ++ y.map Neg.neg

def w : List Int :=
  baseEdges.map (fun e => if [[0,1],[0,2],[1,3],[2,4],[3,4]].contains e then 1 else 0)

def functional : List Int :=
  List.replicate 10 0 ++ w ++ List.replicate 15 0

def facets (s : Face) : List Face :=
  (List.range s.length).map s.eraseIdx

theorem literal_closure :
    tetrahedra.Nodup ∧ triangles.Nodup ∧ edges.Nodup ∧
    tetrahedra.all (fun s => (facets s).all triangles.contains) = true ∧
    triangles.all (fun s => (facets s).all edges.contains) = true := by
  decide

theorem literal_sizes :
    tetrahedra.length = 20 ∧ triangles.length = 40 ∧ edges.length = 27 := by
  decide

theorem literal_cap :
    (List.range 8).all
      (fun v => (tetrahedra.filter (fun t => t.contains v)).length == 10) = true := by
  decide

theorem literal_base_double :
    bd baseTriangles y baseEdges = z.map (fun c => 2*c) := by
  decide

theorem suspension_cycle :
    bd triangles Z edges = List.replicate 27 0 := by
  decide

theorem suspension_double_boundary :
    bd tetrahedra T triangles = Z.map (fun c => 2*c) := by
  decide

theorem functional_odd : dot functional Z % 2 = 1 := by
  decide

theorem functional_on_columns_even :
    tetrahedra.all (fun t => dot functional (col t triangles) % 2 == 0) = true := by
  decide

#print axioms literal_cap
#print axioms suspension_cycle
#print axioms suspension_double_boundary
#print axioms functional_odd
#print axioms functional_on_columns_even


theorem even_dot_of_even_left (xs ys : List Int)
    (h : xs.all (fun x => x % 2 == 0) = true) :
    dot xs ys % 2 = 0 := by
  induction xs generalizing ys with
  | nil => simp [dot]
  | cons a xs ih =>
    cases ys with
    | nil => simp [dot]
    | cons b ys =>
      simp only [List.all_cons, Bool.and_eq_true, beq_iff_eq] at h
      have ha : a % 2 = 0 := h.1
      have ht : dot xs ys % 2 = 0 := ih ys h.2
      change (a*b + dot xs ys) % 2 = 0
      rw [Int.add_emod, Int.mul_emod, ha, ht]
      simp

def columnValues : List Int :=
  tetrahedra.map (fun t => dot functional (col t triangles))

theorem all_combinations_even (coeffs : List Int) :
    dot columnValues coeffs % 2 = 0 := by
  apply even_dot_of_even_left
  decide

theorem odd_not_column_combination (coeffs : List Int) :
    dot columnValues coeffs ≠ dot functional Z := by
  intro h
  have he := all_combinations_even coeffs
  rw [h, functional_odd] at he
  contradiction

#print axioms odd_not_column_combination


theorem dot_zero_map {α : Type} (ws : List Int) (xs : List α) :
    dot ws (xs.map (fun _ => 0)) = 0 := by
  induction ws generalizing xs with
  | nil => simp [dot]
  | cons w ws ih =>
    cases xs with
    | nil => simp [dot]
    | cons x xs =>
      simp only [dot, List.map_cons, List.zipWith_cons_cons, List.sum_cons,
        Int.mul_zero, Int.zero_add]
      exact ih xs

theorem dot_map_add {α : Type} (ws : List Int) (xs : List α)
    (f g : α → Int) :
    dot ws (xs.map (fun x => f x + g x)) =
      dot ws (xs.map f) + dot ws (xs.map g) := by
  induction ws generalizing xs with
  | nil => simp [dot]
  | cons w ws ih =>
    cases xs with
    | nil => simp [dot]
    | cons x xs =>
      change w * (f x + g x) + dot ws (xs.map (fun x => f x + g x)) =
        (w*f x + dot ws (xs.map f)) + (w*g x + dot ws (xs.map g))
      rw [ih xs, Int.mul_add]
      omega

theorem dot_map_scale {α : Type} (ws : List Int) (xs : List α)
    (f : α → Int) (a : Int) :
    dot ws (xs.map (fun x => a * f x)) = a * dot ws (xs.map f) := by
  induction ws generalizing xs with
  | nil => simp [dot]
  | cons w ws ih =>
    cases xs with
    | nil => simp [dot]
    | cons x xs =>
      change w * (a * f x) + dot ws (xs.map (fun x => a*f x)) =
        a * (w*f x + dot ws (xs.map f))
      rw [ih xs, Int.mul_add, Int.mul_left_comm w a]

theorem dot_bd (src : List Face) (cs : List Int) (dst : List Face) (ws : List Int) :
    dot ws (bd src cs dst) = dot (src.map (fun t => dot ws (col t dst))) cs := by
  induction src generalizing cs with
  | nil =>
    change dot ws (dst.map (fun _ => 0)) = 0
    exact dot_zero_map ws dst
  | cons s src ih =>
    cases cs with
    | nil =>
      change dot ws (dst.map (fun _ => 0)) = 0
      exact dot_zero_map ws dst
    | cons c cs =>
      change dot ws (dst.map (fun f => c * bdEntry s f +
        ((src.zip cs).map (fun (t,b) => b*bdEntry t f)).sum)) =
        dot ws (col s dst) * c + dot (src.map (fun t => dot ws (col t dst))) cs
      rw [dot_map_add, dot_map_scale]
      change c * dot ws (col s dst) + dot ws (bd src cs dst) =
        dot ws (col s dst) * c + dot (src.map (fun t => dot ws (col t dst))) cs
      rw [ih cs, Int.mul_comm c]

theorem Z_not_boundary (coeffs : List Int) :
    bd tetrahedra coeffs triangles ≠ Z := by
  intro h
  have he := dot_bd tetrahedra coeffs triangles functional
  rw [h] at he
  exact odd_not_column_combination coeffs he.symm

#print axioms Z_not_boundary

end CapTenAgent24
