import Std

/- Arithmetic/finite-field companion. The signed-five exact-cover search
   and scalar trajectory scan are separate C++ certificates. -/
namespace DirectionGap9Complete
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def m (n : Nat) := n % 17
def pow17 (a n : Nat) : Nat := (List.range n).foldl (fun s _ => (s*a)%17) 1

def bit (b : Bool) : Nat := if b then 1 else 0

def bitSum5 (a b c d e : Bool) : Nat :=
  let b0 := Bool.xor a b
  let b1 := a && b
  let c0 := Bool.xor c d
  let c1 := c && d
  let d0 := Bool.xor b0 c0
  let d1 := Bool.xor (Bool.xor b1 c1) (b0 && c0)
  let d2 := (b1 && c1) || (b1 && b0 && c0) || (c1 && b0 && c0)
  let e0 := Bool.xor d0 e
  let carry := d0 && e
  let e1 := Bool.xor d1 carry
  let e2 := Bool.xor d2 (d1 && carry)
  bit e0 + 2*bit e1 + 4*bit e2

def allBits : List Bool := [false,true]

theorem exact_bit_sliced_weight :
  allBits.all (fun a => allBits.all (fun b => allBits.all (fun c =>
    allBits.all (fun d => allBits.all (fun e =>
      bitSum5 a b c d e == bit a + bit b + bit c + bit d + bit e))))) = true := by decide

theorem negative_multiplicity_one (r n : Nat) (hr : 0 < r) (hn : n <= 5)
    (h : 9*(r+1) <= 17+n) : r = 1 := by omega

theorem signed_five_deficit (k : Nat) (h : k <= 10) :
    90 + 2*k + (20-2*k) = 5*22 := by omega

theorem signed_search_counts :
    800 * 48620 = 38896000 ∧
    9724000 + 4862000 + 24310000 = 38896000 ∧
    78979472 + 119380815 + 304286412 = 502646699 ∧
    1296356 + 2383376 + 5741085 = 9420817 ∧
    564574 + 936324 + 2023244 = 3524142 := by decide

def negShape : List Nat := [3,9,10,12]
def moment (s : List Nat) (e : Nat) : Nat :=
  s.foldl (fun z x => (z + pow17 x e)%17) 0

theorem shape_moments : moment negShape 1 = 0 ∧ moment negShape 2 = 11 ∧
    moment negShape 3 = 16 := by decide

theorem scale_unique :
    (List.range 17).all (fun a => (List.range 17).all (fun b =>
      !(pow17 a 2 == pow17 b 2 && pow17 a 3 == pow17 b 3) || a == b)) = true := by decide

theorem seventh_power_injective :
    (List.range 17).all (fun a => (List.range 17).all (fun b =>
      !(pow17 a 7 == pow17 b 7) || a == b)) = true := by decide

theorem ninth_power_injective :
    (List.range 17).all (fun a => (List.range 17).all (fun b =>
      !(pow17 a 9 == pow17 b 9) || a == b)) = true := by decide

theorem no_global_four_count (k : Nat) (hk : k <= 2) :
    2*(10-k) < 3*8 := by omega

theorem scalar_scan_counts :
    25 * 17^4 = 2088025 ∧ 16*17 = 272 ∧ 233 <= 2088025 ∧ 219 <= 233 := by decide

#print axioms exact_bit_sliced_weight
#print axioms negative_multiplicity_one
#print axioms signed_five_deficit
#print axioms signed_search_counts
#print axioms shape_moments
#print axioms scale_unique
#print axioms seventh_power_injective
#print axioms ninth_power_injective
#print axioms no_global_four_count
#print axioms scalar_scan_counts
end DirectionGap9Complete
