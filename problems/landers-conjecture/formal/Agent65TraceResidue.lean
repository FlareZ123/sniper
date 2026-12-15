import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def hasWitness (Q B q N M Pmax Kmax : Nat) : Bool :=
  (List.range (Pmax + 1)).any (fun P =>
    (List.range (P + 1)).any (fun K =>
      decide (N <= P ∧ P <= M * K ∧ P % 2 = K % 2 ∧
        Q * Q * P <= B + Q * K ∧ K <= Kmax ∧ K * K % q = N % q)))

theorem certificate_01 : hasWitness 19 4940 19 4 1 14 89 = false := by decide
theorem certificate_02 : hasWitness 11 1056 11 9 1 9 105 = false := by decide
theorem certificate_03 : hasWitness 23 9936 23 9 1 19 219 = false := by decide
theorem certificate_04 : hasWitness 43 39990 43 4 1 22 187 = false := by decide
theorem certificate_05 : hasWitness 17 2652 17 9 2 9 157 = false := by decide
theorem certificate_06 : hasWitness 47 48222 47 4 1 22 207 = false := by decide
theorem certificate_07 : hasWitness 47 46530 47 4 1 21 203 = false := by decide
theorem certificate_08 : hasWitness 29 15776 29 9 1 19 277 = false := by decide
theorem certificate_09 : hasWitness 61 148962 61 4 1 40 277 = false := by decide
theorem certificate_10 : hasWitness 19 5852 19 16 1 17 315 = false := by decide
theorem certificate_11 : hasWitness 23 4692 23 9 1 9 213 = false := by decide
theorem certificate_12 : hasWitness 59 104076 59 4 1 30 257 = false := by decide
theorem certificate_13 : hasWitness 37 39072 37 9 1 29 357 = false := by decide
theorem certificate_14 : hasWitness 13 8372 13 49 1 53 665 = false := by decide
theorem certificate_15 : hasWitness 37 37962 37 9 1 28 351 = false := by decide
theorem certificate_16 : hasWitness 97 703638 97 4 1 75 427 = false := by decide
theorem certificate_17 : hasWitness 29 13572 29 16 1 16 477 = false := by decide
theorem certificate_18 : hasWitness 47 61758 47 9 1 28 441 = false := by decide
theorem certificate_19 : hasWitness 29 7656 29 9 2 9 265 = false := by decide
theorem certificate_20 : hasWitness 37 12432 37 9 1 9 341 = false := by decide
theorem certificate_21 : hasWitness 67 257280 67 9 1 58 651 = false := by decide
theorem certificate_22 : hasWitness 37 12432 37 9 1 9 340 = false := by decide
theorem certificate_23 : hasWitness 53 77274 53 9 1 28 495 = false := by decide
theorem certificate_24 : hasWitness 47 40608 47 9 1 18 435 = false := by decide
theorem certificate_25 : hasWitness 5 210 5 9 1 10 51 = false := by decide
theorem certificate_26 : hasWitness 5 210 5 9 1 10 51 = false := by decide
theorem certificate_27 : hasWitness 5 210 5 9 1 10 51 = false := by decide
theorem certificate_28 : hasWitness 5 210 5 9 1 10 51 = false := by decide
theorem certificate_29 : hasWitness 5 210 5 9 1 10 51 = false := by decide
theorem certificate_30 : hasWitness 5 210 5 9 1 10 51 = false := by decide
theorem certificate_31 : hasWitness 5 210 5 9 1 10 51 = false := by decide
theorem certificate_32 : hasWitness 5 210 5 9 1 10 51 = false := by decide
theorem certificate_33 : hasWitness 5 210 5 9 1 10 51 = false := by decide
theorem certificate_34 : hasWitness 11 1056 11 4 0 9 0 = false := by decide
theorem certificate_35 : hasWitness 13 1638 13 4 0 10 0 = false := by decide
theorem certificate_36 : hasWitness 13 1638 13 4 0 10 0 = false := by decide
theorem certificate_37 : hasWitness 17 10710 17 4 0 39 0 = false := by decide
theorem certificate_38 : hasWitness 17 10710 17 4 0 39 0 = false := by decide
theorem certificate_39 : hasWitness 17 10710 17 4 0 39 0 = false := by decide
theorem certificate_40 : hasWitness 17 10710 17 4 0 39 0 = false := by decide
theorem certificate_41 : hasWitness 17 10710 17 4 0 39 0 = false := by decide
theorem certificate_42 : hasWitness 17 10710 17 4 0 39 0 = false := by decide
theorem certificate_43 : hasWitness 17 10710 17 4 0 39 0 = false := by decide
theorem certificate_44 : hasWitness 17 10710 17 4 0 39 0 = false := by decide
