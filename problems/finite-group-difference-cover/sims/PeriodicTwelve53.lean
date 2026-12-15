import Std
namespace PeriodicTwelve53

-- Exact arithmetic in the quotient cases.
theorem x_energies :
  128/16+24/4=14 ∧ 128/16+32/4=16 ∧
  128/16+40/4=18 ∧ 128/16+64/4=24 ∧
  128/8+40/4=26 ∧ 128/32+32/4=12 := by decide

theorem y_energies :
  22*22+15*4=16*34 ∧ 22*22+7*4=8*64 ∧
  22*22+31*4 < 32*22 ∧
  22*22+7*4+8*16 < 16*(2*22) := by decide

theorem subset_7555 : ∀ a : Fin 2, ∀ b : Fin 4,
  7*a.val+5*b.val ≠ 11 := by decide

theorem subset_543 : ∀ a b : Fin 2, ∀ c : Fin 4,
  4*a.val+3*b.val+5*c.val ≠ 11 := by decide

theorem pair_caps : 6*6>15 ∧ 5*6>15 ∧ 8*6>15 ∧ 6*10>15 := by decide

theorem signed_y_mass : (64 : Int)-6*22+9*8=4 ∧ 22-3*8 = (-2 : Int) := by decide

-- Six coordinates of a bivector are 12,13,14,23,24,34.
def b (a i : Nat) : Nat := (a / 2^i) % 2
def pf (a : Nat) : Nat := (b a 0*b a 5+b a 1*b a 4+b a 2*b a 3)%2
def wedge (a c : Nat) : Nat := (b a 0*b c 5+b a 5*b c 0+b a 1*b c 4+b a 4*b c 1+b a 2*b c 3+b a 3*b c 2)%2

theorem symplectic_s : pf 63 = 1 := by decide
theorem pf_polar : ∀ a c : Fin 64,
  pf (Nat.xor a.val c.val) = (pf a.val+pf c.val+wedge a.val c.val)%2 := by decide
theorem isotropic_sum : ∀ a c : Fin 64,
  pf a.val=0 → pf c.val=0 → wedge a.val c.val=0 → pf (Nat.xor a.val c.val)=0 := by decide

#print axioms x_energies
#print axioms y_energies
#print axioms subset_7555
#print axioms subset_543
#print axioms pair_caps
#print axioms signed_y_mass
#print axioms symplectic_s
#print axioms pf_polar
#print axioms isotropic_sum
end PeriodicTwelve53
