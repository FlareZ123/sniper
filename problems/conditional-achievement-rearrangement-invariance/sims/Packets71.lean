import Std

namespace Packets71

abbrev Vec := Rat × Rat

def vsum (xs : List Vec) : Vec :=
  ((xs.map Prod.fst).sum, (xs.map Prod.snd).sum)

def packet (a c b d : Rat) : List Vec := [(a,b),(-c,-d),(-c,-d)]
def negPacket (a c b d : Rat) : List Vec := [(-a,-b),(c,d),(c,d)]

theorem packet_sum (a c b d : Rat) (h : b = 2*d) :
    vsum (packet a c b d) = (a-2*c, 0) := by
  simp [vsum, packet]
  constructor <;> grind

theorem neg_packet_sum (a c b d : Rat) (h : b = 2*d) :
    vsum (negPacket a c b d) = (-(a-2*c), 0) := by
  simp [vsum, negPacket]
  constructor <;> grind

theorem group_zero (a c b d : Rat) :
    vsum (packet a c b d ++ negPacket a c b d) = (0,0) := by
  simp [vsum, packet, negPacket]
  constructor <;> grind

/-- The first 2*M fine occurrences of each sign are used in packets;
    each remaining occurrence is used in an adjacent opposite pair. -/
theorem allocation (M N j : Nat) (h : 2*M ≤ N) (hj : j < N) :
    (∃ i : Nat, i < M ∧ (j = 2*i ∨ j = 2*i+1)) ∨
    (∃ i : Nat, i < N-2*M ∧ j = 2*M+i) := by
  by_cases hh : j < 2*M
  · left
    refine ⟨j/2, by omega, ?_⟩
    omega
  · right
    refine ⟨j-2*M, by omega, by omega⟩

theorem packet_index_unique (i i' s s' : Nat) (hs : s < 2) (hs' : s' < 2)
    (h : 2*i+s = 2*i'+s') : i=i' ∧ s=s' := by omega

theorem leftovers_disjoint (M i j s : Nat) (hi : i < M) (hs : s < 2) :
    2*i+s ≠ 2*M+j := by omega

theorem packet_mass (R a c m : Rat) (hR : R ≥ 4) (hc : R*c = a)
    (hm : m*a = 1) (hm0 : m ≥ 0) (hc0 : c ≥ 0) :
    m*(a-2*c) ≥ 1/2 := by
  have h1 : 4*c ≤ a := by
    have hh : (R-4)*c ≥ 0 := Rat.mul_nonneg (by grind) hc0
    grind
  have h2 : (a-4*c)*m ≥ 0 := Rat.mul_nonneg (by grind) hm0
  grind

theorem no_lattice_point (R : Rat) (z : Int) (hR : 0 < R) :
    ¬ (0 < (z : Rat)*R ∧ (z : Rat)*R < R) := by
  intro h
  by_cases hz : 0 < z
  · have hzi : (1 : Int) ≤ z := by omega
    have hzr : (1 : Rat) ≤ (z : Rat) := by exact_mod_cast hzi
    have hh := Rat.mul_nonneg (show (0 : Rat) ≤ (z : Rat)-1 by grind) (show 0 ≤ R by grind)
    grind
  · have hzi : z ≤ 0 := by omega
    have hzr : (z : Rat) ≤ 0 := by exact_mod_cast hzi
    have hh := Rat.mul_nonneg (show (0 : Rat) ≤ -(z : Rat) by grind) (show 0 ≤ R by grind)
    grind

theorem omitted_half_digit (R B m e : Rat) (z : Int)
    (hR : 0 < R) (hB : B+2 < R/2) (hm0 : -B ≤ m) (hm1 : m ≤ B)
    (he0 : -2 ≤ e) (he1 : e ≤ 2) : R/2-m+e ≠ (z : Rat)*R := by
  intro h
  apply no_lattice_point R z hR
  rw [← h]
  constructor <;> grind

#print axioms packet_sum
#print axioms neg_packet_sum
#print axioms group_zero
#print axioms allocation
#print axioms packet_index_unique
#print axioms leftovers_disjoint
#print axioms packet_mass
#print axioms omitted_half_digit

end Packets71
