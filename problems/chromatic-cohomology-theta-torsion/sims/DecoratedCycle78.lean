import Std

namespace DecoratedCycle78

/-- Exponents of actual surviving monomials after top truncation at x^(m-1). -/
def TopBox {V : Type} (m : Nat) (e : V → Nat) : Prop :=
  ∀ v, e v < m - 1

/-- Exponents in the support-shifted monomial lattice of A_(m-2). -/
def SmallBox {V : Type} (m : Nat) (q : V → Nat) : Prop :=
  ∀ v, q v < m - 2

def Supp {V : Type} (e : V → Nat) (U : V → Prop) : Prop :=
  ∀ v, 0 < e v ↔ U v

def Down {V : Type} (e : V → Nat) : V → Nat := fun v => e v - 1

def Up {V : Type} (U : V → Prop) [DecidablePred U] (q : V → Nat) : V → Nat :=
  fun v => if U v then q v + 1 else 0

/-- Exact, two-way monomial shift on the whole support, including empty support. -/
theorem support_down {V : Type} {m : Nat} (hm : 3 ≤ m)
    {e : V → Nat} {U : V → Prop} (he : TopBox m e) (hU : Supp e U) :
    SmallBox m (Down e) ∧ ∀ v, ¬ U v → Down e v = 0 := by
  constructor
  · intro v
    have h := he v
    unfold Down
    omega
  · intro v hv
    have h : ¬ 0 < e v := fun h => hv ((hU v).mp h)
    unfold Down
    omega

theorem support_up {V : Type} {m : Nat} (hm : 3 ≤ m)
    {q : V → Nat} (U : V → Prop) [DecidablePred U] (hq : SmallBox m q) :
    TopBox m (Up U q) ∧ Supp (Up U q) U := by
  constructor
  · intro v
    have h := hq v
    unfold Up
    split <;> omega
  · intro v
    unfold Up
    split <;> simp_all

theorem up_down {V : Type} {e : V → Nat} (U : V → Prop)
    [DecidablePred U] (hU : Supp e U) : Up U (Down e) = e := by
  funext v
  have h := hU v
  by_cases hv : U v
  · have he := (hU v).mpr hv
    simp [Up, Down, hv]
    omega
  · have he : ¬ 0 < e v := fun h => hv ((hU v).mp h)
    simp [Up, hv]
    omega

theorem down_up {V : Type} {q : V → Nat} (U : V → Prop)
    [DecidablePred U] (hout : ∀ v, ¬ U v → q v = 0) : Down (Up U q) = q := by
  funext v
  by_cases hv : U v
  · simp [Down, Up, hv]
  · simp [Down, Up, hv, hout v hv]

/-- The actual exponent vector of a monomial multiple of the edge summand x_u^r x_v^s. -/
def EdgeTerm {V : Type} [DecidableEq V] (p : V → Nat) (u v : V) (r s : Nat) : V → Nat :=
  fun w => p w + (if w = u then r else 0) + (if w = v then s else 0)

/-- Support of every surviving original edge term is exactly supp(p) ∪ {u,v}. -/
theorem edge_support {V : Type} [DecidableEq V] {m : Nat}
    {p : V → Nat} {u v : V} (huv : u ≠ v) {r s : Nat}
    (hrs : r + s = m - 1) (hbox : TopBox m (EdgeTerm p u v r s)) :
    0 < r ∧ 0 < s ∧ Supp (EdgeTerm p u v r s) (fun w => 0 < p w ∨ w = u ∨ w = v) := by
  have hr := hbox u
  have hs := hbox v
  simp [EdgeTerm, huv, Ne.symm huv] at hr hs
  have hrp : 0 < r := by omega
  have hsp : 0 < s := by omega
  refine ⟨hrp, hsp, ?_⟩
  intro w
  unfold EdgeTerm
  by_cases hwu : w = u <;> by_cases hwv : w = v <;> simp_all <;> omega

/-- Downshift the multiplier on the other support vertices, but not the endpoints. -/
def ShiftMultiplier {V : Type} [DecidableEq V] (p : V → Nat) (u v : V) : V → Nat :=
  fun w => if w = u ∨ w = v then p w else p w - 1

/-- Literal relation-column equality after the support shift. No graph finiteness
assumption is needed for this pointwise identity. -/
theorem edge_down {V : Type} [DecidableEq V] {p : V → Nat} {u v : V}
    (huv : u ≠ v) {r s : Nat} (hr : 0 < r) (hs : 0 < s) :
    Down (EdgeTerm p u v r s) =
      EdgeTerm (ShiftMultiplier p u v) u v (r-1) (s-1) := by
  funext w
  unfold Down EdgeTerm ShiftMultiplier
  by_cases hwu : w = u <;> by_cases hwv : w = v <;> simp_all <;> omega

