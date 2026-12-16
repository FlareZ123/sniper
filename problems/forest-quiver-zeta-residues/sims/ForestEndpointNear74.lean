import Lean
set_option linter.unusedVariables false

namespace ForestEndpointNear74

-- The variables are positive integer cut masses and the gap delta=v-S.
theorem near_geometry (a b c g v S B1 B M T eta : Nat)
    (ha : 0 < a) (hc : 0 < c) (hg : 0 < g) (hb : g < b)
    (hS : S = a+b) (hv : S <= v) (hnear : v < S+g)
    (hB1 : b+v < B1) (hB : B1 <= B) (hM : M = S+B+c)
    (hT : 2*B1 <= T) (heta : 0 < eta) (heg : eta <= g) :
    v+g < M-b ∧ v+g < M-B+b+g ∧ S+v+g+eta < T ∧
    v+g+eta < 2*(M-B+b) ∧ v+g+eta < 2*(M-b)-g := by
  omega

-- A hypothetical first-digit match by the maximal inner cut fixes delta.
theorem first_match (a b c g v S B M eta : Nat)
    (ha : 0 < a) (hc : 0 < c) (hg : 0 < g) (hb : g < b)
    (hS : S = a+b) (hv : S <= v) (hnear : v < S+g)
    (hM : M = S+B+c) (heta : 0 < eta) (heg : eta <= g)
    (hmatch : M-B+b = v+eta) :
    v-S = b+c-eta ∧ g < b ∧ b+c < g+eta ∧ 2*g < v+eta := by
  omega

-- The simultaneous negative/positive correction below the first digit.
theorem collision_geometry (a b c g v S B M eta : Nat)
    (ha : 0 < a) (hc : 0 < c) (hg : 0 < g) (hb : g < b)
    (hS : S = a+b) (hv : S <= v) (hnear : v < S+g)
    (hB : b+v < B) (hM : M = S+B+c)
    (heta : 0 < eta) (heg : eta <= g)
    (hcollision : M-b = M-B+b+g)
    (hbefore : M-b < v+g+eta) :
    B = 2*b+g ∧ b+c < g+eta ∧ v < 2*g+eta := by
  omega

-- Once the next correction is aligned, the residue determines the small gap.
theorem collision_mass (g v b M eta diff : Nat)
    (hgb : g < b) (hgap : b = g+diff)
    (hC : M-b+diff = v+g+eta) (hbM : b <= M) :
    M = v+2*g+eta := by omega

theorem collision_m_one (a b c g v S B M eta : Nat)
    (ha : 0 < a) (hc : 0 < c) (hb : g < b)
    (hS : S = a+b) (hM : M = S+B+c)
    (hB : B = 2*b+g) (hv : v+eta = 2*g)
    (hM2 : M = v+2*g+eta) : False := by omega

theorem collision_m_two (g f M : Nat) (hg : 0 < g)
    (hM : M = 5*g) (hf : M = f*(2*g)) : False := by
  have h : 5*g = (2*f)*g := by
    rw [← hM, hf]
    ac_rfl
  have h' : 5 = 2*f := Nat.eq_of_mul_eq_mul_right hg h
  omega

-- The first/second digit layers force a long terminal inner block.
theorem terminal_mass (v S b c B M d e L : Nat)
    (hS : S+b+c = v+e) (hM : M = S+B+c)
    (hL : b+v < L) (hcut : B+e = L+d) : 2*v+d < M := by omega

-- An integer-scaled form of 1+1/3=4/3 and -(-1+1/3)=2/3.
theorem moment_numerators (den num1 num2 : Int)
    (hd : den = 3) (h1 : num1 = den+1) (h2 : num2 = den-1) :
    num1 = 4 ∧ num2 = 2 := by omega

end ForestEndpointNear74

#print axioms ForestEndpointNear74.near_geometry
#print axioms ForestEndpointNear74.first_match
#print axioms ForestEndpointNear74.collision_geometry
#print axioms ForestEndpointNear74.collision_mass
#print axioms ForestEndpointNear74.collision_m_one
#print axioms ForestEndpointNear74.collision_m_two
#print axioms ForestEndpointNear74.terminal_mass
#print axioms ForestEndpointNear74.moment_numerators
