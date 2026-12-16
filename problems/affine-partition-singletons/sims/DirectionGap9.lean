import Std
namespace DirectionGap9

def pos : List (List Nat) :=
  [[8,14,18,24,34,55,61,71,85,108,119,136,166,182,192,203,213,223,238,266,287],
   [3,9,19,25,35,51,57,84,96,116,131,140,153,180,196,202,218,234,245,260,282]]
def neg : List (List Nat) := [[0,17,51,187],[0,26,61,201]]
def x (p : Nat) : Int := Int.ofNat (p/17)
def y (p : Nat) : Int := Int.ofNat (p%17)
def center (i : Nat) : Int × Int := ((13*((neg[i]!).map x).sum)%17,(13*((neg[i]!).map y).sum)%17)
def proj (i d p : Nat) : Int :=
  if d=17 then (x p-(center i).1)%17
  else (y p-(center i).2-Int.ofNat d*(x p-(center i).1))%17

def all17 := List.range 17
def all18 := List.range 18
def moment (i d e : Nat) : Int :=
  (((pos[i]!).map (fun p => (proj i d p)^e)).sum - ((neg[i]!).map (fun p => (proj i d p)^e)).sum)%17

theorem centered_first_eight_zero : (List.range 2).all (fun i => (List.range 9 |>.drop 1).all
    (fun e => all18.all (fun d => moment i d e == 0))) = true := by decide
set_option maxHeartbeats 5000000 in
theorem centered_moments_9_to_15_nonzero : (List.range 2).all (fun i => (List.range 16 |>.drop 9).all
    (fun e => all18.any (fun d => moment i d e != 0))) = true := by decide

def cnt (i d t : Nat) : Int := Int.ofNat (((pos[i]!).filter (fun p => proj i d p == Int.ofNat t)).length)
def residueMass (i d a : Nat) : Int := (all17.map (fun t => (cnt i d t + Int.ofNat a)%17)).sum
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 10000 in
theorem unique_mass38_offset : (List.range 2).all (fun i => all18.all (fun d =>
  (all17.filter (fun a => residueMass i d a == 38)) == [1])) = true := by decide

theorem no_wrap_offset_one : (List.range 2).all (fun i => all18.all (fun d =>
    all17.all (fun t => cnt i d t + 1 < 17))) = true := by decide

theorem radon_mass17_constant_lines_impossible (g : Int) : 18 ≠ 17 + 17*g := by omega

theorem nine_low_variance_degrees (k : Nat) (h : k ≤ 8) : k < 9 := by omega

theorem coplanar_counts (b l h : Nat) (_hb : b ≤ 5) (hl : l=3+b) (hh : h+b=5) : 9+l+h=17 := by omega

theorem incidence_mult_at_least_three (k a : Nat) (hk : k ≥ 4) (ha : a ≤ 2)
    (h : 4*k ≤ a*k+9-a) : False := by
  have casesA : a=0 ∨ a=1 ∨ a=2 := by omega
  rcases casesA with h0 | h1 | h2
  · subst a; simp at h; omega
  · subst a; simp at h; omega
  · subst a; simp [Nat.succ_mul] at h; omega

#print axioms centered_first_eight_zero
#print axioms centered_moments_9_to_15_nonzero
#print axioms unique_mass38_offset
#print axioms no_wrap_offset_one
#print axioms radon_mass17_constant_lines_impossible
#print axioms nine_low_variance_degrees
#print axioms coplanar_counts
#print axioms incidence_mult_at_least_three
end DirectionGap9
