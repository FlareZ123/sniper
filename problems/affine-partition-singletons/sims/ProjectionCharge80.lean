import Std

namespace ProjectionCharge80

-- All finite checks use scaled integers, not floating point or native_decide.
def c2 (n : Nat) : Nat := n * (n-1) / 2
def c3 (n : Nat) : Nat := n * (n-1) * (n-2) / 6
def rs : List Nat := (List.range 15).map (· + 2)
def cap (n r : Nat) : Nat := (n-r)/(17-r)
structure Config where
  n : Nat
  k : Nat
  cnum : Nat
  cden : Nat
  bnum : Nat
  bden : Nat
  deriving Repr

def sc (f : Config) : Nat := f.cden * f.bden * (rs.map (cap f.n)).prod
def cn (f : Config) : Nat := sc f * f.cnum / f.cden
def bn (f : Config) : Nat := sc f * f.bnum / f.bden
def charge (f : Config) (r : Nat) : Nat := bn f * (c2 r - f.k) / cap f.n r

def A (f : Config) (r : Nat) : Int := (cn f : Int) * c3 r - charge f r

def tripleLower (t r : Nat) : Nat :=
  let s := t-r
  max (c3 t - ((r-2)*c2 t/3))
      (c3 t - c3 r - min (c3 s) ((r-2)*c2 s/3) - c2 s)

def fullUpper (t r : Nat) : Nat :=
  let u := min 18 (min (if t ≥ 26 then 18 else t-9) (t-r + (if r ≤ t-16 then 1 else 0)))
  if t = 17 then min 7 u else u

def W (f : Config) (t r : Nat) : Nat := (f.k+17-t)*fullUpper t r

def checkPair (f : Config) (t r u : Nat) : Bool :=
  (rs.filter (· ≤ r)).all (fun w => decide (A f w * c2 u ≤ A f u * c2 w)) &&
  decide ((sc f : Int) * W f t r * c2 u ≤
     ((cn f : Int) * c3 t - A f r) * c2 u - A f u * (c2 t - c2 r))

def checkLocal (f : Config) (t r : Nat) : Bool :=
  decide (sc f * W f t r ≤ cn f * tripleLower t r + charge f r) ||
  (rs.filter (· ≤ r)).any (fun u => checkPair f t r u)

def localOK (f : Config) : Bool :=
  decide (8*f.k*sc f ≤ 512*cn f+2*charge f 9) &&
  ((List.range f.k).map (· + 17)).all (fun t => rs.all (checkLocal f t))

def exactScale (f : Config) : Bool :=
  decide (sc f > 0) &&
  decide (cn f*f.cden = sc f*f.cnum) &&
  decide (bn f*f.bden = sc f*f.bnum) &&
  rs.all (fun r => decide (0 < cap f.n r ∧ charge f r * cap f.n r = bn f*(c2 r-f.k)))

def selected (m k p q : Nat) : Config := ⟨17*m,k,p,q,9*m+(k-9),9⟩
def g (f : Config) (d : Nat) : Nat := (f.k-d)*(f.n/17-2*d/17)

def lowerOK (f : Config) : Bool :=
  ((List.range (f.k+1)).all fun d =>
    decide ((sc f : Int)*g f d ≥ (sc f : Int)*(f.n/17)*f.k-bn f*d)) &&
  decide (sc f*(f.n/17)*f.k ≤ bn f*f.k)

def globalOK (f : Config) : Bool :=
  decide (sc f*(f.n/17)*f.k*5220 > bn f*c2 f.n+cn f*c3 f.n)

def configs : List Config := [selected 9 3 1 17, selected 10 4 1 13,
  selected 11 5 1 12, selected 12 6 1 11, selected 13 7 1 12,
  selected 14 9 1 9, selected 15 12 3 19]

def injectiveCfg : Config := ⟨289,1,3,256,1,1⟩

-- Local arithmetic, includes every possible maximum line size 2..16 and
-- active plane cardinality 17..16+k. The two-line equality case is separate.
theorem scales_pass : configs.all exactScale = true := by decide +kernel
theorem lower_pass : configs.all lowerOK = true := by decide +kernel
theorem global_pass : configs.all globalOK = true := by decide +kernel
theorem local153 : localOK (selected 9 3 1 17) = true := by decide +kernel
theorem local170 : localOK (selected 10 4 1 13) = true := by decide +kernel
theorem local187 : localOK (selected 11 5 1 12) = true := by decide +kernel
theorem local204 : localOK (selected 12 6 1 11) = true := by decide +kernel
theorem local221 : localOK (selected 13 7 1 12) = true := by decide +kernel
theorem local238 : localOK (selected 14 9 1 9) = true := by decide +kernel
theorem local255 : localOK (selected 15 12 3 19) = true := by decide +kernel
theorem injective_scale : exactScale injectiveCfg = true := by decide +kernel
theorem injective_local : localOK injectiveCfg = true := by decide +kernel
theorem injective_global : sc injectiveCfg*88741 >
    sc injectiveCfg*c2 injectiveCfg.n + cn injectiveCfg*c3 injectiveCfg.n := by decide +kernel

