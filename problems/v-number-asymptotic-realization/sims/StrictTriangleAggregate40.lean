import Std

/-! Exact count certificate checker for the degree-colored triangle-union
relaxation. Graph-to-count reduction is analytic in the companion note. -/
namespace StrictTriangleAggregate40

structure Profile where
  n : Nat
  n7 : Nat
  n8 : Nat
  n9 : Nat
  deriving Repr

def Profile.count (p : Profile) (d : Nat) : Nat :=
  if d = 7 then p.n7 else if d = 8 then p.n8 else if d = 9 then p.n9 else 0

def classes : List Nat := [7,8,9]
def Profile.ds (p : Profile) : List Nat := classes.filter (fun d => p.count d > 0)
def Profile.m (p : Profile) : Int := (7*(p.n7:Int)+8*(p.n8:Int)+9*(p.n9:Int))/2

def I (b : Bool) : Int := if b then 1 else 0
def c2 (x : Int) : Int := x*(x-1)/2
def c3 (x : Int) : Int := x*(x-1)*(x-2)/6

def endcnt (a b d : Nat) : Int := I (a==d)+I (b==d)

structure DVec where
  q7 : Nat
  q8 : Nat
  q9 : Nat
  deriving Repr, DecidableEq

def DVec.get (q : DVec) (d : Nat) : Int :=
  if d = 7 then q.q7 else if d = 8 then q.q8 else if d = 9 then q.q9 else 0

def compositions (k : Nat) : List DVec :=
  (List.range (k+1)).flatMap fun a =>
    (List.range (k-a+1)).map fun b => ⟨a,b,k-a-b⟩

def pairCount (q : DVec) (a b : Nat) : Int :=
  if a = b then c2 (q.get a) else q.get a*q.get b

def commonOK (p : Profile) (a b : Nat) (q : DVec) : Bool :=
  classes.all fun d => q.get d+endcnt a b d <= (p.count d : Int)

def vertexOK (p : Profile) (a : Nat) (q : DVec) : Bool :=
  classes.all fun d => q.get d+I (a==d) <= (p.count d : Int)

def tripleOK (p : Profile) (a b c : Nat) : Bool :=
  classes.all fun d => endcnt a b d+I (c==d) <= (p.count d : Int)

def w (p : Profile) (a b c : Nat) : Int := (p.n:Int)-2-a-b+c

def slack (p : Profile) (a b c e : Nat) (q : DVec) : Int :=
  min (w p a b c*(c-2)) (q.get 7+2*q.get 8+3*q.get 9+2*e-2*w p a b c)

def bnd (p : Profile) (a b c e : Nat) (q : DVec) : Int :=
  let s := slack p a b c e q
  let m : Int := (c:Int)-2
  let f := if c = 2 then 0 else (s/m)*m*(m-1)+(s%m)*(s%m-1)
  let i := max 0 (c3 c-((c:Int)-2)*e+max 0 (2*(e:Int)-c))
  f-6*i

def krange (a b : Nat) : List Nat := (List.range (min 6 (min (a-2) (b-2))+1)).filter (· >= 2)

def pairs (p : Profile) : List (Nat × Nat) := p.ds.flatMap fun a => (p.ds.filter (· >= a)).map (a,·)

inductive Col where
  | E (a b k : Nat) (q : DVec)
  | N (a b c e : Nat) (q : DVec)
  | V (a : Nat) (q : DVec)
  | T (a b c k l h : Nat)
  deriving Repr, DecidableEq

