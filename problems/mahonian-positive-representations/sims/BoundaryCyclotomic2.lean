import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace BoundaryCyclotomic2

/-- The arithmetic shadow of a nonzero B_k path.  Lowering has weight [h]_q;
    staying has weight [h+k]_q.  At a primitive m-th root those weights are
    nonzero exactly when the corresponding integer is nonzero modulo m. -/
inductive Live (m : Nat) : Nat → Nat → Nat → Nat → Prop where
  | nil (k h : Nat) : Live m k h 0 h
  | down {k h t f : Nat} (nz : h % m ≠ 0)
      (rest : Live m (k+1) (h-1) t f) : Live m k h (t+1) f
  | stay {k h t f : Nat} (nz : (h+k) % m ≠ 0)
      (rest : Live m (k+1) h t f) : Live m k h (t+1) f

/-- A nonzero final D step costs a remaining unit of height.  Every earlier
    B step costs one unit of either the height or the stay budget. -/
theorem live_budget {m k h t f : Nat} (path : Live m k h t f)
    (base a b : Nat) (bm : base % m = 0)
    (ha : h = base + a) (hb : h+k+b = base+m)
    (last : f % m ≠ 0) : t+1 ≤ a+b := by
  induction path generalizing a b with
  | nil k h =>
    have apos : 0 < a := by
      by_cases az : a = 0
      · simp [az] at ha
        exact False.elim (last (ha ▸ bm))
      · omega
    omega
  | @down k h t f nz rest ih =>
    have apos : 0 < a := by
      by_cases az : a = 0
      · simp [az] at ha
        exact False.elim (nz (ha ▸ bm))
      · omega
    have ha' : h-1 = base+(a-1) := by omega
    have hb' : (h-1)+(k+1)+b = base+m := by omega
    have ih' := ih (a-1) b ha' hb' last
    omega
  | @stay k h t f nz rest ih =>
    have bpos : 0 < b := by
      by_cases bz : b = 0
      · have eq : h+k = base+m := by omega
        exfalso
        apply nz
        rw [eq, Nat.add_mod, bm, Nat.mod_self, Nat.zero_add, Nat.zero_mod]
      · omega
    have hb' : h+(k+1)+(b-1) = base+m := by omega
    have ih' := ih a (b-1) ha hb' last
    omega

/-- D B_(m-1) ... B_2 D vanishes at every primitive root of order m>=2:
    no path can have every B weight and both D weights nonzero.  The analytic
    polynomial-operator bridge is in the accompanying manuscript. -/
theorem no_root_path (m h f : Nat) (hm : 2 ≤ m)
    (first : h % m ≠ 0) (p : Live m 2 (h-1) (m-2) f) : f % m = 0 := by
  by_cases last : f % m = 0
  · exact last
  · let r := h % m
    let base := h / m * m
    have hre : r + base = h := by
      dsimp [r, base]
      rw [Nat.mul_comm (h / m) m]
      exact Nat.mod_add_div h m
    have hr : r < m := Nat.mod_lt h (by omega)
    have rp : r > 0 := by omega
    have bm : base % m = 0 := by simp [base]
    have ha : h-1 = base+(r-1) := by omega
    have hb : (h-1)+2+(m-r-1) = base+m := by omega
    have budget := live_budget p base (r-1) (m-r-1) bm ha hb last
    omega

def sgn (x : Bool) : Int := if x then -1 else 1

/-- Exact elimination of a pair of Boolean variables in a quadratic character
    sum.  a,b,c may be the values of arbitrary functions of the other bits. -/
theorem pair_elim (a b c : Bool) :
    sgn c + sgn (b ^^ c) + sgn (a ^^ c) + sgn (true ^^ a ^^ b ^^ c)
      = 2 * sgn ((a && b) ^^ c) := by
  cases a <;> cases b <;> cases c <;> decide

def allZero : List Bool → Bool
  | [] => true
  | x :: xs => (!x) && allZero xs

def zeroWeight : List Bool → Int
  | [] => 1
  | x :: xs => (1 + sgn x) * zeroWeight xs

/-- Joint gate counting by expansion of the product of character indicators. -/
theorem indicator_product (xs : List Bool) :
    zeroWeight xs = if allZero xs then (2 : Int)^xs.length else 0 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    cases x <;> cases h : allZero xs <;> simp [zeroWeight, allZero, sgn, ih, h, Int.pow_succ, Int.mul_comm]

/-- Literal standardization-free permutations of the ranks 0,...,n-1,
    recursively inserting the new maximum in every slot. -/
def permutations : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (permutations n).flatMap fun w =>
      (List.range (n+1)).map fun i => w.insertIdx i n

def mak : List Nat → Nat
  | a :: b :: xs => (if a > b then b+1+xs.countP (fun x => b<x && x<a) else 0)
      + mak (b::xs)
  | _ => 0

def correction (w : List Nat) : Int :=
  let a := w.headD 0
  let b := w.getD 1 0
  let d := w.getLastD 0
  let e := ((w.drop 1).take (w.length-2)).countP (fun x => a>d && d>x)
  let p := (w.drop 2).countP (fun x => a<x && x<b)
  Int.ofNat e - Int.ofNat p

def signedH (w : List Nat) : Int := sgn (mak w % 2 == 1) * correction w

def signedMH (w : List Nat) : Int := signedH w * Int.ofNat (mak w)

def signedHH (w : List Nat) : Int := signedH w * correction w

def signedM (w : List Nat) : Int := sgn (mak w % 2 == 1) * Int.ofNat (mak w)

def signedMM (w : List Nat) : Int := signedM w * Int.ofNat (mak w)

theorem first_jet_s4 : ((permutations 4).map signedH).sum = 0 := by decide

theorem first_jet_s5 : ((permutations 5).map signedH).sum = 0 := by decide

set_option maxRecDepth 100000 in
theorem second_jet_s6 :
    (permutations 6).length = 720 ∧
    ((permutations 6).map signedHH).sum = -8 ∧
    ((permutations 6).map signedMH).sum = 0 ∧
    ((permutations 6).map signedMM).sum = 0 := by decide

#print axioms live_budget
#print axioms no_root_path
#print axioms pair_elim
#print axioms indicator_product
#print axioms first_jet_s4
#print axioms first_jet_s5
#print axioms second_jet_s6

end BoundaryCyclotomic2
