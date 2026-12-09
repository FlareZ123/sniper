import Std

namespace Q6678Direct9

-- Coefficient masks, with shift-and-reduce field multiplication.
def mulAux (m p : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b =>
    let t := a <<< 1
    let a' := if t.testBit m then t ^^^ p else t
    (if b.testBit 0 then a else 0) ^^^ mulAux m p k a' (b >>> 1)

def mul (m p a b : Nat) : Nat := mulAux m p m a b

def rem : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if a = 0 || a.log2 < b.log2 then a
    else rem k (a ^^^ (b <<< (a.log2-b.log2))) b

def irreducibleCheck (e p : Nat) : Bool :=
  (List.range (2^(e+1)-2)).all fun d => rem (2*e+1) p (d+2) != 0

structure Poly4 where
  c0 : Nat
  c1 : Nat
  c2 : Nat
  c3 : Nat
  deriving Repr, DecidableEq

-- Exact multiplication modulo U^4+U+x, over the given coefficient field.
def qm (m p x : Nat) (a b : Poly4) : Poly4 :=
  let M := mul m p
  let c0 := M a.c0 b.c0
  let c1 := M a.c0 b.c1 ^^^ M a.c1 b.c0
  let c2 := M a.c0 b.c2 ^^^ M a.c1 b.c1 ^^^ M a.c2 b.c0
  let c3 := M a.c0 b.c3 ^^^ M a.c1 b.c2 ^^^ M a.c2 b.c1 ^^^ M a.c3 b.c0
  let c4 := M a.c1 b.c3 ^^^ M a.c2 b.c2 ^^^ M a.c3 b.c1
  let c5 := M a.c2 b.c3 ^^^ M a.c3 b.c2
  let c6 := M a.c3 b.c3
  ⟨c0 ^^^ M x c4, c1 ^^^ c4 ^^^ M x c5, c2 ^^^ c5 ^^^ M x c6, c3 ^^^ c6⟩

def qs (m p x : Nat) (a : Poly4) : Poly4 :=
  let M := mul m p
  let b0 := M a.c0 a.c0
  let b1 := M a.c1 a.c1
  let b2 := M a.c2 a.c2
  let b3 := M a.c3 a.c3
  ⟨b0 ^^^ M x b2, b2, b1 ^^^ M x b3, b3⟩

def qpow (m p x : Nat) : Nat → Nat → Poly4 → Poly4 → Poly4
  | 0, _, _, b => b
  | fuel+1, n, a, b =>
    if n = 0 then b else
      qpow m p x fuel (n >>> 1) (qs m p x a)
        (if n.testBit 0 then qm m p x a b else b)

def exponent (qn e : Nat) : Nat :=
  if qn=66 then let m := e/2; 1+2*4^(m-1)+2*4^(e-1)+4^e+2*4^(3*m-1)
  else if qn=67 then 1+3*4+3*4^2+2*4^3+4^e+4^(e+1)
  else 1+2*4+4^2+2*4^3+2*4^(e+1)

def originalG (qn e p x : Nat) : Nat :=
  (qpow (2*e) p x (4*e+6) (exponent qn e) ⟨0,1,0,0⟩ ⟨1,0,0,0⟩).c3

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem moduli : irreducibleCheck 4 433 = true ∧
  irreducibleCheck 5 1153 = true ∧ irreducibleCheck 6 4609 = true ∧
  irreducibleCheck 7 16897 = true ∧ irreducibleCheck 8 108545 = true := by decide

-- Check the finite table in chunks: each kernel decision computes just 16 values.
def chunk (qn i : Nat) := (List.range 16).map (fun x => originalG qn 4 433 (16*i+x))
def table66 : List Nat := [0, 1, 25, 24, 240, 241, 178, 179, 21, 20, 51, 50, 41, 40, 107, 106, 59, 58, 35, 34, 99, 98, 182, 183, 117, 116, 196, 197, 72, 73, 11, 10, 53, 52, 187, 186, 55, 54, 74, 75, 137, 136, 144, 145, 208, 209, 5, 4, 152, 153, 23, 22, 12, 13, 230, 231, 65, 64, 207, 206, 39, 38, 243, 242, 160, 161, 16, 17, 163, 162, 45, 44, 70, 71, 147, 146, 211, 210, 7, 6, 86, 87, 113, 112, 14, 15, 129, 128, 177, 176, 101, 100, 214, 215, 149, 148, 170, 171, 37, 36, 150, 151, 143, 142, 191, 190, 253, 252, 130, 131, 105, 104, 244, 245, 236, 237, 173, 172, 181, 180, 222, 223, 157, 156, 47, 46, 83, 82, 30, 31, 202, 203, 139, 138, 94, 95, 110, 111, 224, 225, 109, 108, 221, 220, 27, 26, 88, 89, 124, 125, 168, 169, 195, 194, 76, 77, 155, 154, 188, 189, 79, 78, 164, 165, 114, 115, 48, 49, 91, 90, 66, 67, 103, 102, 232, 233, 226, 227, 158, 159, 19, 18, 80, 81, 96, 97, 120, 121, 57, 56, 33, 32, 228, 229, 166, 167, 216, 217, 254, 255, 61, 60, 127, 126, 205, 204, 212, 213, 133, 132, 198, 199, 184, 185, 9, 8, 174, 175, 123, 122, 246, 247, 238, 239, 29, 28, 200, 201, 68, 69, 93, 92, 250, 251, 135, 134, 248, 249, 118, 119, 234, 235, 62, 63, 140, 141, 2, 3, 193, 192, 43, 42, 85, 84, 218, 219]
theorem permutation66 : table66.Nodup ∧ table66.all (fun a => a < 256) = true ∧ table66.length = 256 := by decide
theorem chunk66_0 : chunk 66 0 = [0, 1, 25, 24, 240, 241, 178, 179, 21, 20, 51, 50, 41, 40, 107, 106] := by decide
theorem chunk66_1 : chunk 66 1 = [59, 58, 35, 34, 99, 98, 182, 183, 117, 116, 196, 197, 72, 73, 11, 10] := by decide
theorem chunk66_2 : chunk 66 2 = [53, 52, 187, 186, 55, 54, 74, 75, 137, 136, 144, 145, 208, 209, 5, 4] := by decide
theorem chunk66_3 : chunk 66 3 = [152, 153, 23, 22, 12, 13, 230, 231, 65, 64, 207, 206, 39, 38, 243, 242] := by decide
theorem chunk66_4 : chunk 66 4 = [160, 161, 16, 17, 163, 162, 45, 44, 70, 71, 147, 146, 211, 210, 7, 6] := by decide
theorem chunk66_5 : chunk 66 5 = [86, 87, 113, 112, 14, 15, 129, 128, 177, 176, 101, 100, 214, 215, 149, 148] := by decide
theorem chunk66_6 : chunk 66 6 = [170, 171, 37, 36, 150, 151, 143, 142, 191, 190, 253, 252, 130, 131, 105, 104] := by decide
theorem chunk66_7 : chunk 66 7 = [244, 245, 236, 237, 173, 172, 181, 180, 222, 223, 157, 156, 47, 46, 83, 82] := by decide
theorem chunk66_8 : chunk 66 8 = [30, 31, 202, 203, 139, 138, 94, 95, 110, 111, 224, 225, 109, 108, 221, 220] := by decide
theorem chunk66_9 : chunk 66 9 = [27, 26, 88, 89, 124, 125, 168, 169, 195, 194, 76, 77, 155, 154, 188, 189] := by decide
theorem chunk66_10 : chunk 66 10 = [79, 78, 164, 165, 114, 115, 48, 49, 91, 90, 66, 67, 103, 102, 232, 233] := by decide
theorem chunk66_11 : chunk 66 11 = [226, 227, 158, 159, 19, 18, 80, 81, 96, 97, 120, 121, 57, 56, 33, 32] := by decide
theorem chunk66_12 : chunk 66 12 = [228, 229, 166, 167, 216, 217, 254, 255, 61, 60, 127, 126, 205, 204, 212, 213] := by decide
theorem chunk66_13 : chunk 66 13 = [133, 132, 198, 199, 184, 185, 9, 8, 174, 175, 123, 122, 246, 247, 238, 239] := by decide
theorem chunk66_14 : chunk 66 14 = [29, 28, 200, 201, 68, 69, 93, 92, 250, 251, 135, 134, 248, 249, 118, 119] := by decide
theorem chunk66_15 : chunk 66 15 = [234, 235, 62, 63, 140, 141, 2, 3, 193, 192, 43, 42, 85, 84, 218, 219] := by decide
def table67 : List Nat := [0, 1, 96, 89, 75, 172, 103, 137, 27, 26, 173, 31, 60, 52, 107, 106, 25, 134, 35, 34, 94, 128, 149, 51, 206, 69, 87, 174, 72, 73, 99, 221, 190, 142, 187, 186, 198, 176, 67, 148, 158, 165, 123, 197, 208, 209, 177, 250, 152, 153, 214, 157, 147, 64, 233, 232, 32, 3, 220, 13, 144, 4, 243, 242, 244, 245, 127, 102, 135, 228, 45, 44, 70, 71, 234, 11, 212, 154, 108, 109, 246, 182, 140, 191, 14, 15, 199, 36, 175, 95, 101, 100, 43, 42, 247, 227, 104, 116, 217, 216, 150, 151, 59, 61, 110, 88, 253, 252, 126, 40, 200, 178, 68, 188, 189, 235, 159, 30, 181, 180, 222, 223, 129, 21, 215, 114, 179, 12, 86, 241, 79, 237, 139, 138, 39, 196, 24, 41, 224, 225, 65, 105, 170, 236, 10, 93, 231, 111, 218, 146, 168, 169, 195, 194, 171, 8, 122, 226, 164, 17, 193, 185, 56, 33, 163, 97, 48, 49, 91, 90, 57, 254, 184, 131, 98, 80, 213, 240, 203, 202, 19, 18, 117, 92, 143, 46, 120, 121, 83, 82, 192, 160, 58, 249, 166, 167, 219, 9, 211, 74, 53, 20, 162, 113, 205, 204, 6, 155, 133, 132, 230, 22, 141, 2, 156, 38, 251, 210, 255, 66, 161, 183, 238, 239, 29, 28, 124, 81, 125, 78, 23, 5, 50, 145, 37, 229, 115, 47, 118, 119, 77, 201, 62, 63, 130, 248, 112, 16, 7, 136, 76, 55, 85, 84, 54, 207]
theorem permutation67 : table67.Nodup ∧ table67.all (fun a => a < 256) = true ∧ table67.length = 256 := by decide
theorem chunk67_0 : chunk 67 0 = [0, 1, 96, 89, 75, 172, 103, 137, 27, 26, 173, 31, 60, 52, 107, 106] := by decide
theorem chunk67_1 : chunk 67 1 = [25, 134, 35, 34, 94, 128, 149, 51, 206, 69, 87, 174, 72, 73, 99, 221] := by decide
theorem chunk67_2 : chunk 67 2 = [190, 142, 187, 186, 198, 176, 67, 148, 158, 165, 123, 197, 208, 209, 177, 250] := by decide
theorem chunk67_3 : chunk 67 3 = [152, 153, 214, 157, 147, 64, 233, 232, 32, 3, 220, 13, 144, 4, 243, 242] := by decide
theorem chunk67_4 : chunk 67 4 = [244, 245, 127, 102, 135, 228, 45, 44, 70, 71, 234, 11, 212, 154, 108, 109] := by decide
theorem chunk67_5 : chunk 67 5 = [246, 182, 140, 191, 14, 15, 199, 36, 175, 95, 101, 100, 43, 42, 247, 227] := by decide
theorem chunk67_6 : chunk 67 6 = [104, 116, 217, 216, 150, 151, 59, 61, 110, 88, 253, 252, 126, 40, 200, 178] := by decide
theorem chunk67_7 : chunk 67 7 = [68, 188, 189, 235, 159, 30, 181, 180, 222, 223, 129, 21, 215, 114, 179, 12] := by decide
theorem chunk67_8 : chunk 67 8 = [86, 241, 79, 237, 139, 138, 39, 196, 24, 41, 224, 225, 65, 105, 170, 236] := by decide
theorem chunk67_9 : chunk 67 9 = [10, 93, 231, 111, 218, 146, 168, 169, 195, 194, 171, 8, 122, 226, 164, 17] := by decide
theorem chunk67_10 : chunk 67 10 = [193, 185, 56, 33, 163, 97, 48, 49, 91, 90, 57, 254, 184, 131, 98, 80] := by decide
theorem chunk67_11 : chunk 67 11 = [213, 240, 203, 202, 19, 18, 117, 92, 143, 46, 120, 121, 83, 82, 192, 160] := by decide
theorem chunk67_12 : chunk 67 12 = [58, 249, 166, 167, 219, 9, 211, 74, 53, 20, 162, 113, 205, 204, 6, 155] := by decide
theorem chunk67_13 : chunk 67 13 = [133, 132, 230, 22, 141, 2, 156, 38, 251, 210, 255, 66, 161, 183, 238, 239] := by decide
theorem chunk67_14 : chunk 67 14 = [29, 28, 124, 81, 125, 78, 23, 5, 50, 145, 37, 229, 115, 47, 118, 119] := by decide
theorem chunk67_15 : chunk 67 15 = [77, 201, 62, 63, 130, 248, 112, 16, 7, 136, 76, 55, 85, 84, 54, 207] := by decide
def table68 : List Nat := [0, 1, 135, 134, 212, 213, 192, 193, 221, 220, 203, 202, 27, 26, 85, 84, 60, 61, 120, 121, 157, 156, 158, 159, 115, 114, 218, 219, 45, 44, 8, 9, 231, 230, 223, 222, 128, 129, 172, 173, 140, 141, 11, 10, 138, 139, 210, 211, 167, 166, 174, 175, 188, 189, 117, 116, 164, 165, 110, 111, 51, 50, 242, 243, 125, 124, 41, 40, 216, 217, 132, 133, 209, 208, 182, 183, 108, 109, 200, 201, 244, 245, 68, 69, 252, 253, 144, 145, 86, 87, 169, 168, 171, 170, 67, 66, 53, 52, 206, 207, 91, 90, 47, 46, 232, 233, 14, 15, 237, 236, 79, 78, 95, 94, 178, 179, 149, 148, 35, 34, 118, 119, 250, 251, 58, 59, 38, 39, 161, 160, 5, 4, 28, 29, 123, 122, 21, 20, 73, 72, 176, 177, 228, 229, 102, 103, 142, 143, 155, 154, 100, 101, 49, 48, 93, 92, 57, 56, 137, 136, 32, 33, 130, 131, 37, 36, 195, 194, 150, 151, 226, 227, 248, 249, 3, 2, 247, 246, 235, 234, 187, 186, 55, 54, 88, 89, 238, 239, 146, 147, 127, 126, 214, 215, 152, 153, 16, 17, 6, 7, 25, 24, 13, 12, 205, 204, 74, 75, 224, 225, 197, 196, 190, 191, 23, 22, 80, 81, 83, 82, 241, 240, 181, 180, 71, 70, 31, 30, 65, 64, 198, 199, 77, 76, 97, 96, 42, 43, 18, 19, 254, 255, 63, 62, 105, 104, 163, 162, 113, 112, 184, 185, 106, 107, 99, 98]
theorem permutation68 : table68.Nodup ∧ table68.all (fun a => a < 256) = true ∧ table68.length = 256 := by decide
theorem chunk68_0 : chunk 68 0 = [0, 1, 135, 134, 212, 213, 192, 193, 221, 220, 203, 202, 27, 26, 85, 84] := by decide
theorem chunk68_1 : chunk 68 1 = [60, 61, 120, 121, 157, 156, 158, 159, 115, 114, 218, 219, 45, 44, 8, 9] := by decide
theorem chunk68_2 : chunk 68 2 = [231, 230, 223, 222, 128, 129, 172, 173, 140, 141, 11, 10, 138, 139, 210, 211] := by decide
theorem chunk68_3 : chunk 68 3 = [167, 166, 174, 175, 188, 189, 117, 116, 164, 165, 110, 111, 51, 50, 242, 243] := by decide
theorem chunk68_4 : chunk 68 4 = [125, 124, 41, 40, 216, 217, 132, 133, 209, 208, 182, 183, 108, 109, 200, 201] := by decide
theorem chunk68_5 : chunk 68 5 = [244, 245, 68, 69, 252, 253, 144, 145, 86, 87, 169, 168, 171, 170, 67, 66] := by decide
theorem chunk68_6 : chunk 68 6 = [53, 52, 206, 207, 91, 90, 47, 46, 232, 233, 14, 15, 237, 236, 79, 78] := by decide
theorem chunk68_7 : chunk 68 7 = [95, 94, 178, 179, 149, 148, 35, 34, 118, 119, 250, 251, 58, 59, 38, 39] := by decide
theorem chunk68_8 : chunk 68 8 = [161, 160, 5, 4, 28, 29, 123, 122, 21, 20, 73, 72, 176, 177, 228, 229] := by decide
theorem chunk68_9 : chunk 68 9 = [102, 103, 142, 143, 155, 154, 100, 101, 49, 48, 93, 92, 57, 56, 137, 136] := by decide
theorem chunk68_10 : chunk 68 10 = [32, 33, 130, 131, 37, 36, 195, 194, 150, 151, 226, 227, 248, 249, 3, 2] := by decide
theorem chunk68_11 : chunk 68 11 = [247, 246, 235, 234, 187, 186, 55, 54, 88, 89, 238, 239, 146, 147, 127, 126] := by decide
theorem chunk68_12 : chunk 68 12 = [214, 215, 152, 153, 16, 17, 6, 7, 25, 24, 13, 12, 205, 204, 74, 75] := by decide
theorem chunk68_13 : chunk 68 13 = [224, 225, 197, 196, 190, 191, 23, 22, 80, 81, 83, 82, 241, 240, 181, 180] := by decide
theorem chunk68_14 : chunk 68 14 = [71, 70, 31, 30, 65, 64, 198, 199, 77, 76, 97, 96, 42, 43, 18, 19] := by decide
theorem chunk68_15 : chunk 68 15 = [254, 255, 63, 62, 105, 104, 163, 162, 113, 112, 184, 185, 106, 107, 99, 98] := by decide

theorem collision67_5 : 5 < 31 ∧ 31 < 4^5 ∧
  originalG 67 5 1153 5 = 893 ∧ originalG 67 5 1153 31 = 893 := by decide

theorem collision67_7 : 106 < 108 ∧ 108 < 4^7 ∧
  originalG 67 7 16897 106 = 14004 ∧ originalG 67 7 16897 108 = 14004 := by decide

theorem collision67_8 : 22 < 414 ∧ 414 < 4^8 ∧
  originalG 67 8 108545 22 = 34360 ∧ originalG 67 8 108545 414 = 34360 := by decide

theorem collision68_6 : 93 < 102 ∧ 102 < 4^6 ∧
  originalG 68 6 4609 93 = 1688 ∧ originalG 68 6 4609 102 = 1688 := by decide

theorem collision68_8 : 134 < 224 ∧ 224 < 4^8 ∧
  originalG 68 8 108545 134 = 4616 ∧ originalG 68 8 108545 224 = 4616 := by decide

#print axioms moduli
#print axioms permutation66
#print axioms permutation67
#print axioms permutation68
#print axioms chunk66_0
#print axioms chunk66_1
#print axioms chunk66_2
#print axioms chunk66_3
#print axioms chunk66_4
#print axioms chunk66_5
#print axioms chunk66_6
#print axioms chunk66_7
#print axioms chunk66_8
#print axioms chunk66_9
#print axioms chunk66_10
#print axioms chunk66_11
#print axioms chunk66_12
#print axioms chunk66_13
#print axioms chunk66_14
#print axioms chunk66_15
#print axioms chunk67_0
#print axioms chunk67_1
#print axioms chunk67_2
#print axioms chunk67_3
#print axioms chunk67_4
#print axioms chunk67_5
#print axioms chunk67_6
#print axioms chunk67_7
#print axioms chunk67_8
#print axioms chunk67_9
#print axioms chunk67_10
#print axioms chunk67_11
#print axioms chunk67_12
#print axioms chunk67_13
#print axioms chunk67_14
#print axioms chunk67_15
#print axioms chunk68_0
#print axioms chunk68_1
#print axioms chunk68_2
#print axioms chunk68_3
#print axioms chunk68_4
#print axioms chunk68_5
#print axioms chunk68_6
#print axioms chunk68_7
#print axioms chunk68_8
#print axioms chunk68_9
#print axioms chunk68_10
#print axioms chunk68_11
#print axioms chunk68_12
#print axioms chunk68_13
#print axioms chunk68_14
#print axioms chunk68_15
#print axioms collision67_5
#print axioms collision67_7
#print axioms collision67_8
#print axioms collision68_6
#print axioms collision68_8
end Q6678Direct9
