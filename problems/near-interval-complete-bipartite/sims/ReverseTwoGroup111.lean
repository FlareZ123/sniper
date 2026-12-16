import Std
open Lean.Grind Std
namespace ReverseTwoGroup111
set_option maxHeartbeats 600000
set_option linter.unusedSectionVars false

-- Let r=g*a+u, 0<=u<a and h=d-g.  A hypothetical coloring
-- with n+h colors has g+2 common extra residues in its row windows.
-- At least a omitted entries are required in each such residue.
theorem common_residue_deficit (r a g u : Nat) (hr : r=g*a+u) (hu : u<a) :
    r+a < (g+2)*a := by
  rw [Nat.add_mul]
  omega

theorem common_residue_count (d g h : Nat) (hd : d=g+h) (hh : 1≤h) :
    d+1-(h-1)=g+2 := by omega

-- At the target n+h+1 colors, reserving h(r-a) holes leaves exactly
-- r*(q+a-h)+u holes to use at the short-residue overlaps and at the end.
-- The identity is written without truncated differences.
theorem quota_identity (r a g u h d q n m E : Nat)
    (hr : r=g*a+u) (hd : d=g+h) (hq : q+d=r)
    (hm : m=r+a) (hn : n=q*m+r) (ha : a≤r) (hE : E=h*(r-a)) :
    n+r*h=E+r*(q+a)+u := by
  have h1 : (r-a)+a=r := by omega
  have h2 := congrArg (fun z : Nat => h*z) h1
  rw [Nat.mul_add] at h2
  have h3 := congrArg (fun z : Nat => z*a) hq
  rw [Nat.add_mul] at h3
  rw [hd,Nat.add_mul] at h3
  rw [hm,Nat.mul_add] at hn
  rw [Nat.mul_add]
  have hqa : q*r=r*q := Nat.mul_comm ..
  have hra : r*a=a*r := Nat.mul_comm ..
  have hhr : h*r=r*h := Nat.mul_comm ..
  omega

-- F_k=floor(((k+1)a+r-E)/r). The target final value F_last=a-h
-- is nonnegative, so h<=a; the target and lower-bound windows do not wrap.
theorem nonwrap (r a d h : Nat) (hd : d<r) (hh : h≤a) :
    d+h+1≤r+a+1 ∧ d+h≤r+a := by omega

-- A first/last crossing residue has one slot in the new extra group.
-- When F_k=0, x_k=(k+1)a+r-E>=a, hence all its holes fit that slot.
theorem crossing_single (r a x : Nat) (hx : a≤x) (ha : a≤r) :
    r-x≤r-a := by omega

-- For two overlap colors crossing the block boundary, split the new
-- extra quota e between them, at most r-a at the boundary color.
theorem crossing_split (r a e : Nat) (ha : a≤r) (he : e≤r) :
    let b := min e (r-a)
    b≤r-a ∧ b≤e ∧ e-b≤a ∧ b+(e-b)=e := by
  dsimp
  omega

-- Every ordinary window already carries a A-incidences at an affected
-- color. Swap exactly HO incidences to the new extra group; at a second
-- shared color swap back HO. Both capacities and margins are preserved.
theorem exchange (r a HO HE : Nat) (ha : a≤r) (hO : HO≤a)
    (hs : HO+HE≤r) :
    a-HO+HO≤a ∧ HO+HE≤r ∧ HO≤a ∧
    a-HO≤r ∧ a-HO+HO=a ∧ HO+(a-HO)=a := by omega

-- The first block has length r, every ordinary block length a; every
-- extra block has at least h+1 common colors with the ordinary window.
theorem swap_room (r a h k T : Nat) (hh : 2≤h) (ha : h≤a)
    (hk : k+h+1≤r) (ht : T≤2) :
    T+1≤r ∧ T+1≤k+h+1 ∧ h≤a := by omega

theorem block_geometry (r a h F : Nat) (hF : F+h≤a) :
    r+h≤r+a-F ∧ r≤r+a+1-F := by omega

-- Routed quotas in a later overlap.  C increases by T, and x' is
-- the new Euclidean remainder. x+a=(T-1)r+x' when T>=1.
theorem routed_quota (r a x xp T : Nat) (ht : 1≤T) (hx : xp≤r)
    (h : x+a=(T-1)*r+xp) : x+a+(r-xp)=T*r := by
  have h1 : T-1+1=T := by omega
  have h2 := congrArg (fun z : Nat => z*r) h1
  rw [Nat.add_mul] at h2
  simp at h2
  omega

-- After subtracting a A-incidences from every used color, the second
-- row group of size r has capacity at every color, including late ones.
theorem B_capacity (r a A B : Nat) (hA : A=a) (ht : A+B≤r+a) : B≤r := by omega

theorem early_capacity (a A B : Nat) (hA : A=a) (ht : A+B≤a) : B=0 := by omega

theorem group_total (r a b A B : Nat) (hA : A=a*b)
    (ht : A+B+b=(r+a+1)*b) : B=r*b := by
  rw [Nat.add_mul,Nat.add_mul] at ht
  simp at ht
  omega

#print axioms common_residue_deficit
#print axioms common_residue_count
#print axioms quota_identity
#print axioms nonwrap
#print axioms crossing_single
#print axioms crossing_split
#print axioms exchange
#print axioms swap_room
#print axioms block_geometry
#print axioms routed_quota
#print axioms B_capacity
#print axioms early_capacity
#print axioms group_total
end ReverseTwoGroup111
