import Std

namespace Necklace15

-- The exact scalar Hall capacity derived from a bounded spread of demands.
theorem balanced_capacity (t j delta u v : Nat)
    (ht : 0 < t) (hj : j ≤ t) (hd : 2 * delta ≤ t)
    (hs : u * (t-j) ≤ v*j + delta*j*(t-j))
    (hT : 2*(u+v) ≤ t*(t-1)) :
    2*u ≤ j*(t-1)+j*(t-j) := by
  have hpart : t = j + (t-j) := by omega
  have h1 : t*u ≤ j*(u+v)+delta*j*(t-j) := by
    calc
      t*u = j*u + u*(t-j) := by
        calc
          t*u = (j+(t-j))*u := congrArg (fun z => z*u) hpart
          _ = j*u+u*(t-j) := by rw [Nat.add_mul, Nat.mul_comm (t-j) u]
      _ ≤ j*u + (v*j + delta*j*(t-j)) := Nat.add_le_add_left hs _
      _ = j*(u+v)+delta*j*(t-j) := by simp [Nat.mul_add, Nat.mul_comm, Nat.add_assoc]
  have h2 : t*(2*u) ≤ j*(2*(u+v)) + (2*delta)*(j*(t-j)) := by
    simpa [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using Nat.mul_le_mul_left 2 h1
  have h3 : j*(2*(u+v)) ≤ t*(j*(t-1)) := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using Nat.mul_le_mul_left j hT
  have h4 : (2*delta)*(j*(t-j)) ≤ t*(j*(t-j)) := Nat.mul_le_mul_right _ hd
  have h5 : t*(2*u) ≤ t*(j*(t-1)+j*(t-j)) := by
    rw [Nat.mul_add]
    exact Nat.le_trans h2 (Nat.add_le_add h3 h4)
  exact Nat.le_of_mul_le_mul_left h5 ht

-- The shared triple budget rules out any extra special-color deficit at the
-- purported carry level. L stands for a times the number of unoccupied slots.
theorem carry_deficit (a r c L E R : Nat)
    (hr : r < a) (hc : c < a) (hL : L = 0 ∨ a ≤ L)
    (hE : a+L ≤ c+E) (hR : R = r+L) (hshared : 2*E ≤ R) :
    L = 0 ∧ 0 < E ∧ 2*E ≤ r := by omega

-- If t=a*n+r with 2<=r<a, a center demand is a*x-epsilon, and
-- at most r-2 edges remain unused, no color can be absent as a petal.
theorem no_missing_color (a n r x eps d U : Nat)
    (hr : 2 ≤ r ∧ r < a) (heps : eps ≤ 1)
    (hd : d+eps = a*x)
    (hcap : d ≤ a*n+r-1)
    (hmiss : a*n+r-1-d ≤ U) (hu : U ≤ r-2) : False := by
  by_cases hx : x ≤ n
  · have hm := Nat.mul_le_mul_left a hx
    omega
  · have hx' : n+1 ≤ x := by omega
    have hm := Nat.mul_le_mul_left a hx'
    rw [Nat.mul_add, Nat.mul_one] at hm
    omega

-- If both hubs use the other hub color and every ordinary color, their
-- closed-neighborhood color images are identical.
theorem full_hub_collision {C : Type} (o i : C → Prop)
    (ho : ∀ c, o c) (hi : ∀ c, i c) : ∀ c, o c ↔ i c :=
  fun c => ⟨fun _ => hi c, fun _ => ho c⟩

#print axioms balanced_capacity
#print axioms carry_deficit
#print axioms no_missing_color
#print axioms full_hub_collision

end Necklace15
