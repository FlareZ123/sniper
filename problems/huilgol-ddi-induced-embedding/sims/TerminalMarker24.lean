import Std

namespace TerminalMarker24

/-- The antiregular graph on positions 1 through w joins distinct i,j
    precisely when w+1 <= i+j. Its internal degrees are given by this
    formula: the candidate neighbors form an interval of i positions, and
    one position is removed if it is i itself. -/
def antiDeg (w i : Nat) : Nat := i - if w+1 <= 2*i then 1 else 0

def selected (w : Nat) : Nat := w/2+1

/-- The unique collision in the antiregular degree sequence. -/
theorem collision (w i j : Nat) (hi : 1<=i) (hij : i<j) (hj : j<=w)
    (he : antiDeg w i=antiDeg w j) : i=w/2 /\ j=selected w := by
  unfold antiDeg at he
  unfold selected
  split at he <;> split at he <;> omega

/-- The selected position is the upper vertex in the repeated pair. -/
theorem selected_valid (w : Nat) (hw : 2<=w) :
    1<=selected w /\ selected w<=w /\ antiDeg w (w/2)=antiDeg w (selected w) := by
  unfold selected antiDeg
  split <;> split <;> omega

/-- Total degree adds one for the stem hub, plus one at the selected
    terminal that supports a private path of length two. -/
def totalDeg (w i : Nat) : Nat := antiDeg w i+1+if i=selected w then 1 else 0

theorem equal_degree_selected (w i j : Nat) (hi : 1<=i) (hij : i<j) (hj : j<=w)
    (he : totalDeg w i=totalDeg w j) : i=selected w \/ j=selected w := by
  by_cases hs : i=selected w
  · exact Or.inl hs
  by_cases ht : j=selected w
  · exact Or.inr ht
  have ha : antiDeg w i=antiDeg w j := by
    simpa [totalDeg,hs,ht] using he
  exact False.elim (ht (collision w i j hi hij hj ha).2)

/-- All terminal vertices have the same contributions from outside their
    cluster except for the private two-edge tail. Among the cluster and hub,
    distances are at most two. Thus the selected terminal has no additional
    coefficients at distances >=3, while any other terminal sees the tail
    endpoint at distance >=3. Degree or a high coefficient separates every
    pair. -/
theorem terminal_separation (w i j : Nat) (hi : 1<=i) (hij : i<j) (hj : j<=w)
    (p : Nat -> Nat -> Nat) (tailEndDist : Nat -> Nat)
    (hdeg : forall u, 1<=u -> u<=w -> p u 1=totalDeg w u)
    (hsel : forall k, 3<=k -> p (selected w) k=0)
    (hother : forall u, 1<=u -> u<=w -> Not (u=selected w) ->
      3<=tailEndDist u /\ 0<p u (tailEndDist u)) :
    Exists fun k => Not (p i k=p j k) := by
  by_cases h : totalDeg w i=totalDeg w j
  · rcases equal_degree_selected w i j hi hij hj h with hs | ht
    · have hne : Not (j=selected w) := by omega
      have hh := hother j (by omega) hj hne
      refine ⟨tailEndDist j, ?_⟩
      rw [hs,hsel _ hh.1]
      omega
    · have hne : Not (i=selected w) := by omega
      have hh := hother i hi (by omega) hne
      refine ⟨tailEndDist i, ?_⟩
      rw [ht,hsel _ hh.1]
      omega
  · refine ⟨1, ?_⟩
    rw [hdeg i hi (by omega),hdeg j (by omega) hj]
    exact h

/-- The shared first stem edge improves the internal distance bound for
    two nonroot vertices by two. With gadget height g+3, the shifted
    marker width is read at a+g+2, beyond every internal distance from a
    positive-depth vertex (including distance to the root). -/
theorem width_exponent_high (a g d : Nat) (ha : 1<=a) (hg : 1<=g)
    (hd : d<=g+3) (hdist : Nat)
    (hbound : if d=0 then hdist<=a else hdist<=a+d-2) :
    hdist<a+g+2 := by
  split at hbound <;> omega

/-- Same group: root profiles contribute one internal vertex at g+2;
    at all positive depths the internal coefficient is zero there. This
    is exactly the cancellation needed at the shifted width layer. -/
theorem width_distinguishes (a w w' I I' : Nat)
    (hI : I=if a=0 then 1 else 0) (hI' : I'=if a=0 then 1 else 0)
    (hne : Not (w=w')) : Not ((I:Int)-(w:Int)=(I':Int)-(w':Int)) := by
  omega

#print axioms collision
#print axioms selected_valid
#print axioms equal_degree_selected
#print axioms terminal_separation
#print axioms width_exponent_high
#print axioms width_distinguishes

end TerminalMarker24
