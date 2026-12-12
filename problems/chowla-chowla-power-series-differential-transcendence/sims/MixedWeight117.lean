import Std

/-! Coefficient-level certificate for rational-weight and mixed-shape
reduction. Series use integer indices in one common rational-power cover.
No claim of analytic or differential-field formalization. -/
namespace MixedWeight117

abbrev Series := Int → Rat

def mulBy (a f : Series) : Series := fun n => a n * f n

def shift (s : Int) (f : Series) : Series := fun n => f (n-s)

def euler (h : Rat) (f : Series) : Series := fun n => (h*(n:Rat))*f n

def addS (f g : Series) : Series := fun n => f n+g n

def scale (c : Rat) (f : Series) : Series := fun n => c*f n

def eval (p : List Rat) (x : Rat) : Rat :=
  match p with
  | [] => 0
  | a::ps => a+x*eval ps x

def applyP (h : Rat) (p : List Rat) (f : Series) : Series :=
  fun n => eval p (h*(n:Rat))*f n

def erase (a f : Series) : Series := fun n => if a n=0 then 0 else f n

def divide (a f : Series) : Series := fun n => if a n=0 then 0 else f n/a n

theorem clearing (a f : Series) : mulBy a (divide a f)=erase a f := by
  funext n
  unfold mulBy divide erase
  split
  · simp [*]
  · rename_i hn
    grind

theorem clearing_at_nonzero (a f : Series) (n : Int) (hn : a n≠0) :
    mulBy a (divide a f) n=f n := by
  rw [clearing]
  simp [erase,hn]

theorem clearing_polynomial (h : Rat) (p : List Rat) (f : Series) :
    applyP h p (divide (fun n => eval p (h*(n:Rat))) f) =
      erase (fun n => eval p (h*(n:Rat))) f :=
  clearing _ _

theorem shift_inverse (s : Int) (f : Series) : shift (-s) (shift s f)=f := by
  funext n
  unfold shift
  congr 1
  omega

theorem euler_shift (h : Rat) (s : Int) (f : Series) :
    euler h (shift s f) = shift s (addS (euler h f) (scale (h*(s:Rat)) f)) := by
  funext n
  unfold euler shift addS scale
  grind

theorem polynomial_shift (h : Rat) (p : List Rat) (s : Int) (f : Series) :
    applyP h p (shift s f)=
      shift s (fun n => eval p (h*((n:Rat)+(s:Rat)))*f n) := by
  funext n
  unfold applyP shift
  have he : ((n-s:Int):Rat)+(s:Rat)=(n:Rat) := by grind
  change eval p (h*(n:Rat))*f (n-s)=eval p (h*(((n-s:Int):Rat)+(s:Rat)))*f (n-s)
  rw [he]

theorem mulBy_compose (a b f : Series) :
    mulBy a (mulBy b f)=mulBy (fun n => a n*b n) f := by
  funext n
  unfold mulBy
  grind

theorem poly_compose (h : Rat) (p q : List Rat) (f : Series) :
    applyP h p (applyP h q f)=applyP h q (applyP h p f) := by
  funext n
  unfold applyP
  grind

/-- Actual arbitrary-degree divided difference by Horner recursion. -/
def diffQuot (p : List Rat) (x r : Rat) : Rat :=
  match p with
  | [] => 0
  | _::ps => eval ps x+r*diffQuot ps x r

theorem diff_factor (p : List Rat) (x r : Rat) :
    eval p x-eval p r=(x-r)*diffQuot p x r := by
  induction p with
  | nil => simp [eval,diffQuot,Rat.sub_self]
  | cons a ps ih =>
    simp only [eval,diffQuot]
    grind

/-- Product over repeated roots; multiplicities are retained. -/
def rootProd (rs : List Rat) (x : Rat) : Rat :=
  match rs with
  | [] => 1
  | r::rs => (x-r)*rootProd rs x

def quotientProd (p : List Rat) (rs : List Rat) (x : Rat) : Rat :=
  match rs with
  | [] => 1
  | r::rs => diffQuot p x r*quotientProd p rs x

theorem composition_factor (p rs : List Rat) (x : Rat) :
    rootProd (rs.map (eval p)) (eval p x) = rootProd rs x*quotientProd p rs x := by
  induction rs with
  | nil => simp [rootProd,quotientProd]
  | cons r rs ih =>
    simp only [List.map_cons,rootProd,quotientProd,ih,diff_factor]
    grind

/-- An elementary row subtraction on series vectors, applied pointwise.
No division or pivot hypothesis is concealed in the inverse. -/
def rowSub (f : Nat → Series) (i j : Nat) (a : Series) : Nat → Series :=
  fun k n => if k=i then f i n-a n*f j n else f k n

def rowAdd (f : Nat → Series) (i j : Nat) (a : Series) : Nat → Series :=
  fun k n => if k=i then f i n+a n*f j n else f k n

theorem elementary_inverse (f : Nat → Series) (i j : Nat) (hij : i≠j) (a : Series) :
    rowAdd (rowSub f i j a) i j a=f := by
  funext k n
  unfold rowAdd rowSub
  by_cases hk : k=i
  · subst k
    simp [Ne.symm hij]
    grind
  · simp [hk]

/-- General row operation by a fixed additive linear operator on series. -/
def opSub (f : Nat → Series) (i j : Nat) (op : Series → Series) : Nat → Series :=
  fun k => if k=i then fun n => f i n-op (f j) n else f k

def opAdd (f : Nat → Series) (i j : Nat) (op : Series → Series) : Nat → Series :=
  fun k => if k=i then fun n => f i n+op (f j) n else f k

theorem operator_row_inverse (f : Nat → Series) (i j : Nat) (hij : i≠j) (op : Series → Series) :
    opAdd (opSub f i j op) i j op=f := by
  funext k n
  unfold opAdd opSub
  by_cases hk : k=i
  · subst k
    simp [Ne.symm hij]
    grind
  · simp [hk]

#print axioms clearing
#print axioms clearing_at_nonzero
#print axioms clearing_polynomial
#print axioms shift_inverse
#print axioms euler_shift
#print axioms polynomial_shift
#print axioms mulBy_compose
#print axioms poly_compose
#print axioms diff_factor
#print axioms composition_factor
#print axioms elementary_inverse
#print axioms operator_row_inverse
end MixedWeight117
