import Std.Tactic

namespace ExactMotif32

def accept {V : Type} (edge : List V) (internal external : V -> Bool) : Bool :=
  edge.all (fun v => internal v && external v)

-- If the previous internal decisions agree, the first different acceptance
-- has an externally uncertain endpoint, and every endpoint is upper-alive.
theorem earliest_difference {V : Type} (edge : List V)
    (internal extA extB lo hi : V -> Bool)
    (hA : accept edge internal extA = true)
    (hB : accept edge internal extB = false)
    (hlo : forall v, lo v = true -> extB v = true)
    (hhi : forall v, extA v = true -> hi v = true) :
    Exists fun w => w ∈ edge ∧ lo w = false ∧ hi w = true ∧
      (forall u, u ∈ edge -> hi u = true) := by
  unfold accept at hA hB
  have allA := List.all_eq_true.mp hA
  obtain ⟨w, hw, hnot⟩ := List.all_eq_false.mp hB
  have hwa := Bool.and_eq_true_iff.mp (allA w hw)
  have hwb : extB w = false := by
    cases h : extB w <;> simp_all
  have hlw : lo w = false := by
    cases h : lo w <;> simp_all
  refine ⟨w, hw, hlw, hhi w hwa.2, ?_⟩
  intro u hu
  exact hhi u (Bool.and_eq_true_iff.mp (allA u hu)).2

-- The sibling and cavity-power exponents add to m-1.
theorem sibling_exponent (M k : Nat) (hM : 2 <= M) (hk : 2 <= k) :
    (M-2)+(M-1)*(k-2)+1 = (M-1)*(k-1) := by
  have h1 : k-2+1 = k-1 := by omega
  rw [<- h1, Nat.mul_add, Nat.mul_one]
  omega

-- Cross-multiplied slack in the traveling-front extension.
theorem extension_slack (p : Nat) (hp : 192 <= p) : 8*24 <= p := by omega

theorem integral_slack (p C : Nat) (hp : 24*C <= p) : 2*(12*C) <= p := by omega

#print axioms earliest_difference
#print axioms sibling_exponent
#print axioms extension_slack
#print axioms integral_slack

end ExactMotif32
