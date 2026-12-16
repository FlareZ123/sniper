import Std

namespace OddZigzag95

-- A degree-d shifted-word sum with cap A, evaluated over the naturals.
def word (t : Nat) (w : List Nat) : Nat := (w.map (fun a => t+a)).prod

def eval (t : Nat) (ws : List (List Nat)) : Nat := (ws.map (word t)).sum

def admissible (A d : Nat) (ws : List (List Nat)) : Prop :=
  ∀ w ∈ ws, w.length = d ∧ ∀ a ∈ w, a ≤ A

-- Split 2t+m into two linear factors with shifts at most ceil(m/2).
theorem midpoint (m : Nat) :
    m/2 + (m+1)/2 = m ∧ m/2 ≤ (m+1)/2 := by omega

theorem multiplier (t m : Nat) (hm : 1 ≤ m) :
    4*m*t*(t+1) + m*m =
      (t+m/2)*(t+m/2) + 2*(t+m/2)*(t+(m+1)/2) +
      (t+(m+1)/2)*(t+(m+1)/2) + (4*m-4)*t*t := by
  have h := (midpoint m).1
  have hsub : 4*m-4+4 = 4*m := by omega
  calc
    4*m*t*(t+1)+m*m = (4*m-4)*t*t + (2*t+m)*(2*t+m) := by grind
    _ = _ := by grind

theorem common_factor (t : Nat) :
    4*t*(t+1)+1 = t*t+2*t*(t+1)+(t+1)*(t+1) := by grind

theorem linear_factor (t : Nat) : 2*t+1=t+(t+1) := by omega

theorem degree_two_cap (m : Nat) (hm : 1 ≤ m) :
    admissible ((m+1)/2) 2
      ([[m/2,m/2],[m/2,(m+1)/2],[(m+1)/2,m/2],[(m+1)/2,(m+1)/2]] ++
        List.replicate (4*m-4) [0,0]) := by
  intro w hw
  simp at hw
  rcases hw with h | h | h | h | h
  all_goals first | subst w | (rcases h with ⟨_, h⟩; subst w)
  all_goals constructor; rfl; intro a ha; simp at ha; omega

#print axioms midpoint
#print axioms multiplier
#print axioms common_factor
#print axioms linear_factor
#print axioms degree_two_cap
end OddZigzag95