def pos (a : Int) : Int := max a 0

theorem pos_nonneg (a : Int) : 0 ≤ pos a := Int.le_max_right a 0

theorem pos_sub_add (k a b : Int) (hk : 0 ≤ k) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    pos (a-k) + pos (b-k) ≤ pos (a+b-k) := by
  simp only [pos, Int.max_def]
  split <;> split <;> split <;> omega

theorem list_sum_nonneg (xs : List Int) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [List.sum_cons]
    omega

-- Collision concentration: each line contributes its own pair count;
-- surplus over a nonnegative threshold is superadditive on a direction.
theorem pos_sub_sum (xs : List Int) (k : Int) (hk : 0 ≤ k)
    (hx : ∀ x ∈ xs, 0 ≤ x) :
    (xs.map (fun x => pos (x-k))).sum ≤ pos (xs.sum-k) := by
  induction xs with
  | nil => simp [pos]; omega
  | cons a xs ih =>
    have ha := hx a (by simp)
    have hxs : ∀ x ∈ xs, 0 ≤ x := fun x h => hx x (List.mem_cons_of_mem _ h)
    have htail := list_sum_nonneg xs hxs
    have h1 := ih hxs
    have h2 := pos_sub_add k a xs.sum hk ha htail
    simp only [List.map_cons, List.sum_cons]
    omega

theorem sum_le_map {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have htail := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem sum_mul_map {α : Type} (xs : List α) (f : α → Int) (z : Int) :
    (xs.map (fun x => z*f x)).sum = z*(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [Int.mul_add, ih]

theorem sum_sub_map {α : Type} (xs : List α) (f g : α → Int) :
    (xs.map (fun x => f x-g x)).sum = (xs.map f).sum-(xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons,List.sum_cons,ih]
    omega

theorem sum_add_map {α : Type} (xs : List α) (f g : α → Int) :
    (xs.map (fun x => f x+g x)).sum = (xs.map f).sum+(xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

-- Pair-budget compensation for the second finite local test.  The list xs
-- is the collection of line intersection sizes after one maximum line r is
-- singled out; pair and triple counts enter as literal separate functions.
theorem pair_charge {α : Type} (xs : List α) (a p : α → Int) (e z : Int)
    (h : ∀ x ∈ xs, a x*e ≤ z*p x) :
    (xs.map a).sum*e ≤ z*(xs.map p).sum := by
  have hm := sum_le_map xs (fun x => e*a x) (fun x => z*p x)
    (fun x hx => by simpa [Int.mul_comm] using h x hx)
  rw [sum_mul_map, sum_mul_map] at hm
  simpa [Int.mul_comm] using hm

theorem sum_const_map {α : Type} (L : List α) (c0 : Int) :
    (L.map (fun _ => c0)).sum = (L.length : Int)*c0 := by
  induction L with
  | nil => simp
  | cons a xs ih => simp [ih, Int.add_mul, Int.add_comm]

-- The actual minorant has threshold k distinct from its intercept c0.
-- This is the form used in both quotient arguments.
theorem charged_gap {α : Type} (L : List α)
    (g d : α → Int) (b k c0 budget : Int)
    (hLower : ∀ x ∈ L, c0-b*d x+b*pos (d x-k) ≤ g x)
    (hUpper : (L.map g).sum ≤ budget+b*(L.map (fun x => pos (d x-k))).sum)
    (hGap : (L.length : Int)*c0-b*(L.map d).sum > budget) : False := by
  have hm := sum_le_map L (fun x => c0-b*d x+b*pos (d x-k)) g hLower
  rw [sum_add_map,sum_sub_map,sum_mul_map,sum_mul_map] at hm
  rw [sum_const_map] at hm
  omega

#print axioms scales_pass
#print axioms lower_pass
#print axioms global_pass
#print axioms local153
#print axioms local170
#print axioms local187
#print axioms local204
#print axioms local221
#print axioms local238
#print axioms local255
#print axioms injective_scale
#print axioms injective_local
#print axioms injective_global
#print axioms pos_sub_sum
#print axioms pair_charge
#print axioms charged_gap
end ProjectionCharge80
