import Std

/- Independent finite algebra for A56's literal MO 516263 construction.
   No axioms or sorry. This file does not formalize covering-space topology. -/
namespace HodgeReview2
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev U := Fin 4
abbrev I := Fin 8
abbrev G := U × I

def unit (u : U) : I := Fin.ofNat 8 (2 * u.val + 1)
def umul (u v : U) : U := Fin.ofNat 4 ((unit u * unit v).val / 2)
def k (u : U) : I := if u.val = 1 ∨ u.val = 2 then 4 else 0
def mul (g h : G) : G := (umul g.1 h.1, g.2 + unit g.1 * h.2)
def inv (g : G) : G := (g.1, 0 - unit g.1 * g.2)
def one : G := (0,0)
def rho (twist : Bool) (g : G) (i : I) : I :=
  unit g.1 * i + g.2 - (if twist then k g.1 else 0)

theorem unit_product : ∀ u v : U, unit (umul u v) = unit u * unit v := by decide
theorem unit_involution : ∀ u : U, unit u * unit u = 1 := by decide
theorem k_cocycle : ∀ u v : U, k (umul u v) = k u + unit u * k v := by decide
theorem affine_inverse : ∀ u : U, ∀ b : I, mul (u,b) (inv (u,b)) = one ∧ mul (inv (u,b)) (u,b) = one := by decide

def w (i : I) : Int := #[2,1,0,0,2,0,0,1][i.val]!
def z (i : I) : Int := #[7,10,1,-14,7,-14,1,10][i.val]!
def M (i j : I) : Int := w (i-j)
def N (i j : I) : Int := z (i-j)
def sum8 (f : I → Int) : Int := Fin.foldl 8 (fun s i => s + f i) 0

theorem forward_intertwiner : ∀ u : U, ∀ b i j : I,
    M i (rho false (u,b) j) = M (rho true (inv (u,b)) i) j := by decide
theorem transpose_intertwiner : ∀ u : U, ∀ b i j : I,
    M i (rho false (inv (u,b)) j) = M (rho true (u,b) i) j := by decide
theorem right_inverse_scaled : ∀ i j : I,
    sum8 (fun h => M i h * N h j) = if i=j then 48 else 0 := by decide
theorem left_inverse_scaled : ∀ i j : I,
    sum8 (fun h => N i h * M h j) = if i=j then 48 else 0 := by decide

-- The two subgroup actions on the natural eight points, not the coset actions.
def natural (twist : Bool) (u : U) (i : I) : I :=
  unit u * i + (if twist then k u else 0)
def orbitH (i : I) : U := if i=0 then 0 else if i=4 then 3 else if i.val%2=0 then 2 else 1
def orbitK (i : I) : U := #[0,1,2,3,0,3,2,1][i.val]!
def orbitSize (f : I → U) (u : U) : Nat := Fin.foldl 8 (fun n i => n + if f i=u then 1 else 0) 0

theorem h_orbit_equivalence : ∀ i j : I,
    orbitH i = orbitH j ↔ ∃ u : U, natural false u i = j := by decide
theorem k_orbit_equivalence : ∀ i j : I,
    orbitK i = orbitK j ↔ ∃ u : U, natural true u i = j := by decide
theorem h_orbit_sizes : List.ofFn (orbitSize orbitH) = [1,4,2,1] := by decide
theorem k_orbit_sizes : List.ofFn (orbitSize orbitK) = [2,2,2,2] := by decide

def hParity : List Nat := (List.ofFn (orbitSize orbitH)).map (· % 2)
def kParity : List Nat := (List.ofFn (orbitSize orbitK)).map (· % 2)
theorem quotient_diagonal_parity : hParity = [1,0,0,1] ∧ kParity = [0,0,0,0] := by decide

#print axioms unit_product
#print axioms unit_involution
#print axioms k_cocycle
#print axioms affine_inverse
#print axioms forward_intertwiner
#print axioms transpose_intertwiner
#print axioms right_inverse_scaled
#print axioms left_inverse_scaled
#print axioms h_orbit_equivalence
#print axioms k_orbit_equivalence
#print axioms h_orbit_sizes
#print axioms k_orbit_sizes
#print axioms quotient_diagonal_parity
end HodgeReview2
