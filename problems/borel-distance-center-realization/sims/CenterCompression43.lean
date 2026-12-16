import Std

/-! Integer-coordinate ordered-additive core for the finite compression theorem.
    Real intervals, Baire category and arbitrary finite iteration are handled
    analytically in the manuscript. Midpoint identities avoid division. -/
namespace CenterCompression43

/-- A backward preimage stays in the central interval on a left-anchor step. -/
theorem backward_left {a b y w z p q : Int}
    (hy : a ≤ y) (hhalf : 2*y ≤ a+b) (hlen : 2*q ≤ b-a)
    (hp : 0 ≤ p) (hlo : p ≤ y-w) (hhi : y-w ≤ q)
    (hz : z = 2*y-w) : a ≤ z ∧ z ≤ b := by omega

theorem backward_right {a b y w z p q : Int}
    (hy : y ≤ b) (hhalf : a+b ≤ 2*y) (hlen : 2*q ≤ b-a)
    (hp : 0 ≤ p) (hlo : p ≤ w-y) (hhi : w-y ≤ q)
    (hz : z = 2*y-w) : a ≤ z ∧ z ≤ b := by omega

/-- A net bracket around the preimage is remote from the chosen anchor. -/
theorem remote_left {y w z u v M e : Int}
    (he : 0 < e) (hw : 2*M+e ≤ y-w) (hz : z = 2*y-w)
    (hu : z-(2*M+e) ≤ u) (huv : u ≤ v) :
    2*M < u-w ∧ 2*M < v-w := by omega

theorem remote_right {y w z u v M e : Int}
    (he : 0 < e) (hw : 2*M+e ≤ w-y) (hz : z = 2*y-w)
    (hv : v ≤ z+(2*M+e)) (huv : u ≤ v) :
    2*M < w-v ∧ 2*M < w-u := by omega

/-- Averaging contracts a symmetric bracket around the target. -/
theorem bracket_contract {y w z u v U V E : Int}
    (hz : z = 2*y-w) (hu : z-E ≤ u) (hl : u ≤ z)
    (hr : z ≤ v) (hv : v ≤ z+E)
    (hU : 2*U = u+w) (hV : 2*V = v+w) :
    2*(y-U) ≤ E ∧ U ≤ y ∧ y ≤ V ∧ 2*(V-y) ≤ E ∧
    2*(V-U) = v-u := by omega

/-- A terminal bracket remains inside the initial permitted separation. -/
theorem short_bracket {u v y c : Int}
    (hu : u ≤ y) (hv : y ≤ v) (hw : v-u ≤ 2*c) :
    u ≤ y ∧ y ≤ v ∧ v-u ≤ 2*c := by omega

/-- Midpoint defects near the left edge only use the preserved left band. -/
theorem left_locality {u v x M : Int}
    (hu : 0 ≤ u) (horder : u ≤ v) (hx : 2*x = u+v)
    (hedge : x ≤ 3*M) :
    0 ≤ u ∧ u ≤ 6*M ∧ 0 ≤ v ∧ v ≤ 6*M := by omega

theorem right_locality {u v x S M : Int}
    (hv : v ≤ S) (horder : u ≤ v) (hx : 2*x = u+v)
    (hedge : S-3*M ≤ x) :
    S-6*M ≤ u ∧ u ≤ S ∧ S-6*M ≤ v ∧ v ≤ S := by omega

/-- A translated edge preserves midpoint and half-separation equations. -/
theorem shift_invariant {u v x t s : Int}
    (hx : 2*x = u+v) (ht : 2*t = v-u) :
    2*(x+s) = (u+s)+(v+s) ∧ 2*t = (v+s)-(u+s) := by omega

/-- The two preserved 6M edge bands in a long hull are disjoint. -/
theorem edge_separation {S M : Int} (hM : 0 < M) (hS : 12*M < S) :
    6*M < S-6*M ∧ 3*M < S-3*M ∧ 6*M < 9*M := by omega

/-- At most floor(6M/c)+1 components follow from the span bound. -/
theorem component_count {c M n span : Int}
    (hg : 2*(c*(n-1)) ≤ span) (hs : span ≤ 12*M) :
    c*(n-1) ≤ 6*M := by omega

#print axioms backward_left
#print axioms backward_right
#print axioms remote_left
#print axioms remote_right
#print axioms bracket_contract
#print axioms short_bracket
#print axioms left_locality
#print axioms right_locality
#print axioms shift_invariant
#print axioms edge_separation
#print axioms component_count
end CenterCompression43
