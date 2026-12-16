import Std

namespace CorankRank8Cert11
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option warningAsError true

def primitive (p : List Int) : List Int :=
  let g := p.foldl (fun g a => Nat.gcd g a.natAbs) 0
  if g = 0 then p else p.map (fun a => a / (g : Int))

def schurAux : Nat → List Int → Int
  | 0, _ => 0
  | fuel+1, p =>
    if p.length ≤ 1 then
      if p.headD 0 = 0 then 0 else 1
    else
      let a := p.headD 0
      let b := p.getLastD 0
      if b.natAbs > a.natAbs then -1
      else if b.natAbs = a.natAbs then 0
      else schurAux fuel (primitive ((p.zipWith (fun x y => a*x-b*y) p.reverse).dropLast))

def schur (N D : Nat) (p : List Int) : Int :=
  schurAux p.length (primitive ((p.zipIdx).map fun (a,i) => a*(N:Int)^(p.length-1-i)*(D:Int)^i))

-- Fixed-point truncation error and the actual int64/uint128 bounds.
def inputVals : List Int := [1073741824, -2931315179, 8002490440, -21846798901, 59641761000, -162822007532, 444504080563, -1213496139939, 3312844462034]

theorem truncationBound : inputVals.zipIdx.all (fun (a,j) => (a * 100^j - (-273 : Int)^j * 2^30).natAbs < 100^j) = true := by decide
#print axioms truncationBound

theorem scalarInt64Bound : 3312844462034 * 2^21 < (2 : Nat)^63 := by decide
#print axioms scalarInt64Bound

theorem scalarUint128Bound : (3312844462034+2) * 3^21 * 2^50 < (2 : Nat)^128 := by decide
#print axioms scalarUint128Bound

theorem vectorInt32Bound : 70 * 2^21 < (2 : Nat)^31 := by decide
#print axioms vectorInt32Bound

theorem residualUint128Bound : 2^8 * 3^21 * 2^60 < (2 : Nat)^128 := by decide
#print axioms residualUint128Bound

-- Ceiling weights remain above the exact rational power.
theorem ceilScale (a b : Nat) (hb : 0 < b) : a ≤ ((a+b-1)/b)*b := by
  have h := Nat.mod_add_div (a+b-1) b
  have h' := Nat.mod_lt (a+b-1) hb
  have h'' : (a+b-1)/b*b = b*((a+b-1)/b) := Nat.mul_comm _ _
  omega
#print axioms ceilScale

-- All subsets of a nonempty class have cancelling signs. The full subset
-- has sign +1, hence the aggregate over proper subsets is -1.
def signedChoices : Nat → Int
  | 0 => 1
  | n+1 => signedChoices n - signedChoices n

theorem classCancellation (n : Nat) : signedChoices (n+1) - 1 = -1 := by
  simp [signedChoices]
#print axioms classCancellation

theorem thetaExterior8 : schur 373 100 [1,-8,36,-84,126,-126,84,-36,9,-1] = -1 := by decide
#print axioms thetaExterior8

