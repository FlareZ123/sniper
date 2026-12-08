import Std
open Lean.Grind Std
namespace GraphSOS58
set_option linter.unusedSectionVars false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
abbrev Vec (R : Type) (n : Nat) := Fin n → R

def vsum : {n : Nat} → Vec R n → R
  | 0, _ => 0
  | n+1, f => f 0 + vsum (fun i : Fin n => f i.succ)
def dot {n : Nat} (x y : Vec R n) : R := vsum (fun i => x i * y i)
def normSq {n : Nat} (x : Vec R n) : R := dot x x

theorem sq_nonneg (a : R) : 0 ≤ a*a := by
  rcases (Std.le_total (a := (0 : R)) (b := a)) with h | h
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h

theorem vsum_add {n : Nat} (f g : Vec R n) :
    vsum (fun i => f i + g i) = vsum f + vsum g := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih => simp only [vsum]; rw [ih]; grind

theorem vsum_scale {n : Nat} (a : R) (f : Vec R n) :
    vsum (fun i => a * f i) = a * vsum f := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih => simp only [vsum]; rw [ih]; grind

theorem vsum_nonneg {n : Nat} (f : Vec R n) (h : ∀ i, 0 ≤ f i) : 0 ≤ vsum f := by
  induction n with
  | zero => simp only [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    have ht := ih (fun i : Fin n => f i.succ) (fun i => h i.succ)
    have hh := h 0
    grind

theorem vsum5 (f : Fin 5 → R) : vsum f=f 0+f 1+f 2+f 3+f 4 := by
  change f 0+(f 1+(f 2+(f 3+(f 4+0))))=f 0+f 1+f 2+f 3+f 4
  grind

def cyc (a b c d e : R) : R := a*b+b*c+c*d+d*e+e*a
def sum5 (a b c d e : R) : R := a+b+c+d+e

theorem horn_min (a b c d e : R) (ha : 0≤a) (hab : a≤b) (hac : a≤c)
    (had : a≤d) (hae : a≤e) : 4*cyc a b c d e ≤ sum5 a b c d e * sum5 a b c d e := by
  let p:=b-a; let q:=c-a; let r:=d-a; let s:=e-a
  have hp : 0≤p := by dsimp [p]; grind
  have hq : 0≤q := by dsimp [q]; grind
  have hr : 0≤r := by dsimp [r]; grind
  have hs : 0≤s := by dsimp [s]; grind
  have h1 := OrderedRing.mul_nonneg hp hs
  have h2 := sq_nonneg (p+r-q-s)
  have h3 := sq_nonneg a
  have h4 := OrderedRing.mul_nonneg ha (show 0≤p+q+r+s by grind)
  have he : sum5 a b c d e * sum5 a b c d e-4*cyc a b c d e =
      5*a*a+2*a*(p+q+r+s)+(p+r-q-s)*(p+r-q-s)+4*p*s := by
    dsimp [p,q,r,s,sum5,cyc]; grind
  grind

theorem horn5 (a b c d e : R) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hd : 0≤d) (he : 0≤e) :
    4*cyc a b c d e ≤ sum5 a b c d e * sum5 a b c d e := by
  have hm : (a≤b ∧ a≤c ∧ a≤d ∧ a≤e) ∨ (b≤c ∧ b≤d ∧ b≤e ∧ b≤a) ∨
      (c≤d ∧ c≤e ∧ c≤a ∧ c≤b) ∨ (d≤e ∧ d≤a ∧ d≤b ∧ d≤c) ∨
      (e≤a ∧ e≤b ∧ e≤c ∧ e≤d) := by grind
  rcases hm with h|h|h|h|h
  · exact horn_min a b c d e ha h.1 h.2.1 h.2.2.1 h.2.2.2
  · have hh := horn_min b c d e a hb h.1 h.2.1 h.2.2.1 h.2.2.2
    unfold sum5 cyc at *; grind
  · have hh := horn_min c d e a b hc h.1 h.2.1 h.2.2.1 h.2.2.2
    unfold sum5 cyc at *; grind
  · have hh := horn_min d e a b c hd h.1 h.2.1 h.2.2.1 h.2.2.2
    unfold sum5 cyc at *; grind
  · have hh := horn_min e a b c d he h.1 h.2.1 h.2.2.1 h.2.2.2
    unfold sum5 cyc at *; grind

noncomputable def absR (a : R) : R := @ite R (0≤a) (Classical.propDecidable _) a (-a)

theorem abs_nonneg (a : R) : 0≤absR a := by
  unfold absR; split <;> grind

