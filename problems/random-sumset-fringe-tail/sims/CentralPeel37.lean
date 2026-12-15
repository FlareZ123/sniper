import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CentralPeel37

theorem quadraticStep (r : Nat) : r * (r + 2) + (2*r + 3) = (r+1)*(r+3) := by
  simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul]
  omega

theorem peelBound (r old new : Nat) (h0 : old <= r*(r+2))
    (h1 : new <= old+(2*r+3)) : new <= (r+1)*(r+3) := by
  rw [← quadraticStep]
  omega

theorem supportBound (r p privateCols incidences : Nat)
    (h0 : privateCols <= r) (h1 : 2*p <= incidences+privateCols)
    (h2 : incidences <= 4*r) : p <= (5*r)/2 := by omega

theorem rankFiveDisconnected (r s : Nat) (h0 : r+s = 5)
    (h1 : 0 < r) (h2 : 0 < s) : r*(r+2)+s*(s+2)<=27 := by
  have hr : r=1 ∨ r=2 ∨ r=3 ∨ r=4 := by omega
  have hs : s=1 ∨ s=2 ∨ s=3 ∨ s=4 := by omega
  rcases hr with hr|hr|hr|hr <;> rcases hs with hs|hs|hs|hs <;> subst r <;> subst s <;> omega

abbrev Point := Int × Int × Int

def neg (a : Point) : Point := (-a.1,-a.2.1,-a.2.2)
def sub (a b : Point) : Point := (a.1-b.1,a.2.1-b.2.1,a.2.2-b.2.2)
def sym (radii : List Point) : List Point := (0,0,0) :: (radii ++ radii.map neg)
def diffs (A : List Point) : List Point := (A.flatMap fun a => A.map fun b => sub a b).eraseDups

def radii8 : List Point := [ (0,0,1), (0,1,-1), (0,1,0), (0,1,1),
                            (1,-1,-1), (1,-1,0), (1,0,-1), (1,0,0) ]
def centered8 := sym radii8

theorem centered8_size : centered8.eraseDups.length = 17 := by decide
theorem centered8_difference_count : (diffs centered8).length = 75 := by decide
theorem centered8_units : [(1,0,0),(0,1,0),(0,0,1)].all (fun e => centered8.contains e) = true := by decide

def rect15 : List Point := ([-2,-1,0,1,2] : List Int).flatMap fun x =>
  ([-1,0,1] : List Int).map fun y => (x,y,0)
theorem rect15_size : rect15.eraseDups.length = 15 := by decide
theorem rect15_difference_count : (diffs rect15).length = 45 := by decide

def interval13 : List Point := (List.range 13).map fun n => (Int.ofNat n-6,0,0)
theorem interval13_difference_count : (diffs interval13).length = 25 := by decide

#print axioms quadraticStep
#print axioms peelBound
#print axioms supportBound
#print axioms rankFiveDisconnected
#print axioms centered8_size
#print axioms centered8_difference_count
#print axioms centered8_units
#print axioms rect15_size
#print axioms rect15_difference_count
#print axioms interval13_difference_count
end CentralPeel37
