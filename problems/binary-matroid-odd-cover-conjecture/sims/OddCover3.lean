import Std

/-! Kernel-checked finite data and parity obstruction. The manuscript proves
    that the arithmetic assumptions follow from the matroid definitions. -/
namespace OddCover3
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def xorSum (L : List Nat) : Nat := L.foldl (· ^^^ ·) 0

def sums : List Nat → List Nat
  | [] => [0]
  | x :: L => let T := sums L; T ++ T.map (x ^^^ ·)

def B1 : List Nat := [4,5,6,8]
def B2 : List Nat := [7,9,10,12]
def B3 : List Nat := [11,13,14,15]
def S : List Nat := (List.range 12).map (·+4)

theorem base_partition :
    (B1 ++ B2 ++ B3).Nodup ∧
    ((List.range 16).all fun x => (B1 ++ B2 ++ B3).contains x == S.contains x) = true ∧
    (sums B1).Nodup ∧ (sums B2).Nodup ∧ (sums B3).Nodup := by decide

theorem base_sums : xorSum B1 = 15 ∧ xorSum B2 = 8 ∧ xorSum B3 = 7 ∧ xorSum S = 0 := by decide

def I1 : List Nat := B1 ++ B1.map (·*16)
def I2 : List Nat := B2 ++ B2.map (·*16)
def I3 : List Nat := B3 ++ B3.map (·*16)
def C1 : List Nat := I1 ++ [255]
def C2 : List Nat := I2 ++ [136]
def C3 : List Nat := I3 ++ [119]
def C4 : List Nat := [255,136,119]

theorem completion_data : xorSum I1 = 255 ∧ xorSum I2 = 136 ∧ xorSum I3 = 119 ∧
    xorSum C1 = 0 ∧ xorSum C2 = 0 ∧ xorSum C3 = 0 ∧ xorSum C4 = 0 ∧ C4.Nodup := by decide

-- Each target element occurs an odd number of times, all other
-- ambient vectors occur an even number of times.
def M : List Nat := S ++ S.map (·*16)
def totalAppearances : List Nat := C1 ++ C2 ++ C3 ++ C4

theorem cover_parity : (List.range 256).all
    (fun x => (totalAppearances.count x % 2 == 1) == M.contains x) = true := by decide

theorem no_three_cover (m1 m2 m3 o1 o2 o3 : Nat)
    (hm1 : m1 ≤ 8) (hm2 : m2 ≤ 8) (hm3 : m3 ≤ 8)
    (hcover : 24 ≤ m1+m2+m3)
    (hsize1 : m1+o1 ≤ 9) (hsize2 : m2+o2 ≤ 9) (hsize3 : m3+o3 ≤ 9)
    (hinner1 : o1=0 → m1 ≤ 5) (hinner2 : o2=0 → m2 ≤ 5)
    (hinner3 : o3=0 → m3 ≤ 5) (heven : (o1+o2+o3)%2=0) : False := by omega

theorem lower_arboricity (a : Nat) (h : 24 ≤ a*8) : 3 ≤ a := by omega

#print axioms base_partition
#print axioms base_sums
#print axioms completion_data
#print axioms cover_parity
#print axioms no_three_cover
#print axioms lower_arboricity
end OddCover3
