import Std

/- Scalar checks for the linear-hypergraph saturation lemma.
   p = 3/20, q = 1 - (17/20)^5. -/
namespace LinearBipartiteTI

def q2Num : Nat := (20^5 - 17^5)^2
def q2Den : Nat := 20^10

def bNum (d : Nat) : Nat :=
  if d = 0 then 0 else
    3^d * q2Den + (20^d - 17^d - 3^d) * q2Num
def bDen (d : Nat) : Nat := 20^d * q2Den

def expA (d : Nat) : Nat := 1 + 3*(d-1)
def fNum (d : Nat) : Nat :=
  if d = 0 then 0 else 3*17^(expA d) - 20^(expA d)
def fDen (d : Nat) : Nat := 9*20^(expA d)

def localCheck (d : Nat) : Bool :=
  decide (300 * (bNum d * fDen d + d * fNum d * bDen d)
        ≤ 97 * bDen d * fDen d)

theorem local_bound : (List.range 7).all localCheck = true := by decide

theorem degree_three_coverage : 3*17^7 < 20^7 := by decide

def highCheck (d : Nat) : Bool :=
  decide (5*bNum d ≤ bDen d)

theorem initial_defect_bound : ([3,4,5,6] : List Nat).all highCheck = true := by decide

theorem high_deletion_rounding (n L s i : Nat)
    (hs : 1 ≤ s) (hi : 1 ≤ i)
    (h : 300*L + 200*s + 3*i ≤ 100*n) :
    L ≤ 2*(n/6) := by omega

theorem exhausted_rounding (n s : Nat) (h : 8*s ≤ n) :
    s ≤ n/6 := by omega

theorem bounded_degree_rounding (n L : Nat) (hn : 14 ≤ n)
    (h : 15*L ≤ 4*n) : L ≤ 2*(n/6) := by omega

end LinearBipartiteTI

#print axioms LinearBipartiteTI.local_bound
#print axioms LinearBipartiteTI.degree_three_coverage
#print axioms LinearBipartiteTI.initial_defect_bound
#print axioms LinearBipartiteTI.high_deletion_rounding
#print axioms LinearBipartiteTI.exhausted_rounding
#print axioms LinearBipartiteTI.bounded_degree_rounding
