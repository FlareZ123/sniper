import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace QuadraticDirections49

theorem residue (s hole total inside : Nat) (hh : hole ≤ 1)
    (hp : 3*s+hole ≤ total) (hc : total = (total - (3*s+hole)) + 4*inside) :
    s % 4 = hole := by omega

theorem residueObstruction (s hole total inside : Nat) (hh : hole ≤ 1)
    (hp : 3*s+hole ≤ total) (hc : total = (total - (3*s+hole)) + 4*inside) :
    ¬ 2 ≤ s % 4 := by
  have h := residue s hole total inside hh hp hc
  omega

def xtime (x : Nat) : Nat := if x.testBit 7 then (2*x) ^^^ 285 else 2*x

def mul (a b : Nat) : Nat := Id.run do
  let mut x := a
  let mut r := 0
  for i in List.range 8 do
    if b.testBit i then r := r ^^^ x
    x := xtime x
  return r

def frob (a j : Nat) : Nat := (List.range (2*j)).foldl (fun x _ => mul x x) a

def tr (a : Nat) : Nat := a ^^^ frob a 1 ^^^ frob a 2 ^^^ frob a 3

def eq (i j eta z t : Nat) : Nat := mul z t ^^^ mul (mul eta (frob z i)) (frob t j)

def wpts : List Nat := [1,6,7,10,11,12,13,18,19,20,21,25,30,67,68,73,78,81,86,91,92]

def checkSing (i j eta z t : Nat) : Bool :=
  z != 0 && t != 0 && z < 256 && t < 256 && tr z == 0 && eq i j eta z t == 0

def checkDirs (i j eta h : Nat) (ts : List Nat) : Bool :=
  h != 0 && h < 256 && ts.length == wpts.length &&
  (wpts.zip ts).all (fun (z,t) => t != 0 && t < 256 && eq i j eta z t == 1) &&
  2 ≤ ((ts.filter (fun t => tr (mul h t) == 0)).length % 4)

def expCycle : List Nat := ((List.range 254).foldl (fun l _ => xtime l.head! :: l) [1]).reverse

theorem primitive : expCycle.length = 255 ∧ expCycle.eraseDups.length = 255 ∧
  expCycle.all (fun a => a != 0 && a < 256) = true ∧ xtime expCycle.getLast! = 1 ∧
  expCycle.take 15 = [1,2,4,8,16,32,64,128,29,58,116,232,205,135,19] ∧
  mul 214 214 = 215 ∧ mul 214 215 = 1 := by decide

theorem wpts_check : wpts.length = 21 ∧ wpts.eraseDups.length = 21 ∧
  wpts.all (fun z => z != 0 && z < 256 && tr z == 0 && z < mul z 214 && z < mul z 215) = true := by decide
