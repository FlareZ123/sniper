import Std

/-! A connector label is `none` for a mark and `some j` for a vertex
of connector j, including its attached far leaves. Hubs have been removed
from a far-to-far five-path by FarEar143.far_path5_avoids. These lemmas
make the terminal-length decomposition independent of hub adjacency. -/
namespace LocalParity143

variable {V : Type} (E : V -> V -> Prop) (lab : V -> Option Nat)

def Consistent : Prop :=
  forall u v i j, E u v -> lab u = some i -> lab v = some j -> i = j

def NoMarkNeighbor (u : V) : Prop := forall v, E u v -> lab v ≠ none

theorem neighbor_label {u v : V} {i : Nat}
    (hc : Consistent E lab) (hu : lab u = some i)
    (he : E u v) (hv : lab v ≠ none) : lab v = some i := by
  cases h : lab v with
  | none => exact False.elim (hv h)
  | some j => have hij := hc u v i j he hu h; simp [hij]

-- Endpoint segments of a literal five-path cannot switch connector
-- except at one or both of the two middle vertices, which must be marks.
theorem five_terminal_labels {u a b c d v : V} {i j : Nat}
    (hc : Consistent E lab) (sym : forall x y, E x y -> E y x)
    (hu : lab u = some i) (hv : lab v = some j)
    (nu : NoMarkNeighbor E lab u) (nv : NoMarkNeighbor E lab v)
    (e1 : E u a) (e2 : E a b) (e3 : E b c) (e4 : E c d) (e5 : E d v) :
    lab a = some i /\ lab d = some j /\
      (lab b = none \/ lab b = some i) /\
      (lab c = none \/ lab c = some j) /\
      (i ≠ j -> lab b = none \/ lab c = none) := by
  have ha := neighbor_label E lab hc hu e1 (nu a e1)
  have hd := neighbor_label E lab hc hv (sym d v e5) (nv d (sym d v e5))
  have hb : lab b = none \/ lab b = some i := by
    by_cases h : lab b = none
    · exact Or.inl h
    · exact Or.inr (neighbor_label E lab hc ha e2 h)
  have hh : lab c = none \/ lab c = some j := by
    by_cases h : lab c = none
    · exact Or.inl h
    · exact Or.inr (neighbor_label E lab hc hd (sym c d e4) h)
  refine ⟨ha, hd, hb, hh, ?_⟩
  intro hij
  rcases hb with h | h
  · exact Or.inl h
  · rcases hh with k | k
    · exact Or.inr k
    · exact False.elim (hij (hc b c i j e3 h k))

-- In the same connector every nonmark on the five-path is in that
-- connector. If both middle vertices are marks their intervening edge
-- belongs to the local marked closure, not to an omitted connector.
theorem same_connector_five {u a b c d v : V} {i : Nat}
    (hc : Consistent E lab) (sym : forall x y, E x y -> E y x)
    (hu : lab u = some i) (hv : lab v = some i)
    (nu : NoMarkNeighbor E lab u) (nv : NoMarkNeighbor E lab v)
    (e1 : E u a) (e2 : E a b) (e3 : E b c) (e4 : E c d) (e5 : E d v) :
    lab a = some i /\ lab d = some i /\
      (lab b = none \/ lab b = some i) /\
      (lab c = none \/ lab c = some i) := by
  obtain ⟨ha,hd,hb,hc',_⟩ := five_terminal_labels E lab hc sym hu hv nu nv e1 e2 e3 e4 e5
  exact ⟨ha,hd,hb,hc'⟩

-- Scalar consequences of the incidence rank theorem: d+1 = rho+Q-f.
-- rBad includes the local repeated-port rank, but not marked edges.
theorem mixed_charge (d rho Q fg fb rBad : Int)
    (hIdentity : d + 1 = rho + Q - (fg + fb))
    (hParity : fg + rBad <= rho + 3) :
    Q + rBad <= d + 4 + fb := by omega

