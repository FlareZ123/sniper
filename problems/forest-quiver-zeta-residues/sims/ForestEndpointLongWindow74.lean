import Lean
set_option linter.unusedVariables false
namespace ForestEndpointLongWindow74

-- The mass geometry puts both competitor and C denominator after H+2g.
theorem initial_window (d g v eta t beta S b c M B B1 T E C : Int)
    (heta : 0<eta) (hb : 0<beta) (hbt : beta<t) (ht : t<eta)
    (heg : eta<=g) (hd : 5*g<d) (hv : d<=v)
    (hS : S=v-g+eta-t) (hB : b=g+beta) (hc : c=t-beta)
    (hM : 2*v+2*eta<=M) (hTot : M=S+B+c)
    (hB1 : b+v<B1) (hT : B+B1<=T) (hE : E=T-S) (hC : C=M-b) :
    v+3*g<E ∧ v+3*g<C := by omega

-- Long moment window: all nonlinear corrections and the C factor occur late.
theorem long_window (d g v eta t S DQ C E : Int)
    (heta : 0<eta) (ht : 0<t) (hte : t<eta) (heg : eta<=g)
    (hd : 5*g<d) (hv : d<=v) (hS : S=v-g+eta-t)
    (hD : DQ=v+eta) (hC : 2*(S+g)+2*g<=C) (hE : C<E) :
    v+g+d<C ∧ v+g+d<E ∧ v+g+d<2*S+4*g ∧
    v+g+d<S+DQ+2*g ∧ v+g+d<2*DQ+g ∧
    v+g<S+2*g ∧ v+g<DQ+g := by omega

-- Replacing a digit after d+g first affects the linear moments at d+2g.
theorem replacement_margin (d g v eta t S DQ e : Int)
    (heta : 0<eta) (ht : 0<t) (hte : t<eta) (heg : eta<=g)
    (hS : S=v-g+eta-t) (hD : DQ=v+eta) (he : d+g<=e) :
    v+g+d<S+e+g ∧ v+g+d<DQ+e+g := by omega

-- Exactly two eta-grid blocks precede the next off-grid term.
theorem grid_location (v g eta t S : Int)
    (heta : 0<eta) (ht : 0<t) (hte : t<eta) (heg : eta<=g)
    (hS : S=v-g+eta-t) :
    v+g<S+2*g ∧ S+2*g<v+g+eta ∧ S+2*g<v+2*g ∧
    v+2*g<S+3*g := by omega

-- Two distinct grid positions and one strictly interior nonaligned position.
theorem at_least_three (v g eta t S : Int)
    (heta : 0<eta) (ht : 0<t) (hte : t<eta) (heg : eta<=g)
    (hS : S=v-g+eta-t) : v+eta<S+2*g ∧ S+2*g<v+2*g := by omega

-- Finite no-carry window: a carry from a positive exponent after H is late.
theorem carry_late (H d e k : Nat) (hd : 0<d) (he : H<e) (hk : 0<k) :
    H+d<e+k*d := by
  have h := Nat.mul_le_mul_right d (show 1<=k by omega)
  simp at h
  omega

-- Dividing the primitive compression condition by the coprime label factor.
theorem label_compression (eta0 t j k : Nat) (hcop : eta0.Coprime t)
    (hjk : k<=j) (hj : j<eta0) (hd : eta0 ∣ (j-k)*t) : j=k := by
  have hdiv : eta0 ∣ j-k := hcop.dvd_of_dvd_mul_right hd
  by_cases h : j=k
  · exact h
  · have hp : 0<j-k := by omega
    have hl := Nat.le_of_dvd hp hdiv
    omega

-- The even-character mass deficit strictly exceeds the geometric error.
theorem deficit (S c d g v eta beta f ell M : Int)
    (hS : S+c=v-g+eta-beta) (hb : beta<eta) (hv : d<=v)
    (hg : 0<g) (hd : 5*g<d) (hf : 0<f) (hM : M=f*d) (hell : 2*f<=ell-1) :
    3*M<2*(ell-1)*(S+c) := by
  have hsc : 4*d<5*(S+c) := by omega
  have hpos : 0<S+c := by
    have hdp : 0<d := by omega
    omega
  have h1 := Int.mul_le_mul_of_nonneg_right hell (show 0<=2*(S+c) by omega)
  have h2 := Int.mul_lt_mul_of_pos_left hsc hf
  have h3 := Int.mul_lt_mul_of_pos_left h2 (show (0:Int)<4 by decide)
  -- 16fd < 20f(S+c), and 15fd < 16fd.
  have hp := Int.mul_pos hf (show 0<d by omega)
  grind

end ForestEndpointLongWindow74
#print axioms ForestEndpointLongWindow74.initial_window
#print axioms ForestEndpointLongWindow74.long_window
#print axioms ForestEndpointLongWindow74.replacement_margin
#print axioms ForestEndpointLongWindow74.grid_location
#print axioms ForestEndpointLongWindow74.at_least_three
#print axioms ForestEndpointLongWindow74.carry_late
#print axioms ForestEndpointLongWindow74.label_compression
#print axioms ForestEndpointLongWindow74.deficit
