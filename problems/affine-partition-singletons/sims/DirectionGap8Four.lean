import Std

/-! Kernel-checked local properties of the four normalized signed-four shapes.
The large exact-cover census and global trajectory arguments are separate. -/
namespace DirectionGap8Four

def negs : List (List Nat) := [[0,17,51,187],[0,26,61,271],[0,26,61,201],[0,24,79,86]]
def poss : List (List Nat) :=
  [[8,14,18,24,34,55,61,71,85,108,119,136,166,182,192,203,213,223,238,266,287],
   [3,7,19,23,35,51,55,84,96,116,119,152,166,180,196,216,236,248,260,264,280],
   [3,9,19,25,35,51,57,84,96,116,131,140,153,180,196,202,218,234,245,260,282],
   [7,8,18,22,50,53,68,81,95,96,108,119,150,156,181,196,211,236,242,256,284]]
def neg (i : Nat) := negs[i]!
def pos (i : Nat) := poss[i]!
def x (p : Nat) : Int := Int.ofNat (p/17)
def y (p : Nat) : Int := Int.ofNat (p%17)
def proj (d p : Nat) : Int := if d=17 then x p else (y p - (Int.ofNat d)*x p)%17
def all17 := List.range 17
def all18 := List.range 18
def countAt (ps : List Nat) (d t : Nat) := Int.ofNat ((ps.filter (fun p => proj d p == Int.ofNat t)).length)
def balanced (i d : Nat) := all17.all (fun t => countAt (pos i) d t - countAt (neg i) d t == 1)
def mask (i : Nat) := all18.filter (balanced i)
def mmt (i d e : Nat) : Int := ((pos i |>.map (fun p => proj d p ^ e)).sum - (neg i |>.map (fun p => proj d p ^ e)).sum)%17

theorem four_shape_counts : (List.range 4).all (fun i =>
  (pos i).length == 21 && (neg i).length == 4 &&
  (pos i).all (fun p => (pos i).count p == 1 && !(neg i).contains p && p < 289) &&
  (neg i).all (fun p => (neg i).count p == 1 && p < 289)) = true := by decide

theorem exact_masks : (List.range 4).map mask =
  [[0,1,2,3,5,7,8,9,17],[0,1,2,4,6,7,8,17],[0,1,2,4,6,7,8,9,17],[0,1,2,5,6,8,9,17]] := by decide

def firstM (i : Nat) : Nat := ((List.range 16).drop 1 |>.find? (fun e => all18.any (fun d => mmt i d e != 0))).getD 16
set_option maxRecDepth 10000 in
set_option maxHeartbeats 5000000 in
theorem moment_indices : (List.range 4).map firstM = [9,8,9,8] := by decide

theorem amplitudes : mmt 1 3 8 = 15 ∧ mmt 3 3 8 = 13 := by decide

def pt (a b : Int) : Nat := Int.toNat (17*(a%17)+b%17)
def center (i : Nat) : Int × Int := ((13*((neg i).map x).sum)%17,(13*((neg i).map y).sum)%17)
def reflect (i p : Nat) : Nat := pt (2*(center i).1-x p) (2*(center i).2-y p)
theorem signed_four_centered : (neg 1).all (fun p => (neg 1).contains (reflect 1 p)) = true ∧
  (pos 1).all (fun p => (pos 1).contains (reflect 1 p)) = true := by decide

theorem signed_four_tenth_nonzero : all18.any (fun d => mmt 1 d 10 != 0) = true := by decide

def cxs (i : Nat) := (neg i).map (fun p => (x p-(center i).1)%17)
theorem centered_negatives : cxs 0 = [9,10,12,3] ∧ cxs 1 = [8,9,11,6] ∧ cxs 2 = [9,10,12,3] := by decide

theorem collinear_shapes : (neg 0).all (fun p => y p == 0) = true ∧
    (neg 1).all (fun p => y p == (9*x p)%17) = true ∧
    (neg 2).all (fun p => y p == (9*x p)%17) = true := by decide

theorem centered_moments_9 : ((cxs 0).map (fun a => a^2)).sum%17 = 11 ∧
    ((cxs 0).map (fun a => a^3)).sum%17 = 16 := by decide

theorem ratio_options : (([6*15, 17-6*15%17, 8*3, 17-8*3%17] : List Nat).map (·%17)) = [5,12,7,10] := by decide

theorem power8_sign : (all17.drop 1).all (fun a => (a^8)%17 == 1 || (a^8)%17 == 16) = true := by decide

-- A sum of nine +/-1 terms is not zero modulo 17.
theorem odd_sign_sum (n k : Int) (hn : 0 ≤ n) (hn' : n ≤ 9) : 2*n-9 ≠ 17*k := by omega
-- Each of four nonzero affine trajectories can vanish at no more than one time.
-- The numerical consequence when each signed-triple time requires two zeros.
theorem at_least_five_four (t q : Nat) (h : 7 ≤ t+q) (hz : 2*t ≤ 4) : 5 ≤ q := by omega
-- At an ordinary slice, one hole cannot cancel at least three extra copies.
theorem collapse_impossible (h : Int) (hh : h ≤ 1) : h-3 < 0 := by omega

#print axioms four_shape_counts
#print axioms exact_masks
#print axioms moment_indices
#print axioms amplitudes
#print axioms signed_four_centered
#print axioms signed_four_tenth_nonzero
#print axioms centered_negatives
#print axioms collinear_shapes
#print axioms centered_moments_9
#print axioms ratio_options
#print axioms power8_sign
#print axioms odd_sign_sum
#print axioms at_least_five_four
#print axioms collapse_impossible
end DirectionGap8Four