theorem abs_sq (a : R) : absR a*absR a=a*a := by
  unfold absR; split <;> grind

theorem abs_pair (a b : R) : a*b≤absR a*absR b := by
  unfold absR
  split <;> split
  · grind
  · have := OrderedRing.mul_nonneg (show 0≤a by assumption) (show 0≤ -b by grind)
    grind
  · have := OrderedRing.mul_nonneg (show 0≤ -a by grind) (show 0≤b by assumption)
    grind
  · grind

theorem abs_mul (a b : R) : absR (a*b)=absR a*absR b := by
  unfold absR
  by_cases ha : 0≤a <;> by_cases hb : 0≤b
  · have h := OrderedRing.mul_nonneg ha hb; simp [ha,hb,h]
  · have h := OrderedRing.mul_nonneg ha (show 0≤ -b by grind)
    simp [ha,hb]; split <;> grind
  · have h := OrderedRing.mul_nonneg (show 0≤ -a by grind) hb
    simp [ha,hb]; split <;> grind
  · have h := OrderedRing.mul_nonneg (show 0≤ -a by grind) (show 0≤ -b by grind)
    simp [ha,hb]; split <;> grind

-- Cauchy in five dimensions, by ten Lagrange squares.
theorem cauchy5 (a b c d e u v w p q : R) :
    sum5 (a*u) (b*v) (c*w) (d*p) (e*q) * sum5 (a*u) (b*v) (c*w) (d*p) (e*q) ≤
      sum5 (a*a) (b*b) (c*c) (d*d) (e*e) * sum5 (u*u) (v*v) (w*w) (p*p) (q*q) := by
  have h01 := sq_nonneg (a*v-b*u)
  have h02 := sq_nonneg (a*w-c*u)
  have h03 := sq_nonneg (a*p-d*u)
  have h04 := sq_nonneg (a*q-e*u)
  have h12 := sq_nonneg (b*w-c*v)
  have h13 := sq_nonneg (b*p-d*v)
  have h14 := sq_nonneg (b*q-e*v)
  have h23 := sq_nonneg (c*p-d*w)
  have h24 := sq_nonneg (c*q-e*w)
  have h34 := sq_nonneg (d*q-e*p)
  unfold sum5; grind

def edgeProd (x y : Vec R 5) : R := cyc (x 0*y 0) (x 1*y 1) (x 2*y 2) (x 3*y 3) (x 4*y 4)

theorem edge_bound (x y : Vec R 5) : 4*edgeProd x y≤normSq x*normSq y := by
  let a:=x 0*y 0; let b:=x 1*y 1; let c:=x 2*y 2; let d:=x 3*y 3; let e:=x 4*y 4
  have h0 := abs_pair a b
  have h1 := abs_pair b c
  have h2 := abs_pair c d
  have h3 := abs_pair d e
  have h4 := abs_pair e a
  have hH := horn5 (absR a) (absR b) (absR c) (absR d) (absR e)
    (abs_nonneg _) (abs_nonneg _) (abs_nonneg _) (abs_nonneg _) (abs_nonneg _)
  have hC := cauchy5 (absR (x 0)) (absR (x 1)) (absR (x 2)) (absR (x 3)) (absR (x 4))
    (absR (y 0)) (absR (y 1)) (absR (y 2)) (absR (y 3)) (absR (y 4))
  simp only [abs_sq, ← abs_mul] at hC
  change sum5 (absR a) (absR b) (absR c) (absR d) (absR e)*sum5 (absR a) (absR b) (absR c) (absR d) (absR e) ≤ _ at hC
  unfold normSq dot; rw [vsum5,vsum5]
  change 4*cyc a b c d e≤_
  unfold sum5 cyc at *; grind

def graphForm (x y : Vec R 5) : R := 11*normSq x*normSq y-40*edgeProd x y

theorem graphForm_lower (x y : Vec R 5) : normSq x*normSq y≤graphForm x y := by
  have h := edge_bound x y
  unfold graphForm; grind

-- Exact rational spectral separation for C5, no trigonometry or floating point.
theorem cycle_spectral (a b c d e : R) :
    0≤13*(a*a+b*b+c*c+d*d+e*e)+16*cyc a b c d e := by
  let p:=13*a+8*b+8*e
  let q:=105*b+104*c-64*e
  let r:=533*c+840*d+512*e
  let s:=209*d+168*e
  have hp := sq_nonneg p
  have hq := sq_nonneg q
  have hr := sq_nonneg r
  have hs := sq_nonneg s
  have he := sq_nonneg e
  have h : (11696685:R)*(13*(a*a+b*b+c*c+d*d+e*e)+16*cyc a b c d e) =
      899745*(p*p)+8569*(q*q)+209*(r*r)+105*(s*s)+1622985*(e*e) := by
    dsimp [p,q,r,s,cyc]; grind
  grind

