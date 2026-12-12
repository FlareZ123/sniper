import Std

/-! Exact finite arithmetic certificate for excluding n8=14,n9=6 at n=20.
The accompanying analytic graph proof maps actual graph data to these types and
establishes each row inequality. This Lean file proves the resulting abstract
count system inconsistent, with no numerical optimization in its proof. -/
namespace StrictDegree20Mix40

inductive Col where
  | E (a b : Bool) (k q : Fin 7)
  | N (a b : Bool) (c e q : Fin 9)
  | V (a : Bool) (p : Fin 10)
  deriving DecidableEq

def deg (a : Bool) : Int := if a then 9 else 8
def ind (b : Bool) : Int := if b then 1 else 0
def c2 (x : Int) : Int := x * (x-1) / 2
def c3 (x : Int) : Int := x * (x-1) * (x-2) / 6
def ordered (a b : Bool) : Bool := !a || b
def endpoints (a b x y : Bool) : Bool := a == x && b == y

def validCommon (a b : Bool) (k q : Int) : Prop :=
  0 <= q ∧ q <= k ∧ q <= 14-ind (!a)-ind (!b) ∧ k-q <= 6-ind a-ind b

def slack (a b : Bool) (c e q : Int) : Int :=
  let w := 18 - deg a - deg b + c
  min (w*(c-2)) (3*c+2*e-q-2*w)

def valid (x : Col) : Prop := match x with
  | .E a b k q =>
    ordered a b = true ∧ 2 <= (k.val : Int) ∧ (k.val : Int) <= deg a-2 ∧
      (k.val : Int) <= deg b-2 ∧ validCommon a b k.val q.val
  | .N a b c e q =>
    let c' : Int := c.val; let e' : Int := e.val; let q' : Int := q.val
    ordered a b = true ∧ 2 <= c' ∧ c' < min (deg a) (deg b) ∧
      0 <= e' ∧ e' < c' ∧ (c' = 2 → e' = 0) ∧
      (c' = min (deg a) (deg b)-1 → c' - c'/3 <= e') ∧
      0 < 18-deg a-deg b+c' ∧ validCommon a b c' q' ∧
      0 <= slack a b c' e' q'
  | .V a p =>
    let p' : Int := p.val
    p' <= deg a ∧ p' <= 6-ind a ∧ deg a-p' <= 14-ind (!a)

instance (a b : Bool) (k q : Int) : Decidable (validCommon a b k q) := by unfold validCommon; infer_instance
instance (x : Col) : Decidable (valid x) := by cases x <;> simp only [valid] <;> infer_instance

def bnd (a b : Bool) (c e q : Int) : Int :=
  let s := slack a b c e q
  let f := if c = 2 then 0 else (s/(c-2))*(c-2)*(c-3)+(s%(c-2))*(s%(c-2)-1)
  let i := max 0 (c3 c-(c-2)*e+max 0 (2*e-c))
  f-6*i

def pair (a b : Bool) : Col → Int
  | .E x y _ _ | .N x y _ _ _ => ind (endpoints a b x y)
  | .V _ _ => 0

def count (d : Bool) : Col → Int
  | .V a _ => ind (a==d)
  | _ => 0

def neighbors (d z : Bool) : Col → Int
  | .E a b _ _ => if endpoints (d && z) (d || z) a b then if d==z then 2 else 1 else 0
  | .V a p => if a==d then -(if z then (p.val : Int) else deg a-p.val) else 0
  | _ => 0

def qd (d : Bool) (k q : Int) : Int := if d then k-q else q

def pairCount (a b : Bool) (k q : Int) : Int :=
  if !a && !b then c2 q else if a && b then c2 (k-q) else q*(k-q)

def paths (a b d : Bool) : Col → Int
  | .E x y k q => if endpoints a b x y then qd d k.val q.val else 0
  | .N x y k _ q => if endpoints a b x y then qd d k.val q.val else 0
  | .V x p => if x==d then -pairCount a b (deg x) (deg x-p.val) else 0

def forest (a b : Bool) : Col → Int
  | .N x y _ e _ => if endpoints a b x y then e.val else 0
  | .E _ _ k q => -pairCount a b k.val q.val
  | .V _ _ => 0

def tri889 : Col → Int
  | .E a b k q => if !a && !b then 2*qd true k.val q.val else if !a && b then -qd false k.val q.val else 0
  | _ => 0

def tri899 : Col → Int
  | .E a b k q => if a && b then 2*qd false k.val q.val else if !a && b then -qd true k.val q.val else 0
  | _ => 0

def i3row : Col → Int
  | .E a b k _ => let t : Int := k.val; -4*t+3*c3 t-3*t*(2*t-deg a-deg b+2)
  | _ => 0

def moment0 : Col → Int
  | .E a b k _ => let t : Int := k.val; -6*t*(2*t-deg a-deg b+2)-6*t+6*c3 t
  | .N a b c e q => -bnd a b c.val e.val q.val
  | .V _ _ => 0

