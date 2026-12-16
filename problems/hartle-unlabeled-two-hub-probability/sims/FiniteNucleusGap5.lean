import Std

namespace FiniteNucleusGap5

-- A smaller hub's probability is bounded by an affine two-color urn ratio.
theorem urn_ratio (q y u W : Rat) (hq : 0 ≤ q) (hy : q ≤ y)
    (hu : 0 ≤ u) (hW : q+u ≤ W) : q*(y+u) ≤ y*W := by
  have hy0 : 0 ≤ y := by grind
  have h1 : 0 ≤ (y-q)*u := Rat.mul_nonneg (by grind) hu
  have h2 : 0 ≤ y*(W-q-u) := Rat.mul_nonneg hy0 (by grind)
  grind

-- Three leaf orbits, or equivalent orbit-weight compression, leave a gap.
theorem low_gap (l a b W t : Rat) (_ha : 0 < a) (_hb : 0 ≤ b)
    (ht : 0 ≤ t) (_hW : 0 ≤ W) (hl : a ≤ l)
    (hplus : 6*b ≤ a) (hh : l*t ≥ 3*a*W) :
    (b-l)*t ≤ -(5*a/2)*W := by
  have h1 : 0 ≤ (l-6*b)*t := Rat.mul_nonneg (by grind) ht
  grind [Rat.div_def]

-- A bad low-leaf-hazard state pays for its gap through a negative potential move.
theorem high_gap (l a t W f F eta e : Rat)
    (_ht : 0 ≤ t) (hW : 0 ≤ W) (hf : 0 ≤ f) (hF : f ≤ F)
    (he : 0 ≤ eta) (hcost : eta*F ≤ e)
    (hwt : W ≤ t) (hh : l*t ≥ 2*a*W) :
    (-e-l*f)*t ≤ -(2*a+eta)*f*W := by
  have he0 : 0 ≤ e := by
    have h : 0 ≤ eta*F := Rat.mul_nonneg he (by grind)
    grind
  have h1 : 0 ≤ e*(t-W) := Rat.mul_nonneg he0 (by grind)
  have h2 : 0 ≤ eta*(F-f) := Rat.mul_nonneg he (by grind)
  have h3 : 0 ≤ (e-eta*f)*W := Rat.mul_nonneg (by grind) hW
  have h4 : 0 ≤ (l*t-2*a*W)*f := Rat.mul_nonneg (by grind) hf
  grind

-- Two orbit representatives of equal or adjacent leaf counts, with >=3 parents.
theorem adjacent_compression (m M : Rat) (_hm : 0 ≤ m)
    (hM : M ≤ m+1) : 3*(m+M) ≤ 2*(2*m+M)+1 := by grind

-- If all but one parent has color m', two distinct parents with color >=m
-- prevent m'<m, regardless of the graph automorphism group.
theorem repeated_color_mono {V : Type} (L : V → Nat) (s x y : V)
    (m m' : Nat) (hxy : x ≠ y) (hx : m ≤ L x) (hy : m ≤ L y)
    (hrep : ∀ v, v ≠ s → L v = m') : m ≤ m' := by
  by_cases hxs : x=s
  · have hys : y≠s := by grind
    have h := hrep y hys
    omega
  · have h := hrep x hxs
    omega

-- Distinct leaf-count colors cannot lie in the same automorphism orbit.
theorem split_three {V : Type} (L o : V → Nat) (x y z : V)
    (hinv : ∀ v w, o v=o w → L v=L w)
    (hxy : L x ≠ L y) (hxz : L x ≠ L z) (hyz : L y ≠ L z) :
    o x ≠ o y ∧ o x ≠ o z ∧ o y ≠ o z := by grind

-- New automorphisms fixing the incremented vertex preserve the old coloring.
theorem singleton_subgroup {V : Type} (g : V → V) (old new : V → Nat) (v : V)
    (hinj : ∀ x y, g x=g y → x=y) (hfix : g v=v)
    (hchange : ∀ x, x≠v → old x=new x)
    (hnew : ∀ x, new (g x)=new x) (x : V) : old (g x)=old x := by
  by_cases hx : x=v
  · simp [hx,hfix]
  · have hg : g x≠v := by grind
    rw [hchange (g x) hg,hchange x hx,hnew]

-- The weighted-generator algebra, in cross-multiplied form.
theorem weighted_kill (p z f W b q plus kill gamma eta : Rat)
    (hp : 0 ≤ p) (hz : 0 ≤ z) (hf : 0 ≤ f)
    (hkill : kill*b ≤ -gamma*f*W)
    (hurn : q*b ≤ z*W)
    (hextra : p*plus*b ≤ eta*z*f*W) :
    z*kill*b + p*(q*f+plus)*b ≤ (p-gamma+eta)*z*f*W := by
  have h1 : 0 ≤ z*(-gamma*f*W-kill*b) := Rat.mul_nonneg hz (by grind)
  have h2 : 0 ≤ f*(z*W-q*b) := Rat.mul_nonneg hf (by grind)
  have h3 : 0 ≤ p*(f*(z*W-q*b)) := Rat.mul_nonneg hp h2
  grind

-- Reserve pays exactly for the degree-deficit increment on leaf moves.
theorem reserve (D k j c : Nat) (hj : j<k) :
    D+1+(k-(j+1))+c = D+(k-j)+c := by omega

def rise (z : Nat) : Nat → Nat
  | 0 => 1
  | p+1 => (z+p)*rise z p

theorem rise_shift (z p : Nat) : z*rise (z+1) p=(z+p)*rise z p := by
  induction p with
  | zero => simp [rise]
  | succ p ih =>
    rw [rise,rise]
    calc
      z * ((z + 1 + p) * rise (z+1) p) = (z+p+1)*(z*rise (z+1) p) := by grind
      _ = (z+p+1)*((z+p)*rise z p) := by rw [ih]
      _ = (z+(p+1))*((z+p)*rise z p) := by grind

-- Combining the hub-only inequality with the bounded leaf-level transfer.
theorem add_leaf (hub leaf total p a eta : Rat)
    (hhub : hub ≤ total*(1+p-2*a-3*eta/4))
    (hleaf : leaf ≤ total*(eta/4)) :
    hub+leaf ≤ total*(1+p-2*a-eta/2) := by grind [Rat.div_def]

#print axioms urn_ratio
#print axioms low_gap
#print axioms high_gap
#print axioms adjacent_compression
#print axioms repeated_color_mono
#print axioms split_three
#print axioms singleton_subgroup
#print axioms weighted_kill
#print axioms reserve
#print axioms rise_shift
#print axioms add_leaf
end FiniteNucleusGap5
