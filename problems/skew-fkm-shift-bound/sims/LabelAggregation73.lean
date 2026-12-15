import Std

def polyAdd (a b : List Rat) : List Rat :=
  (List.range (max a.length b.length)).map fun i => a.getD i 0 + b.getD i 0

def polyMul (a b : List Rat) : List Rat :=
  if a.isEmpty || b.isEmpty then [0] else
    (List.range (a.length + b.length - 1)).map fun n =>
      (List.range (n + 1)).foldl
        (fun acc i => acc + a.getD i 0 * b.getD (n - i) 0) 0

def polyScale (c : Rat) (a : List Rat) : List Rat := a.map (fun x => c * x)

def polyProd (ps : List (List Rat)) : List Rat := ps.foldl polyMul [1]

def polySum (ps : List (List Rat)) : List Rat := ps.foldl polyAdd [0]

def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

def risingNat (s k : Nat) : Nat :=
  (List.range k).foldl (fun acc j => acc * (s + j + 1)) 1

def risingPoly (s : Nat) : List Rat :=
  polyScale (1 / (fact s : Rat))
    (polyProd ((List.range s).map fun j => [((j + 1 : Nat) : Rat), 1]))

def vSingle (k s : Nat) : Rat :=
  (fact (k - 1) : Rat) / (risingNat s k : Rat)

def prefixes : List (Nat × Nat) → Nat → List Nat
  | [], _ => []
  | [_], _ => []
  | (k, _) :: rest, acc => (acc + k) :: prefixes rest (acc + k)

def sumK (g : List (Nat × Nat)) : Nat := g.foldl (fun a x => a + x.1) 0
def sumS (g : List (Nat × Nat)) : Nat := g.foldl (fun a x => a + x.2) 0
def ratProd (xs : List Rat) : Rat := xs.foldl (fun a x => a * x) 1

def vBlock (g : List (Nat × Nat)) (B : Nat) : Rat :=
  let k := sumK g
  let s := sumS g
  let corr := (prefixes g 0).foldl
    (fun (a : Rat) (p : Nat) => if B = 0 then a / (p : Rat)
      else a * ((B : Rat) + (p : Rat)) / ((B : Rat) * (p : Rat))) 1
  ((fact (k - 1) : Rat) / (risingNat s k : Rat)) * corr

def ratioBlock (g : List (Nat × Nat)) (B : Nat) : Rat :=
  vBlock g B / ratProd (g.map fun x => vSingle x.1 x.2)

def bit (mask i : Nat) : Bool := (mask / (2 ^ i)) % 2 == 1

def groupRowsAux : List Nat → Nat → Nat → Nat → Nat → List (Nat × Nat)
  | [], _, _, k, s => if k = 0 then [] else [(k, s)]
  | x :: xs, mask, i, k, s =>
      let k' := k + 1
      let s' := s + x
      if bit mask i then (k', s') :: groupRowsAux xs mask (i + 1) 0 0
      else groupRowsAux xs mask (i + 1) k' s'

def groupRows (a : List Nat) (mask : Nat) : List (Nat × Nat) :=
  groupRowsAux a mask 0 0 0

def segmentAux : List (Nat × Nat) → Nat → Nat → List (Nat × Nat) → List (List (Nat × Nat))
  | [], _, _, cur => if cur.isEmpty then [] else [cur]
  | g :: gs, mask, i, cur =>
      let cur' := cur ++ [g]
      if bit mask i then cur' :: segmentAux gs mask (i + 1) []
      else segmentAux gs mask (i + 1) cur'

def segments (g : List (Nat × Nat)) (mask : Nat) : List (List (Nat × Nat)) :=
  segmentAux g mask 0 []

def popcount : Nat → Nat
  | 0 => 0
  | n + 1 => (n + 1) % 2 + popcount ((n + 1) / 2)

def localLabel (a : List Nat) (D B : Nat) : List Rat :=
  let g := groupRows a D
  let r := popcount D
  let fine := ratProd (g.map fun x => vSingle x.1 x.2)
  let terms := (List.range (2 ^ r)).map fun C =>
    let c := popcount C
    let blocks := segments g C
    let p := polyProd (blocks.map fun block =>
      polyScale (ratioBlock block B) (risingPoly (sumS block)))
    polyScale (if (r - c) % 2 = 0 then (1 : Rat) else -1) p
  polyScale fine (polySum terms)

def aggregateByLabels (a : List Nat) (r B : Nat) : List Rat :=
  let q := a.length - 1
  polySum ((List.range (2 ^ q)).filterMap fun D =>
    if popcount D = r then some (localLabel a D B) else none)