theorem vector_cycle_spectral {n : Nat} (a b c d e : Vec R n) :
    0≤13*(normSq a+normSq b+normSq c+normSq d+normSq e)+
      16*(dot a b+dot b c+dot c d+dot d e+dot e a) := by
  have h := vsum_nonneg (fun i => 13*(a i*a i+b i*b i+c i*c i+d i*d i+e i*e i)+
       16*(a i*b i+b i*c i+c i*d i+d i*e i+e i*a i)) (fun i => cycle_spectral (a i) (b i) (c i) (d i) (e i))
  simp only [vsum_add,vsum_scale] at h
  exact h

-- Literal array of arbitrary many bilinear squares, no assumed Gram constraints.
abbrev Coeff (R : Type) (n : Nat) := Fin 5 → Fin 5 → Vec R n
def eval {n : Nat} (C : Coeff R n) (x y : Vec R 5) : Vec R n := fun k =>
  vsum (fun i => vsum (fun j => C i j k*x i*y j))
def Represent {n : Nat} (C : Coeff R n) : Prop := ∀ x y, normSq (eval C x y)=graphForm x y

def basis (i : Fin 5) : Vec R 5 := fun j => if i=j then 1 else 0
def pair (i j : Fin 5) (s : R) : Vec R 5 := fun k => basis i k+s*basis j k

theorem sum_basis (f : Fin 5 → R) (j : Fin 5) : vsum (fun i => f i*basis j i)=f j := by
  rw [vsum5]
  have h : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases h with h|h|h|h|h <;> subst j <;> simp [basis] <;> grind

theorem sum_pair (f : Fin 5 → R) (i j : Fin 5) (s : R) :
    vsum (fun k => f k*pair i j s k)=f i+s*f j := by
  have he : (fun k => f k*pair i j s k)=(fun k => f k*basis i k+s*(f k*basis j k)) := by
    funext k; unfold pair; grind
  rw [he,vsum_add,vsum_scale,sum_basis,sum_basis]

theorem eval_basis {n : Nat} (C : Coeff R n) (i j : Fin 5) : eval C (basis i) (basis j)=C i j := by
  funext k; unfold eval
  simp only [sum_basis]

theorem eval_pair {n : Nat} (C : Coeff R n) (i j : Fin 5) (s t : R) (k : Fin n) :
    eval C (pair i j s) (pair i j t) k = C i i k+t*C i j k+s*C j i k+s*t*C j j k := by
  unfold eval
  simp only [sum_pair]
  have he : (fun l => C l i k*pair i j s l+t*(C l j k*pair i j s l)) =
      (fun l => (C l i k+t*C l j k)*pair i j s l) := by funext l; grind
  rw [he,sum_pair]; grind

theorem norm_eval_pair {n : Nat} (C : Coeff R n) (i j : Fin 5) :
    normSq (eval C (pair i j 1) (pair i j 1)) + normSq (eval C (pair i j (-1)) (pair i j (-1))) -
    normSq (eval C (pair i j 1) (pair i j (-1))) - normSq (eval C (pair i j (-1)) (pair i j 1)) =
      8*(dot (C i i) (C j j)+dot (C i j) (C j i)) := by
  let f := fun (k : Fin n) => eval C (pair i j 1) (pair i j 1) k * eval C (pair i j 1) (pair i j 1) k
  let g := fun (k : Fin n) => eval C (pair i j (-1)) (pair i j (-1)) k * eval C (pair i j (-1)) (pair i j (-1)) k
  let h := fun (k : Fin n) => eval C (pair i j 1) (pair i j (-1)) k * eval C (pair i j 1) (pair i j (-1)) k
  let l := fun (k : Fin n) => eval C (pair i j (-1)) (pair i j 1) k * eval C (pair i j (-1)) (pair i j 1) k
  have he : (fun k => f k+g k+(-1:R)*h k+(-1:R)*l k)=
       (fun k => 8*(C i i k*C j j k+C i j k*C j i k)) := by
    funext k; dsimp [f,g,h,l]; simp only [eval_pair]; grind
  have hh := congrArg vsum he
  simp only [vsum_add,vsum_scale] at hh
  change vsum f+vsum g+(-1:R)*vsum h+(-1:R)*vsum l=8*(dot (C i i) (C j j)+dot (C i j) (C j i)) at hh
  change vsum f+vsum g-vsum h-vsum l=_
  grind

