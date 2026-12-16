import Std

namespace IntersectionProxy15

-- A row has a bit on every column of its exceptional interval. If the
-- first 1 and last 0 each have at most h incomparable partners, then
-- there are at most h zero bits and h one bits in this interval.
def ones : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + ones bs

def zeros : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 0 else 1) + zeros bs

theorem binaryMass (xs : List Bool) : ones xs + zeros xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons b bs ih => cases b <;> simp [ones, zeros, List.length_cons] <;> omega

theorem inversionWindow (xs : List Bool) (h : Nat)
    (h1 : ones xs ≤ h) (h0 : zeros xs ≤ h) : xs.length ≤ 2*h := by
  have := binaryMass xs
  omega

-- Formalize the graph injection underlying the width bound: all the
-- 1-bits can be charged to the last zero, all 0-bits to the first one.
-- The following generic finite charge count uses lists of distinct
-- column identifiers; no graph-edge multiplicity can inflate the count.
theorem binaryCharge {α : Type} (xs : List α) (bit : α → Bool)
    (h : Nat) (hs : (xs.map bit).length = xs.length)
    (h1 : ones (xs.map bit) ≤ h) (h0 : zeros (xs.map bit) ≤ h) :
    xs.length ≤ 2*h := by
  rw [← hs]
  exact inversionWindow _ h h1 h0

-- An actual finite adjacency-count version: the exceptional window is a
-- sublist of the distinct column list. Every zero is adjacent to its
-- first-one endpoint and every one to its last-zero endpoint.
theorem filterMass {α : Type} (p : α → Bool) (xs : List α) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases e : p a <;> simp [e] <;> omega

theorem chargeFilter {α : Type} (all win : List α) (p adj : α → Bool)
    (hsub : win.Sublist all)
    (hcharge : ∀ x ∈ win, p x = true → adj x = true)
    (hdeg : (all.filter adj).length ≤ h) : (win.filter p).length ≤ h := by
  have sub₁ : (win.filter p).Sublist all := List.filter_sublist.trans hsub
  have sub₂ := sub₁.filter adj
  have eq : (win.filter p).filter adj = win.filter p := by
    apply List.filter_eq_self.mpr
    intro x hx
    exact hcharge x (List.mem_filter.mp hx).1 (List.mem_filter.mp hx).2
  rw [eq] at sub₂
  exact Nat.le_trans sub₂.length_le hdeg

theorem adjacencyWindow {α : Type} (all win : List α) (bit : α → Bool)
    (left right : α → Bool) (hsub : win.Sublist all)
    (hleft : ∀ x ∈ win, bit x = false → left x = true)
    (hright : ∀ x ∈ win, bit x = true → right x = true)
    (dl : (all.filter left).length ≤ h)
    (dr : (all.filter right).length ≤ h) : win.length ≤ 2*h := by
  have h1 := chargeFilter all win bit right hsub hright dr
  have h0 := chargeFilter all win (fun x => !bit x) left hsub (by
    intro x hx hb
    apply hleft x hx
    cases e : bit x <;> simp_all) dl
  have hm := filterMass bit win
  omega

-- A window contained in a union of consecutive width-h bands touches
-- at most three bands when its length is at most 2h.  Division is
-- avoided in the statement: a,b are the first and last band indexes.
theorem threeBands (h i j a b : Nat) (hh : 0 < h)
    (hi : a*h ≤ i) (hi' : i < (a+1)*h)
    (hj : b*h ≤ j) (hj' : j < (b+1)*h)
    (hlen : j+1 ≤ i+2*h) : b ≤ a+2 := by
  by_cases hb : b ≤ a+2
  · exact hb
  have hab : a+3 ≤ b := by omega
  have hm := Nat.mul_le_mul_right h hab
  have e1 : (a+3)*h = a*h + 3*h := by rw [Nat.add_mul]
  have e2 : (a+1)*h = a*h + h := by simp [Nat.add_mul]
  omega

-- Handshaking: if X bounds the number of internal crossings, and H
-- wires have degree > h, their degree mass bounds H*(h+1) <= 2X.
-- The arithmetic consequence is a linear bound on H at X <= C*h^2.
theorem highDegreeBound (H h X C : Nat) (hh : 0 < h)
    (hd : H*(h+1) ≤ 2*X) (hx : X ≤ C*h*h) : H ≤ 2*C*h := by
  by_cases ht : H ≤ 2*C*h
  · exact ht
  have hbig : 2*C*h+1 ≤ H := by omega
  have hm := Nat.mul_le_mul_right h hbig
  have hsmall : H*h ≤ H*(h+1) := Nat.mul_le_mul_left H (by omega)
  have hmul := Nat.mul_le_mul_left 2 hx
  have e : (2*C*h+1)*h = 2*(C*h*h)+h := by
    simp only [Nat.add_mul, Nat.one_mul, Nat.mul_assoc]
  omega

-- Proxy augmentation: there are at most q(q-1)/2 vertices and at
-- most q(q+1)/2+1 distinct sign types, hence at most q^2+1 marks.
-- Use the doubled form to avoid integer division.
theorem proxyCap (q p v : Nat)
    (hp : 2*p ≤ q*q+q+2) (hv : 2*v+q ≤ q*q) :
    p+v ≤ q*q+1 := by omega

-- The exact edge invariant: separate exceptional and full-suffix
-- domains by one cutoff. This abstract form is independent of geometry.
theorem edgeSplit (edge exc suffix : Bool)
    (h : edge = (exc || suffix)) (hd : (exc && suffix) = false) :
    (if edge then 1 else 0) = (if exc then 1 else 0) + (if suffix then 1 else 0) := by
  cases edge <;> cases exc <;> cases suffix <;> first | rfl | contradiction | simp at h | simp at hd

#print axioms binaryMass
#print axioms inversionWindow
#print axioms binaryCharge
#print axioms filterMass
#print axioms chargeFilter
#print axioms adjacencyWindow
#print axioms threeBands
#print axioms highDegreeBound
#print axioms proxyCap
#print axioms edgeSplit
end IntersectionProxy15
