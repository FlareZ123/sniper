import Std
namespace MSTDWitness2
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def sumCount (a : List Int) : Nat := ((a.flatMap fun x => a.map fun y => x+y).eraseDups).length
def diffCount (a : List Int) : Nat := ((a.flatMap fun x => a.map fun y => x-y).eraseDups).length
def dia (a : List Int) : Int := a.getLastD 0
def refl (a : List Int) : List Int := a.reverse.map (fun x => dia a - x)
def primitive (a : List Int) : Bool := a.foldl (fun g x => Nat.gcd g x.natAbs) 0 == 1
def good (k : Nat) (a : List Int) : Bool :=
  a.length == k && a.head? == some 0 && a.Pairwise (· < ·) && primitive a &&
  decide (a < refl a) && sumCount a == diffCount a + 1

def classes9 : List (List Int) := [
  [0, 1, 2, 4, 5, 9, 12, 13, 14],
  [0, 1, 2, 4, 7, 8, 12, 14, 15],
  [0, 2, 3, 4, 7, 9, 13, 14, 16],
  [0, 2, 3, 4, 7, 11, 12, 14, 16],
  [0, 2, 3, 4, 7, 11, 15, 16, 18],
  [0, 2, 4, 8, 9, 10, 15, 17, 19],
  [0, 4, 6, 7, 8, 14, 15, 17, 21],
  [0, 5, 6, 9, 10, 13, 16, 17, 22],
  [0, 4, 6, 8, 11, 14, 19, 21, 25]]
theorem good9_0 : good 9 [0, 1, 2, 4, 5, 9, 12, 13, 14] = true := by decide
theorem good9_1 : good 9 [0, 1, 2, 4, 7, 8, 12, 14, 15] = true := by decide
theorem good9_2 : good 9 [0, 2, 3, 4, 7, 9, 13, 14, 16] = true := by decide
theorem good9_3 : good 9 [0, 2, 3, 4, 7, 11, 12, 14, 16] = true := by decide
theorem good9_4 : good 9 [0, 2, 3, 4, 7, 11, 15, 16, 18] = true := by decide
theorem good9_5 : good 9 [0, 2, 4, 8, 9, 10, 15, 17, 19] = true := by decide
theorem good9_6 : good 9 [0, 4, 6, 7, 8, 14, 15, 17, 21] = true := by decide
theorem good9_7 : good 9 [0, 5, 6, 9, 10, 13, 16, 17, 22] = true := by decide
theorem good9_8 : good 9 [0, 4, 6, 8, 11, 14, 19, 21, 25] = true := by decide
theorem witness9 : classes9.all (good 9) = true := by simp [classes9, good9_0, good9_1, good9_2, good9_3, good9_4, good9_5, good9_6, good9_7, good9_8]
 theorem distinct9 : classes9.eraseDups.length = 9 ∧ classes9.length = 9 := by decide
 theorem diameter9 : classes9.map dia = [14, 15, 16, 16, 18, 19, 21, 22, 25] := by decide

