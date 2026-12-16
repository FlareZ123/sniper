import Std

namespace SingleAnomaly54

-- Graph bridges (transport, cycles, matching quotient) are proved in prose.
-- These are exact unbounded scalar consequences, not a finite census.
theorem alternatingDegreeIdentity (b1 b2 b3 b4 c1 c2 c3 c4 : Int) :
    (b1+c1)+(b3+c3)-(b2+c2)-(b4+c4) =
      (b1-b4)+(b3-b2)+(c1-c2)+(c3-c4) := by omega

theorem oneAnomalyNonzero (d g a b c e : Int)
    (ha : a=d ∨ a=d+g) (hb : b=d ∨ b=d+g)
    (hc : c=d ∨ c=d+g) (he : e=d ∨ e=d+g)
    (hab : a=d ∨ b=d) (hac : a=d ∨ c=d)
    (hae : a=d ∨ e=d) (hbc : b=d ∨ c=d)
    (hbe : b=d ∨ e=d) (hce : c=d ∨ e=d) :
    a+c-b-e=0 ∨ a+c-b-e=g ∨ a+c-b-e= -g := by omega

theorem doubledDefectExcludesSingle (alpha v : Int) (h : 0<alpha)
    (hv : v=0 ∨ v=2*alpha ∨ v= -(2*alpha)) :
    v ≠ alpha ∧ v ≠ -alpha := by omega

theorem zeroReverseOutsideHigh (x y d bu cv bt ct : Int)
    (hd : d=x+y+2) (hu : bu=x+2) (hv : cv=y+2)
    (hb : bt=bu) (hc : ct=cv) : bt+ct ≠ d+1 := by omega

theorem zeroReverseEndpointHigh (x y br cr cv d : Int)
    (hbr : br=x+1) (hcr : cr=y+1) (h1 : x+cv=d)
    (h2 : br+cr=d) : cv ≠ y := by omega

theorem redRectangleDifference (bu br cu cr bydeg bz cy cz : Int)
    (h1 : bydeg=bu) (h2 : bz=br) (h3 : cy=cz) (h4 : cr=cu+1) :
    (br+cr)-(bu+cu) = (bz+cz)-(bydeg+cy)+1 := by omega

theorem oneSideAnomalyAtU (y d g bu cy cz : Int)
    (hd : d=y+2) (hb : bu+y=d+g)
    (hcy : cy=d-bu) (hcz : cz=d-1) (heq : cy=cz) :
    g= -1 ∧ bu=1 := by omega

theorem oneSideAnomalyAtWitness (y d g bu cy cz : Int)
    (hd : y+2=d+g) (hb : bu+y=d)
    (hcy : cy=d-bu) (hcz : cz=d-1) (heq : cy=cz) :
    g=1 ∧ bu=1 ∧ d=y+1 := by omega

theorem oneSideOutsideHigh (y d bu bt ct : Int)
    (hy : y=1) (hd : d=y+2) (hb : bu=2) (hbt : bt=bu)
    (hct : bt+ct=d+1) : ct=2 := by omega

theorem oneSideOutsideLow (y d bu bt ct : Int)
    (hy : y=1) (hd : d=y+2) (_hb : bu=2) (hbt : bt=1)
    (hct : bt+ct=d-1) : d=3 ∧ ct=1 := by omega

theorem excessAnomalyAtEndpointImpossible (p d ds dv : Int)
    (hp : 2≤p) (hs : ds=2) (hv : p+1≤dv)
    (h1 : ds=d) (h2 : dv=d) : False := by omega

theorem excessDegrees (p d ds g bu cv cu bv : Int)
    (hs : ds=2) (hg : g= -(2*(p-1))) (hd : ds=d+g)
    (hb : bu=p) (hc : cv=p) (hu : bu+cu=d) (hv : bv+cv=d) :
    d=2*p ∧ cu=p ∧ bv=p := by omega

theorem oneOddQuotientDegreeImpossible (root rest edges : Int)
    (hroot : root % 2 = 1) (hrest : rest % 2 = 0)
    (hsum : root+rest=2*edges) : False := by omega

theorem sumEvenList (xs : List Int) (h : ∀ x ∈ xs, x % 2=0) : xs.sum % 2=0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x % 2=0 := h x (by simp)
    have ht : ∀ z ∈ xs, z % 2=0 := by intro z hz; exact h z (by simp [hz])
    have hs := ih ht
    simp only [List.sum_cons]
    omega

theorem quotientHandshakeImpossible (root : Int) (rest : List Int) (edges : Int)
    (hr : root % 2=1) (he : ∀ x ∈ rest, x % 2=0)
    (hs : root+rest.sum=2*edges) : False :=
  oneOddQuotientDegreeImpossible root rest.sum edges hr (sumEvenList rest he) hs

theorem oddProductFactors (a b : Nat) (h : (a*b)%2=1) : a%2=1 ∧ b%2=1 := by
  rw [Nat.mul_mod] at h
  have ha : a%2<2 := Nat.mod_lt _ (by decide)
  have hb : b%2<2 := Nat.mod_lt _ (by decide)
  have ha' : a%2=0 ∨ a%2=1 := by omega
  have hb' : b%2=0 ∨ b%2=1 := by omega
  rcases ha' with ha'|ha' <;> rcases hb' with hb'|hb' <;> simp_all

theorem handshakeOddFactors (p n : Nat) (h : (p*n+1)%2=0) :
    p%2=1 ∧ n%2=1 := by
  have h' : (p*n)%2=1 := by omega
  exact oddProductFactors p n h'

theorem rootDeficitHandshake (d n : Nat) (h : 1≤d*n)
    (he : (d*n-1)%2=0) : d%2=1 ∧ n%2=1 := by
  apply oddProductFactors
  omega

#print axioms alternatingDegreeIdentity
#print axioms oneAnomalyNonzero
#print axioms doubledDefectExcludesSingle
#print axioms zeroReverseOutsideHigh
#print axioms zeroReverseEndpointHigh
#print axioms redRectangleDifference
#print axioms oneSideAnomalyAtU
#print axioms oneSideAnomalyAtWitness
#print axioms oneSideOutsideHigh
#print axioms oneSideOutsideLow
#print axioms excessAnomalyAtEndpointImpossible
#print axioms excessDegrees
#print axioms quotientHandshakeImpossible
#print axioms handshakeOddFactors
#print axioms rootDeficitHandshake
end SingleAnomaly54
