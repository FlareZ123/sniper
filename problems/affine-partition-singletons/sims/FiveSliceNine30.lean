import Std
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace FiveSliceNine30
abbrev F := Fin 9

def add (a b : F) : F := Fin.ofNat 9 ((a.val%3+b.val%3)%3+3*((a.val/3+b.val/3)%3))
def mul (a b : F) : F := Fin.ofNat 9 (((a.val%3*(b.val%3)+ 6 - (a.val/3)*(b.val/3))%3)+3*((a.val%3*(b.val/3)+(a.val/3)*(b.val%3))%3))
def pow (a : F) : Nat → F
| 0 => 1
| n+1 => mul a (pow a n)
def sq (a : F) : F := mul a a

theorem add_assoc : ∀ a b c : F, add (add a b) c = add a (add b c) := by decide
theorem add_comm : ∀ a b : F, add a b = add b a := by decide
theorem add_zero : ∀ a : F, add a 0 = a := by decide
theorem zero_add : ∀ a : F, add 0 a = a := by decide
theorem mul_assoc : ∀ a b c : F, mul (mul a b) c = mul a (mul b c) := by decide
theorem mul_comm : ∀ a b : F, mul a b = mul b a := by decide
theorem mul_zero : ∀ a : F, mul a 0 = 0 := by decide
theorem zero_mul : ∀ a : F, mul 0 a = 0 := by decide
theorem mul_one : ∀ a : F, mul a 1 = a := by decide
theorem one_mul : ∀ a : F, mul 1 a = a := by decide
theorem mul_add : ∀ a b c : F, mul a (add b c) = add (mul a b) (mul a c) := by decide
theorem add_mul : ∀ a b c : F, mul (add a b) c = add (mul a c) (mul b c) := by decide
instance : Std.Associative add := ⟨add_assoc⟩
instance : Std.Commutative add := ⟨add_comm⟩
instance : Std.Associative mul := ⟨mul_assoc⟩
instance : Std.Commutative mul := ⟨mul_comm⟩

theorem pow_add (a : F) (r s : Nat) : mul (pow a r) (pow a s) = pow a (r+s) := by
  induction s with
  | zero => simp [pow, mul_one]
  | succ s ih => simp only [pow, Nat.add_succ]; rw [← mul_assoc, mul_comm (pow a r) a, mul_assoc, ih]; rfl

def sumF : List F → F
| [] => 0
| a::as => add a (sumF as)

def sumOver (f : F → F) : F := sumF ((List.finRange 9).map f)

theorem sum_list_add (xs : List F) (f g : F → F) :
  sumF (xs.map (fun x => add (f x) (g x))) = add (sumF (xs.map f)) (sumF (xs.map g)) := by
  induction xs with
  | nil => simp [sumF, zero_add]
  | cons x xs ih => simp only [List.map_cons, sumF]; rw [ih]; ac_rfl

theorem sum_list_mul (xs : List F) (a : F) (f : F → F) :
  sumF (xs.map (fun x => mul a (f x))) = mul a (sumF (xs.map f)) := by
  induction xs with
  | nil => simp [sumF, mul_zero]
  | cons x xs ih => simp only [List.map_cons, sumF]; rw [ih, mul_add]

theorem sum_add (f g : F → F) : sumOver (fun t => add (f t) (g t)) = add (sumOver f) (sumOver g) := sum_list_add _ _ _
theorem sum_mul (a : F) (f : F → F) : sumOver (fun t => mul a (f t)) = mul a (sumOver f) := sum_list_mul _ _ _

theorem powSums : ∀ k : Fin 9, sumOver (fun x => pow x k.val) = if k.val == 8 then 2 else 0 := by decide