def classes10 : List (List Int) := [
  [0, 1, 2, 3, 6, 11, 12, 14, 15, 16],
  [0, 1, 2, 4, 5, 9, 12, 13, 14, 16],
  [0, 1, 2, 4, 7, 8, 9, 13, 15, 16],
  [0, 1, 2, 5, 7, 8, 9, 13, 14, 16],
  [0, 1, 3, 4, 5, 8, 12, 13, 15, 16],
  [0, 1, 2, 4, 5, 9, 12, 14, 16, 17],
  [0, 1, 2, 4, 7, 11, 13, 14, 16, 17],
  [0, 1, 2, 4, 9, 12, 13, 14, 16, 17],
  [0, 1, 2, 5, 7, 11, 12, 14, 16, 17],
  [0, 1, 2, 4, 5, 9, 13, 16, 17, 18],
  [0, 1, 2, 4, 7, 11, 13, 16, 17, 18],
  [0, 1, 2, 5, 8, 10, 14, 15, 17, 18],
  [0, 1, 3, 7, 8, 11, 13, 14, 15, 18],
  [0, 2, 3, 4, 5, 9, 14, 15, 16, 18],
  [0, 2, 3, 4, 7, 9, 11, 15, 16, 18],
  [0, 1, 2, 5, 9, 11, 15, 16, 18, 19],
  [0, 2, 3, 4, 8, 13, 14, 16, 17, 19],
  [0, 2, 3, 4, 9, 10, 12, 16, 17, 19],
  [0, 2, 3, 7, 9, 12, 13, 14, 16, 19],
  [0, 1, 2, 7, 8, 10, 13, 18, 19, 20],
  [0, 2, 3, 4, 7, 11, 15, 16, 18, 20],
  [0, 2, 4, 5, 6, 9, 15, 16, 18, 20],
  [0, 3, 4, 5, 7, 10, 14, 16, 17, 21],
  [0, 1, 2, 7, 10, 12, 13, 15, 21, 22],
  [0, 1, 4, 8, 9, 11, 13, 18, 21, 22],
  [0, 2, 3, 4, 7, 11, 15, 19, 20, 22],
  [0, 2, 4, 5, 6, 11, 17, 18, 20, 22],
  [0, 3, 4, 5, 6, 11, 17, 18, 19, 22],
  [0, 3, 6, 7, 10, 11, 15, 16, 19, 22],
  [0, 4, 6, 7, 8, 10, 16, 17, 19, 23],
  [0, 2, 5, 10, 11, 12, 13, 19, 22, 24],
  [0, 2, 7, 10, 11, 12, 14, 15, 22, 24],
  [0, 3, 5, 10, 11, 12, 13, 19, 21, 24],
  [0, 1, 6, 9, 12, 13, 17, 20, 25, 26],
  [0, 4, 7, 8, 12, 13, 18, 19, 22, 26],
  [0, 5, 6, 9, 10, 14, 17, 20, 21, 26],
  [0, 5, 6, 9, 12, 13, 17, 20, 21, 26],
  [0, 3, 6, 12, 13, 14, 15, 22, 25, 28],
  [0, 4, 5, 10, 11, 14, 17, 23, 24, 28],
  [0, 6, 7, 9, 12, 14, 19, 21, 22, 28],
  [0, 4, 6, 7, 8, 15, 23, 24, 26, 30],
  [0, 6, 7, 10, 14, 15, 20, 23, 24, 30],
  [0, 3, 7, 14, 16, 17, 18, 27, 31, 34],
  [0, 4, 7, 14, 16, 17, 18, 27, 30, 34]]
