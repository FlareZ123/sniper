import Std

namespace PrimeExponentGap81
set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false
set_option maxRecDepth 100000

/- The exact p=11 specialization, with arbitrary coordinate dimensions and
arbitrary bilinear input form. All vector laws are checked over Fin 11. -/
abbrev F := Fin 11
abbrev Vec (I : Type) := I → F

theorem fa : ∀ a b c : F, (a+b)+c = a+(b+c) := by decide
theorem fc : ∀ a b : F, a+b=b+a := by decide
theorem fz : ∀ a : F, a+0=a ∧ 0+a=a := by decide
theorem fn : ∀ a : F, a+(-a)=0 ∧ (-a)+a=0 := by decide
theorem fs : ∀ a b : F, a-b=a+(-b) := by decide
theorem fneg : ∀ a b : F, -(a+b)=(-a)+(-b) := by decide
theorem fnegneg : ∀ a : F, -(-a)=a := by decide
theorem fcancel : ∀ a b : F, a+b=0 → b= -a := by decide
theorem fsub_cancel : ∀ a b : F, (a+b)-a=b ∧ (a+b)-b=a := by decide
theorem fmuladd : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
theorem fmulcomm : ∀ a b : F, a*b=b*a := by decide
theorem fmulassoc : ∀ a b c : F, (a*b)*c=a*(b*c) := by decide
theorem fmulzero : ∀ a : F, a*0=0 ∧ 0*a=0 := by decide

def zero {I : Type} : Vec I := fun _ => 0
def add {I : Type} (a b : Vec I) : Vec I := fun i => a i + b i
def neg {I : Type} (a : Vec I) : Vec I := fun i => -a i

theorem add_assoc {I : Type} (a b c : Vec I) : add (add a b) c = add a (add b c) := by
  funext i; exact fa (a i) (b i) (c i)
theorem add_comm {I : Type} (a b : Vec I) : add a b = add b a := by
  funext i; exact fc (a i) (b i)
theorem add_zero {I : Type} (a : Vec I) : add a zero = a := by
  funext i; exact (fz (a i)).1
theorem zero_add {I : Type} (a : Vec I) : add zero a = a := by
  funext i; exact (fz (a i)).2
theorem add_neg {I : Type} (a : Vec I) : add a (neg a) = zero := by
  funext i; exact (fn (a i)).1
theorem neg_add {I : Type} (a : Vec I) : add (neg a) a = zero := by
  funext i; exact (fn (a i)).2
theorem neg_add_neg {I : Type} (a b : Vec I) : neg (add a b) = add (neg a) (neg b) := by
  funext i; exact fneg (a i) (b i)
theorem neg_zero {I : Type} : neg (zero : Vec I) = zero := by
  funext i; exact (show (- (0:F))=0 from by decide)

theorem neg_neg {I : Type} (a : Vec I) : neg (neg a) = a := by
  funext i; exact fnegneg (a i)
theorem cancel_to_neg {I : Type} (a b : Vec I) (h : add a b = zero) : b = neg a := by
  funext i; exact fcancel (a i) (b i) (congrFun h i)

theorem add_left_comm {I : Type} (a b c : Vec I) : add a (add b c) = add b (add a c) := by
  rw [← add_assoc,add_comm a b,add_assoc]

theorem add_four {I : Type} (a b c d : Vec I) : add (add a b) (add c d) = add (add a c) (add b d) := by
  rw [add_assoc a b, ← add_assoc b c d, add_comm b c, add_assoc c b d, ← add_assoc a c]

structure Bilin (I J : Type) where
  B : Vec I → Vec I → Vec J
  left_add : ∀ a b c, B (add a b) c = add (B a c) (B b c)
  right_add : ∀ a b c, B a (add b c) = add (B a b) (B a c)
  left_zero : ∀ a, B zero a = zero
  right_zero : ∀ a, B a zero = zero

variable {I J : Type}

theorem left_neg (B : Bilin I J) (a b : Vec I) : B.B (neg a) b = neg (B.B a b) := by
  apply cancel_to_neg
  rw [← B.left_add,add_neg,B.left_zero]
theorem right_neg (B : Bilin I J) (a b : Vec I) : B.B a (neg b) = neg (B.B a b) := by
  apply cancel_to_neg
  rw [← B.right_add,add_neg,B.right_zero]

def vsum {I : Type} : List (Vec I) → Vec I
  | [] => zero
  | a::xs => add a (vsum xs)

theorem vsum_append {I : Type} (xs ys : List (Vec I)) : vsum (xs++ys) = add (vsum xs) (vsum ys) := by
  induction xs with
  | nil => simp [vsum,zero_add]
  | cons a xs ih => simp [vsum,ih,add_assoc]

theorem vsum_perm {I : Type} {xs ys : List (Vec I)} (h : xs.Perm ys) : vsum xs = vsum ys := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [vsum,ih]
  | swap a b xs => simp only [vsum,← add_assoc,add_comm a b]
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

def cross (B : Bilin I J) : List (Vec I) → Vec J
  | [] => zero
  | a::xs => add (B.B a (vsum xs)) (cross B xs)

theorem cross_append_one (B : Bilin I J) (xs : List (Vec I)) (a : Vec I) :
    cross B (xs++[a]) = add (cross B xs) (B.B (vsum xs) a) := by
  induction xs with
  | nil => simp [cross,vsum,add_zero,zero_add,B.left_zero,B.right_zero]
  | cons x xs ih =>
    simp only [List.cons_append,cross,vsum,ih,vsum_append,add_zero,B.right_add,B.left_add]
    rw [add_four]

theorem cross_rotate (B : Bilin I J) (a : Vec I) (xs : List (Vec I))
    (hz : vsum (a::xs) = zero) : cross B (xs++[a]) = cross B (a::xs) := by
  have h : vsum xs = neg a := cancel_to_neg a (vsum xs) hz
  rw [cross_append_one,cross,h,left_neg,right_neg,add_comm]

-- Class-two cocycle group and its exact multiplication for arbitrary vectors.
structure Base (I J : Type) where
  v : Vec I
  z : Vec J

@[ext] theorem Base.ext (a b : Base I J) (hv : a.v=b.v) (hz : a.z=b.z) : a=b := by
  cases a; cases b; simp_all

def oneB : Base I J := ⟨zero,zero⟩
def mulB (B : Bilin I J) (a b : Base I J) : Base I J :=
  ⟨add a.v b.v,add (add a.z b.z) (B.B a.v b.v)⟩
def invB (B : Bilin I J) (a : Base I J) : Base I J :=
  ⟨neg a.v,add (neg a.z) (B.B a.v a.v)⟩

theorem mulB_assoc (B : Bilin I J) (a b c : Base I J) : mulB B (mulB B a b) c = mulB B a (mulB B b c) := by
  apply Base.ext
  · exact add_assoc _ _ _
  · simp only [mulB,B.left_add,B.right_add]
    simp only [add_assoc,add_comm,add_left_comm]

theorem one_mulB (B : Bilin I J) (a : Base I J) : mulB B oneB a = a := by
  apply Base.ext <;> simp [mulB,oneB,zero_add,add_zero,B.left_zero]
theorem mulB_one (B : Bilin I J) (a : Base I J) : mulB B a oneB = a := by
  apply Base.ext <;> simp [mulB,oneB,zero_add,add_zero,B.right_zero]
theorem mulB_inv (B : Bilin I J) (a : Base I J) : mulB B a (invB B a) = oneB := by
  apply Base.ext
  · exact add_neg _
  · simp [mulB,invB,oneB,right_neg,← add_assoc,add_neg,zero_add]
theorem invB_mul (B : Bilin I J) (a : Base I J) : mulB B (invB B a) a = oneB := by
  apply Base.ext
  · exact neg_add _
  · simp [mulB,invB,oneB,left_neg]
    rw [add_assoc (neg a.z),add_comm (B.B a.v a.v) a.z,← add_assoc,neg_add,zero_add,add_neg]

