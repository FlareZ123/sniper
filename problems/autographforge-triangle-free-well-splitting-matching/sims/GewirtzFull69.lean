import Std
namespace GewirtzFull69

def S (l : List a) (f : a -> Int) : Int := (l.map f).sum
@[simp] theorem S_nil (f : a -> Int) : S [] f = 0 := rfl
@[simp] theorem S_cons (x : a) (l : List a) (f : a -> Int) : S (x::l) f = f x + S l f := rfl

theorem S_add (l : List a) (f g : a -> Int) : S l (fun x => f x + g x) = S l f + S l g := by
  induction l with
  | nil => simp
  | cons x l ih => simp only [S_cons, ih]; omega

theorem S_mul (l : List a) (c : Int) (f : a -> Int) : S l (fun x => c * f x) = c * S l f := by
  induction l with
  | nil => simp
  | cons x l ih => simp only [S_cons, ih]; grind

theorem S_const (l : List a) (c : Int) : S l (fun _ => c) = (l.length : Int) * c := by
  induction l with
  | nil => simp
  | cons x l ih => simp only [S_cons, List.length_cons, Int.natCast_succ, ih]; grind

theorem S_congr (l : List a) (f g : a -> Int) (h : forall x, x ∈ l -> f x = g x) : S l f = S l g := by
  unfold S
  rw [List.map_congr_left h]

theorem S_nonneg (l : List a) (f : a -> Int) (h : forall x, x ∈ l -> 0 <= f x) : 0 <= S l f := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hx := h x (by simp)
    have hl := ih (fun y hy => h y (by simp [hy]))
    simp only [S_cons]; omega

theorem S_comm (l : List a) (m : List b) (f : a -> b -> Int) :
    S l (fun x => S m (f x)) = S m (fun y => S l (fun x => f x y)) := by
  induction l with
  | nil => simp [S_const]
  | cons x l ih =>
    simp only [S_cons, ih]
    rw [S_add]

theorem S_sq_nonneg (l : List a) (f : a -> Int) : 0 <= S l (fun x => f x * f x) := by
  apply S_nonneg
  intro x hx
  simpa [Int.pow_succ] using Int.sq_nonneg (f x)

theorem cauchy (l : List a) (f : a -> Int) : S l f * S l f <= (l.length : Int) * S l (fun x => f x * f x) := by
  have h := S_nonneg l (fun x => S l (fun y => (f x-f y)*(f x-f y))) (by
    intro x hx
    exact S_sq_nonneg l (fun y => f x - f y))
  have he (x : a) : S l (fun y => (f x-f y)*(f x-f y)) = (l.length : Int)*(f x*f x) + ((-2)*f x)*S l f + S l (fun y => f y*f y) := by
    calc
      _ = S l (fun y => (f x*f x) + ((-2)*f x)*f y + f y*f y) := S_congr _ _ _ (by intros; grind)
      _ = _ := by rw [S_add, S_add, S_const, S_mul]
  have he2 : S l (fun x => S l (fun y => (f x-f y)*(f x-f y))) =
      (l.length : Int)*S l (fun x => f x*f x) + ((-2)*S l f)*S l f + (l.length : Int)*S l (fun x => f x*f x) := by
    calc
      _ = S l (fun x => (l.length : Int)*(f x*f x) + ((-2)*f x)*S l f + S l (fun y => f y*f y)) := S_congr _ _ _ (fun x _ => he x)
      _ = _ := by
        rw [S_add, S_add, S_mul, S_const]
        have hp : S l (fun x => (-2)*f x*S l f) = ((-2)*S l f)*S l f := by
          calc
            _ = S l (fun x => ((-2)*S l f)*f x) := S_congr _ _ _ (by intros; grind)
            _ = _ := by rw [S_mul]
        rw [hp]
  rw [he2] at h
  have hh : 0 <= 2*((l.length : Int)*S l (fun x => f x*f x) - S l f*S l f) := by grind
  omega


theorem S_append (l m : List a) (f : a -> Int) : S (l++m) f = S l f + S m f := by
  simp [S, List.sum_append]