theorem good_charge (d rho Q f : Int)
    (hIdentity : d + 1 = rho + Q - f)
    (hParity : f <= rho + 3) : Q <= d + 4 := by omega

-- A neutral family with m four-links and l five-links uses f0=m+2*l
-- far vertices. Pairwise necessary marked edges between disjoint endpoint
-- sets give M >= f0*(f0-2). For f0>=3 this pays at least f0.
theorem neutral_charge (f0 M : Nat)
    (h : f0 * (f0 - 2) <= M) : f0 <= 2*M + 2 := by
  by_cases hs : f0 <= 2
  · omega
  · have hh : 1 <= f0 - 2 := by omega
    have hm := Nat.mul_le_mul_left f0 hh
    simp only [Nat.mul_one] at hm
    omega

theorem good_far_budget (Q M QJ f0 fpos f : Nat)
    (hQ : Q = M + QJ) (hf : f = f0 + fpos)
    (hpos : fpos <= 2*QJ) (hneut : f0 * (f0-2) <= M) :
    f <= 2*Q+2 := by
  have hh := neutral_charge f0 M hneut
  omega

theorem activation_charge (a M QJ Q am aj : Nat)
    (hQ : Q=M+QJ) (h : a<=am+aj)
    (hm : am<=2*M) (hj : aj<=2*QJ) : a<=2*Q := by omega

theorem good_order (d Q f n : Int)
    (hQ : Q<=d+4) (hf : f<=2*Q+2)
    (hn : n<=5*d+3+6*f) : n<=17*d+63 := by omega

theorem good_single_caps (d Q a f n : Int)
    (hd : d<=6) (hQ : Q<=d+4) (ha : a<=2*Q)
    (hf : f<=2*Q+2) (hn : n<=5*d+3+6*f) :
    Q<=10 /\ a<=20 /\ f<=22 /\ n<=165 := by omega

theorem good_multiple_caps (d Q a f n : Int)
    (hd : d<=0) (hQ : Q<=d+4) (ha : a<=2*Q)
    (hf : f<=2*Q+2) (hn : n<=5*d+3+6*f) :
    Q<=4 /\ a<=8 /\ f<=10 /\ n<=63 := by omega

-- Use the exact order identity instead of the coarser combined activation
-- budget. This is the bound used by the all-good multiple-component census.
theorem sharp_good_order (d rho Q a f n : Int)
    (hIdentity : d + 1 = rho + Q - f)
    (hOrder : n = 3*(a+rho)-3-d)
    (ha : a<=2*Q) : n<=3*Q+2*d+3*f := by omega

theorem sharp_good_caps (d Q a f n : Int)
    (hQ : Q<=d+4) (_ha : a<=2*Q) (hf : f<=2*Q+2)
    (hn : n<=3*Q+2*d+3*f) : n<=11*d+42 := by omega

theorem good_multi_bitmask (d Q a f n : Int)
    (hd : d<=0) (hQ : Q<=d+4) (_ha : a<=2*Q) (hf : f<=2*Q+2)
    (hn : n<=3*Q+2*d+3*f) : n<=42 /\ n+5+9<=64 := by omega

end LocalParity143
#print axioms LocalParity143.neighbor_label
#print axioms LocalParity143.five_terminal_labels
#print axioms LocalParity143.same_connector_five
#print axioms LocalParity143.mixed_charge
#print axioms LocalParity143.good_charge
#print axioms LocalParity143.neutral_charge
#print axioms LocalParity143.good_far_budget
#print axioms LocalParity143.activation_charge
#print axioms LocalParity143.good_order
#print axioms LocalParity143.good_single_caps
#print axioms LocalParity143.good_multiple_caps
#print axioms LocalParity143.sharp_good_order
#print axioms LocalParity143.sharp_good_caps
#print axioms LocalParity143.good_multi_bitmask