def product (B : Bilin I J) : List (Base I J) → Base I J
  | [] => oneB
  | a::xs => mulB B a (product B xs)

theorem product_v (B : Bilin I J) (xs : List (Base I J)) :
    (product B xs).v = vsum (xs.map Base.v) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [product,mulB,vsum,ih]

theorem product_z (B : Bilin I J) (xs : List (Base I J)) :
    (product B xs).z = add (vsum (xs.map Base.z)) (cross B (xs.map Base.v)) := by
  induction xs with
  | nil => simp [product,oneB,vsum,cross,zero_add]
  | cons a xs ih =>
    simp only [product,mulB,ih,product_v,List.map_cons,vsum,cross]
    rw [← add_assoc,add_assoc (add a.z (vsum (List.map Base.z xs))),add_comm (cross B (List.map Base.v xs))]

abbrev Slots (n : Nat) := Vec (F × Fin n)
def slot {n : Nat} (v : Slots n) (i : F) : Vec (Fin n) := fun j => v (i,j)
def sh {n : Nat} (k : F) (v : Slots n) : Slots n := fun i => v (i.1+k,i.2)

theorem sh_zero {n : Nat} (k : F) : sh k (zero : Slots n) = zero := rfl
theorem sh_add {n : Nat} (k : F) (a b : Slots n) : sh k (add a b) = add (sh k a) (sh k b) := rfl
theorem sh_neg {n : Nat} (k : F) (a : Slots n) : sh k (neg a) = neg (sh k a) := rfl
theorem sh_0 {n : Nat} (a : Slots n) : sh 0 a = a := by
  funext i; rcases i with ⟨i,j⟩; simp [sh,(fz i).1]
theorem sh_sh {n : Nat} (k l : F) (a : Slots n) : sh k (sh l a) = sh (k+l) a := by
  funext i; rcases i with ⟨i,j⟩; simp [sh,fa]

def cyc {d s : Nat} (B : Bilin (Fin d) (Fin s)) : Bilin (F × Fin d) (F × Fin s) where
  B := fun a b i => B.B (slot a i.1) (slot b (i.1+1)) i.2
  left_add := by intro a b c; funext i; exact congrFun (B.left_add (slot a i.1) (slot b i.1) (slot c (i.1+1))) i.2
  right_add := by intro a b c; funext i; exact congrFun (B.right_add (slot a i.1) (slot b (i.1+1)) (slot c (i.1+1))) i.2
  left_zero := by intro a; funext i; exact congrFun (B.left_zero (slot a (i.1+1))) i.2
  right_zero := by intro a; funext i; exact congrFun (B.right_zero (slot a i.1)) i.2

theorem cyc_shift {d s : Nat} (B : Bilin (Fin d) (Fin s)) (k : F) (a b : Slots d) :
    sh k ((cyc B).B a b) = (cyc B).B (sh k a) (sh k b) := by
  funext i; rcases i with ⟨i,j⟩
  simp only [cyc,sh,slot]
  rw [fa i k 1,fc k 1,← fa i 1 k]
  rfl

def indices : List F := [0,1,2,3,4,5,6,7,8,9,10]
def steps (k : F) : List F := indices.map (fun t => k*t)

theorem steps_cons : ∀ k : F, steps k = 0::(steps k).tail := by decide
theorem steps_rotate : ∀ k : F, (steps k).map (fun i => k+i) = (steps k).tail++[0] := by decide
theorem steps_perm : ∀ k i : F, k≠0 → ((steps k).map (fun j => i+j)).Perm indices := by decide
theorem steps_zero : steps 0 = List.replicate 11 0 := by decide

def orbit {n : Nat} (k : F) (v : Slots n) : List (Slots n) := (steps k).map (fun j => sh j v)
def total {n : Nat} (v : Slots n) : Vec (Fin n) := vsum (indices.map (slot v))
def diagonal {n : Nat} (v : Slots n) : Prop := ∀ i j, v (i,j)=v (0,j)

theorem slot_vsum {n : Nat} (xs : List (Slots n)) (i : F) :
    slot (vsum xs) i = vsum (xs.map (fun v => slot v i)) := by
  induction xs with
  | nil => rfl
  | cons v xs ih =>
    change add (slot v i) (slot (vsum xs) i) = add (slot v i) (vsum (List.map (fun v => slot v i) xs))
    rw [ih]

theorem sh_vsum {n : Nat} (k : F) (xs : List (Slots n)) :
    sh k (vsum xs) = vsum (xs.map (sh k)) := by
  induction xs with
  | nil => rfl
  | cons v xs ih => simp [vsum,sh_add,ih]

theorem orbit_total {n : Nat} (k : F) (v : Slots n) (hk : k≠0) (i : F) :
    slot (vsum (orbit k v)) i = total v := by
  rw [slot_vsum]
  unfold orbit total
  rw [List.map_map]
  have h : (fun j => slot (sh j v) i) = (slot v ∘ fun j => i+j) := rfl
  change vsum (List.map (fun j => slot (sh j v) i) (steps k)) = _
  rw [h,← List.map_map]
  exact vsum_perm ((steps_perm k i hk).map (slot v))

theorem orbit_sum_zero {n : Nat} (k : F) (v : Slots n) (hk : k≠0) (hv : total v=zero) : vsum (orbit k v)=zero := by
  funext i; rcases i with ⟨i,j⟩
  have h := orbit_total k v hk i
  rw [hv] at h
  exact congrFun h j

theorem orbit_sum_diag {n : Nat} (k : F) (v : Slots n) (hk : k≠0) : diagonal (vsum (orbit k v)) := by
  intro i j
  exact congrFun ((orbit_total k v hk i).trans (orbit_total k v hk 0).symm) j

theorem orbit_cons {n : Nat} (k : F) (v : Slots n) :
    orbit k v = v::((steps k).tail.map (fun j => sh j v)) := by
  unfold orbit
  conv => lhs; rw [steps_cons k]
  simp [sh_0]

theorem orbit_rotate {n : Nat} (k : F) (v : Slots n) :
    (orbit k v).map (sh k) = ((steps k).tail.map (fun j => sh j v))++[v] := by
  unfold orbit
  rw [List.map_map]
  have h : sh k ∘ (fun j => sh j v) = ((fun j => sh j v) ∘ fun j => k+j) := by
    funext j; exact sh_sh k j v
  rw [h,← List.map_map,steps_rotate,List.map_append]
  simp [sh_0]

theorem sh_cross {d s : Nat} (B : Bilin (Fin d) (Fin s)) (k : F) (xs : List (Slots d)) :
    sh k (cross (cyc B) xs) = cross (cyc B) (xs.map (sh k)) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [cross,sh_add,cyc_shift,sh_vsum,ih]

theorem cross_shift_fixed {d s : Nat} (B : Bilin (Fin d) (Fin s)) (k : F) (v : Slots d)
    (hk : k≠0) (hv : total v=zero) : sh k (cross (cyc B) (orbit k v)) = cross (cyc B) (orbit k v) := by
  have hz := orbit_sum_zero k v hk hv
  rw [orbit_cons] at hz
  rw [sh_cross,orbit_rotate,orbit_cons]
  exact cross_rotate (cyc B) v _ hz

def repeated (k : F) : Nat → F
  | 0 => 0
  | n+1 => k+repeated k n

theorem repeated_reaches : ∀ k i : F, k≠0 → ∃ t : F, repeated k t.val=i := by decide
theorem repeated_11 : ∀ k : F, repeated k 11=0 := by decide

theorem fixed_repeated {n : Nat} (k : F) (w : Slots n) (h : sh k w=w) (t : Nat) : sh (repeated k t) w=w := by
  induction t with
  | zero => exact sh_0 w
  | succ t ih => rw [repeated,← sh_sh,ih,h]

theorem shift_fixed_diagonal {n : Nat} (k : F) (w : Slots n) (hk : k≠0) (h : sh k w=w) : diagonal w := by
  intro i j
  obtain ⟨t,ht⟩ := repeated_reaches k i hk
  have hi := congrFun (fixed_repeated k w h t.val) (0,j)
  change w (0+repeated k t.val,j)=w (0,j) at hi
  rw [ht,(fz i).2] at hi
  exact hi