theorem good10_0 : good 10 [0, 1, 2, 3, 6, 11, 12, 14, 15, 16] = true := by decide
theorem good10_1 : good 10 [0, 1, 2, 4, 5, 9, 12, 13, 14, 16] = true := by decide
theorem good10_2 : good 10 [0, 1, 2, 4, 7, 8, 9, 13, 15, 16] = true := by decide
theorem good10_3 : good 10 [0, 1, 2, 5, 7, 8, 9, 13, 14, 16] = true := by decide
theorem good10_4 : good 10 [0, 1, 3, 4, 5, 8, 12, 13, 15, 16] = true := by decide
theorem good10_5 : good 10 [0, 1, 2, 4, 5, 9, 12, 14, 16, 17] = true := by decide
theorem good10_6 : good 10 [0, 1, 2, 4, 7, 11, 13, 14, 16, 17] = true := by decide
theorem good10_7 : good 10 [0, 1, 2, 4, 9, 12, 13, 14, 16, 17] = true := by decide
theorem good10_8 : good 10 [0, 1, 2, 5, 7, 11, 12, 14, 16, 17] = true := by decide
theorem good10_9 : good 10 [0, 1, 2, 4, 5, 9, 13, 16, 17, 18] = true := by decide
theorem good10_10 : good 10 [0, 1, 2, 4, 7, 11, 13, 16, 17, 18] = true := by decide
theorem good10_11 : good 10 [0, 1, 2, 5, 8, 10, 14, 15, 17, 18] = true := by decide
theorem good10_12 : good 10 [0, 1, 3, 7, 8, 11, 13, 14, 15, 18] = true := by decide
theorem good10_13 : good 10 [0, 2, 3, 4, 5, 9, 14, 15, 16, 18] = true := by decide
theorem good10_14 : good 10 [0, 2, 3, 4, 7, 9, 11, 15, 16, 18] = true := by decide
theorem good10_15 : good 10 [0, 1, 2, 5, 9, 11, 15, 16, 18, 19] = true := by decide
theorem good10_16 : good 10 [0, 2, 3, 4, 8, 13, 14, 16, 17, 19] = true := by decide
theorem good10_17 : good 10 [0, 2, 3, 4, 9, 10, 12, 16, 17, 19] = true := by decide
theorem good10_18 : good 10 [0, 2, 3, 7, 9, 12, 13, 14, 16, 19] = true := by decide
theorem good10_19 : good 10 [0, 1, 2, 7, 8, 10, 13, 18, 19, 20] = true := by decide
theorem good10_20 : good 10 [0, 2, 3, 4, 7, 11, 15, 16, 18, 20] = true := by decide
theorem good10_21 : good 10 [0, 2, 4, 5, 6, 9, 15, 16, 18, 20] = true := by decide
theorem good10_22 : good 10 [0, 3, 4, 5, 7, 10, 14, 16, 17, 21] = true := by decide
theorem good10_23 : good 10 [0, 1, 2, 7, 10, 12, 13, 15, 21, 22] = true := by decide
theorem good10_24 : good 10 [0, 1, 4, 8, 9, 11, 13, 18, 21, 22] = true := by decide
theorem good10_25 : good 10 [0, 2, 3, 4, 7, 11, 15, 19, 20, 22] = true := by decide
theorem good10_26 : good 10 [0, 2, 4, 5, 6, 11, 17, 18, 20, 22] = true := by decide
theorem good10_27 : good 10 [0, 3, 4, 5, 6, 11, 17, 18, 19, 22] = true := by decide
theorem good10_28 : good 10 [0, 3, 6, 7, 10, 11, 15, 16, 19, 22] = true := by decide
theorem good10_29 : good 10 [0, 4, 6, 7, 8, 10, 16, 17, 19, 23] = true := by decide
theorem good10_30 : good 10 [0, 2, 5, 10, 11, 12, 13, 19, 22, 24] = true := by decide
theorem good10_31 : good 10 [0, 2, 7, 10, 11, 12, 14, 15, 22, 24] = true := by decide
theorem good10_32 : good 10 [0, 3, 5, 10, 11, 12, 13, 19, 21, 24] = true := by decide
theorem good10_33 : good 10 [0, 1, 6, 9, 12, 13, 17, 20, 25, 26] = true := by decide
theorem good10_34 : good 10 [0, 4, 7, 8, 12, 13, 18, 19, 22, 26] = true := by decide
theorem good10_35 : good 10 [0, 5, 6, 9, 10, 14, 17, 20, 21, 26] = true := by decide
theorem good10_36 : good 10 [0, 5, 6, 9, 12, 13, 17, 20, 21, 26] = true := by decide
theorem good10_37 : good 10 [0, 3, 6, 12, 13, 14, 15, 22, 25, 28] = true := by decide
theorem good10_38 : good 10 [0, 4, 5, 10, 11, 14, 17, 23, 24, 28] = true := by decide
theorem good10_39 : good 10 [0, 6, 7, 9, 12, 14, 19, 21, 22, 28] = true := by decide
theorem good10_40 : good 10 [0, 4, 6, 7, 8, 15, 23, 24, 26, 30] = true := by decide
theorem good10_41 : good 10 [0, 6, 7, 10, 14, 15, 20, 23, 24, 30] = true := by decide
theorem good10_42 : good 10 [0, 3, 7, 14, 16, 17, 18, 27, 31, 34] = true := by decide
theorem good10_43 : good 10 [0, 4, 7, 14, 16, 17, 18, 27, 30, 34] = true := by decide
theorem witness10 : classes10.all (good 10) = true := by simp [classes10, good10_0, good10_1, good10_2, good10_3, good10_4, good10_5, good10_6, good10_7, good10_8, good10_9, good10_10, good10_11, good10_12, good10_13, good10_14, good10_15, good10_16, good10_17, good10_18, good10_19, good10_20, good10_21, good10_22, good10_23, good10_24, good10_25, good10_26, good10_27, good10_28, good10_29, good10_30, good10_31, good10_32, good10_33, good10_34, good10_35, good10_36, good10_37, good10_38, good10_39, good10_40, good10_41, good10_42, good10_43]
 theorem distinct10 : classes10.eraseDups.length = 44 ∧ classes10.length = 44 := by decide
 theorem diameter10 : classes10.map dia = [16, 16, 16, 16, 16, 17, 17, 17, 17, 18, 18, 18, 18, 18, 18, 19, 19, 19, 19, 20, 20, 20, 21, 22, 22, 22, 22, 22, 22, 23, 24, 24, 24, 26, 26, 26, 26, 28, 28, 28, 30, 30, 34, 34] := by decide

-- A106's explicit two-dimensional eleven-point witness.
def A11 : List (Int × Int) := [(0,0),(2,0),(4,0),(0,1),(1,1),(2,1),(6,1),(7,1),(3,2),(5,2),(7,2)]
def sum2 (a : List (Int × Int)) := (a.flatMap fun x => a.map fun y => (x.1+y.1,x.2+y.2)).eraseDups
def diff2 (a : List (Int × Int)) := (a.flatMap fun x => a.map fun y => (x.1-y.1,x.2-y.2)).eraseDups
theorem eleven_witness : A11.eraseDups.length = 11 ∧ (sum2 A11).length=48 ∧ (diff2 A11).length=47 := by decide
#print axioms witness9
#print axioms distinct9
#print axioms diameter9
#print axioms witness10
#print axioms distinct10
#print axioms diameter10
#print axioms eleven_witness
end MSTDWitness2
