import Std

/-! Supporting exact identities for the arithmetic refinement of the curved
collision-strip overlap bound. Discrepancy and analytic estimates are proved
in the manuscript, not formalized here. -/
namespace OriveDiscrepancy102

theorem phaseDifference (q m p k kp x u v lam e u0 : Rat)
    (hu : u=q*x-p*k) (hv : v=m*x-p*kp)
    (hl : lam*q=m) (he : e=lam-1)
    (h0 : e*u0=p*(kp-lam*k)) : v-u=e*(u-u0) := by grind

theorem heightDifference (q m p l lp y ym gq gm lam : Rat)
    (hq : q*y=p*l+gq) (hm : m*ym=p*lp+gm)
    (hl : lam*q=m) : m*(y-ym)=p*(lam*l-lp)+lam*gq-gm := by grind

theorem slopeBinCancellation (d Q L r di Qi Li : Rat)
    (hd : d*di=1) (hq : Q*Qi=1) (hl : L*Li=1) :
    (d*Qi)*(Q*di)*(L*L)*(Q*r*Li)=Q*r*L := by grind

theorem criticalDimensionScales (a s beta : Rat)
    (ha : a=1+2*beta) (hs : a*(s-1)=2) :
    a*(2-s)=a-2 ∧ -1+a*(s-3/2)=1/2-beta := by
  constructor <;> grind

theorem criticalDecay (a s beta : Rat)
    (ha : a=1+2*beta) (hs : a*(s-1)=2) (hb : beta>1/2) :
    -1+a*(s-3/2)<0 := by grind

-- The rational rotation residue period has gcd <= the nonzero difference.
theorem gcdDifferenceBound (q m : Nat) (h : q<m) : Nat.gcd q m ≤ m-q := by
  have hq : Nat.gcd q m ∣ q := Nat.gcd_dvd_left q m
  have hm : Nat.gcd q m ∣ m := Nat.gcd_dvd_right q m
  have hd : Nat.gcd q m ∣ m-q := Nat.dvd_sub hm hq
  exact Nat.le_of_dvd (by omega) hd

#print axioms phaseDifference
#print axioms heightDifference
#print axioms slopeBinCancellation
#print axioms criticalDimensionScales
#print axioms criticalDecay
#print axioms gcdDifferenceBound
end OriveDiscrepancy102