theorem S_mulS (l m : List a) (f g : a -> Int) :
    S l f * S m g = S l (fun x => S m (fun y => f x * g y)) := by
  calc
    _ = S l (fun x => S m g * f x) := by rw [S_mul]; grind
    _ = _ := S_congr _ _ _ (by intro x hx; rw [S_mul]; grind)

theorem S_indicator [DecidableEq a] (l : List a) (x : a) (hn : l.Nodup) :
    S l (fun y => if y=x then 1 else 0) = if x ∈ l then 1 else 0 := by
  induction l with
  | nil => simp
  | cons y l ih =>
    have hp := List.nodup_cons.mp hn
    simp only [S_cons, ih hp.2, List.mem_cons]
    by_cases h : y=x
    . subst y; simp [hp.1]
    . simp [h, Ne.symm h]

abbrev V := Fin 56
def vertices : List V := List.finRange 56

def blocks : Array Nat := #[1656,1926,6246,6552,27808,29504,43532,46098,49364,49450,73930,74036,84498,87052,101696,103072,140357,151683,165937,197385,272643,279077,296073,331857,395968,398624,417816,491526,533137,542793,561413,590883,655532,655698,706048,735232,789524,791050,827488,868736,1060905,1066257,1081923,1116293,1182730,1184276,1220992,1261664,1310898,1311052,1366016,1385984,1575712,1578176,1597446,1671192]
def adj (i j : V) : Bool := i != j && (blocks[i.val]! &&& blocks[j.val]!) == 0
def closedBool (i j : V) : Bool := i == j || adj i j
def cl (i j : V) : Int := if closedBool i j then 1 else 0

theorem cl_symm (i j : V) : cl i j = cl j i := by
  by_cases h : i=j
  . subst j; rfl
  . have h2 := Ne.symm h
    simp [cl, closedBool, adj, h, h2, Nat.and_comm]

theorem cl_zero (i j : V) (hne : Not (i = j)) (h : adj i j = false) : cl i j = 0 := by
  simp [cl,closedBool,h,hne]

theorem S_filter (l : List a) (p : a -> Bool) (f : a -> Int) :
    S (l.filter p) f = S l (fun x => if p x then f x else 0) := by
  induction l with
  | nil => simp
  | cons x l ih => cases h : p x <;> simp [h, ih]

def rows : Array (List V) := #[
  [0,17,20,27,30,35,39,43,46,50,54],
  [1,18,23,26,29,35,38,40,47,50,55],
  [2,19,22,26,28,34,39,41,46,51,55],
  [3,16,21,27,31,34,38,42,47,51,54],
  [4,19,23,27,30,33,37,42,45,49,55],
  [5,18,22,27,31,32,36,43,44,48,55],
  [6,17,23,25,31,33,39,41,47,48,53],
  [7,19,21,24,29,32,39,43,47,49,52],
  [8,19,20,25,31,35,37,40,44,51,52],
  [9,16,23,24,28,35,36,43,45,51,53],
  [10,18,21,25,30,34,36,41,45,50,52],
  [11,17,22,24,29,34,37,42,44,50,53],
  [12,16,22,25,30,32,38,40,46,49,53],
  [13,18,20,24,28,33,38,42,46,48,52],
  [14,17,21,26,28,32,37,40,45,48,54],
  [15,16,20,26,29,33,36,41,44,49,54],
  [3,9,12,15,16,37,39,48,50,52,55],
  [0,6,11,14,17,36,38,49,51,52,55],
  [1,5,10,13,18,37,39,49,51,53,54],
  [2,4,7,8,19,36,38,48,50,53,54],
  [0,8,13,15,20,32,34,45,47,53,55],
  [3,7,10,14,21,33,35,44,46,53,55],
  [2,5,11,12,22,33,35,45,47,52,54],
  [1,4,6,9,23,32,34,44,46,52,54],
  [7,9,11,13,24,30,31,40,41,54,55],
  [6,8,10,12,25,28,29,42,43,54,55],
  [1,2,14,15,26,30,31,42,43,52,53],
  [0,3,4,5,27,28,29,40,41,52,53],
  [2,9,13,14,25,27,28,44,47,49,50],
  [1,7,11,15,25,27,29,45,46,48,51],
  [0,4,10,12,24,26,30,44,47,48,51],
  [3,5,6,8,24,26,31,45,46,49,50],
  [5,7,12,14,20,23,32,41,42,50,51],
  [4,6,13,15,21,22,33,40,43,50,51],
  [2,3,10,11,20,23,34,40,43,48,49],
  [0,1,8,9,21,22,35,41,42,48,49],
  [5,9,10,15,17,19,36,40,42,46,47],
  [4,8,11,14,16,18,37,41,43,46,47],
  [1,3,12,13,17,19,38,41,43,44,45],
  [0,2,6,7,16,18,39,40,42,44,45],
  [1,8,12,14,24,27,33,34,36,39,40],
  [2,6,10,15,24,27,32,35,37,38,41],
  [3,4,11,13,25,26,32,35,36,39,42],
  [0,5,7,9,25,26,33,34,37,38,43],
  [5,8,11,15,21,23,28,30,38,39,44],
  [4,9,10,14,20,22,29,31,38,39,45],
  [0,2,12,13,21,23,29,31,36,37,46],
  [1,3,6,7,20,22,28,30,36,37,47],
  [5,6,13,14,16,19,29,30,34,35,48],
  [4,7,12,15,17,18,28,31,34,35,49],
  [0,1,10,11,16,19,28,31,32,33,50],
  [2,3,8,9,17,18,29,30,32,33,51],
  [7,8,10,13,16,17,22,23,26,27,52],
  [6,9,11,12,18,19,20,21,26,27,53],
  [0,3,14,15,18,19,22,23,24,25,54],
  [1,2,4,5,16,17,20,21,24,25,55]
]
def row (i : V) : List V := rows[i.val]!

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem row_exact (i : V) : row i = vertices.filter (closedBool i) := by
  decide +revert

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem row_dot (i j : V) : S (row i) (cl j) = if i=j then 11 else 2 := by
  decide +revert

