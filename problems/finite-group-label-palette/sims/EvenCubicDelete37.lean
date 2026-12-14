import Std

namespace EvenCubicDelete37

def cutLower (c w x a b : Nat) : Nat :=
  let p := w + x
  c * (3 - p) + (p + b) * (3 - a - c) + a * (3 - p - b)

def correction (c w x a b : Nat) : Int :=
  -(c : Int) - 3 * (w : Int) - 2 * (x : Int) +
  2 * ((a + b : Nat) : Int) + 2 * ((c*w : Nat) : Int)

def slack (c w x a b : Nat) : Nat :=
  max (if c + w = 2 then 2 else 1)
    ((cutLower c w x a b + c + w - 1) / 2)

def check : Bool :=
  (List.range 2).all fun c =>
  (List.range 2).all fun w =>
  (List.range 3).all fun x =>
  (List.range 3).all fun a =>
  (List.range 3).all fun b =>
    correction c w x a b > -4 ||
    correction c w x a b + (slack c w x a b : Int) > -4

theorem boundedProfiles : check = true := by decide

def sign (b : Bool) : Int := if b then -1 else 1

def signs : List Int := [-1,1]

def repairCheck : Bool :=
  [false,true].all fun B => signs.all fun t =>
    let beta := !B
    let e := t
    let eOther := -e
    let sLow := 2*t-e
    let sHigh := 2*t-eOther
    t != sign (B != beta) * e &&
    sLow = t && sHigh = 3*t &&
    [false,true].all fun betaP => signs.all fun ep =>
      (t != sign (B != betaP) * ep || t != sign ((!B) != betaP) * ep) &&
      signs.all fun sigma =>
        let tLeaf := -sigma*t
        (t != sign (B != betaP)*ep ||
          tLeaf != sign (B != betaP)*(sigma*ep))

theorem repairIdentities : repairCheck = true := by decide

def adverseCreditCheck : Bool := signs.all fun a =>
  [false,true].all fun vInX => [false,true].all fun wInX =>
    let vCorr := (if vInX then 1 else -1) * a
    let wCorr := (if wInX then 1 else -1) * 3*a
    let credit := if vInX == wInX then 2 else 0
    vCorr + wCorr + credit >= -2

theorem adverseCredit : adverseCreditCheck = true := by decide

#print axioms boundedProfiles
#print axioms repairIdentities
#print axioms adverseCredit
end EvenCubicDelete37
