import Std
namespace DenseK433

-- A62's definitions: c = x + sum max(1,j), u = x + sum j.
def tags : List Nat → Nat
  | [] => 0
  | j::js => j + tags js
def charges : List Nat → Nat
  | [] => 0
  | j::js => max 1 j + charges js
def zeros : List Nat → Nat
  | [] => 0
  | j::js => (if j=0 then 1 else 0) + zeros js

theorem chargeIdentity (js : List Nat) (x : Nat) :
    x + charges js = (x + tags js) + zeros js := by
  induction js with
  | nil => simp [charges, tags, zeros]
  | cons j js ih =>
    simp only [charges, tags, zeros]
    by_cases h : j=0
    · simp [h] at *; omega
    · simp [h]
      have hm : max 1 j = j := Nat.max_eq_right (by omega)
      rw [hm]; omega
#print axioms chargeIdentity

-- The old "all four zero" assertion is false already at the local ledger.
theorem fourNotAllZero :
    tags [1,1,0,0] = 2 ∧ charges [1,1,0,0] = 4 ∧ zeros [1,1,0,0] = 2 := by decide
#print axioms fourNotAllZero

theorem lightZeroLower (js : List Nat) (x : Nat)
    (hu : x + tags js = 2) (hc : 4 ≤ x + charges js) : 2 ≤ zeros js := by
  have := chargeIdentity js x
  omega
#print axioms lightZeroLower

-- S odd saturated vertices, D odd sites, us total site tags, uo odd
-- saturated tags, ue other saturated tags; B mutual edges; Q=16.
theorem denseSix (D S us uo ue : Nat)
    (hD : D ≤ 4) (hsite : 8 ≤ us) (hodd : 2*S ≤ uo)
    (hcon : us+uo+ue+4*6=32) : D+S ≤ 4 := by omega
#print axioms denseSix

theorem nearDenseBudget (D S us uo ue : Nat)
    (hD : D ≤ 4) (hsite : 8 ≤ us) (hodd : 2*S ≤ uo)
    (hcon : us+uo+ue+4*5=32) (hcontra : 6 ≤ D+S) :
    D=4 ∧ S=2 ∧ us=8 ∧ uo=4 ∧ ue=0 := by omega
#print axioms nearDenseBudget

theorem splitOddTags (u v : Nat) (hu : 2 ≤ u) (hv : 2 ≤ v)
    (hs : u+v=4) : u=2 ∧ v=2 := by omega
#print axioms splitOddTags

theorem saturateZeroRows (z0 z1 z2 z3 zv zw : Nat)
    (h0 : z0≤1) (h1 : z1≤1) (h2 : z2≤1) (h3 : z3≤1)
    (hv : 2≤zv) (hw : 2≤zw) (h : z0+z1+z2+z3=zv+zw) :
    z0=1 ∧ z1=1 ∧ z2=1 ∧ z3=1 ∧ zv=2 ∧ zw=2 := by omega
#print axioms saturateZeroRows

-- Two distinct odd saturated singleton paths each force at least four
-- bad incidences. Five mutual pairs already use ten of 16 residual slots.
theorem incidenceContradiction (e rv rw : Nat)
    (he : 10≤e) (hv : 4≤rv) (hw : 4≤rw) : ¬ e+rv+rw≤16 := by omega
#print axioms incidenceContradiction

end DenseK433