def columns (p : Profile) : List Col :=
  let edge := (pairs p).flatMap fun (a,b) =>
    (krange a b).flatMap fun k => ((compositions k).filter (commonOK p a b)).map (Col.E a b k)
  let non := (pairs p).flatMap fun (a,b) =>
    ((List.range (min a b)).filter (fun c => c >= 2 && w p a b c > 0)).flatMap fun c =>
      ((List.range c).filter fun e => (c != 2 || e == 0) &&
        (c != min a b - 1 || e >= c-c/3)).flatMap fun e =>
        ((compositions c).filter fun q => commonOK p a b q && slack p a b c e q >= 0).map (Col.N a b c e)
  let vert := p.ds.flatMap fun a => ((compositions a).filter (vertexOK p a)).map (Col.V a)
  let tri := (pairs p).flatMap fun (a,b) => (p.ds.filter (fun c => c >= b && tripleOK p a b c)).flatMap fun c =>
    (krange a b).flatMap fun k => (krange a c).flatMap fun l =>
      ((krange b c).filter fun h => (k+l+h+p.n >= a+b+c) &&
        (a != b || l <= h) && (b != c || k <= l)).map (Col.T a b c k l)
  edge ++ non ++ vert ++ tri

inductive Row where
  | pair (a b : Nat)
  | path (a b d : Nat)
  | forest (a b : Nat)
  | count (d : Nat)
  | deg (d : Nat)
  | mantel (d : Nat)
  | cross (d : Nat)
  | neighbors (d z : Nat)
  | tric (a b k d : Nat)
  | i3 | moment | euler | triunion
  deriving Repr, DecidableEq

def endpoints (a b x y : Nat) : Bool := a==x && b==y

def H0 (p : Profile) : Int := c3 p.n-((p.n:Int)-2)*p.m+21*p.n7+28*p.n8+36*p.n9
def R0 (p : Profile) : Int := 35*p.n7+56*p.n8+84*p.n9

def coeff (p : Profile) (r : Row) (x : Col) : Int := match r,x with
  | .pair a b, .E u v _ _ | .pair a b, .N u v _ _ _ => I (endpoints a b u v)
  | .path a b d, .E u v _ q | .path a b d, .N u v _ _ q => if endpoints a b u v then q.get d else 0
  | .path a b d, .V u q => if u==d then -pairCount q a b else 0
  | .forest a b, .N u v _ e _ => if endpoints a b u v then (e:Int) else 0
  | .forest a b, .E _ _ _ q => -pairCount q a b
  | .count d, .V a _ => I (a==d)
  | .deg d, .E a b _ _ => endcnt a b d
  | .neighbors d z, .E a b _ _ => I (a==d && b==z)+I (b==d && a==z)
  | .neighbors d z, .V a q => if a==d then -q.get z else 0
  | .mantel d, .E a b k _ => (k:Int)*endcnt a b d
  | .cross d, .E a b k q =>
      let t : Int := k
      0-(I (a==d)*((b:Int)-1-t)*((b:Int)-6-t)+I (b==d)*((a:Int)-1-t)*((a:Int)-6-t)+q.get d*(2*(t-1)-c2 (t-1)))
  | .cross d, .N a b _ _ _ => -2*(I (a==d)*b+I (b==d)*a)
  | .tric a b k d, .E u v t q => if endpoints a b u v && k==t then q.get d else 0
  | .tric a b k d, .T u v z t l h =>
      -(I (endpoints a b u v && k==t && d==z)+I (endpoints a b u z && k==l && d==v)+I (endpoints a b v z && k==h && d==u))
  | .i3, .E a b k _ => let t : Int := k; -4*t+3*c3 t-3*t*(2*t-a-b+2)
  | .moment, .E a b k _ => let t : Int := k; -6*t*(2*t-a-b+2)-6*t+6*c3 t
  | .moment, .N a b c e q => -bnd p a b c e q
  | .euler, .E _ _ k _ => k
  | .triunion, .E a b k _ => (k:Int)*(3*((a:Int)+b)-2*p.n-6*k)
  | _,_ => 0

def rhs (p : Profile) : Row → Int
  | .pair a b => if a==b then c2 (p.count a) else (p.count a : Int)*p.count b
  | .count d => p.count d
  | .deg d => (d:Int)*p.count d
  | .mantel d => 2*((d*d/4 : Nat):Int)*p.count d
  | .cross d => -2*(p.count d : Int)*((p.n:Int)-1-d)*((p.n:Int)-2-d)
  | .i3 => 6*R0 p-12*H0 p
  | .moment => 12*R0 p-18*H0 p
  | .euler => 3*(p.m-p.n+1)
  | _ => 0