theorem pow_sum_0 : sumOver (fun x => pow x 0) = 0 := by decide
theorem pow_sum_1 : sumOver (fun x => pow x 1) = 0 := by decide
theorem pow_sum_2 : sumOver (fun x => pow x 2) = 0 := by decide
theorem pow_sum_3 : sumOver (fun x => pow x 3) = 0 := by decide
theorem pow_sum_4 : sumOver (fun x => pow x 4) = 0 := by decide
theorem pow_sum_5 : sumOver (fun x => pow x 5) = 0 := by decide
theorem pow_sum_6 : sumOver (fun x => pow x 6) = 0 := by decide
theorem pow_sum_7 : sumOver (fun x => pow x 7) = 0 := by decide
theorem pow_sum_8 : sumOver (fun x => pow x 8) = 2 := by decide

-- A small polynomial language: a list of coefficient/exponent pairs.
abbrev Poly := List (F × Nat)
def eval (p : Poly) (x : F) : F := sumF (p.map fun (a,n) => mul a (pow x n))
def pmul (p q : Poly) : Poly := p.flatMap fun (a,r) => q.map fun (b,s) => (mul a b, r+s)

theorem sumF_append (a b : List F) : sumF (a++b) = add (sumF a) (sumF b) := by
  induction a with
  | nil => simp [sumF, zero_add]
  | cons x xs ih => simp [sumF, ih, add_assoc]

theorem eval_append (p q : Poly) (x : F) : eval (p++q) x = add (eval p x) (eval q x) := by simp [eval, sumF_append]

theorem mul_terms (a b x : F) (r s : Nat) :
  mul (mul a b) (pow x (r+s)) = mul (mul a (pow x r)) (mul b (pow x s)) := by
  rw [← pow_add]; ac_rfl

theorem eval_pmul_single (a : F) (r : Nat) (q : Poly) (x : F) :
  eval (q.map fun (b,s) => (mul a b,r+s)) x = mul (mul a (pow x r)) (eval q x) := by
  induction q with
  | nil => simp [eval, sumF, mul_zero]
  | cons t ts ih =>
    rcases t with ⟨b,s⟩
    simp only [List.map_cons, eval, sumF] at ih ⊢
    rw [mul_terms, ih, mul_add]

theorem eval_pmul (p q : Poly) (x : F) : eval (pmul p q) x = mul (eval p x) (eval q x) := by
  induction p with
  | nil => simp [pmul, eval, sumF, zero_mul]
  | cons t ts ih =>
    rcases t with ⟨a,r⟩
    change eval ((q.map fun (b,s) => (mul a b,r+s)) ++ pmul ts q) x = _
    rw [eval_append, eval_pmul_single, ih]
    simp [eval, sumF, add_mul]

def integrate (p : Poly) : F := sumF (p.map fun (a,n) => mul a (sumOver fun x => pow x n))

theorem integral_eval (p : Poly) : sumOver (eval p) = integrate p := by
  induction p with
  | nil => change sumOver (fun _ => 0) = 0; decide
  | cons t ts ih =>
    rcases t with ⟨a,n⟩
    change sumOver (fun x => add (mul a (pow x n)) (eval ts x)) = _
    rw [sum_add, sum_mul, ih]
    rfl

def sqPoly (a b : F) : Poly := [(sq a,0),(mul 2 (mul a b),1),(sq b,2)]

theorem sqPoly_eval : ∀ a b t : F, eval (sqPoly a b) t = sq (add a (mul b t)) := by decide

theorem trans_sum (a b c d : F) :
  sumOver (fun t => mul (mul (sq (add a (mul b t))) (sq (add c (mul d t)))) (pow t 4)) = mul (mul (sq b) (sq d)) 2 := by
  let p := pmul (pmul (sqPoly a b) (sqPoly c d)) [(1,4)]
  have he : (fun t => mul (mul (sq (add a (mul b t))) (sq (add c (mul d t)))) (pow t 4)) = eval p := by
    funext t
    simp only [p, eval_pmul, sqPoly_eval]
    simp [eval, sumF, one_mul, add_zero]
  rw [he, integral_eval]
  simp [p, integrate, pmul, sqPoly, sumF, pow_sum_0, pow_sum_1, pow_sum_2, pow_sum_3, pow_sum_4, pow_sum_5, pow_sum_6, pow_sum_7, pow_sum_8, mul_zero, zero_add, add_zero, mul_one]



