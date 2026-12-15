import Init
namespace PartialFractional138
theorem one_quota (D g a b e : Nat) (hg : g ≤ D) :
    (a - (D-g)) + (b - (D-g)) + e ≤ g ↔
      e ≤ g ∧ a+e ≤ D ∧ b+e ≤ D ∧ a+b+e+g ≤ 2*D := by omega
theorem two_quota (D g a b e : Nat) (hg : g ≤ D)
    (ha : a ≤ D) (hb : b ≤ D) (he : e ≤ g) :
    (a - (D-g)) + (b - (D-g)) + e ≤ 2*g ↔ a+b+e ≤ 2*D := by omega
theorem repeated_star (D g a b e : Nat) (hg : g ≤ D) (he : e ≤ g) :
    (a ≤ D-g ∧ b ≤ D-e) ↔ (a+g ≤ D ∧ b+e ≤ D) := by omega
theorem downward_one (D g a b e g' a' b' e' : Nat)
    (hg : g' ≤ g) (ha : a' ≤ a) (hb : b' ≤ b) (he : e' ≤ e)
    (h : a+b+e+g ≤ 2*D) : a'+b'+e'+g' ≤ 2*D := by omega
def masses : Fin 12 → Nat × Nat × Nat
  | ⟨0,_⟩ => (2,2,2) | ⟨1,_⟩ => (0,1,1) | ⟨2,_⟩ => (0,0,2)
  | ⟨3,_⟩ => (2,2,2) | ⟨4,_⟩ => (0,2,2) | ⟨5,_⟩ => (0,2,2)
  | ⟨6,_⟩ => (0,1,2) | ⟨7,_⟩ => (0,0,2) | ⟨8,_⟩ => (0,1,2)
  | ⟨9,_⟩ => (0,0,2) | ⟨10,_⟩ => (2,2,2) | _ => (0,0,2)
theorem box : ∀ i : Fin 12, (masses i).1 ≤ (masses i).2.1 ∧
    (masses i).2.1 ≤ (masses i).2.2 ∧ (masses i).2.2 ≤ 2 := by decide
#print axioms one_quota
#print axioms two_quota
#print axioms repeated_star
#print axioms downward_one
#print axioms box
end PartialFractional138