/-- Each h_(m-1) term surviving top truncation has a unique reduced h_(m-3) term. -/
theorem surviving_term_exact {V : Type} [DecidableEq V] {m : Nat} (hm : 4 ≤ m)
    {p : V → Nat} {u v : V} (huv : u ≠ v) {r s : Nat} (hrs : r+s=m-1)
    (hbox : TopBox m (EdgeTerm p u v r s)) :
    (r-1)+(s-1)=m-3 ∧ SmallBox m (EdgeTerm (ShiftMultiplier p u v) u v (r-1) (s-1)) ∧
    (r-1)+1=r ∧ (s-1)+1=s := by
  obtain ⟨hr,hs,hU⟩ := edge_support huv hrs hbox
  have hsmall := (support_down (by omega : 3 ≤ m) hbox hU).1
  rw [edge_down huv hr hs] at hsmall
  exact ⟨by omega,hsmall,by omega,by omega⟩

/-- Inverse multiplier shift on an actual chosen support U. -/
def LiftMultiplier {V : Type} [DecidableEq V] (U : V → Prop) [DecidablePred U]
    (q : V → Nat) (u v : V) : V → Nat :=
  fun w => if w = u ∨ w = v then q w else if U w then q w + 1 else 0

/-- Every reduced edge relation in the induced graph on U is the exact image of
an original relation. The complete exponent vector, not only its total degree,
is reconstructed. -/
theorem lift_edge_term {V : Type} [DecidableEq V] {q : V → Nat}
    (U : V → Prop) [DecidablePred U] {u v : V} (huv : u ≠ v)
    (hu : U u) (hv : U v) (hout : ∀ w, ¬ U w → q w = 0) (a b : Nat) :
    EdgeTerm (LiftMultiplier U q u v) u v (a+1) (b+1) =
      Up U (EdgeTerm q u v a b) := by
  funext w
  unfold EdgeTerm LiftMultiplier Up
  by_cases hwu : w = u
  · subst w
    simp [hu, huv]
    omega
  · by_cases hwv : w = v
    · subst w
      simp [hv, Ne.symm huv]
      omega
    · by_cases hw : U w <;> simp [hwu, hwv, hw]

theorem reduced_term_lift {V : Type} [DecidableEq V] {m : Nat} (hm : 4 ≤ m)
    {q : V → Nat} (U : V → Prop) [DecidablePred U] {u v : V}
    (huv : u ≠ v) (hu : U u) (hv : U v) (hout : ∀ w, ¬ U w → q w=0)
    {a b : Nat} (hab : a+b=m-3) (hq : SmallBox m (EdgeTerm q u v a b)) :
    (a+1)+(b+1)=m-1 ∧
    TopBox m (EdgeTerm (LiftMultiplier U q u v) u v (a+1) (b+1)) ∧
    Supp (EdgeTerm (LiftMultiplier U q u v) u v (a+1) (b+1)) U := by
  have h := support_up (by omega : 3 ≤ m) U hq
  rw [← lift_edge_term U huv hu hv hout a b] at h
  exact ⟨by omega,h⟩

/-- Ordinary odd-cycle torsion lies exactly one grade above top-truncated odd-cycle torsion. -/
theorem odd_cycle_degree (m l : Nat) (hm : 4 ≤ m) :
    (m-1)+l*(m-2) = ((2*l+1)+(m-3)+l*(m-4))+1 := by
  have h1 : m-1 = (m-3)+2 := by omega
  have h2 : m-2 = (m-4)+2 := by omega
  rw [h1,h2,Nat.mul_add]
  omega

theorem exceptional_degree (m l : Nat) (hm : 4 ≤ m) :
    (2*l+1)+(m-3)+l*(m-4) = (l+1)*(m-2) := by
  have h1 : m-2 = (m-4)+2 := by omega
  rw [h1,Nat.add_mul,Nat.mul_add]
  omega

/-- Each odd/even run length contributes the appropriate remainder to its parity count. -/
def oddCount : List Nat → Nat
  | [] => 0
  | a::as => a % 2 + oddCount as

def halfSum : List Nat → Nat
  | [] => 0
  | a::as => a / 2 + halfSum as

theorem run_parity (ls : List Nat) : ls.sum = 2*halfSum ls + oddCount ls := by
  induction ls with
  | nil => rfl
  | cons a as ih =>
    simp [halfSum, oddCount, List.sum_cons]
    omega

/-- The exponent is independent of the number of odd gaps, once the total B length is fixed. -/
theorem total_shift (m b q h s : Nat)
    (hpar : b = 2*h+(2*q+1)) :
    (s+h+(q+1))*(m-2) = (s+(b+1)/2)*(m-2) := by
  congr 1
  omega

#print axioms support_down
#print axioms support_up
#print axioms up_down
#print axioms down_up
#print axioms edge_support
#print axioms edge_down
#print axioms surviving_term_exact
#print axioms lift_edge_term
#print axioms reduced_term_lift
#print axioms odd_cycle_degree
#print axioms exceptional_degree
#print axioms run_parity
#print axioms total_shift

end DecoratedCycle78