theorem residualSchur8_0 : ([[1, 0, -13, -12, 54, 96, -42, -216, -147, 64, 135, 68, 12], [1, 0, -12, -10, 45, 66, -48, -132, -21, 100, 60, -18, -25, -6], [1, 0, -12, -7, 60, 84, -84, -258, -147, 100, 168, 81, 14], [1, 0, -11, -10, 32, 54, 6, -36, -63, -116, -87, 46, 110, 62, 12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_0

theorem residualSchur8_1 : ([[1, 0, -11, -10, 33, 56, -3, -66, -69, -32, 39, 82, 35, -24, -25, -6], [1, 0, -11, -10, 34, 56, -16, -78, -15, 64, -3, -134, -112, 40, 110, 62, 12], [1, 0, -11, -10, 34, 57, -14, -87, -45, 58, 81, -8, -76, -35, 24, 25, 6], [1, 0, -11, -10, 34, 58, -12, -96, -75, 52, 165, 118, -40, -110, -62, -12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_1

theorem residualSchur8_2 : ([[1, 0, -11, -9, 34, 45, -24, -42, 21, 10, -51, -29, 24, 25, 6], [1, 0, -11, -8, 36, 36, -54, -48, 105, 136, -15, -104, -62, -12], [1, 0, -11, -6, 46, 48, -78, -132, 21, 136, 57, -38, -36, -8], [1, 0, -10, -10, 21, 46, 42, 0, -117, -164, 18, 182, 95, -42, -50, -12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_2

theorem residualSchur8_3 : ([[1, 0, -10, -10, 22, 46, 29, -12, -63, -68, -24, -34, -52, 22, 85, 56, 12], [1, 0, -10, -10, 22, 46, 30, -10, -72, -98, -30, 50, 74, 58, 10, -30, -25, -6], [1, 0, -10, -10, 22, 47, 31, -21, -93, -74, 60, 92, -16, -53, -1, 19, 6], [1, 0, -10, -10, 23, 46, 18, -20, -27, -32, -78, -82, 53, 158, 70, -48, -50, -12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_3

theorem residualSchur8_4 : ([[1, 0, -10, -10, 23, 46, 19, -20, -40, -44, -24, 14, 11, -58, -77, 16, 85, 56, 12], [1, 0, -10, -10, 23, 46, 19, -19, -38, -53, -54, 8, 95, 68, -41, -59, -1, 19, 6], [1, 0, -10, -10, 23, 46, 20, -18, -49, -74, -30, 98, 137, -22, -152, -70, 48, 50, 12], [1, 0, -10, -10, 23, 47, 19, -31, -48, -8, 12, -40, -37, 47, 59, 1, -19, -6]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_4

theorem residualSchur8_5 : ([[1, 0, -10, -10, 23, 47, 20, -30, -59, -29, 36, 50, 5, -43, -52, -10, 30, 25, 6], [1, 0, -10, -10, 23, 47, 20, -29, -57, -38, 6, 44, 89, 83, -16, -85, -56, -12], [1, 0, -10, -10, 23, 48, 20, -42, -69, 16, 102, 2, -127, -64, 48, 50, 12], [1, 0, -10, -10, 24, 46, 7, -30, 5, 22, -72, -118, -10, 42, -17, -2, 60, 50, 12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_5

theorem residualSchur8_6 : ([[1, 0, -10, -10, 24, 46, 8, -30, -6, 14, -36, -82, -64, -6, 88, 134, 45, -54, -50, -12], [1, 0, -10, -10, 24, 46, 8, -30, -5, 14, -49, -94, -10, 90, 46, -82, -102, 10, 85, 56, 12], [1, 0, -10, -10, 24, 46, 8, -30, -5, 15, -47, -103, -40, 84, 130, 44, -66, -65, -1, 19, 6], [1, 0, -10, -10, 24, 46, 8, -29, -5, 3, -57, -58, 26, 36, -2, 23, 34, -5, -19, -6]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_6

theorem residualSchur8_7 : ([[1, 0, -10, -10, 24, 46, 9, -30, -17, 4, -4, -28, -58, -42, 25, 18, -42, -8, 60, 50, 12], [1, 0, -10, -10, 24, 46, 9, -29, -16, -6, -23, -13, 2, -6, 19, 33, -17, -34, 5, 19, 6], [1, 0, -10, -10, 24, 46, 9, -29, -15, -5, -34, -34, 26, 84, 61, -57, -128, -45, 54, 50, 12], [1, 0, -10, -10, 24, 46, 9, -28, -15, -16, -42, 2, 62, 30, 13, 48, 8, -60, -50, -12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_7

theorem residualSchur8_8 : ([[1, 0, -10, -10, 24, 46, 10, -30, -28, -6, 30, 30, -70, -138, -50, 70, 123, 110, 20, -60, -50, -12], [1, 0, -10, -10, 24, 46, 10, -30, -27, -6, 19, 20, -38, -84, -44, 34, 60, -6, -67, -14, 60, 50, 12], [1, 0, -10, -10, 24, 46, 10, -30, -27, -5, 20, 10, -57, -69, 16, 70, 54, 9, -42, -40, 5, 19, 6], [1, 0, -10, -10, 24, 46, 10, -30, -26, -4, 10, -10, -44, 0, 82, 70, -15, -92, -104, -20, 60, 50, 12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_8

theorem residualSchur8_9 : ([[1, 0, -10, -10, 24, 46, 10, -30, -25, -6, -3, 0, 30, 30, -72, -140, -30, 110, 95, -30, -92, -20, 60, 50, 12], [1, 0, -10, -10, 24, 46, 10, -30, -25, -4, -1, -20, -10, 58, 70, -26, -90, -40, 61, 98, 20, -60, -50, -12], [1, 0, -10, -10, 24, 46, 10, -29, -27, -16, 10, 43, -1, -72, -50, 1, 22, 48, 40, -5, -19, -6], [1, 0, -10, -10, 24, 46, 10, -29, -26, -15, 0, 24, 14, -12, -14, -5, 37, 73, 14, -60, -50, -12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_9

theorem residualSchur8_10 : ([[1, 0, -10, -10, 24, 46, 10, -28, -26, -26, -10, 56, 68, -6, -50, -68, -79, -14, 60, 50, 12], [1, 0, -10, -10, 24, 46, 10, -28, -25, -26, -21, 48, 104, 30, -104, -116, 26, 122, 45, -54, -50, -12], [1, 0, -10, -10, 24, 46, 10, -28, -25, -25, -20, 37, 83, 54, -14, -74, -64, 11, 34, -5, -19, -6], [1, 0, -10, -10, 24, 46, 10, -27, -25, -36, -29, 71, 128, 30, -56, -53, -54, -40, 5, 19, 6]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_10

theorem residualSchur8_11 : ([[1, 0, -10, -10, 24, 47, 8, -40, -14, 37, -12, -82, -16, 57, 8, -28, 5, 19, 6], [1, 0, -10, -10, 24, 47, 9, -40, -26, 27, 33, -16, -64, -75, -13, 72, 65, 1, -19, -6], [1, 0, -10, -10, 24, 47, 9, -40, -25, 29, 24, -46, -70, 9, 113, 108, -10, -85, -56, -12], [1, 0, -10, -10, 24, 47, 9, -39, -25, 16, 12, 8, 26, -33, -103, -39, 54, 50, 12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_11

theorem residualSchur8_12 : ([[1, 0, -10, -10, 24, 47, 10, -39, -36, 8, 48, 44, -28, -81, 2, 97, 39, -54, -50, -12], [1, 0, -10, -10, 24, 47, 10, -38, -35, -3, 27, 68, 62, -39, -88, -14, 28, -5, -19, -6], [1, 0, -10, -10, 24, 48, 9, -50, -33, 52, 48, -46, -22, 72, 33, -54, -50, -12], [1, 0, -10, -10, 24, 48, 10, -50, -46, 40, 102, 50, -64, -144, -114, 10, 85, 56, 12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_12

theorem residualSchur8_13 : ([[1, 0, -10, -10, 24, 48, 10, -50, -45, 42, 93, 20, -70, -60, 12, 46, 10, -30, -25, -6], [1, 0, -10, -10, 24, 48, 10, -49, -44, 31, 72, 44, 20, -18, -78, -65, -1, 19, 6], [1, 0, -10, -10, 24, 49, 10, -61, -54, 76, 138, -4, -112, -39, 22, -5, -19, -6], [1, 0, -10, -9, 22, 35, 21, 24, -27, -122, -72, 71, 84, 7, -19, -6]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_13

theorem residualSchur8_14 : ([[1, 0, -10, -9, 23, 36, 10, 3, -3, -32, -30, -19, -27, -4, 30, 25, 6], [1, 0, -10, -9, 23, 37, 12, -6, -33, -38, 54, 107, 9, -79, -56, -12], [1, 0, -10, -9, 24, 36, -2, -7, 42, 34, -78, -151, -48, 96, 90, 7, -19, -6], [1, 0, -10, -9, 24, 36, -1, -5, 33, 4, -84, -67, 78, 132, 15, -79, -56, -12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_14

theorem residualSchur8_15 : ([[1, 0, -10, -9, 24, 37, -1, -18, 21, 58, 12, -109, -138, -15, 79, 56, 12], [1, 0, -10, -9, 24, 37, 0, -16, 12, 28, 6, -25, -12, 21, 4, -30, -25, -6], [1, 0, -10, -9, 24, 38, 1, -27, -9, 52, 96, 17, -102, -90, -7, 19, 6], [1, 0, -10, -8, 23, 24, 0, 48, 63, -80, -162, -40, 73, 56, 12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_15

theorem residualSchur8_16 : ([[1, 0, -10, -8, 24, 26, -9, 18, 57, 4, -36, -4, -2, -30, -25, -6], [1, 0, -10, -7, 25, 15, -30, 42, 147, 46, -126, -115, -13, 19, 6], [1, 0, -10, -6, 33, 36, -24, -36, -21, -80, -90, 26, 99, 60, 12], [1, 0, -10, -6, 34, 41, -18, -48, -63, -122, -90, 62, 132, 73, 14]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_16

theorem residualSchur8_17 : ([[1, 0, -10, -6, 35, 42, -32, -84, -57, 4, 78, 98, 21, -46, -36, -8], [1, 0, -10, -6, 36, 42, -45, -96, -3, 100, 36, -118, -126, 18, 99, 60, 12], [1, 0, -10, -6, 36, 42, -44, -91, 3, 88, -6, -160, -126, 54, 132, 73, 14], [1, 0, -10, -6, 36, 43, -42, -100, -27, 82, 78, -34, -90, -21, 46, 36, 8]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_17

theorem residualSchur8_18 : ([[1, 0, -10, -6, 36, 44, -41, -114, -63, 88, 204, 134, -54, -132, -73, -14], [1, 0, -10, -6, 36, 45, -36, -108, -75, 46, 162, 134, -18, -99, -60, -12], [1, 0, -10, -5, 36, 32, -48, -54, 21, 4, -54, -13, 46, 36, 8], [1, 0, -10, -4, 37, 18, -84, -48, 147, 172, -18, -124, -73, -14]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_18

theorem residualSchur8_19 : ([[1, 0, -10, -4, 39, 28, -72, -72, 63, 88, -18, -52, -7, 12, 4], [1, 0, -10, -3, 42, 24, -96, -90, 105, 172, 18, -91, -60, -12], [1, 0, -10, -2, 47, 30, -108, -132, 63, 172, 54, -58, -47, -10], [1, 0, -9, 2, 48, 12, -138, -132, 105, 208, 51, -78, -58, -12]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_19

theorem residualSchur8_20 : ([[1, 0, -9, 3, 54, 25, -130, -146, 77, 194, 59, -65, -52, -11], [1, 0, -8, 6, 50, 1, -148, -104, 161, 230, 20, -118, -76, -15], [1, 0, -8, 7, 56, 14, -140, -118, 133, 216, 28, -105, -70, -14], [1, 0, -6, 12, 43, -40, -164, 8, 343, 288, -86, -244, -131, -24]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_20

theorem residualSchur8_21 : ([[1, 0, -4, 19, 51, -25, -128, -14, 143, 38, -100, -33, 45, 19, -8, -4], [1, 0, -2, 27, 63, -7, -91, 7, 85, -42, -92, 21, 49, -7, -15, 1, 2]] : List (List Int)).all (fun p => schur 373 100 p = 1) = true := by decide
#print axioms residualSchur8_21

end CorankRank8Cert11
