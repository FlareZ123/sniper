import Std

def q3 (x z : Fin 3) : Fin 3 := x*x+z*z

def g3 (x z : Fin 3) : Bool := x != 2 && z != 2

def h3 (p q : Fin 3 × Fin 3) : Bool := q3 (p.1-q.1) (p.2-q.2) == 1

-- Use addition of the modular additive inverse explicitly; Fin subtraction is modular.
theorem residueSigns : ∀ a b c : Fin 3,
    (a = 1 ∨ a = 2) → (b = 1 ∨ b = 2) → (c = 1 ∨ c = 2) →
    a+b+c = 0 → a=b ∧ b=c := by decide

theorem normOneAxes : ∀ x z : Fin 3, q3 x z = 1 →
    (x = 0 ∧ z ≠ 0) ∨ (x ≠ 0 ∧ z = 0) := by decide

theorem anisotropicPlane : ∀ x z : Fin 3, q3 x z = 0 → x = 0 ∧ z = 0 := by decide

theorem rowParity : ∀ a b c d e f : Fin 3,
    h3 (a,b) (c,d) = true → h3 (a,b) (e,f) = true → h3 (c,d) (e,f) = true →
    Bool.xor (Bool.xor (g3 a b) (g3 c d)) (g3 e f) = false := by decide

theorem originSeparated : g3 0 0 = true := by decide

-- The valuation parity separation used in the local-field argument.
-- e=2k+1 and the two terms in Q have valuations e+2m and 2n.
theorem oddEvenDistinct (k m n : Int) : 2*k+1+2*m ≠ 2*n := by omega

theorem unitMin (k m n : Int) (_hk : 0 ≤ k)
    (h : min (2*k+1+2*m) (2*n) = 0) : n=0 ∧ -k ≤ m := by omega

theorem diffMin (k m n : Int) (_hk : 0 ≤ k)
    (h : min (2*k+1+2*m) (2*n) = 2*k+1) : m=0 ∧ k+1 ≤ n := by omega

#print axioms residueSigns
#print axioms normOneAxes
#print axioms anisotropicPlane
#print axioms rowParity
#print axioms originSeparated
#print axioms oddEvenDistinct
#print axioms unitMin
#print axioms diffMin
