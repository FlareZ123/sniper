import Std.Tactic

/-! Scalar arithmetic and the exact alternating coefficient identity used in
    the pure-p-group extremal inverse theorem. No group-algebra or sumset
    theorem is asserted to be formalized by this file. -/
namespace OlsonPureInverse100

def esym : List Int -> Nat -> Int
  | [], 0 => 1
  | [], _+1 => 0
  | _::cs, 0 => esym cs 0
  | c::cs, k+1 => esym cs (k+1) + c * esym cs k

def alt : List (Prod Int Int) -> List Int -> Nat -> Int
  | [], fixed, k => esym fixed k
  | (a,b)::ps, fixed, k => alt ps (b::fixed) k - alt ps (a::fixed) k

def diffprod : List (Prod Int Int) -> Int
  | [] => 1
  | (a,b)::ps => (b-a) * diffprod ps

theorem esym_zero (cs : List Int) : esym cs 0 = 1 := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simpa [esym] using ih

theorem esym_one (cs : List Int) : esym cs 1 = cs.sum := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simp [esym, esym_zero, ih, Int.add_comm]

theorem alternate_coeff (ps : List (Prod Int Int)) (fixed : List Int) (k : Nat) :
    alt ps fixed (ps.length + k) = diffprod ps * esym fixed k := by
  induction ps generalizing fixed k with
  | nil => simp [alt, diffprod]
  | cons ab ps ih =>
    rcases ab with ⟨a,b⟩
    simp only [List.length_cons, alt, diffprod]
    rw [show ps.length + 1 + k = ps.length + (k+1) by omega]
    rw [ih (b::fixed) (k+1), ih (a::fixed) (k+1)]
    simp only [esym]
    grind

theorem alternating_top (ps : List (Prod Int Int)) (fixed : List Int) :
    alt ps fixed ps.length = diffprod ps := by
  simpa [esym_zero] using alternate_coeff ps fixed 0

theorem alternating_next (ps : List (Prod Int Int)) (fixed : List Int) :
    alt ps fixed (ps.length + 1) = diffprod ps * fixed.sum := by
  simpa [esym_one] using alternate_coeff ps fixed 1

-- Write Q = p*q and Z = p*z.  At extremal length, the deficit after
-- reserving p-1 horizontal occurrences can exceed the guaranteed weight
-- only in the indicated residue class, and only with no kernel terms.
theorem high_horizontal_exception (p Q Z r h z B : Int)
    (hp : 3 <= p) (hz : 0 <= z) (hr : 0 <= r) (hr' : r <= p-1)
    (hZ : 3*z <= Z) (hh : h = p-1+Q+r)
    (hB : B = h+z-2*p+3) (lack : Q+Z < B) :
    z = 0 /\ r = p-1 /\ h = Q+2*p-2 := by omega

theorem high_weight_ceiling (p n P h z B w : Int)
    (hn : 3 <= n) (hP : 3*n <= P) (hh : h+z <= n+2*p-4)
    (hB : B = h+z-2*p+3) (hw : w <= B+n-1) : w <= P-1 := by omega

theorem low_horizontal_available (p h z Z : Int)
    (hp : 3 <= p) (hh : 0 <= h) (hh' : h <= p-2)
    (hz : 0 <= z) (hZ : 3*z <= Z) (notzero : h+z >= 1) :
    z-h+1 <= Z := by omega

theorem low_weight_ceiling (n P h z w : Int)
    (hn : 3 <= n) (hP : 3*n <= P) (hh : 0 <= h) (hz : z <= n-1)
    (hw : w <= z-h+1+n-1) : w <= P-1 := by omega

theorem low_swap_capacity (p P h z w M L k A : Int)
    (hp : 3 <= p) (hh : 0 <= h) (hh' : h <= p-2)
    (hM : M = P+2*p-4-h-z) (hL : L = P+p-2-h-w)
    (hk : k = p-1-h) (hA : A+z <= P-1)
    (hw : z-h+1 <= w) (hcap : w <= P-1) :
    0 <= k /\ k <= L /\ L+k <= M /\ k <= M-A := by omega

theorem three_slope_extension (p P M A : Int)
    (hp : 3 <= p) (hP : p <= P) (hM : M = P+2*p-4)
    (hA : A <= P-1) : 2*(p-3) <= M-3 /\ p-3 <= M-3-A := by omega

theorem short_nonhorizontal_block (p P n w M' L k a b : Int)
    (hp : 3 <= p) (hP : 3*n <= P) (hn : 3 <= n)
    (hw : p <= w) (hw' : w <= n) (hM : M' = P+p-3)
    (hL : L = P+p-2-w) (hk : k = p-1)
    (ha : 2*p-2 <= a) (hb : 2*p-2 <= b) :
    k <= L /\ L+k <= M' /\ k <= a-(p-1) /\ k <= b-(p-1) := by omega

theorem horizontal_pair_swap (p n P Q w M L : Int)
    (hp : 3 <= p) (hn : 3 <= n) (hP : 3*n <= P)
    (hQ : Q+2*p-2 <= n-2) (hw : Q+3 <= w)
    (hw' : w <= Q+3+n-1) (hM : M = P-Q-2) (hL : L = P-w) :
    w <= P-1 /\ 1 <= L /\ L+1 <= M := by omega

theorem horizontal_short_nonhorizontal (p n P Q w M' L : Int)
    (hp : 3 <= p) (hn : 3 <= n) (hP : 3*n <= P)
    (hQ : Q+2*p-2 <= n-2) (hw : Q+p <= w)
    (hw' : w <= Q+p+n-1) (hM : M' = P-Q-p-1) (hL : L = P-1-w) :
    w <= P-1 /\ 0 <= L /\ L <= M' := by omega

#print axioms esym_zero
#print axioms esym_one
#print axioms alternate_coeff
#print axioms alternating_top
#print axioms alternating_next
#print axioms high_horizontal_exception
#print axioms high_weight_ceiling
#print axioms low_horizontal_available
#print axioms low_weight_ceiling
#print axioms low_swap_capacity
#print axioms three_slope_extension
#print axioms short_nonhorizontal_block
#print axioms horizontal_pair_swap
#print axioms horizontal_short_nonhorizontal

end OlsonPureInverse100