abbrev Pt := F × F × F

def tr (a : F) : Nat := (2*(a.val%3))%3
def elems : List F := List.finRange 9

def pts : List Pt := elems.flatMap fun x => elems.flatMap fun y => elems.map fun t => (x,y,t)
def tline (a b c d : F) : List Pt := elems.map fun t => (add a (mul b t),add c (mul d t),t)
def hline (a b t : F) : List Pt := elems.map fun x => (x,add a (mul b x),t)
def vline (a t : F) : List Pt := elems.map fun y => (a,y,t)

def weightF (p : Pt) : F := mul (mul (sq p.1) (sq p.2.1)) (pow p.2.2 4)
def weight (p : Pt) : Nat := (weightF p).val % 3
def wt (l : List Pt) : Nat := (l.map weight).sum

def isHole (kind : Fin 3) (p : Pt) : Bool :=
  let a := tr p.1
  let b := tr p.2.1
  let t := p.2.2.val
  let r := if kind.val == 1 then 1 else 0
  let s := if kind.val == 2 then 1 else 0
  if t == 0 then (a == 1 || a == 2) && b == 0
  else if t == 1 || t == 2 then a == r && b == s
  else if t == 3 || t == 6 then a == (3-r)%3 && b == (3-s)%3
  else false

def holes (kind : Fin 3) : List Pt := pts.filter (isHole kind)

-- The literal moment has nonzero real component for all three types.
theorem hole_moment : ∀ k : Fin 3, wt (holes k) % 3 = 1 := by decide
theorem universe_moment : wt pts % 3 = 0 := by decide
theorem holes_count : ∀ k : Fin 3, (holes k).length = 54 := by decide


-- A symbolic evaluation of horizontal line moments, not a census.
theorem horizontal_sum (a b t : F) :
  sumOver (fun x => mul (mul (sq x) (sq (add a (mul b x)))) (pow t 4)) = 0 := by
  let p := pmul (pmul [(1,2)] (sqPoly a b)) [(pow t 4,0)]
  have he : (fun x => mul (mul (sq x) (sq (add a (mul b x)))) (pow t 4)) = eval p := by
    funext x
    simp only [p, eval_pmul, sqPoly_eval]
    simp [eval, sumF, one_mul, add_zero, pow, sq, mul_one]
  rw [he, integral_eval]
  simp [p, integrate, pmul, sqPoly, sumF, pow_sum_2, pow_sum_3, pow_sum_4, mul_zero, zero_add, add_zero, mul_one, one_mul]

theorem vertical_sum (a t : F) :
  sumOver (fun y => mul (mul (sq a) (sq y)) (pow t 4)) = 0 := by
  have he : (fun y => mul (mul (sq a) (sq y)) (pow t 4)) =
      (fun y => mul (mul (sq a) (pow t 4)) (pow y 2)) := by
    funext y
    simp [pow, sq, mul_one]
    ac_rfl
  rw [he, sum_mul, pow_sum_2, mul_zero]

theorem real_add : ∀ a b : F, (add a b).val % 3 = ((a.val%3)+(b.val%3))%3 := by decide
theorem real_neg : ∀ a : F, (mul a 2).val%3 = (3-a.val%3)%3 := by decide

theorem real_sum (xs : List F) : (sumF xs).val%3 = ((xs.map fun z => z.val%3).sum)%3 := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    simp only [sumF, real_add, ih, List.map_cons, List.sum_cons]
    omega

theorem weight_sum (l : List Pt) : wt l % 3 = (sumF (l.map weightF)).val%3 := by
  rw [real_sum]
  simp only [wt, List.map_map, Function.comp_def] <;> rfl

theorem horizontal_moment (a b t : F) : wt (hline a b t) % 3 = 0 := by
  rw [weight_sum]
  change (sumF ((elems.map fun x => (x,add a (mul b x),t)).map weightF)).val%3 = 0
  simp only [List.map_map, Function.comp_def, weightF]
  change (sumOver (fun x => mul (mul (sq x) (sq (add a (mul b x)))) (pow t 4))).val%3 = 0
  rw [horizontal_sum]
  decide