theorem cross_diag {d s : Nat} (B : Bilin (Fin d) (Fin s)) (k : F) (v : Slots d)
    (hk : k≠0) (hv : total v=zero) : diagonal (cross (cyc B) (orbit k v)) :=
  shift_fixed_diagonal k _ hk (cross_shift_fixed B k v hk hv)

theorem diagonal_add {n : Nat} (x y : Slots n) (hx : diagonal x) (hy : diagonal y) : diagonal (add x y) := by
  intro i j; simp [add,hx i j,hy i j]

def bshift {d s : Nat} (k : F) (a : Base (F × Fin d) (F × Fin s)) : Base (F × Fin d) (F × Fin s) := ⟨sh k a.v,sh k a.z⟩

theorem bshift_mul {d s : Nat} (B : Bilin (Fin d) (Fin s)) (k : F) (a b : Base (F × Fin d) (F × Fin s)) :
    bshift k (mulB (cyc B) a b)=mulB (cyc B) (bshift k a) (bshift k b) := by
  apply Base.ext <;> simp [bshift,mulB,sh_add,cyc_shift]
theorem bshift_0 {d s : Nat} (a : Base (F × Fin d) (F × Fin s)) : bshift 0 a=a := by
  apply Base.ext <;> simp [bshift,sh_0]
theorem bshift_one {d s : Nat} (k : F) : bshift k (oneB : Base (F × Fin d) (F × Fin s))=oneB := rfl
theorem bshift_bshift {d s : Nat} (k l : F) (a : Base (F × Fin d) (F × Fin s)) : bshift k (bshift l a)=bshift (k+l) a := by
  apply Base.ext <;> simp [bshift,sh_sh]

theorem product_shift {d s : Nat} (B : Bilin (Fin d) (Fin s)) (k : F) (xs : List (Base (F × Fin d) (F × Fin s))) :
    bshift k (product (cyc B) xs)=product (cyc B) (xs.map (bshift k)) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [product,bshift_mul,ih]

structure GroupElem (d s : Nat) where
  base : Base (F × Fin d) (F × Fin s)
  actor : F

@[ext] theorem GroupElem.ext {d s : Nat} (a b : GroupElem d s) (hv : a.base=b.base) (hz : a.actor=b.actor) : a=b := by
  cases a; cases b; simp_all

def oneG {d s : Nat} : GroupElem d s := ⟨oneB,0⟩
def mulG {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a b : GroupElem d s) : GroupElem d s :=
  ⟨mulB (cyc B) a.base (bshift a.actor b.base),a.actor+b.actor⟩
def invG {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s) : GroupElem d s :=
  ⟨bshift (-a.actor) (invB (cyc B) a.base),-a.actor⟩

theorem mulG_assoc {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a b c : GroupElem d s) : mulG B (mulG B a b) c=mulG B a (mulG B b c) := by
  apply GroupElem.ext
  · simp [mulG,bshift_mul,bshift_bshift,mulB_assoc]
  · exact fa _ _ _
theorem one_mulG {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s) : mulG B oneG a=a := by
  apply GroupElem.ext <;> simp [mulG,oneG,bshift_0,one_mulB,(fz a.actor).2]
theorem mulG_one {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s) : mulG B a oneG=a := by
  apply GroupElem.ext <;> simp [mulG,oneG,bshift_one,mulB_one,(fz a.actor).1]
theorem mulG_inv {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s) : mulG B a (invG B a)=oneG := by
  apply GroupElem.ext
  · simp [mulG,invG,oneG,bshift_bshift,(fn a.actor).1,bshift_0,mulB_inv]
  · exact (fn a.actor).1
theorem invG_mul {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s) : mulG B (invG B a) a=oneG := by
  apply GroupElem.ext
  · simp only [mulG,invG,oneG]
    rw [← bshift_mul,invB_mul,bshift_one]
  · exact (fn a.actor).2

def powG {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s) : Nat → GroupElem d s
  | 0 => oneG
  | n+1 => mulG B a (powG B a n)

def stepsN (k : F) : Nat → List F
  | 0 => []
  | n+1 => 0::(stepsN k n).map (fun j => k+j)

theorem stepsN11 : ∀ k : F, stepsN k 11=steps k := by decide

theorem pow_actor {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s) (n : Nat) :
    (powG B a n).actor=repeated a.actor n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [powG,mulG,repeated,ih]

