import Std.Tactic

namespace PairedMarker148

def adjacent : List Nat → List (Nat × Nat)
  | x :: y :: xs => (x,y) :: adjacent xs
  | _ => []

def layout (k scheme : Nat) : List Nat × List (Nat × Nat) :=
  let first := if scheme = 1 ∧ k % 2 = 1 then k / 2 else if scheme = 2 then k - 1 else 0
  let markers := if k % 2 = 1 then [first] else [first, if first = 0 then k - 1 else 0]
  let rem := (List.range k).filter (fun j => !(markers.contains j))
  let pairs := if scheme = 1 then (rem.take (rem.length / 2)).zip (rem.reverse.take (rem.length / 2)) else adjacent rem
  (markers,pairs)

def flat (p : List Nat × List (Nat × Nat)) : List Nat :=
  p.1 ++ p.2.flatMap (fun x => [x.1,x.2])

def checkLayout (k scheme : Nat) : Bool :=
  let p := layout k scheme
  let f := flat p
  (p.1.length == (if k % 2 = 1 then 1 else 2)) &&
  (f.length == k) &&
  (List.range k).all (fun x => f.count x == 1) &&
  f.all (fun x => x < k) &&
  (p.1.length + p.2.length == (k + p.1.length) / 2)

theorem all_literal_layouts : ∀ k : Fin 6, ∀ scheme : Fin 3,
    checkLayout (k.val + 4) scheme.val = true := by decide

theorem middle_quota (A B x y t u v : Nat)
    (hx : x ≤ A) (_hy : y ≤ B) (ht : x + y = t)
    (hu : u = A - x) (hv : v = y) :
    u + t = A + v := by omega

theorem middle_guard_balance (A B x y t u v : Nat)
    (hx : x ≤ A) (_hy : y ≤ B) (ht : x + y = t)
    (hu : u = A - x) (hv : v = y) :
    u + (t - A) = v + (A - t) := by omega

theorem middle_quota_converse (A x y t u v : Nat)
    (hx : x ≤ A) (hu : u = A - x) (hv : v = y)
    (balance : u + (t-A) = v + (A-t)) : x+y=t := by omega

theorem high_guard_count (f o h : Nat) (hf : f ≤ h) (ho : h ≤ f+o) :
    (h-f) + (o-(h-f)) = o := by omega

theorem row_floor_budget (c p : Nat) (_hp : 0 < p) :
    p * (c / p) ≤ c := by
  exact Nat.mul_div_le c p

theorem omit_floor_budget (c : Nat) : 2 * (c / 2) ≤ c := by omega

theorem tutte_expensive_bound (o s u e d : Nat)
    (h : o ≤ s+u) (hu : u=2*e) (hd : 2*d ≤ o-s) : d ≤ e := by omega

inductive OrderedFrom : Nat → List Nat → Prop
  | nil (p) : OrderedFrom p []
  | cons {p t ts} : p ≤ t → OrderedFrom t ts → OrderedFrom p (t::ts)

def layer (p : Nat) (ts : List Nat) (x : Nat) : Nat :=
  match ts with
  | [] => 0
  | t::rest => (if t ≤ x then t-p else 0) + layer t rest x

theorem layer_le_sub (p : Nat) (ts : List Nat) (x : Nat)
    (h : OrderedFrom p ts) : layer p ts x ≤ x-p := by
  induction h with
  | nil => simp [layer]
  | @cons p t ts hp ht ih =>
    by_cases htx : t ≤ x
    · simp [layer, htx]
      omega
    · simp [layer, htx]
      omega

def countExpensive (xs : List Nat) (t : Nat) : Nat :=
  (xs.filter (fun x => decide (t ≤ x))).length

def thresholdBound (p : Nat) (ts xs : List Nat) : Nat :=
  match ts with
  | [] => 0
  | t::rest => (t-p)*countExpensive xs t + thresholdBound t rest xs

theorem bound_cons_cost (p : Nat) (ts : List Nat) (x : Nat) (xs : List Nat) :
    thresholdBound p ts (x::xs) = layer p ts x + thresholdBound p ts xs := by
  induction ts generalizing p with
  | nil => simp [thresholdBound,layer]
  | cons t ts ih =>
    by_cases h : t ≤ x
    · simp [thresholdBound,layer,countExpensive,h,ih,Nat.mul_add]
      omega
    · simp [thresholdBound,layer,countExpensive,h,ih]
      omega

theorem layer_cake (p : Nat) (ts xs : List Nat) (h : OrderedFrom p ts) :
    thresholdBound p ts xs ≤ xs.sum := by
  induction xs with
  | nil => induction ts generalizing p with
    | nil => simp [thresholdBound]
    | cons t ts ih =>
      cases h with
      | cons h1 h2 =>
        have hzero : thresholdBound t ts [] = 0 := by
          have hh := ih t h2
          simpa using hh
        simp [thresholdBound,countExpensive,hzero]
  | cons x xs ih =>
    rw [bound_cons_cost]
    have hh := layer_le_sub p ts x h
    simp only [List.sum_cons]
    omega

def exRows2 : List (List Nat) := [[0,2,4,6,8,10,12,14,16],[1,3,5,7,9,11,13,15,17]]
def exRows4 : List (List Nat) := [[0,4,8,12,16],[1,5,9,13,17]]
def exRows5 : List (List Nat) := [[0,5,10,15],[2,7,12,17]]

def rowEdges (r markers : List Nat) : List (Nat × Nat) :=
  let lay := layout r.length 0
  (markers.zip (lay.1.map (fun j => r[j]!))) ++
  lay.2.map (fun ij => (r[ij.1]!,r[ij.2]!))

def exEdges : List (Nat × Nat) :=
  exRows2.flatMap (fun r => rowEdges r [18]) ++
  exRows4.flatMap (fun r => rowEdges r [19]) ++
  exRows5.flatMap (fun r => rowEdges r [20,21])

def exOdd : List Nat := [0,1,2,4,6,8,18,19,20]

theorem paired_strict_odd_cut : exOdd.length = 9 ∧ exOdd.Nodup ∧
    exEdges.all (fun e => exOdd.contains e.1 == exOdd.contains e.2) = true := by decide

def ordinalAllowed (a : List Nat) (rs : List (List Nat)) : Bool :=
  a.zipIdx.all (fun p => rs.any (fun r => r[p.2]! == p.1))
def exOrd2 : List Nat := [0,3,4,6,9,11,12,14,16]
def exOrd4 : List Nat := [1,5,8,13,17]
def exOrd5 : List Nat := [2,7,10,15]

theorem ordinal_strict_pass :
    ordinalAllowed exOrd2 exRows2 = true ∧ ordinalAllowed exOrd4 exRows4 = true ∧
    ordinalAllowed exOrd5 exRows5 = true ∧
    (List.range 18).all (fun p => (exOrd2 ++ exOrd4 ++ exOrd5).count p == 1) = true := by decide

#print axioms all_literal_layouts
#print axioms middle_guard_balance
#print axioms middle_quota_converse
#print axioms high_guard_count
#print axioms row_floor_budget
#print axioms tutte_expensive_bound
#print axioms layer_cake
#print axioms paired_strict_odd_cut
#print axioms ordinal_strict_pass
end PairedMarker148
