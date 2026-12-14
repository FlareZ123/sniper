import Std

namespace ArchdeaconBinaryCut118

def l (a b c d : Int) : Int × Int × Int :=
  (a+b-c-d,a-b+c-d,a-b-c+d)

def s : List Int := [-1,1]

def masks : List (Int × Int × Int × Int) :=
  s.flatMap fun a => s.flatMap fun b => s.flatMap fun c => s.map fun d => (a,b,c,d)

def evenMasks := masks.filter fun (a,b,c,d) => a*b*c*d == 1
def oddMasks := masks.filter fun (a,b,c,d) => a*b*c*d == -1

def bit (x : Int) : Int := (x / 4) % 2

def nz (x : Int) : Nat := if x == 0 then 0 else 1

theorem even_noncentral_count : evenMasks.all (fun (a,b,c,d) =>
  let (_,x,y) := l a b c d
  x % 4 == 0 && y % 4 == 0 &&
  nz x + nz y == (if a == -b then 1 else 0)) = true := by decide

theorem odd_base_bits : oddMasks.all (fun (a,b,c,d) =>
  let (x,y,z) := l a b c d
  ((x+2)%4 == 0) && ((y+2)%4 == 0) && ((z+2)%4 == 0) &&
  ((1-2*bit (y+2)) == -y/2) && ((1-2*bit (z+2)) == -z/2)) = true := by decide

theorem outsider_swap (a b c d : Int) :
  l (-a) (-b) (-d) (-c) = (-(l a b c d).1, -(l a b c d).2.2, -(l a b c d).2.1) := by
  simp [l]
  omega

theorem two_demand_min : (s.flatMap fun a => s.map fun b => (a,b)).all (fun (a,b) =>
  2 * Int.ofNat (if a == b then 0 else 1) == 1-a*b) = true := by decide

def signs2 : List (Int × Int) := s.flatMap fun a => s.map fun b => (a,b)

theorem independent_flip_count : signs2.all (fun (a,b) =>
  (signs2.filter fun (g,h) => g*a*h*b == -1).length == 2) = true := by decide

theorem odd_sum_nonzero (p q : Nat) (h : (p+q)%2 = 1) : p ≠ q := by omega

theorem odd_flip_changes_weight (a b : Nat) (h : (a+b)%2 = 1) : a ≠ b := by omega

theorem cut_bound (e H u v m1 mA mB D : Nat)
  (h : H ≤ e+m1+mA+mB+D) (hc : m1+mA+mB+D ≤ u*v) : H ≤ e+u*v := by omega

#print axioms even_noncentral_count
#print axioms odd_base_bits
#print axioms outsider_swap
#print axioms two_demand_min
#print axioms independent_flip_count
#print axioms odd_sum_nonzero
#print axioms odd_flip_changes_weight
#print axioms cut_bound

end ArchdeaconBinaryCut118