theorem closed_dot (i j : V) : S vertices (fun x => cl i x * cl j x) = if i=j then 11 else 2 := by
  rw [<- row_dot i j, row_exact, S_filter]
  apply S_congr
  intro x hx
  unfold cl
  cases h : closedBool i x <;> simp [h]

theorem closed_row (i : V) : S vertices (cl i) = 11 := by
  have h := closed_dot i i
  simp at h
  rw [<- h]
  apply S_congr
  intro x hx
  unfold cl
  cases h : closedBool i x <;> simp [h]


def c (a : List V) (x : V) : Int := S a (fun i => cl i x)

theorem incidence1 (a : List V) : S vertices (c a) = 11*(a.length : Int) := by
  unfold c
  rw [S_comm]
  calc
    _ = S a (fun _ => 11) := S_congr _ _ _ (fun x _ => closed_row x)
    _ = _ := by rw [S_const]; grind

theorem incidence2 (a : List V) (hn : a.Nodup) :
    S vertices (fun x => c a x * c a x) = 2*(a.length : Int)*(a.length : Int)+9*(a.length : Int) := by
  have h (x : V) : c a x * c a x = S a (fun i => S a (fun j => cl i x * cl j x)) := by
    unfold c; exact S_mulS _ _ _ _
  calc
    _ = S vertices (fun x => S a (fun i => S a (fun j => cl i x * cl j x))) := S_congr _ _ _ (fun x _ => h x)
    _ = S a (fun i => S vertices (fun x => S a (fun j => cl i x * cl j x))) := S_comm _ _ _
    _ = S a (fun i => S a (fun j => S vertices (fun x => cl i x * cl j x))) := S_congr _ _ _ (fun i _ => S_comm _ _ _)
    _ = S a (fun i => S a (fun j => if i=j then 11 else 2)) := by
      apply S_congr; intro i hi; exact S_congr _ _ _ (fun j _ => closed_dot i j)
    _ = S a (fun _ => 2*(a.length : Int)+9) := by
      apply S_congr; intro i hi
      calc
        _ = S a (fun j => 2 + 9 * (if j=i then 1 else 0)) := S_congr _ _ _ (by
          intro j hj
          by_cases h : j=i
          . subst j; simp
          . simp [h, Ne.symm h])
        _ = _ := by rw [S_add, S_const, S_mul, S_indicator _ _ hn]; simp [hi]; grind
    _ = _ := by rw [S_const]; grind

end GewirtzFull69