theorem basis_form (i j : Fin 5) : graphForm (basis i : Vec R 5) (basis j)=11 := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hi with hi|hi|hi|hi|hi <;> rcases hj with hj|hj|hj|hj|hj <;> subst i <;> subst j <;>
    simp [graphForm,normSq,dot,vsum5,edgeProd,cyc,basis] <;> grind

theorem diag_norm {n : Nat} (C : Coeff R n) (H : Represent C) (i j : Fin 5) : normSq (C i j)=11 := by
  have h:=H (basis i) (basis j); rw [eval_basis,basis_form] at h; exact h

def adjacent (i j : Fin 5) : Prop := (i.val+1)%5=j.val ∨ (j.val+1)%5=i.val
instance (i j : Fin 5) : Decidable (adjacent i j) := by unfold adjacent; infer_instance

theorem adjacent_pair_form (i j : Fin 5) (h : adjacent i j) (s t : R) (hs : s*s=1) (ht : t*t=1) :
    graphForm (pair i j s) (pair i j t)=44-40*s*t := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hi with hi|hi|hi|hi|hi <;> rcases hj with hj|hj|hj|hj|hj <;> subst i <;> subst j <;>
    simp [adjacent] at h <;> simp [graphForm,normSq,dot,vsum5,edgeProd,cyc,pair,basis] <;> grind

theorem adjacent_cross {n : Nat} (C : Coeff R n) (H : Represent C) (i j : Fin 5) (h : adjacent i j) :
    dot (C i i) (C j j)+dot (C i j) (C j i) = -20 := by
  have h1:=H (pair i j 1) (pair i j 1)
  have h2:=H (pair i j (-1)) (pair i j (-1))
  have h3:=H (pair i j 1) (pair i j (-1))
  have h4:=H (pair i j (-1)) (pair i j 1)
  rw [adjacent_pair_form i j h 1 1 (by grind) (by grind)] at h1
  rw [adjacent_pair_form i j h (-1) (-1) (by grind) (by grind)] at h2
  rw [adjacent_pair_form i j h 1 (-1) (by grind) (by grind)] at h3
  rw [adjacent_pair_form i j h (-1) 1 (by grind) (by grind)] at h4
  have hh:=norm_eval_pair C i j
  grind

theorem dot_lower {n : Nat} (x y : Vec R n) : 0≤normSq x+normSq y+2*dot x y := by
  have h:=vsum_nonneg (fun k => x k*x k+y k*y k+2*(x k*y k)) (fun k => by have := sq_nonneg (x k+y k); grind)
  simp only [vsum_add,vsum_scale] at h
  exact h

theorem edge_gram_bound {n : Nat} (C : Coeff R n) (H : Represent C) (i j : Fin 5) (h : adjacent i j) :
    dot (C i i) (C j j) ≤ -9 := by
  have hn := dot_lower (C i j) (C j i)
  rw [diag_norm C H,diag_norm C H] at hn
  have he := adjacent_cross C H i j h
  grind

theorem literal_non_sos {n : Nat} (C : Coeff R n) (H : Represent C) : False := by
  have h0 := edge_gram_bound C H 0 1 (by unfold adjacent; decide)
  have h1 := edge_gram_bound C H 1 2 (by unfold adjacent; decide)
  have h2 := edge_gram_bound C H 2 3 (by unfold adjacent; decide)
  have h3 := edge_gram_bound C H 3 4 (by unfold adjacent; decide)
  have h4 := edge_gram_bound C H 4 0 (by unfold adjacent; decide)
  have hs := vector_cycle_spectral (C 0 0) (C 1 1) (C 2 2) (C 3 3) (C 4 4)
  simp only [diag_norm C H] at hs
  grind

-- Literal source tensor, with separate x/y index symmetry AND x-y exchange symmetry.
abbrev Tensor (R : Type) := Fin 5 → Fin 5 → Fin 5 → Fin 5 → R

def identity (i j k l : Fin 5) : R := if i=k ∧ j=l then 1 else 0

def part (i j k l : Fin 5) : R :=
  if i≠k ∧ j≠l ∧ ((i=j ∧ k=l) ∨ (i=l ∧ k=j)) ∧ adjacent i k then 10 else 0

def strongTensor (i j k l : Fin 5) : R := 11*identity i j k l-part i j k l

def tensorForm (A : Tensor R) (x y : Vec R 5) : R :=
  vsum (fun i => vsum (fun k => vsum (fun j => vsum (fun l => A i j k l*x i*x k*y j*y l))))

def contractX (A : Tensor R) (x y : Vec R 5) (i : Fin 5) : R :=
  vsum (fun k => vsum (fun j => vsum (fun l => A i j k l*y j*x k*y l)))

