import Std

/- Kernel arithmetic certificate for A13's asymmetric C22 leaf.
   The Python reconstruction proves that these are the only asymmetric profiles.
   Here the signed coefficient is independently recomputed by a literal factor DP. -/
namespace Central39Agent13
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def mulFactor (q a : Nat) (f : List Nat) : List Nat :=
  List.zipWith (fun x y => (x+a*y)%q) f (0::f)

def coeff (q w : Nat) (b : List Nat) : Nat :=
  let phases := (List.range 11).flatMap fun x =>
    let n := if x=0 then 8 else 7
    let m := b[x]!
    let a := (w^x)%q
    (List.replicate (n-m) a) ++ (List.replicate m ((q-a)%q))
  let f := phases.foldl (fun f a => mulFactor q a f) (1::List.replicate 39 0)
  f[39]!

-- Primitive 11th roots in the two finite fields.
theorem roots_valid : 2^11 % 23 = 1 ∧ 2 % 23 ≠ 1 ∧ 9^11 % 67 = 1 ∧ 9 % 67 ≠ 1 := by decide

-- The congruence underlying parity symmetry, on canonical C16 residues.
theorem opposite_parity (a b : Nat) (ha : a < 16) (hb : b < 16)
    (h : 20*a % 16 = 20*b % 16) : a % 2 = b % 2 := by omega