theorem vertical_moment (a t : F) : wt (vline a t) % 3 = 0 := by
  rw [weight_sum]
  change (sumF ((elems.map fun y => (a,y,t)).map weightF)).val%3 = 0
  simp only [List.map_map, Function.comp_def, weightF]
  change (sumOver (fun y => mul (mul (sq a) (sq y)) (pow t 4))).val%3 = 0
  rw [vertical_sum]
  decide

def slopeMoment (b d : F) : Nat := (3 - (mul (sq b) (sq d)).val%3)%3

theorem transversal_moment (a b c d : F) : wt (tline a b c d) % 3 = slopeMoment b d := by
  rw [weight_sum]
  change (sumF ((elems.map fun t => (add a (mul b t),add c (mul d t),t)).map weightF)).val%3 = _
  simp only [List.map_map, Function.comp_def, weightF]
  change (sumOver (fun t => mul (mul (sq (add a (mul b t))) (sq (add c (mul d t)))) (pow t 4))).val%3 = _
  rw [trans_sum, real_neg]
  rfl
-- Translating horizontally only changes the intercept; three translated
-- transversals therefore have total moment zero in characteristic three.
theorem triple_transversal_moment (a b c d u v : F) :
  (wt (tline a b c d) + wt (tline (add a u) b (add c v) d) +
   wt (tline (add (add a u) u) b (add (add c v) v) d)) % 3 = 0 := by
  have h1 := transversal_moment a b c d
  have h2 := transversal_moment (add a u) b (add c v) d
  have h3 := transversal_moment (add (add a u) u) b (add (add c v) v) d
  omega

-- The following part is a general multiset-cover argument, not an exhaustive
-- search over candidate partitions.
theorem wt_append (a b : List Pt) : wt (a ++ b) = wt a + wt b := by
  simp [wt, List.sum_append]

theorem wt_perm {a b : List Pt} (h : a.Perm b) : wt a = wt b := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [wt, List.sum_cons] at *; omega
  | swap x y l => simp [wt, List.sum_cons]; omega
  | trans _ _ ih1 ih2 => omega

theorem flatten_zero (xs : List (List Pt)) (h : ∀ x ∈ xs, wt x % 3 = 0) :
  wt xs.flatten % 3 = 0 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.flatten_cons, wt_append]
    omega

-- Any horizontal-translation-invariant partition groups its nonhorizontal
-- lines in triples and its horizontal lines in singleton or triple orbits.
-- The geometric implication is proved in the accompanying manuscript.
inductive OrbitBlock : List Pt → Prop
| horizontal (a b t : F) : OrbitBlock (hline a b t)
| vertical (a t : F) : OrbitBlock (vline a t)
| trans (a b c d u v : F) : OrbitBlock
    (tline a b c d ++ tline (add a u) b (add c v) d ++
      tline (add (add a u) u) b (add (add c v) v) d)

theorem orbit_zero {l : List Pt} (h : OrbitBlock l) : wt l % 3 = 0 := by
  cases h with
  | horizontal a b t => exact horizontal_moment a b t
  | vertical a t => exact vertical_moment a t
  | trans a b c d u v => simpa only [wt_append] using triple_transversal_moment a b c d u v

theorem no_orbit_partition (k : Fin 3) (blocks : List (List Pt))
    (h : ∀ b ∈ blocks, OrbitBlock b)
    (cover : (blocks.flatten ++ holes k).Perm pts) : False := by
  have hz := flatten_zero blocks (fun b hb => orbit_zero (h b hb))
  have hh := hole_moment k
  have hu := universe_moment
  have hc := wt_perm cover
  rw [wt_append] at hc
  omega


#print axioms hole_moment
#print axioms universe_moment
#print axioms holes_count
#print axioms trans_sum
#print axioms horizontal_moment
#print axioms vertical_moment
#print axioms transversal_moment
#print axioms triple_transversal_moment
#print axioms no_orbit_partition
end FiveSliceNine30