theorem cert_1_2_0 : checkSing 1 2 1 1 1 = true := by decide
theorem cert_1_2_1 : checkDirs 1 2 2 1 [121, 157, 185, 109, 66, 143, 176, 182, 210, 135, 238, 142, 243, 30, 21, 217, 25, 3, 214, 22, 9] = true := by decide
theorem cert_1_2_2 : checkDirs 1 2 4 1 [229, 194, 224, 25, 195, 254, 6, 109, 33, 95, 59, 110, 169, 1, 232, 178, 141, 122, 234, 52, 71] = true := by decide
theorem cert_1_2_3 : checkSing 1 2 8 13 28 = true := by decide
theorem cert_1_2_4 : checkDirs 1 2 16 1 [187, 215, 52, 91, 18, 44, 133, 64, 204, 218, 170, 232, 39, 23, 92, 38, 130, 20, 173, 63, 237] = true := by decide
theorem cert_1_2_5 : checkDirs 1 2 32 2 [9, 48, 119, 29, 186, 96, 5, 205, 151, 195, 86, 132, 69, 109, 253, 2, 84, 120, 161, 80, 247] = true := by decide
theorem cert_1_2_6 : checkSing 1 2 64 7 7 = true := by decide
theorem cert_1_2_7 : checkDirs 1 2 128 1 [249, 217, 45, 28, 59, 57, 38, 50, 179, 20, 39, 221, 211, 133, 183, 16, 180, 145, 186, 121, 37] = true := by decide
theorem cert_1_2_8 : checkDirs 1 2 29 1 [63, 246, 107, 208, 249, 35, 135, 160, 131, 214, 121, 205, 87, 240, 149, 97, 219, 2, 124, 164, 234] = true := by decide
theorem cert_1_2_9 : checkSing 1 2 58 12 7 = true := by decide
theorem cert_1_2_10 : checkDirs 1 2 116 4 [65, 49, 120, 48, 248, 196, 219, 77, 201, 105, 177, 143, 88, 178, 76, 220, 15, 17, 127, 151, 3] = true := by decide
theorem cert_1_2_11 : checkDirs 1 2 232 2 [212, 19, 79, 76, 154, 21, 159, 158, 163, 148, 223, 183, 6, 31, 104, 184, 29, 53, 170, 174, 127] = true := by decide
theorem cert_1_2_12 : checkSing 1 2 205 6 7 = true := by decide
theorem cert_1_2_13 : checkDirs 1 2 135 3 [173, 60, 208, 108, 116, 192, 85, 38, 230, 184, 214, 34, 57, 232, 83, 8, 151, 103, 70, 149, 81] = true := by decide
theorem cert_1_2_14 : checkDirs 1 2 19 1 [246, 179, 123, 114, 51, 97, 13, 33, 107, 130, 37, 109, 230, 14, 77, 198, 245, 96, 182, 176, 146] = true := by decide
theorem cert_1_3_0 : checkSing 1 3 1 1 1 = true := by decide
theorem cert_1_3_1 : checkDirs 1 3 2 1 [13, 107, 113, 40, 118, 160, 17, 129, 168, 18, 115, 231, 98, 167, 4, 105, 94, 49, 214, 21, 134] = true := by decide
theorem cert_1_3_2 : checkDirs 1 3 4 1 [81, 94, 199, 213, 36, 161, 25, 100, 141, 252, 165, 18, 130, 1, 52, 189, 241, 28, 56, 31, 191] = true := by decide
theorem cert_2_1_0 : checkSing 2 1 1 1 1 = true := by decide
theorem cert_2_1_1 : checkDirs 2 1 2 1 [140, 74, 125, 48, 228, 57, 186, 146, 63, 164, 68, 78, 67, 138, 130, 232, 212, 145, 70, 27, 177] = true := by decide
theorem cert_2_1_2 : checkDirs 2 1 4 1 [67, 13, 191, 144, 126, 221, 119, 33, 228, 137, 245, 10, 230, 49, 105, 200, 238, 62, 104, 127, 153] = true := by decide
theorem cert_2_3_0 : checkSing 2 3 1 1 1 = true := by decide
theorem cert_2_3_1 : checkDirs 2 3 2 1 [13, 65, 227, 205, 248, 211, 161, 146, 222, 223, 68, 78, 194, 254, 111, 110, 53, 142, 61, 225, 197] = true := by decide
theorem cert_2_3_2 : checkDirs 2 3 4 1 [81, 163, 162, 41, 99, 221, 150, 54, 182, 204, 175, 10, 187, 192, 143, 218, 74, 102, 112, 209, 153] = true := by decide
theorem cert_3_1_0 : checkSing 3 1 1 1 1 = true := by decide
theorem cert_3_1_1 : checkDirs 3 1 2 1 [140, 232, 65, 71, 97, 80, 1, 20, 195, 216, 91, 104, 211, 227, 112, 242, 38, 23, 44, 199, 204] = true := by decide
theorem cert_3_1_2 : checkDirs 3 1 4 1 [67, 205, 128, 35, 124, 149, 131, 25, 170, 234, 204, 13, 254, 160, 216, 198, 95, 1, 2, 229, 249] = true := by decide
theorem cert_3_2_0 : checkSing 3 2 1 1 1 = true := by decide
theorem cert_3_2_1 : checkDirs 3 2 2 1 [121, 23, 37, 109, 66, 160, 1, 5, 97, 168, 100, 41, 231, 185, 21, 207, 25, 159, 212, 47, 29] = true := by decide
theorem cert_3_2_2 : checkDirs 3 2 4 1 [229, 156, 155, 25, 195, 169, 39, 100, 40, 8, 101, 17, 219, 126, 232, 191, 141, 1, 194, 110, 53] = true := by decide
theorem cert_3_2_3 : checkSing 3 2 8 13 21 = true := by decide
theorem cert_3_2_4 : checkDirs 3 2 16 1 [187, 54, 65, 91, 18, 168, 64, 17, 157, 94, 75, 169, 214, 86, 92, 134, 130, 97, 57, 27, 28] = true := by decide
theorem cert_3_2_5 : checkDirs 3 2 32 6 [9, 146, 189, 29, 186, 138, 88, 216, 130, 41, 244, 249, 112, 16, 253, 128, 84, 178, 233, 56, 194] = true := by decide
theorem cert_3_2_6 : checkSing 3 2 64 7 2 = true := by decide
theorem cert_3_2_7 : checkDirs 3 2 128 1 [249, 63, 68, 28, 59, 95, 253, 178, 51, 114, 193, 224, 58, 184, 183, 196, 180, 248, 225, 203, 204] = true := by decide
theorem cert_3_2_8 : checkDirs 3 2 29 1 [63, 67, 164, 208, 249, 136, 132, 199, 228, 125, 204, 28, 155, 33, 149, 215, 219, 205, 24, 185, 38] = true := by decide
theorem cert_3_2_9 : checkSing 3 2 58 12 21 = true := by decide
theorem cert_3_2_10 : checkDirs 3 2 116 3 [65, 171, 249, 48, 248, 167, 53, 90, 222, 10, 43, 131, 173, 190, 76, 164, 15, 144, 134, 140, 246] = true := by decide
theorem cert_3_2_11 : checkDirs 3 2 232 3 [212, 20, 160, 76, 154, 204, 89, 168, 149, 77, 216, 153, 30, 49, 104, 80, 29, 218, 90, 159, 103] = true := by decide
theorem cert_3_2_12 : checkSing 3 2 205 6 6 = true := by decide
theorem cert_3_2_13 : checkDirs 3 2 135 2 [173, 248, 43, 108, 116, 91, 41, 58, 250, 35, 18, 134, 190, 76, 83, 176, 151, 156, 38, 182, 214] = true := by decide
theorem cert_3_2_14 : checkDirs 3 2 19 1 [246, 75, 253, 114, 51, 223, 160, 242, 184, 60, 221, 126, 222, 29, 77, 45, 245, 230, 200, 229, 170] = true := by decide

#print axioms residue
#print axioms residueObstruction
#print axioms primitive
#print axioms wpts_check
#print axioms cert_1_2_1
#print axioms cert_3_2_14
end QuadraticDirections49