theorem pow_base {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s) (n : Nat) :
    (powG B a n).base = product (cyc B) ((stepsN a.actor n).map (fun j => bshift j a.base)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [powG,mulG,ih,stepsN,List.map_cons,List.map_map,product,bshift_0,product_shift]
    have heq : bshift a.actor ∘ (fun j => bshift j a.base) = ((fun j => bshift j a.base) ∘ fun j => a.actor+j) := by
      funext j; exact bshift_bshift a.actor j a.base
    rw [heq]

theorem pow11_base_v {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s) :
    (powG B a 11).base.v = vsum (orbit a.actor a.base.v) := by
  rw [pow_base,stepsN11,product_v]
  rfl

theorem pow11_base_z {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s) :
    (powG B a 11).base.z = add (vsum (orbit a.actor a.base.z)) (cross (cyc B) (orbit a.actor a.base.v)) := by
  rw [pow_base,stepsN11,product_z]
  rfl

theorem B_right_sum (B : Bilin I J) (a : Vec I) (xs : List (Vec I)) :
    B.B a (vsum xs) = vsum (xs.map (B.B a)) := by
  induction xs with
  | nil => exact B.right_zero a
  | cons v xs ih => simp [vsum,B.right_add,ih]

def triangular : Nat → Nat
  | 0 => 0
  | n+1 => n + triangular n

theorem replicate_append {α : Type} (a : α) (m n : Nat) : List.replicate (m+n) a = List.replicate m a ++ List.replicate n a := by
  induction m with
  | zero => simp
  | succ m ih => rw [Nat.succ_add,List.replicate_succ,List.replicate_succ,ih,List.cons_append]

theorem cross_replicate (B : Bilin I J) (a : Vec I) (n : Nat) :
    cross B (List.replicate n a)=vsum (List.replicate (triangular n) (B.B a a)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [List.replicate_succ,cross,ih,B_right_sum,List.map_replicate,triangular]
    rw [replicate_append,vsum_append]

def fsum : List F → F
  | [] => 0
  | x::xs => x+fsum xs

theorem vsum_coord {I : Type} (xs : List (Vec I)) (i : I) : (vsum xs) i=fsum (xs.map (fun v => v i)) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [vsum,add,fsum,ih]

theorem fsum_11 : ∀ a : F, fsum (List.replicate 11 a)=0 := by decide
theorem fsum_55 : ∀ a : F, fsum (List.replicate 55 a)=0 := by decide

theorem vsum_replicate11 {I : Type} (a : Vec I) : vsum (List.replicate 11 a)=zero := by
  funext i; simpa [vsum_coord,zero] using fsum_11 (a i)
theorem vsum_replicate55 {I : Type} (a : Vec I) : vsum (List.replicate 55 a)=zero := by
  funext i; simpa [vsum_coord,zero] using fsum_55 (a i)

theorem orbit_zero {n : Nat} (v : Slots n) : orbit 0 v=List.replicate 11 v := by
  simp [orbit,steps_zero,sh_0]

-- Exact quotient relation: identity iff actor and V vanish and W is diagonal.
def quotientIdentity {d s : Nat} (a : GroupElem d s) : Prop := a.actor=0 ∧ a.base.v=zero ∧ diagonal a.base.z

-- Every element of the augmentation-restricted semidirect product has
-- eleventh power in the normal central diagonal subgroup. This is the
-- prime-exponent assertion, not a check of only a few example elements.
theorem prime_exponent11 {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s)
    (hv : total a.base.v=zero) : quotientIdentity (powG B a 11) := by
  refine ⟨?_,?_,?_⟩
  · rw [pow_actor,repeated_11]
  · rw [pow11_base_v]
    by_cases h : a.actor=0
    · rw [h,orbit_zero,vsum_replicate11]
    · exact orbit_sum_zero _ _ h hv
  · rw [pow11_base_z]
    by_cases h : a.actor=0
    · rw [h,orbit_zero,orbit_zero,vsum_replicate11,cross_replicate]
      change diagonal (add zero (vsum (List.replicate 55 ((cyc B).B a.base.v a.base.v))))
      rw [vsum_replicate55,zero_add]
      intro i j; rfl
    · exact diagonal_add _ _ (orbit_sum_diag _ _ h) (cross_diag B _ _ h hv)

-- Augmentation closure and the nilpotent shift filtration.
theorem vsum_map_add {A K : Type} (xs : List A) (f g : A→Vec K) :
    vsum (xs.map (fun a=>add (f a) (g a)))=add (vsum (xs.map f)) (vsum (xs.map g)) := by
  induction xs with
  | nil => simp [vsum,zero_add]
  | cons a xs ih => simp only [List.map_cons,vsum,ih]; rw [add_four]
theorem vsum_map_neg {A K : Type} (xs : List A) (f : A→Vec K) :
    vsum (xs.map (fun a=>neg (f a)))=neg (vsum (xs.map f)) := by
  induction xs with
  | nil => simp [vsum,neg_zero]
  | cons a xs ih => simp [vsum,ih,neg_add_neg]
theorem total_add {n : Nat} (a b : Slots n) : total (add a b)=add (total a) (total b) := vsum_map_add indices (slot a) (slot b)
theorem total_neg {n : Nat} (a : Slots n) : total (neg a)=neg (total a) := vsum_map_neg indices (slot a)
theorem indices_shift_perm : ∀ k : F, (indices.map (fun i=>i+k)).Perm indices := by decide
theorem total_shift {n : Nat} (a : Slots n) (k : F) : total (sh k a)=total a := by
  unfold total
  change vsum (indices.map (slot a ∘ fun i=>i+k))=vsum (indices.map (slot a))
  rw [← List.map_map]
  exact vsum_perm ((indices_shift_perm k).map (slot a))
theorem total_zero {n : Nat} : total (zero : Slots n)=zero := by
  funext j; rfl

theorem aug_mul_closed {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a b : GroupElem d s)
    (ha : total a.base.v=zero) (hb : total b.base.v=zero) : total (mulG B a b).base.v=zero := by
  simp [mulG,mulB,bshift,total_add,total_shift,ha,hb,zero_add]
theorem aug_inv_closed {d s : Nat} (B : Bilin (Fin d) (Fin s)) (a : GroupElem d s)
    (ha : total a.base.v=zero) : total (invG B a).base.v=zero := by
  simp only [invG,bshift,invB,total_shift,total_neg,ha,neg_zero]

def diagVec {n : Nat} (x : Vec (Fin n)) : Slots n := fun i=>x i.2
def scale {K : Type} (k : F) (x : Vec K) : Vec K := fun j=>k*x j

theorem scale_add_coeff {K : Type} (k l : F) (x : Vec K) : scale (k+l) x=add (scale k x) (scale l x) := by
  funext j; exact fmuladd k l (x j)
theorem fneg_mul : ∀ k x : F, (-k)*x= -(k*x) := by decide
theorem fmul_one : ∀ k : F, 1*k=k := by decide
theorem scale_neg_coeff {K : Type} (k : F) (x : Vec K) : scale (-k) x=neg (scale k x) := by
  funext j; exact fneg_mul k (x j)
theorem scale_zero {K : Type} (x : Vec K) : scale 0 x=zero := by
  funext j; exact (fmulzero (x j)).2
theorem scale_one {K : Type} (x : Vec K) : scale 1 x=x := by
  funext j; exact fmul_one (x j)

def diff {n : Nat} (a : Slots n) : Slots n := add (sh 1 a) (neg a)
def idiff {n : Nat} (a : Slots n) : Nat → Slots n
  | 0 => a
  | k+1 => diff (idiff a k)

theorem diff_add {n : Nat} (a b : Slots n) : diff (add a b)=add (diff a) (diff b) := by
  simp only [diff,sh_add,neg_add_neg]; rw [add_four]
theorem diff_neg {n : Nat} (a : Slots n) : diff (neg a)=neg (diff a) := by
  simp [diff,sh_neg,neg_add_neg,neg_neg]
theorem diff_zero {n : Nat} : diff (zero : Slots n)=zero := by
  simp [diff,sh_zero,neg_zero,zero_add]

theorem fsub_cancel_right : ∀ x y : F, (x+y)-y=x := by decide
theorem fsub_add_cancel : ∀ x y : F, x-y+y=x := by decide
theorem fminus_eq_zero : ∀ x y : F, x+(-y)=0 → x=y := by decide
theorem fminus_eq : ∀ x y z : F, x+(-y)=z → x=y+z := by decide

theorem diff_eq_zero_diag {n : Nat} (v : Slots n) (h : diff v=zero) : diagonal v := by
  have hh : sh 1 v=v := by
    funext i; exact fminus_eq_zero _ _ (congrFun h i)
  exact shift_fixed_diagonal 1 v (by decide) hh

theorem diag_diff_zero {n : Nat} (x : Vec (Fin n)) : diff (diagVec x)=zero := by
  funext i; exact (fn (x i.2)).1

def lincomb {n : Nat} (a : F→F) (v : Slots n) : Slots n := vsum (indices.map (fun i=>scale (a i) (sh i v)))

theorem sh_scale {n : Nat} (k l : F) (v : Slots n) : sh k (scale l v)=scale l (sh k v) := rfl

theorem lincomb_add {n : Nat} (a b : F→F) (v : Slots n) : lincomb (fun i=>a i+b i) v=add (lincomb a v) (lincomb b v) := by
  unfold lincomb
  simp only [scale_add_coeff]
  exact vsum_map_add indices (fun i=>scale (a i) (sh i v)) (fun i=>scale (b i) (sh i v))
theorem lincomb_neg {n : Nat} (a : F→F) (v : Slots n) : lincomb (fun i=> -a i) v=neg (lincomb a v) := by
  unfold lincomb
  simp only [scale_neg_coeff]
  exact vsum_map_neg indices _

theorem lincomb_shift {n : Nat} (a : F→F) (v : Slots n) (k : F) : sh k (lincomb a v)=lincomb (fun i=>a (i-k)) v := by
  unfold lincomb
  rw [sh_vsum,List.map_map]
  have heq : sh k ∘ (fun i=>scale (a i) (sh i v)) = (fun j=>scale (a (j-k)) (sh j v)) ∘ (fun i=>i+k) := by
    funext i; simp only [Function.comp_apply,sh_scale,sh_sh,fc k i,fsub_cancel_right]
  rw [heq,← List.map_map]
  exact vsum_perm ((indices_shift_perm k).map _)

def coeff : Nat → F → F
  | 0 => fun i=>if i=0 then 1 else 0
  | n+1 => fun i=>coeff n (i-1)+(-coeff n i)

theorem coeff10 : ∀ i : F, coeff 10 i=1 := by decide
theorem idiff_lincomb {n : Nat} (v : Slots n) (k : Nat) : idiff v k=lincomb (coeff k) v := by
  induction k with
  | zero =>
    simp [idiff,lincomb,indices,coeff,vsum,scale_zero,scale_one,sh_0,add_zero,zero_add]
  | succ k ih =>
    simp only [idiff,ih,diff,lincomb_shift,← lincomb_neg,← lincomb_add,coeff]

theorem idiff10_zero {n : Nat} (v : Slots n) (hv : total v=zero) : idiff v 10=zero := by
  rw [idiff_lincomb]
  simp only [lincomb,coeff10,scale_one]
  have h : indices.map (fun i=>sh i v)=orbit 1 v := by rfl
  rw [h]
  exact orbit_sum_zero 1 v (by decide) hv

-- Constant diagonal elements in the central coordinate are a central subgroup
-- of the full semidirect product, not just of the class-two base.
def centDiag {d s : Nat} (z : Vec (Fin s)) : GroupElem d s := ⟨⟨zero,diagVec z⟩,0⟩
theorem centDiag_mul {d s : Nat} (B : Bilin (Fin d) (Fin s)) (z w : Vec (Fin s)) :
    mulG B (centDiag z) (centDiag w)=centDiag (add z w) := by
  apply GroupElem.ext
  · apply Base.ext
    · simp [mulG,centDiag,bshift_0,mulB,zero_add,add_zero]
    · simp only [mulG,centDiag,bshift_0,mulB,(cyc B).left_zero,add_zero]; rfl
  · rfl

theorem centDiag_commutes {d s : Nat} (B : Bilin (Fin d) (Fin s)) (z : Vec (Fin s)) (a : GroupElem d s) :
    mulG B (centDiag z) a=mulG B a (centDiag z) := by
  apply GroupElem.ext
  · apply Base.ext
    · simp [mulG,centDiag,bshift_0,bshift,mulB,sh_zero,sh_0,zero_add,add_zero]
    · simp only [mulG,centDiag,bshift_0,bshift,mulB,sh_zero,sh_0,(cyc B).left_zero,(cyc B).right_zero,add_zero]
      change add (diagVec z) a.base.z=add a.base.z (diagVec z)
      exact add_comm _ _
  · simp [mulG,centDiag,(fz a.actor).1,(fz a.actor).2]

theorem quotientIdentity_iff_central {d s : Nat} (a : GroupElem d s) :
    quotientIdentity a ↔ ∃ z, a=centDiag z := by
  constructor
  · intro ⟨ha,hv,hz⟩
    refine ⟨slot a.base.z 0,?_⟩
    apply GroupElem.ext
    · apply Base.ext
      · exact hv
      · funext i; exact hz i.1 i.2
    · exact ha
  · intro ⟨z,hz⟩; rw [hz]; exact ⟨rfl,rfl,fun _ _=>rfl⟩

-- Normal abelian subgroups of the quotient, represented by raw lifts.
def quotientEq {d s : Nat} (a b : GroupElem d s) : Prop :=
  a.actor=b.actor ∧ a.base.v=b.base.v ∧ diagonal (add a.base.z (neg b.base.z))
def baseLift {d s : Nat} (v : Slots d) : GroupElem d s := ⟨⟨v,zero⟩,0⟩
def actorLift {d s : Nat} (k : F) : GroupElem d s := ⟨oneB,k⟩

def conj {d s : Nat} (B : Bilin (Fin d) (Fin s)) (g h : GroupElem d s) : GroupElem d s :=
  mulG B (mulG B g h) (invG B g)
def comm {d s : Nat} (B : Bilin (Fin d) (Fin s)) (g h : GroupElem d s) : GroupElem d s :=
  mulG B (conj B g h) (invG B h)

structure NormalAbelianLift {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) : Prop where
  one_mem : P oneG
  mul_mem : ∀ {g h}, P g → P h → P (mulG B g h)
  inv_mem : ∀ {g}, P g → P (invG B g)
  aug_mem : ∀ {g}, P g → total g.base.v=zero
  conj_mem : ∀ g {h}, total g.base.v=zero → P h → P (conj B g h)
  commute : ∀ {g h}, P g → P h → quotientEq (mulG B g h) (mulG B h g)

def inS {d s : Nat} (P : GroupElem d s→Prop) (v : Slots d) : Prop :=
  ∃ g, P g ∧ g.actor=0 ∧ g.base.v=v

theorem conj_actor0 {d s : Nat} (B : Bilin (Fin d) (Fin s)) (g h : GroupElem d s) (hh : h.actor=0) :
    (conj B g h).actor=0 := by
  simp [conj,mulG,invG,hh,(fz g.actor).1,(fn g.actor).1]
theorem conj_proj {d s : Nat} (B : Bilin (Fin d) (Fin s)) (g h : GroupElem d s) (hh : h.actor=0) :
    (conj B g h).base.v=sh g.actor h.base.v := by
  simp only [conj,mulG,mulB,invG,invB,bshift,hh,(fz g.actor).1,sh_sh,(fn g.actor).1,sh_0]
  rw [add_assoc,add_comm (sh g.actor h.base.v),← add_assoc,add_neg,zero_add]
theorem comm_actor0 {d s : Nat} (B : Bilin (Fin d) (Fin s)) (g h : GroupElem d s) (hh : h.actor=0) :
    (comm B g h).actor=0 := by
  have hz : (-(0:F))=0 := by decide
  simp [comm,mulG,invG,conj_actor0 B g h hh,hh,hz]
theorem comm_proj {d s : Nat} (B : Bilin (Fin d) (Fin s)) (g h : GroupElem d s) (hh : h.actor=0) :
    (comm B g h).base.v=add (sh g.actor h.base.v) (neg h.base.v) := by
  change add (conj B g h).base.v (sh (conj B g h).actor (sh (-h.actor) (neg h.base.v)))=_
  rw [conj_proj B g h hh,conj_actor0 B g h hh,hh,sh_0]
  have hz : (-(0:F))=0 := by decide
  rw [hz,sh_0]
theorem comm_mem {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (g h : GroupElem d s) (hg : P g) (hh : total h.base.v=zero) : P (comm B g h) := by
  have hmem := hP.mul_mem hg (hP.conj_mem h hh (hP.inv_mem hg))
  simpa only [comm,conj,mulG_assoc] using hmem

theorem S_zero {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P) : inS P zero :=
  ⟨oneG,hP.one_mem,rfl,rfl⟩
theorem S_add {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    {v w : Slots d} (hv : inS P v) (hw : inS P w) : inS P (add v w) := by
  obtain ⟨g,hg,hga,hgv⟩:=hv; obtain ⟨h,hh,hha,hhv⟩:=hw
  refine ⟨mulG B g h,hP.mul_mem hg hh,?_,?_⟩
  · simp [mulG,hga,hha]
  · simp [mulG,mulB,bshift,hga,sh_0,hgv,hhv]
theorem S_neg {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    {v : Slots d} (hv : inS P v) : inS P (neg v) := by
  obtain ⟨g,hg,hga,hgv⟩:=hv
  have hz : (-(0:F))=0 := by decide
  refine ⟨invG B g,hP.inv_mem hg,?_,?_⟩
  · simp [invG,hga,hz]
  · simp [invG,invB,bshift,hga,hz,sh_0,hgv]
theorem S_shift {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    {v : Slots d} (hv : inS P v) (k : F) : inS P (sh k v) := by
  obtain ⟨g,hg,hga,hgv⟩:=hv
  refine ⟨conj B (actorLift k) g,hP.conj_mem (actorLift k) total_zero hg,conj_actor0 B _ _ hga,?_⟩
  rw [conj_proj B _ _ hga,hgv]; rfl
theorem S_diff {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    {v : Slots d} (hv : inS P v) : inS P (diff v) := S_add B P hP (S_shift B P hP hv 1) (S_neg B P hP hv)
theorem S_total_zero {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    {v : Slots d} (hv : inS P v) : total v=zero := by
  obtain ⟨g,hg,_,hgv⟩:=hv; rw [← hgv]; exact hP.aug_mem hg

theorem f_cancel_central : ∀ a b c e : F, ((a+b)+c)+(-((b+a)+e))=c+(-e) := by decide

theorem S_comm_diag {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    {v w : Slots d} (hv : inS P v) (hw : inS P w) : diagonal (add ((cyc B).B v w) (neg ((cyc B).B w v))) := by
  obtain ⟨g,hg,hga,hgv⟩:=hv; obtain ⟨h,hh,hha,hhv⟩:=hw
  have hd := (hP.commute hg hh).2.2
  simp only [mulG,mulB,bshift,hga,hha,sh_0,hgv,hhv] at hd
  have heq : add (add (add g.base.z h.base.z) ((cyc B).B v w)) (neg (add (add h.base.z g.base.z) ((cyc B).B w v))) = add ((cyc B).B v w) (neg ((cyc B).B w v)) := by
    funext i; exact f_cancel_central _ _ _ _
  rw [heq] at hd
  exact hd

theorem diff_next {d : Nat} (v : Slots d) (y : Vec (Fin d)) (h : diff v=diagVec y) (i : F) :
    slot v (i+1)=add (slot v i) y := by
  funext j; exact fminus_eq _ _ _ (congrFun h (i,j))
theorem f_cancel_mixed : ∀ a b c e : F, (a+b)+(-(c+e))=a+(-c) → b=e := by decide

-- A constant vector commuting modulo the diagonal with an affine vector of
-- slope y forces B(x,y)=B(y,x). This is the key surviving obstruction.
theorem diag_affine_obstruction {d s : Nat} (B : Bilin (Fin d) (Fin s))
    (x y : Vec (Fin d)) (v : Slots d) (hv : diff v=diagVec y)
    (hc : diagonal (add ((cyc B).B (diagVec x) v) (neg ((cyc B).B v (diagVec x))))) : B.B x y=B.B y x := by
  funext j
  have h := hc 1 j
  change B.B x (slot v (1+1)) j + (-(B.B (slot v 1) x j)) = B.B x (slot v (0+1)) j + (-(B.B (slot v 0) x j)) at h
  have h1 := diff_next v y hv 1
  have h0 := diff_next v y hv 0
  have h01 : (0:F)+1=1 := by decide
  rw [h01] at h h0
  rw [h1,B.right_add,h0,B.left_add] at h
  -- The right-add expansion used slot v 1 before rewriting h0. Restore it.
  have heq : B.B x (slot v 1) j + B.B x y j + (-(B.B (slot v 0) x j + B.B y x j)) = B.B x (slot v 1) j + (-(B.B (slot v 0) x j)) := by
    simpa only [add,← h0] using h
  exact f_cancel_mixed _ _ _ _ heq

def inH {d s : Nat} (P : GroupElem d s→Prop) (y : Vec (Fin d)) : Prop := ∃ v, inS P v ∧ diff v=diagVec y

theorem H_isotropic {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (x y : Vec (Fin d)) (hx : inH P x) (hy : inH P y) : B.B x y=B.B y x := by
  obtain ⟨u,hu,hux⟩:=hx; obtain ⟨v,hv,hvy⟩:=hy
  have hs := S_diff B P hP hu; rw [hux] at hs
  exact diag_affine_obstruction B x y v hvy (S_comm_diag B P hP hs hv)

-- Explicit augmentation preimages for every nonzero actor step.
def powF (a : F) : Nat → F | 0=>1 | n+1=>a*powF a n
def invF (a : F) : F := powF a 9
def linCoeff (k i : F) : F := i*invF k
def quadCoeff (k i : F) : F := i*(i-k)*invF (2*k)
theorem linCoeff_diff : ∀ k i : F, k≠0 → linCoeff k (i+k)+(-linCoeff k i)=1 := by decide
theorem quadCoeff_diff : ∀ k i : F, k≠0 → quadCoeff k (i+k)+(-quadCoeff k i)=i := by decide
theorem linCoeff_sum : ∀ k : F, fsum (indices.map (linCoeff k))=0 := by decide
theorem quadCoeff_sum : ∀ k : F, fsum (indices.map (quadCoeff k))=0 := by decide

def fromCoeff {d : Nat} (a : F→F) (x : Vec (Fin d)) : Slots d := fun i=>a i.1*x i.2
def affineVec {d : Nat} (x : Vec (Fin d)) : Slots d := fromCoeff id x

theorem fsum_mul_const (l : List F) (x : F) : fsum (l.map (fun a=>a*x))=fsum l*x := by
  induction l with
  | nil => exact ((fmulzero x).2).symm
  | cons a xs ih => simp [fsum,ih,fmuladd]
theorem fromCoeff_total_zero {d : Nat} (a : F→F) (x : Vec (Fin d)) (ha : fsum (indices.map a)=0) : total (fromCoeff a x)=zero := by
  funext j
  simp only [total,vsum_coord,List.map_map]
  change fsum (indices.map ((fun b=>b*x j) ∘ a))=0
  rw [← List.map_map,fsum_mul_const,ha,(fmulzero (x j)).2]
theorem fromCoeff_diff {d : Nat} (a : F→F) (x : Vec (Fin d)) (k : F) :
    add (sh k (fromCoeff a x)) (neg (fromCoeff a x))=fromCoeff (fun i=>a (i+k)+(-a i)) x := by
  funext i; simp [add,sh,fromCoeff,neg,fmuladd,fneg_mul]
theorem affine_diff {d : Nat} (x : Vec (Fin d)) : diff (affineVec x)=diagVec x := by
  unfold diff affineVec; rw [fromCoeff_diff]
  funext i
  have h : ∀ j : F, (j+1)+(-j)=1 := by decide
  simp [fromCoeff,diagVec,h,fmul_one]

theorem outside_forces_S_diag {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (g : GroupElem d s) (hg : P g) (hk : g.actor≠0) (x : Vec (Fin d)) : inS P (diagVec x) := by
  let e : GroupElem d s := baseLift (fromCoeff (linCoeff g.actor) x)
  refine ⟨comm B g e,comm_mem B P hP g e hg (fromCoeff_total_zero _ x (linCoeff_sum _)),comm_actor0 B g e rfl,?_⟩
  rw [comm_proj B g e rfl]
  change add (sh g.actor (fromCoeff (linCoeff g.actor) x)) (neg (fromCoeff (linCoeff g.actor) x))=diagVec x
  rw [fromCoeff_diff]
  funext i; simp [fromCoeff,diagVec,linCoeff_diff _ _ hk,fmul_one]
theorem outside_forces_S_affine {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (g : GroupElem d s) (hg : P g) (hk : g.actor≠0) (x : Vec (Fin d)) : inS P (affineVec x) := by
  let e : GroupElem d s := baseLift (fromCoeff (quadCoeff g.actor) x)
  refine ⟨comm B g e,comm_mem B P hP g e hg (fromCoeff_total_zero _ x (quadCoeff_sum _)),comm_actor0 B g e rfl,?_⟩
  rw [comm_proj B g e rfl]
  change add (sh g.actor (fromCoeff (quadCoeff g.actor) x)) (neg (fromCoeff (quadCoeff g.actor) x))=affineVec x
  rw [fromCoeff_diff]
  funext i; simp [fromCoeff,affineVec,quadCoeff_diff _ _ hk]
theorem normal_contained_base {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (hn : ∃ x y, B.B x y≠B.B y x) (g : GroupElem d s) (hg : P g) : g.actor=0 := by
  by_cases hk : g.actor=0
  · exact hk
  · obtain ⟨x,y,hxy⟩:=hn
    have hx := outside_forces_S_diag B P hP g hg hk x
    have hy := outside_forces_S_affine B P hP g hg hk y
    exact False.elim (hxy (diag_affine_obstruction B x y (affineVec y) (affine_diff y) (S_comm_diag B P hP hx hy)))


-- Encode each layer of the nilpotent filtration by a fixed vector.
def inImg {d s : Nat} (P : GroupElem d s→Prop) (v : Slots d) : Prop :=
  ∃ w, inS P w ∧ diff w=v

theorem img_add {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    {v w : Slots d} (hv : inImg P v) (hw : inImg P w) : inImg P (add v w) := by
  obtain ⟨a,ha,ha'⟩:=hv; obtain ⟨b,hb,hb'⟩:=hw
  exact ⟨add a b,S_add B P hP ha hb,by rw [diff_add,ha',hb']⟩
theorem img_neg {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    {v : Slots d} (hv : inImg P v) : inImg P (neg v) := by
  obtain ⟨a,ha,ha'⟩:=hv
  exact ⟨neg a,S_neg B P hP ha,by rw [diff_neg,ha']⟩
theorem img_inS {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    {v : Slots d} (hv : inImg P v) : inS P v := by
  obtain ⟨a,ha,ha'⟩:=hv; rw [← ha']; exact S_diff B P hP ha

theorem diagVec_add {d : Nat} (x y : Vec (Fin d)) : diagVec (add x y)=add (diagVec x) (diagVec y) := rfl
theorem diagVec_neg {d : Nat} (x : Vec (Fin d)) : diagVec (neg x)=neg (diagVec x) := rfl

theorem H_zero {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P) : inH P zero :=
  ⟨zero,S_zero B P hP,diff_zero⟩
theorem H_add {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    {x y : Vec (Fin d)} (hx : inH P x) (hy : inH P y) : inH P (add x y) := by
  exact img_add B P hP hx hy
theorem H_neg {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    {x : Vec (Fin d)} (hx : inH P x) : inH P (neg x) := by
  exact img_neg B P hP hx

noncomputable def rep {d : Nat} (Q : Slots d→Prop) (target : Slots d) : Slots d := by
  classical
  exact if h : ∃ v, Q v ∧ diff v=target then Classical.choose h else zero

theorem rep_spec {d : Nat} (Q : Slots d→Prop) {target : Slots d} (h : ∃ v, Q v ∧ diff v=target) :
    Q (rep Q target) ∧ diff (rep Q target)=target := by
  classical
  unfold rep; rw [dite_eq_left h]; exact Classical.choose_spec h

noncomputable def piece {d : Nat} (Q : Slots d→Prop) (v : Slots d) : Slots d := add v (neg (rep Q (diff v)))

theorem piece_diff_zero {d : Nat} (Q : Slots d→Prop) (v : Slots d) (hv : Q v) : diff (piece Q v)=zero := by
  rw [piece,diff_add,diff_neg,(rep_spec Q ⟨v,hv,rfl⟩).2,add_neg]

theorem piece_inQ {d : Nat} (Q : Slots d→Prop) (hadd : ∀ {a b}, Q a → Q b → Q (add a b))
    (hneg : ∀ {a}, Q a → Q (neg a)) (v : Slots d) (hv : Q v) : Q (piece Q v) :=
  hadd hv (hneg (rep_spec Q ⟨v,hv,rfl⟩).1)

theorem piece_diag {d : Nat} (Q : Slots d→Prop) (v : Slots d) (hv : Q v) : piece Q v=diagVec (slot (piece Q v) 0) := by
  funext i; exact diff_eq_zero_diag _ (piece_diff_zero Q v hv) i.1 i.2

theorem piece_recovers {d : Nat} (Q : Slots d→Prop) (v w : Slots d) (hv : Q v) (hw : Q w)
    (h1 : diff v=diff w) (h2 : slot (piece Q v) 0=slot (piece Q w) 0) : v=w := by
  have hp := calc
    piece Q v = diagVec (slot (piece Q v) 0) := piece_diag Q v hv
    _ = diagVec (slot (piece Q w) 0) := congrArg diagVec h2
    _ = piece Q w := (piece_diag Q w hw).symm
  unfold piece at hp; rw [h1] at hp
  have ha := congrArg (fun x=>add x (rep Q (diff w))) hp
  simpa only [add_assoc,neg_add,add_zero] using ha

theorem idiff_inS {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (v : Slots d) (hv : inS P v) (k : Nat) : inS P (idiff v k) := by
  induction k with
  | zero => exact hv
  | succ k ih => exact S_diff B P hP ih

theorem idiff_succ_inImg {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (v : Slots d) (hv : inS P v) (k : Nat) : inImg P (idiff v (k+1)) :=
  ⟨idiff v k,idiff_inS B P hP v hv k,rfl⟩

-- One unrestricted F_p^d digit, followed by nine digits in H.
noncomputable def codeTail {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (v : {v : Slots d // inS P v}) (i : Fin 9) : {x : Vec (Fin d) // inH P x} := by
  let w := idiff v.val (i.val+1)
  have hw : inImg P w := idiff_succ_inImg B P hP v.val v.property i.val
  refine ⟨slot (piece (inImg P) w) 0,?_⟩
  change inImg P (diagVec (slot (piece (inImg P) w) 0))
  rw [← piece_diag (inImg P) w hw]
  exact piece_inQ (inImg P) (img_add B P hP) (img_neg B P hP) w hw

noncomputable def projCode {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (v : {v : Slots d // inS P v}) : Vec (Fin d) × (Fin 9→{x : Vec (Fin d) // inH P x}) :=
  (slot (piece (inS P) v.val) 0,codeTail B P hP v)

theorem projCode_injective {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (v w : {v : Slots d // inS P v}) (hc : projCode B P hP v=projCode B P hP w) : v=w := by
  have hfirst := congrArg Prod.fst hc
  have htail := congrArg Prod.snd hc
  have htop : idiff v.val 10=idiff w.val 10 := by
    rw [idiff10_zero _ (S_total_zero B P hP v.property),idiff10_zero _ (S_total_zero B P hP w.property)]
  have hdown : ∀ j : Nat, j≤9 → idiff v.val (10-j)=idiff w.val (10-j) := by
    intro j hj
    induction j with
    | zero => exact htop
    | succ j ih =>
      have hj' : j≤8 := by omega
      have he := ih (by omega)
      let i : Fin 9 := ⟨8-j,by omega⟩
      have hi : i.val+1=10-(j+1) := by dsimp [i]; omega
      have hnext : (10-(j+1))+1=10-j := by omega
      have hd : diff (idiff v.val (10-(j+1)))=diff (idiff w.val (10-(j+1))) := by
        change idiff v.val ((10-(j+1))+1)=idiff w.val ((10-(j+1))+1)
        rwa [hnext]
      have hz := congrArg Subtype.val (congrFun htail i)
      change slot (piece (inImg P) (idiff v.val (i.val+1))) 0=slot (piece (inImg P) (idiff w.val (i.val+1))) 0 at hz
      rw [hi] at hz
      have hv := idiff_succ_inImg B P hP v.val v.property i.val
      have hw := idiff_succ_inImg B P hP w.val w.property i.val
      rw [hi] at hv hw
      exact piece_recovers (inImg P) _ _ hv hw hd hz
  have h1 := hdown 9 (by decide)
  apply Subtype.ext
  exact piece_recovers (inS P) v.val w.val v.property w.property h1 hfirst

-- Quotient coordinates: erase the constant central slot, retaining ten free slots.
def normalizeZ {s : Nat} (z : Slots s) : Slots s := fun i=>z i + (-(z (0,i.2)))
theorem normalizeZ_zero {s : Nat} (z : Slots s) (j : Fin s) : normalizeZ z (0,j)=0 := (fn _).1

theorem fnormalize_eq : ∀ a b c e : F, a+(-b)=c+(-e) ↔ a+(-c)=b+(-e) := by decide

theorem normalizeZ_eq {s : Nat} (a b : Slots s) : normalizeZ a=normalizeZ b ↔ diagonal (add a (neg b)) := by
  constructor
  · intro h i j; exact (fnormalize_eq _ _ _ _).1 (congrFun h (i,j))
  · intro h; funext i; exact (fnormalize_eq _ _ _ _).2 (h i.1 i.2)

def nzCode {s : Nat} (z : Slots s) : Fin 10 → Vec (Fin s) := fun i j=>normalizeZ z (⟨i.val+1,by omega⟩,j)
theorem nzCode_eq {s : Nat} (a b : Slots s) : nzCode a=nzCode b ↔ diagonal (add a (neg b)) := by
  rw [← normalizeZ_eq]
  constructor
  · intro h; funext i
    by_cases hz : i.1.val=0
    · have h0 : i.1=0 := Fin.ext hz
      rcases i with ⟨k,j⟩; dsimp at h0; rw [h0,normalizeZ_zero,normalizeZ_zero]
    · let k : Fin 10 := ⟨i.1.val-1,by omega⟩
      have hk : (⟨k.val+1,by omega⟩ : F)=i.1 := by apply Fin.ext; dsimp [k]; omega
      have hh := congrFun (congrFun h k) i.2
      change normalizeZ a (⟨k.val+1,by omega⟩,i.2)=normalizeZ b (⟨k.val+1,by omega⟩,i.2) at hh
      rw [hk] at hh
      exact hh
  · intro h; funext i j; exact congrFun h (⟨i.val+1,by omega⟩,j)

noncomputable def normalCode {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (hn : ∃ x y, B.B x y≠B.B y x) (g : {g : GroupElem d s // P g}) :
    (Vec (Fin d) × (Fin 9→{x : Vec (Fin d) // inH P x})) × (Fin 10→Vec (Fin s)) :=
  (projCode B P hP ⟨g.val.base.v,⟨g.val,g.property,normal_contained_base B P hP hn g.val g.property,rfl⟩⟩,nzCode g.val.base.z)

-- Exact injection on quotient elements: equal codes imply equal quotient class.
theorem normalCode_sound {d s : Nat} (B : Bilin (Fin d) (Fin s)) (P : GroupElem d s→Prop) (hP : NormalAbelianLift B P)
    (hn : ∃ x y, B.B x y≠B.B y x) (g h : {g : GroupElem d s // P g})
    (hc : normalCode B P hP hn g=normalCode B P hP hn h) : quotientEq g.val h.val := by
  refine ⟨(normal_contained_base B P hP hn g.val g.property).trans (normal_contained_base B P hP hn h.val h.property).symm,?_,?_⟩
  · have he := projCode_injective B P hP _ _ (congrArg Prod.fst hc)
    exact congrArg Subtype.val he
  · exact (nzCode_eq _ _).1 (congrArg Prod.snd hc)


-- A four-free-slot elementary abelian subgroup in the augmentation module.
def active (i : F) : Prop := i=0 ∨ i=2 ∨ i=4 ∨ i=6 ∨ i=8
instance (i : F) : Decidable (active i) := inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _ ∨ _))
theorem active_independent : ∀ i : F, active i → ¬ active (i+1) := by decide

def fourSum {d : Nat} (x : Fin 4→Vec (Fin d)) : Vec (Fin d) := add (add (x 0) (x 1)) (add (x 2) (x 3))
def largeVec {d : Nat} (x : Fin 4→Vec (Fin d)) : Slots d := fun i=>
  if i.1=0 then x 0 i.2 else if i.1=2 then x 1 i.2 else if i.1=4 then x 2 i.2
  else if i.1=6 then x 3 i.2 else if i.1=8 then neg (fourSum x) i.2 else 0

theorem largeVec_total {d : Nat} (x : Fin 4→Vec (Fin d)) : total (largeVec x)=zero := by
  funext j
  change (vsum (indices.map (slot (largeVec x)))) j=0
  simp only [vsum_coord,List.map_map,Function.comp_def,indices,List.map_cons,List.map_nil,slot,largeVec,fourSum,add,neg,fsum]
  -- All index comparisons in the explicitly listed 11 slots are closed.
  simp (config := {decide := true}) only [Fin.reduceEq,ite_true,ite_false,(fz _).1,(fz _).2]
  rw [← fa (x 2 j) (x 3 j),← fa (x 1 j) (x 2 j+x 3 j),← fa (x 0 j) (x 1 j+(x 2 j+x 3 j)),← fa (x 0 j) (x 1 j) (x 2 j+x 3 j)]
  exact (fn _).1

theorem largeVec_supported {d : Nat} (x : Fin 4→Vec (Fin d)) (i : F) (hi : ¬ active i) : slot (largeVec x) i=zero := by
  have h0 : i≠0 := fun h=>hi (Or.inl h)
  have h2 : i≠2 := fun h=>hi (Or.inr (Or.inl h))
  have h4 : i≠4 := fun h=>hi (Or.inr (Or.inr (Or.inl h)))
  have h6 : i≠6 := fun h=>hi (Or.inr (Or.inr (Or.inr (Or.inl h))))
  have h8 : i≠8 := fun h=>hi (Or.inr (Or.inr (Or.inr (Or.inr h))))
  funext j; simp [slot,largeVec,zero,h0,h2,h4,h6,h8]

theorem largeVec_coc_zero {d s : Nat} (B : Bilin (Fin d) (Fin s)) (x y : Fin 4→Vec (Fin d)) :
    (cyc B).B (largeVec x) (largeVec y)=zero := by
  funext i
  change B.B (slot (largeVec x) i.1) (slot (largeVec y) (i.1+1)) i.2=0
  by_cases hi : active i.1
  · rw [largeVec_supported y _ (active_independent _ hi),B.right_zero]; rfl
  · rw [largeVec_supported x _ hi,B.left_zero]; rfl

theorem largeVec_read {d : Nat} (x : Fin 4→Vec (Fin d)) (i : Fin 4) (j : Fin d) : largeVec x (⟨2*i.val,by omega⟩,j)=x i j := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by decide +revert
  rcases hi with h|h|h|h <;> subst i <;> rfl

theorem largeVec_inj {d : Nat} (x y : Fin 4→Vec (Fin d)) (h : largeVec x=largeVec y) : x=y := by
  funext i j
  exact (largeVec_read x i j).symm.trans ((congrFun h (⟨2*i.val,by omega⟩,j)).trans (largeVec_read y i j))

def largeLift {d s : Nat} (x : Fin 4→Vec (Fin d)) (z : Fin 10→Vec (Fin s)) : GroupElem d s :=
  ⟨⟨largeVec x,fun i=>if h : i.1.val=0 then 0 else z ⟨i.1.val-1,by omega⟩ i.2⟩,0⟩

theorem largeLift_aug {d s : Nat} (x : Fin 4→Vec (Fin d)) (z : Fin 10→Vec (Fin s)) : total (largeLift x z).base.v=zero := largeVec_total x

theorem largeLift_comm {d s : Nat} (B : Bilin (Fin d) (Fin s)) (x y : Fin 4→Vec (Fin d)) (z w : Fin 10→Vec (Fin s)) :
    mulG B (largeLift x z) (largeLift y w)=mulG B (largeLift y w) (largeLift x z) := by
  apply GroupElem.ext
  · apply Base.ext
    · simp [mulG,mulB,bshift,largeLift,sh_0,add_comm]
    · simp [mulG,mulB,bshift,largeLift,sh_0,largeVec_coc_zero,add_zero,add_comm]
  · rfl

theorem largeLift_nz {d s : Nat} (x : Fin 4→Vec (Fin d)) (z : Fin 10→Vec (Fin s)) : nzCode (largeLift x z).base.z=z := by
  funext i j
  simp only [nzCode,normalizeZ,largeLift,show (0:F).val=0 from rfl,dite_true]
  have hn : i.val+1≠0 := by omega
  simp [hn,(fz _).1,show (-(0:F))=0 from by decide]

theorem largeLift_inj {d s : Nat} (x y : Fin 4→Vec (Fin d)) (z w : Fin 10→Vec (Fin s))
    (h : quotientEq (largeLift x z) (largeLift y w)) : x=y ∧ z=w := by
  refine ⟨largeVec_inj _ _ h.2.1,?_⟩
  have he := (nzCode_eq _ _).2 h.2.2
  rw [largeLift_nz,largeLift_nz] at he; exact he

-- The numerical witness (d,u,s)=(342,19,34) from the exact Gaussian count bound.
theorem numeric_witness :
    20≤342 ∧ 34*19>2*(342-20) ∧
    4*342+10*34=1708 ∧ 342+9*19+10*34=853 ∧ 1708>2*853 ∧
    10*(342+34)+1=3761 := by decide

#print axioms prime_exponent11
#print axioms mulG_assoc
#print axioms normal_contained_base
#print axioms idiff10_zero
#print axioms H_isotropic
#print axioms aug_mul_closed
#print axioms aug_inv_closed
#print axioms quotientIdentity_iff_central
#print axioms centDiag_commutes
#print axioms projCode_injective
#print axioms normalCode_sound
#print axioms largeLift_aug
#print axioms largeLift_comm
#print axioms largeLift_inj
#print axioms numeric_witness

end PrimeExponentGap81