def cross8 : Col → Int
  | .N a b _ _ _ => -2*(ind (!a)*deg b+ind (!b)*deg a)
  | .E a b k q =>
    let t : Int := k.val
    0 - (ind (!a)*(deg b-1-t)*(deg b-6-t) + ind (!b)*(deg a-1-t)*(deg a-6-t) +
      (q.val : Int)*(2*(t-1)-c2 (t-1)))
  | .V _ _ => 0

structure Row where
  weight : Int
  coeff : Col → Int
  rhs : Int

def rows : List Row := [
  ⟨2709744, fun x => -count false x, -14⟩,
  ⟨336618, fun x => -neighbors false false x, 0⟩,
  ⟨334518, fun x => -neighbors false true x, 0⟩,
  ⟨2200, neighbors true false, 0⟩,
  ⟨26320, fun x => -neighbors true true x, 0⟩,
  ⟨658856, pair false false, 91⟩,
  ⟨600, fun x => -paths false false false x, 0⟩,
  ⟨550, fun x => -paths false false true x, 0⟩,
  ⟨700, forest false false, 0⟩,
  ⟨364614, pair false true, 84⟩,
  ⟨900, fun x => -paths false true false x, 0⟩,
  ⟨3015, paths false true true, 0⟩,
  ⟨8430, forest false true, 0⟩,
  ⟨3600, pair true true, 15⟩,
  ⟨1200, fun x => -paths true true false x, 0⟩,
  ⟨800, forest true true, 0⟩,
  ⟨24398, fun x => -tri889 x, 0⟩,
  ⟨12903, tri899, 0⟩,
  ⟨2086, i3row, 4680⟩,
  ⟨50, moment0, 10884⟩,
  ⟨20558, cross8, -3080⟩]

def tsum (xs : List α) (f : α → Int) : Int := (xs.map f).sum

def combined (x : Col) : Int := tsum rows (fun r => r.weight*r.coeff x)

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- These finite propositions are reduced by the kernel's ordinary `decide`,
-- not `native_decide`, and all arithmetic is on exact integers.
theorem edge_nonneg : ∀ (a b : Bool) (k q : Fin 7), valid (.E a b k q) → 0 <= combined (.E a b k q) := by decide
theorem nonedge_nonneg : ∀ (a b : Bool) (c e q : Fin 9), valid (.N a b c e q) → 0 <= combined (.N a b c e q) := by decide
theorem vertex_nonneg : ∀ (a : Bool) (p : Fin 10), valid (.V a p) → 0 <= combined (.V a p) := by decide

theorem combined_nonneg (x : Col) (h : valid x) : 0 <= combined x := by
  cases x with
  | E a b k q => exact edge_nonneg a b k q h
  | N a b c e q => exact nonedge_nonneg a b c e q h
  | V a p => exact vertex_nonneg a p h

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

theorem transpose_bound (xs : List Col) (rs : List Row)
    (hw : ∀ r ∈ rs, 0 <= r.weight)
    (hh : ∀ r ∈ rs, tsum xs r.coeff <= r.rhs) :
    tsum xs (fun x => tsum rs (fun r => r.weight*r.coeff x)) <= tsum rs (fun r => r.weight*r.rhs) := by
  induction rs with
  | nil =>
    have hz : tsum xs (fun _ => (0 : Int)) = 0 := by
      induction xs with
      | nil => rfl
      | cons x xs ih => simp [tsum] at ih ⊢; exact ih
    simpa [tsum] using (show tsum xs (fun _ => (0 : Int)) <= 0 by rw [hz]; decide)
  | cons r rs ih =>
    have hw0 := hw r (by simp)
    have hh0 := hh r (by simp)
    have ht := ih (fun x hx => hw x (by simp [hx])) (fun x hx => hh x (by simp [hx]))
    have hm := Int.mul_le_mul_of_nonneg_left hh0 hw0
    change tsum xs (fun x => r.weight*r.coeff x + tsum rs (fun s => s.weight*s.coeff x)) <=
      r.weight*r.rhs + tsum rs (fun s => s.weight*s.rhs)
    rw [tsum_add, tsum_mul]
    omega

theorem row_weights : ∀ r ∈ rows, 0 <= r.weight := by
  intro r h
  simp only [rows, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst r <;> decide

theorem negative_rhs : tsum rows (fun r => r.weight*r.rhs) = -310904 := by decide

/-- The actual graph needs only provide a finite list of valid count types
    obeying the 21 analytic rows. No such list exists. -/
theorem impossible (xs : List Col) (hv : ∀ x ∈ xs, valid x)
    (hh : ∀ r ∈ rows, tsum xs r.coeff <= r.rhs) : False := by
  have h0 := tsum_nonneg xs combined (fun x hx => combined_nonneg x (hv x hx))
  have h1 := transpose_bound xs rows row_weights hh
  change tsum xs combined <= tsum rows (fun r => r.weight*r.rhs) at h1
  rw [negative_rhs] at h1
  omega

#print axioms edge_nonneg
#print axioms nonedge_nonneg
#print axioms vertex_nonneg
#print axioms impossible
end StrictDegree20Mix40