theorem part_nonnegative (i j k l : Fin 5) : 0≤part (R:=R) i j k l := by
  unfold part; split <;> grind

theorem part_symmetry (i j k l : Fin 5) :
    part (R:=R) i j k l=part k j i l ∧ part (R:=R) i j k l=part k l i j ∧
    part (R:=R) i j k l=part j i l k := by
  unfold part adjacent
  split <;> split <;> split <;> split <;> grind

theorem tensor_symmetry (i j k l : Fin 5) :
    strongTensor (R:=R) i j k l=strongTensor k j i l ∧
    strongTensor (R:=R) i j k l=strongTensor k l i j ∧
    strongTensor (R:=R) i j k l=strongTensor j i l k := by
  have h := part_symmetry (R:=R) i j k l
  unfold strongTensor identity
  split <;> split <;> split <;> split <;> grind

theorem part_form (x y : Vec R 5) : tensorForm part x y=40*edgeProd x y := by
  simp only [tensorForm,vsum5,part,edgeProd,cyc,adjacent]
  simp <;> grind

theorem tensor_form (x y : Vec R 5) : tensorForm strongTensor x y=graphForm x y := by
  simp only [tensorForm,vsum5,strongTensor,identity,part,graphForm,normSq,dot,edgeProd,cyc,adjacent]
  simp <;> grind

theorem contraction_identity (A : Tensor R) (x y : Vec R 5) :
    vsum (fun i => x i*contractX A x y i)=tensorForm A x y := by
  unfold tensorForm contractX
  congr 1
  funext i
  rw [←vsum_scale]
  congr 1
  funext k
  rw [←vsum_scale]
  congr 1
  funext j
  rw [←vsum_scale]
  congr 1
  funext l
  grind

theorem part_eigen_bound (x y : Vec R 5) (lambda : R)
    (hx : normSq x=1) (hy : normSq y=1)
    (he : ∀ i, contractX part x y i=lambda*x i) : lambda≤10 := by
  have hi := contraction_identity part x y
  have heq : (fun i => x i*contractX part x y i)=(fun i => lambda*(x i*x i)) := by
    funext i; rw [he]; grind
  rw [heq,vsum_scale] at hi
  change lambda*normSq x=tensorForm part x y at hi
  rw [hx,part_form] at hi
  have hp := edge_bound x y
  rw [hx,hy] at hp
  grind

theorem tensor_lower (x y : Vec R 5) : normSq x*normSq y≤tensorForm strongTensor x y := by
  rw [tensor_form]; exact graphForm_lower x y

theorem norm_positive (x : Vec R 5) (hx : x≠fun _ => 0) : 0<normSq x := by
  have h0 := sq_nonneg (x 0); have h1 := sq_nonneg (x 1); have h2 := sq_nonneg (x 2)
  have h3 := sq_nonneg (x 3); have h4 := sq_nonneg (x 4)
  unfold normSq dot; rw [vsum5]
  by_cases h : 0 < x 0*x 0+x 1*x 1+x 2*x 2+x 3*x 3+x 4*x 4
  · exact h
  · exfalso
    have hz0 : x 0*x 0=0 := by grind
    have hz1 : x 1*x 1=0 := by grind
    have hz2 : x 2*x 2=0 := by grind
    have hz3 : x 3*x 3=0 := by grind
    have hz4 : x 4*x 4=0 := by grind
    apply hx; funext i
    have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
    rcases hi with hi|hi|hi|hi|hi <;> subst i <;> grind

theorem tensor_strict_positive (x y : Vec R 5) (hx : x≠fun _ => 0) (hy : y≠fun _ => 0) :
    0<tensorForm strongTensor x y := by
  have hp := OrderedRing.mul_pos (norm_positive x hx) (norm_positive y hy)
  have hl := tensor_lower x y
  grind

theorem tensor_not_sos {n : Nat} (C : Coeff R n)
    (H : ∀ x y, normSq (eval C x y)=tensorForm strongTensor x y) : False := by
  apply literal_non_sos C
  intro x y; rw [H,tensor_form]

#print axioms part_nonnegative
#print axioms part_symmetry
#print axioms tensor_symmetry
#print axioms part_form
#print axioms tensor_form
#print axioms part_eigen_bound
#print axioms tensor_lower
#print axioms tensor_strict_positive
#print axioms tensor_not_sos
#print axioms horn5
#print axioms edge_bound
#print axioms graphForm_lower
#print axioms cycle_spectral
#print axioms adjacent_cross
#print axioms literal_non_sos
end GraphSOS58