-- Each witness includes the literal coefficient returned by the independent recurrence.
theorem asym_01 : coeff 23 2 [1, 0, 1, 0, 0, 1, 1, 2, 0, 3, 6] = 11 := by decide +kernel
theorem asym_02 : coeff 23 2 [1, 0, 1, 1, 0, 0, 0, 0, 3, 5, 4] = 21 := by decide +kernel
theorem asym_03 : coeff 23 2 [1, 0, 2, 0, 0, 3, 3, 2, 0, 0, 4] = 5 := by decide +kernel
theorem asym_04 : coeff 23 2 [1, 0, 3, 0, 1, 1, 1, 1, 2, 1, 4] = 12 := by decide +kernel
theorem asym_05 : coeff 23 2 [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 5] = 8 := by decide +kernel
theorem asym_06 : coeff 23 2 [1, 2, 0, 1, 0, 2, 2, 0, 1, 0, 6] = 9 := by decide +kernel
theorem asym_07 : coeff 23 2 [3, 0, 0, 1, 1, 0, 0, 3, 3, 0, 4] = 1 := by decide +kernel
theorem asym_08 : coeff 23 2 [3, 0, 1, 0, 2, 1, 3, 0, 0, 3, 2] = 9 := by decide +kernel
theorem asym_09 : coeff 23 2 [1, 0, 0, 2, 0, 7, 3, 6, 6, 0, 6] = 1 := by decide +kernel
theorem asym_10 : coeff 23 2 [1, 0, 0, 6, 6, 1, 1, 4, 6, 2, 4] = 20 := by decide +kernel
theorem asym_11 : coeff 23 2 [1, 0, 1, 1, 1, 7, 7, 5, 1, 1, 6] = 18 := by decide +kernel
theorem asym_12 : coeff 23 2 [1, 0, 1, 1, 5, 4, 2, 1, 5, 5, 6] = 15 := by decide +kernel
theorem asym_13 : coeff 23 2 [1, 0, 1, 4, 6, 2, 0, 6, 6, 1, 4] = 16 := by decide +kernel
theorem asym_14 : coeff 23 2 [1, 0, 2, 2, 1, 2, 4, 7, 2, 4, 6] = 16 := by decide +kernel
theorem asym_15 : coeff 23 2 [1, 0, 2, 2, 6, 0, 2, 4, 6, 4, 4] = 10 := by decide +kernel
theorem asym_16 : coeff 23 2 [1, 0, 2, 5, 2, 1, 5, 2, 1, 6, 6] = 2 := by decide +kernel
theorem asym_17 : coeff 23 2 [1, 0, 2, 5, 4, 5, 3, 2, 1, 4, 4] = 21 := by decide +kernel
theorem asym_18 : coeff 23 2 [1, 0, 3, 1, 7, 2, 2, 5, 3, 1, 6] = 7 := by decide +kernel
theorem asym_19 : coeff 23 2 [1, 0, 3, 2, 6, 0, 4, 6, 2, 1, 6] = 14 := by decide +kernel
theorem asym_20 : coeff 23 2 [1, 0, 3, 3, 3, 0, 0, 3, 7, 5, 6] = 2 := by decide +kernel
theorem asym_21 : coeff 23 2 [1, 0, 4, 0, 6, 2, 2, 2, 2, 6, 6] = 9 := by decide +kernel
theorem asym_22 : coeff 23 2 [1, 0, 4, 3, 6, 6, 2, 2, 1, 0, 6] = 5 := by decide +kernel
theorem asym_23 : coeff 23 2 [1, 0, 5, 0, 2, 1, 5, 4, 6, 1, 6] = 9 := by decide +kernel
theorem asym_24 : coeff 23 2 [1, 0, 5, 5, 5, 4, 0, 1, 3, 1, 6] = 15 := by decide +kernel
theorem asym_25 : coeff 23 2 [1, 0, 6, 3, 5, 5, 1, 1, 1, 2, 6] = 15 := by decide +kernel
theorem asym_26 : coeff 23 2 [1, 1, 1, 4, 4, 4, 6, 2, 2, 1, 5] = 11 := by decide +kernel
theorem asym_27 : coeff 23 2 [1, 1, 2, 7, 2, 2, 2, 2, 5, 4, 3] = 5 := by decide +kernel
theorem asym_28 : coeff 23 2 [1, 1, 4, 3, 7, 4, 0, 3, 1, 0, 7] = 18 := by decide +kernel
theorem asym_29 : coeff 23 2 [1, 1, 4, 4, 4, 6, 2, 0, 2, 0, 7] = 10 := by decide +kernel
theorem asym_30 : coeff 23 2 [1, 1, 5, 2, 0, 5, 3, 0, 4, 5, 5] = 21 := by decide +kernel
theorem asym_31 : coeff 23 2 [1, 1, 5, 2, 4, 7, 3, 0, 0, 1, 7] = 11 := by decide +kernel
theorem asym_32 : coeff 23 2 [1, 1, 6, 4, 0, 0, 4, 2, 0, 6, 7] = 4 := by decide +kernel
theorem asym_33 : coeff 23 2 [1, 1, 7, 0, 0, 3, 7, 0, 0, 5, 7] = 10 := by decide +kernel
theorem asym_34 : coeff 23 2 [1, 1, 7, 4, 0, 4, 0, 2, 0, 5, 7] = 9 := by decide +kernel
theorem asym_35 : coeff 67 9 [1, 2, 3, 0, 4, 1, 1, 6, 2, 5, 6] = 10 := by decide +kernel
theorem asym_36 : coeff 23 2 [1, 3, 0, 4, 3, 2, 0, 1, 6, 4, 7] = 14 := by decide +kernel
theorem asym_37 : coeff 23 2 [1, 3, 1, 2, 7, 3, 1, 3, 2, 1, 7] = 18 := by decide +kernel
theorem asym_38 : coeff 23 2 [1, 3, 2, 2, 0, 5, 1, 2, 2, 6, 7] = 9 := by decide +kernel
theorem asym_39 : coeff 23 2 [3, 0, 0, 2, 5, 1, 3, 5, 0, 6, 6] = 19 := by decide +kernel
theorem asym_40 : coeff 23 2 [3, 0, 3, 1, 6, 4, 0, 4, 1, 3, 6] = 12 := by decide +kernel
theorem asym_41 : coeff 23 2 [3, 0, 3, 4, 0, 6, 6, 0, 2, 5, 2] = 21 := by decide +kernel
theorem asym_42 : coeff 23 2 [3, 0, 4, 2, 5, 7, 3, 1, 0, 0, 6] = 20 := by decide +kernel
theorem asym_43 : coeff 23 2 [3, 0, 4, 6, 4, 4, 0, 0, 4, 0, 6] = 4 := by decide +kernel
theorem asym_44 : coeff 23 2 [3, 0, 5, 4, 4, 5, 1, 0, 2, 1, 6] = 17 := by decide +kernel
theorem asym_45 : coeff 23 2 [3, 0, 6, 2, 4, 6, 2, 0, 0, 2, 6] = 8 := by decide +kernel
theorem asym_46 : coeff 23 2 [3, 1, 1, 3, 1, 1, 5, 3, 7, 1, 5] = 5 := by decide +kernel
theorem asym_47 : coeff 23 2 [3, 1, 4, 2, 6, 5, 1, 2, 0, 0, 7] = 7 := by decide +kernel
theorem asym_48 : coeff 23 2 [3, 1, 6, 2, 5, 4, 0, 1, 0, 2, 7] = 17 := by decide +kernel
theorem asym_49 : coeff 23 2 [3, 1, 6, 4, 2, 0, 2, 0, 4, 2, 7] = 11 := by decide +kernel
theorem asym_50 : coeff 23 2 [3, 3, 0, 4, 1, 4, 2, 3, 2, 2, 7] = 3 := by decide +kernel
theorem asym_51 : coeff 67 9 [3, 3, 1, 4, 1, 0, 0, 3, 6, 3, 7] = 65 := by decide +kernel
theorem asym_52 : coeff 23 2 [3, 3, 2, 5, 1, 0, 4, 3, 3, 0, 7] = 10 := by decide +kernel
theorem asym_53 : coeff 23 2 [5, 0, 0, 5, 1, 5, 3, 1, 7, 0, 4] = 21 := by decide +kernel
theorem asym_54 : coeff 23 2 [5, 0, 0, 5, 2, 2, 6, 0, 7, 0, 4] = 15 := by decide +kernel
theorem asym_55 : coeff 23 2 [5, 0, 1, 4, 6, 0, 0, 6, 0, 5, 4] = 6 := by decide +kernel
theorem asym_56 : coeff 23 2 [5, 0, 1, 7, 1, 0, 4, 3, 3, 1, 6] = 21 := by decide +kernel
theorem asym_57 : coeff 23 2 [5, 0, 2, 2, 2, 5, 5, 0, 4, 0, 6] = 2 := by decide +kernel
theorem asym_58 : coeff 23 2 [5, 0, 2, 3, 1, 3, 7, 1, 3, 0, 6] = 5 := by decide +kernel
theorem asym_59 : coeff 23 2 [5, 0, 2, 7, 1, 4, 0, 3, 3, 0, 6] = 19 := by decide +kernel
theorem asym_60 : coeff 23 2 [5, 0, 4, 5, 0, 2, 0, 2, 3, 6, 4] = 12 := by decide +kernel
theorem asym_61 : coeff 23 2 [5, 0, 5, 2, 6, 4, 0, 2, 0, 1, 6] = 2 := by decide +kernel
theorem asym_62 : coeff 23 2 [5, 0, 6, 2, 4, 2, 0, 2, 0, 4, 6] = 7 := by decide +kernel
theorem asym_63 : coeff 23 2 [5, 1, 0, 2, 6, 4, 2, 2, 0, 2, 7] = 4 := by decide +kernel
theorem asym_64 : coeff 23 2 [5, 1, 0, 7, 3, 0, 2, 1, 3, 2, 7] = 18 := by decide +kernel
theorem asym_65 : coeff 23 2 [5, 1, 2, 2, 6, 1, 5, 2, 0, 0, 7] = 15 := by decide +kernel
theorem asym_66 : coeff 23 2 [5, 1, 4, 0, 1, 2, 2, 5, 0, 4, 7] = 7 := by decide +kernel
theorem asym_67 : coeff 23 2 [5, 1, 4, 0, 2, 7, 3, 2, 0, 0, 7] = 20 := by decide +kernel
theorem asym_68 : coeff 23 2 [5, 1, 5, 3, 4, 4, 0, 0, 1, 1, 7] = 18 := by decide +kernel
theorem asym_69 : coeff 23 2 [5, 2, 3, 0, 1, 3, 5, 3, 0, 3, 6] = 11 := by decide +kernel
theorem asym_70 : coeff 23 2 [5, 2, 4, 1, 2, 0, 2, 2, 5, 2, 6] = 10 := by decide +kernel
theorem asym_71 : coeff 23 2 [5, 3, 0, 1, 5, 2, 2, 3, 1, 2, 7] = 11 := by decide +kernel
theorem asym_72 : coeff 23 2 [5, 4, 2, 2, 1, 3, 3, 1, 0, 4, 6] = 2 := by decide +kernel
theorem asym_73 : coeff 23 2 [7, 0, 3, 3, 3, 2, 2, 3, 3, 1, 4] = 4 := by decide +kernel
theorem asym_74 : coeff 67 9 [7, 0, 4, 2, 4, 0, 0, 2, 2, 6, 4] = 55 := by decide +kernel
theorem asym_75 : coeff 23 2 [7, 0, 4, 3, 5, 4, 0, 1, 1, 0, 6] = 12 := by decide +kernel
theorem asym_76 : coeff 23 2 [7, 1, 0, 6, 1, 1, 1, 1, 0, 6, 7] = 1 := by decide +kernel
theorem asym_77 : coeff 67 9 [7, 1, 1, 2, 3, 1, 3, 3, 4, 3, 3] = 27 := by decide +kernel

#print axioms roots_valid
#print axioms opposite_parity
#print axioms asym_01
#print axioms asym_77
end Central39Agent13
