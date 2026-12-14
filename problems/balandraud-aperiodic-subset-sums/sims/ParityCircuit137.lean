import Std

/-! Core coefficient-parity twist and finite rank-two coefficient checks.
The group-ring/logarithm identification is proved in the accompanying prose. -/

def paritySign (e : Bool) : Int := if e then -1 else 1

theorem parityTwistSum (xs : List (Bool × Int)) (e : Bool)
    (h : ∀ x ∈ xs, x.1 = e) :
    (xs.map (fun x => paritySign x.1 * x.2)).sum =
      paritySign e * (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a.1 = e := h a (by simp)
    have ht : ∀ x ∈ xs, x.1 = e := fun x hx => h x (by simp [hx])
    simp [ha, ih ht, Int.mul_add]

theorem parityTwistDvd (xs : List (Bool × Int)) (e : Bool) (p : Int)
    (h : ∀ x ∈ xs, x.1 = e) :
    (p ∣ (xs.map (fun x => paritySign x.1 * x.2)).sum) ↔
      (p ∣ (xs.map Prod.snd).sum) := by
  rw [parityTwistSum xs e h]
  cases e <;> simp [paritySign]

-- Coefficient list indexed by the exponent of x. The factor is x+t*y.
def mulLin (p t : Nat) (cs : List Nat) : List Nat :=
  List.zipWith (fun a b => (a+t*b)%p) (0::cs) (cs++[0])

def mulPow (p t : Nat) : Nat → List Nat → List Nat
  | 0, cs => cs
  | n+1, cs => mulPow p t n (mulLin p t cs)

def planeCoeffAux (p : Nat) : List Nat → Nat → List Nat → List Nat
  | [], _, cs => cs
  | n::ns, t, cs => planeCoeffAux p ns (t+1) (mulPow p t n cs)

def planeCoeff (p : Nat) (ns : List Nat) : List Nat :=
  planeCoeffAux p (ns.take p) 0 [1]

def planeZero (p : Nat) (ns : List Nat) : Bool :=
  let n := ns.sum
  ((planeCoeff p ns).zipIdx).all (fun (c,i) =>
    !(i < p && n-i < p) || c == 0)

def removeOne (ns : List Nat) (j : Nat) : List Nat :=
  ns.zipIdx |>.map (fun (n,i) => if i==j then n-1 else n)

def planeMinimal (p : Nat) (ns : List Nat) : Bool :=
  planeZero p ns && (ns.zipIdx).all (fun (n,i) => n==0 || !(planeZero p (removeOne ns i)))

def compBounded : Nat → Nat → Nat → List (List Nat)
  | 0, _, total => if total==0 then [[]] else []
  | k+1, cap, total => (List.range (min cap total+1)).flatMap fun a =>
      (compBounded k cap (total-a)).map (fun ns => a::ns)

def countMinimal (p n : Nat) : Nat :=
  ((compBounded (p+1) p n).filter (planeMinimal p)).length

#print axioms parityTwistSum
#print axioms parityTwistDvd
#eval (List.range 10).map (countMinimal 5)

theorem completeLine5 : planeMinimal 5 [1,1,1,1,1,1] = true := by decide
theorem completeLine7 : planeMinimal 7 [1,1,1,1,1,1,1,1] = true := by decide
theorem oneDirection5 : planeMinimal 5 [5,0,0,0,0,0] = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem plane3Counts : (List.range 6).map (countMinimal 3) = [0,0,0,4,1,12] := by decide

#print axioms completeLine5
#print axioms completeLine7
#print axioms oneDirection5
#print axioms plane3Counts