def cutFactor (k B : Nat) : List Rat :=
  polyProd ((List.range (k - 1)).map fun j =>
    let p : Nat := j + 1
    let slope : Rat := if B = 0 then 1 / (p : Rat)
      else 1 / (p : Rat) + 1 / (B : Rat)
    [1, -slope])

def biAdd (a b : List (List Rat)) : List (List Rat) :=
  (List.range (max a.length b.length)).map fun i =>
    polyAdd (a.getD i [0]) (b.getD i [0])

def biMul (a b : List (List Rat)) : List (List Rat) :=
  if a.isEmpty || b.isEmpty then [[0]] else
    (List.range (a.length + b.length - 1)).map fun n =>
      (List.range (n + 1)).foldl
        (fun acc i => polyAdd acc (polyMul (a.getD i [0]) (b.getD (n - i) [0]))) [0]

def intervalBi (k s B : Nat) : List (List Rat) :=
  let base := (fact (k - 1) : Rat) / (risingNat s k : Rat)
  (cutFactor k B).map fun c => polyScale (base * c) (risingPoly s)

def aggregateTransform (a : List Nat) (B : Nat) : List (List Rat) :=
  let q := a.length - 1
  (List.range (2 ^ q)).foldl (fun out C =>
    let c := popcount C
    let g := groupRows a C
    let p := (g.map fun x => intervalBi x.1 x.2 B).foldl biMul [[1]]
    biAdd out ((List.replicate c [0]) ++ p)) []

def badProfile : List Nat := [0, 1, 0, 0, 0, 0]

def badAggregate : List (List Rat) :=
  [[1/42, 1/42], [269/2520, 269/2520], [967/5040, 967/5040],
   [113/840, 113/840], [197/5040, 197/5040], [1/252, 1/252]]

theorem bad_local_obstruction :
    localLabel badProfile 7 0 = [(-1 : Rat)/840, (-1 : Rat)/840] := by
  native_decide

theorem bad_profile_cross_label_identity :
    (List.range 6).all (fun r =>
      aggregateByLabels badProfile r 0 = badAggregate[r]!) = true := by
  native_decide

theorem bad_profile_interval_transform :
    aggregateTransform badProfile 0 = badAggregate := by
  native_decide

theorem bad_profile_finite_B_positive :
    (aggregateTransform badProfile 17).all (fun p => p.all (fun x => x > 0)) = true := by
  native_decide


def zeroClosedForm (m B : Nat) : List (List Rat) :=
  let p := (List.range (m - 1)).foldl (fun acc j =>
    let t : Nat := j + 1
    polyMul acc [(t : Rat), 1 - (t : Rat) / (B : Rat)]) [1]
  let p := polyScale (1 / (fact m : Rat)) p
  p.map fun x => [x]

theorem zero_profile_m6_B5 :
    aggregateTransform (List.replicate 6 0) 5 = zeroClosedForm 6 5 := by
  native_decide

theorem zero_profile_m6_B17 :
    aggregateTransform (List.replicate 6 0) 17 = zeroClosedForm 6 17 := by
  native_decide


def sumRat : List Rat → Rat
  | [] => 0
  | x :: xs => x + sumRat xs

def sumSubsetTerms (w : Nat → Rat) : Nat → List Rat
  | 0 => [1]
  | n + 1 =>
      let t := sumSubsetTerms w n
      t ++ t.map (fun x => x * w n)

def prodPrefix (w : Nat → Rat) : Nat → Rat
  | 0 => 1
  | n + 1 => prodPrefix w n * (1 + w n)

theorem sumRat_append (xs ys : List Rat) :
    sumRat (xs ++ ys) = sumRat xs + sumRat ys := by
  induction xs with
  | nil => simp [sumRat]
  | cons x xs ih => simp [sumRat, ih, add_assoc]

theorem sumRat_map_mul (xs : List Rat) (c : Rat) :
    sumRat (xs.map (fun x => x * c)) = sumRat xs * c := by
  induction xs with
  | nil => simp [sumRat]
  | cons x xs ih => simp [sumRat, ih, mul_add]

theorem subset_sum_product (w : Nat → Rat) (n : Nat) :
    sumRat (sumSubsetTerms w n) = prodPrefix w n := by
  induction n with
  | zero => simp [sumRat, sumSubsetTerms, prodPrefix]
  | succ n ih =>
      simp [sumSubsetTerms, prodPrefix, sumRat_append, sumRat_map_mul, ih, mul_add, add_comm, add_left_comm, add_assoc]
