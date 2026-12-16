import Std

/- Arithmetic cores for the separator-repair counting proof.
   Stub enumeration, switching, and graph connectivity are proved in prose. -/
namespace MaxConnectivityGirthAgent72

theorem internal_edge_exists (mass cross boundary internal K T t : Int)
    (hm : K+2*T+2 <= mass) (ht : t < T) (hc : cross=2*t)
    (hb : boundary<=K) (h : mass=2*internal+cross+boundary) : 1 <= internal := by
  omega

theorem large_part_edges (M K T t mass cross boundary internal : Int)
    (hM : 8*(K+T) <= M) (hK : 0<=K) (ht : t<=T)
    (hm : 2*M-K<=2*mass) (hc : cross=2*t) (hb : boundary<=K)
    (h : mass=2*internal+cross+boundary) : 3*M <= 8*internal := by
  omega

theorem distant_candidates (M internal forbidden good : Int)
    (hi : 3*M<=8*internal) (hf : 8*forbidden<=M)
    (hg : internal-forbidden<=good) : M<=4*good := by omega

theorem balanced_stub_mass (D A X Y s spine residual : Int)
    (hD : 0<=D) (_hs : 0<=s) (hA : A=X+Y)
    (hY : Y<=D*X+D*s) (hX : X<=2*spine+2*s)
    (hr : spine<=residual) : A <= 2*(D+1)*residual+(3*D+2)*s := by
  have hpos : 0 <= D+1 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left hX hpos
  have hmul2 := Int.mul_le_mul_of_nonneg_left hr (show 0<=2*(D+1) by omega)
  simp only [Int.mul_add, Int.add_mul, Int.mul_assoc] at *
  grind

theorem unbalanced_stub_mass (A X Y s residual : Int)
    (hA : A=X+Y) (hX : X<=2*Y+2*s) (hr : Y<=residual) : A<=3*residual+2*s := by omega

theorem forest_cut (d a e b : Int) (hd : 2<=d) (ha : 1<=a)
    (he : e=a-1) (h : d*a <= 2*e+b) : d<=b := by
  have hd2 : 0 <= d-2 := by omega
  have hm := Int.mul_le_mul_of_nonneg_left ha hd2
  simp only [Int.mul_one, Int.sub_mul] at hm
  omega

theorem degree_targets (s : Int) (base target : Int) (_hs : 0<=s)
    (hb : base<=target) (ht : s<=target) : 0<=target-base ∧ s<=base+(target-base) := by omega

theorem separator_exponent (s : Nat) (hs : 1<=s) : s+1-(s-1)=2 := by omega

#print axioms internal_edge_exists
#print axioms large_part_edges
#print axioms distant_candidates
#print axioms balanced_stub_mass
#print axioms unbalanced_stub_mass
#print axioms forest_cut
#print axioms degree_targets
#print axioms separator_exponent

end MaxConnectivityGirthAgent72
