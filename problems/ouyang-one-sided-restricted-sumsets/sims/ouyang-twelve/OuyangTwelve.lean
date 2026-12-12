import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace OuyangTwelve

def layers (p d t : Nat) : Nat := ((List.range t).map fun i => min p (1+(i/10)*(d-1))).sum

theorem bound41 : ∀ d : Fin 100, 10+6*d.val ≤ 256 → d.val ≤ 41 := by decide
theorem exclude41 : layers 41 41 17 > 17*17 := by decide
theorem saturation39 : layers 47 39 20 = 20*20 := by decide
theorem exclude39 : layers 47 39 21 > 21*21 := by decide
theorem dyson_bound (m : Nat) (_hm : 12≤m) (h : (m-11)*(m-11)≤209) : m≤25 := by
  by_cases hn : m≤25
  · exact hn
  · have h1 : 15≤m-11 := by omega
    have h2 := Nat.mul_le_mul h1 h1
    omega

theorem rare_class (r : Nat) (hr : 18≤r) (h : 4*r≤66) : False := by omega

theorem core_rank_bound : 2^8=256 ∧ 17*17<293 := by decide

theorem large29 : layers 263 29 32 > 32*32 := by decide
theorem large31 : layers 263 31 26 > 26*26 := by decide
theorem large33 : layers 263 33 23 > 23*23 := by decide
theorem large35 : layers 263 35 22 > 22*22 := by decide
theorem large37 : layers 263 37 21 > 21*21 := by decide

theorem span_bounds : 25*(13-10)+20≤260 ∧ 25*(15-10)+20≤260 ∧
  23*(17-10)+20≤260 ∧ 17*(19-10)+20≤260 ∧ 14*(22-10)+20≤260 ∧
  13*(26-10)+20≤260 ∧ 12*(30-10)+20≤260 := by decide

def K (s r : Nat) := s*(s-1)/2-r*(s-10)

theorem nonedge_budget33 : ∀ s : Fin 23, 20≤s.val → (2*K s.val 16)/s.val≤3 := by decide
theorem nonedge_budget35 : ∀ s : Fin 22, 20≤s.val → (2*K s.val 17)/s.val≤2 := by decide
theorem nonedge_budget37 : (2*K 20 18)/20≤1 := by decide
theorem no_isolated_outlier : ∀ s : Fin 23, 20≤s.val → 2*K s.val 16<4*s.val-6 := by decide

-- Scalar kernel-quotient consistency: a modular relation vector is nonzero
-- as an integer, and the determinant of two independent modular relations
-- must be a nonzero multiple of p. If every prime factor of that determinant
-- is <=257, the two vectors cannot be independent for p>257.
theorem det_mod_zero (a b x y u v : Int)
  (h1 : a*x+b*y=0) (h2 : a*u+b*v=0) :
  a*(x*v-y*u)=0 ∧ b*(x*v-y*u)=0 := by
  constructor <;> grind

-- Integer energy mass transfer (moving one unit from a smaller cell to a
-- larger cell cannot reduce the number of unordered pairs).
theorem pair_transfer (x y : Int) (h : y≤x) :
  x*(x-1)+y*(y-1)≤(x+1)*x+(y-1)*(y-2) := by grind

#print axioms bound41
#print axioms exclude41
#print axioms saturation39
#print axioms exclude39
#print axioms dyson_bound
#print axioms rare_class
#print axioms core_rank_bound
#print axioms large29
#print axioms large31
#print axioms large33
#print axioms large35
#print axioms large37
#print axioms span_bounds
#print axioms nonedge_budget33
#print axioms nonedge_budget35
#print axioms nonedge_budget37
#print axioms no_isolated_outlier
#print axioms det_mod_zero
#print axioms pair_transfer
end OuyangTwelve