def Row.equality : Row → Bool
  | .pair .. | .path .. | .forest .. | .count .. | .deg .. | .neighbors .. | .tric .. => true
  | _ => false

structure Term where
  r : Row
  neg : Bool
  weight : Int
  deriving Repr, DecidableEq

def Term.s (t : Term) : Int := if t.neg then -1 else 1
def Term.co (p : Profile) (t : Term) (x : Col) : Int := t.s*coeff p t.r x
def Term.bound (p : Profile) (t : Term) : Int := t.s*rhs p t.r

def tsum (xs : List α) (f : α → Int) : Int := (xs.map f).sum

def combined (p : Profile) (cert : List Term) (x : Col) : Int := tsum cert (fun t => t.weight*t.co p x)
def cbound (p : Profile) (cert : List Term) : Int := tsum cert (fun t => t.weight*t.bound p)

def check (p : Profile) (cert : List Term) : Bool :=
  cert.all (fun t => t.weight >= 0 && (!t.neg || t.r.equality)) && cbound p cert < 0 &&
  (columns p).all (fun x => combined p cert x >= 0)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem tsum_add (xs : List α) (f g : α → Int) :
    tsum xs (fun x => f x + g x) = tsum xs f + tsum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [tsum, List.map_cons, List.sum_cons] at ih ⊢; omega

theorem tsum_mul (xs : List α) (a : Int) (f : α → Int) :
    tsum xs (fun x => a*f x) = a*tsum xs f := by
  induction xs with
  | nil => simp [tsum]
  | cons x xs ih => simp only [tsum, List.map_cons, List.sum_cons] at ih ⊢; rw [Int.mul_add, ih]

theorem tsum_nonneg (xs : List α) (f : α → Int) (h : ∀ x ∈ xs, 0 <= f x) : 0 <= tsum xs f := by
  induction xs with
  | nil => simp [tsum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [tsum, List.map_cons, List.sum_cons] at ht ⊢
    omega

theorem transpose_bound (p : Profile) (xs : List Col) (cert : List Term)
    (hw : ∀ t ∈ cert, 0 <= t.weight)
    (hh : ∀ t ∈ cert, tsum xs (t.co p) <= t.bound p) :
    tsum xs (combined p cert) <= cbound p cert := by
  induction cert with
  | nil =>
    have hz : tsum xs (fun _ => (0 : Int)) = 0 := by
      induction xs with
      | nil => rfl
      | cons x xs ih => simp [tsum] at ih ⊢; exact ih
    change tsum xs (fun _ => 0) <= 0
    rw [hz]; decide
  | cons t cert ih =>
    have hw0 := hw t (by simp)
    have hh0 := hh t (by simp)
    have ht := ih (fun x hx => hw x (by simp [hx])) (fun x hx => hh x (by simp [hx]))
    have hm := Int.mul_le_mul_of_nonneg_left hh0 hw0
    change tsum xs (fun x => t.weight*t.co p x + combined p cert x) <= t.weight*t.bound p + cbound p cert
    rw [tsum_add, tsum_mul]
    omega

/-- Every checked certificate rules out arbitrary lists of actual count types
    obeying the named (signed) count rows. -/
theorem sound (p : Profile) (cert : List Term) (hc : check p cert = true)
    (xs : List Col) (hv : ∀ x ∈ xs, x ∈ columns p)
    (hh : ∀ t ∈ cert, tsum xs (t.co p) <= t.bound p) : False := by
  simp only [check, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hc
  have hw : ∀ t ∈ cert, 0 <= t.weight := fun t ht => (hc.1.1 t ht).1
  have h0 := tsum_nonneg xs (combined p cert) (fun x hx => hc.2 x (hv x hx))
  have h1 := transpose_bound p xs cert hw hh
  omega

#print axioms sound
end StrictTriangleAggregate40
