import Std.Tactic

def cleared (p m s a : Int) : Int :=
  (m-2)*(a*(a-1)*(m-1-s)+(p-a)*(p-a-1)*s)-2*p*(p-1)*s*(m-1-s)

theorem factorization (p m s a : Int) :
  (p*m*a-p*(p*s+a))*(p-1)*(p*m-2*(p*s+a)) -
    (p*m-2)*(p*m-p)*a*(p-a) = p*p*cleared p m s a := by
  unfold cleared
  grind

theorem secondClearing (p m s a : Int) :
  cleared p m s a = a*(a-1)*(m-1)*(m-2)-(p-1)*s*(p*(m-2*s)+2*a*(m-2)) := by
  unfold cleared
  grind

theorem elevenSquaredDigit : ∀ a : Fin 10, (a.val+1)*(10-a.val)%9=0 → a.val+1=2 ∨ a.val+1=9 := by decide

theorem modThree : ∀ v : Fin 3, (5*v.val*v.val+2)%3 != 0 := by decide

theorem scalarElevenModFive : ∀ a : Fin 2, ∀ b : Fin 2,
    let A := if a.val=0 then 2 else 9
    let m := if b.val=0 then 3 else 4
    A*(A-1)*(m-1)*(m-2)%5 != 0 := by decide

theorem firstMargins (m : Nat) (hm : 1001 ≤ m) :
  8448*121 < m^3 ∧ 168*46080*121 < m^4 ∧ 121*256*40320 < 4*m^4 := by
  have h3 := Nat.pow_le_pow_left hm 3
  have h4 := Nat.pow_le_pow_left hm 4
  omega

theorem digitMargins (m : Nat) (hm : 289 ≤ m) :
  (36*121)^2 < m^3 ∧ (48*1815)^2 < m^5 ∧ (363*384)^2 < m^5 := by
  have h3 := Nat.pow_le_pow_left hm 3
  have h5 := Nat.pow_le_pow_left hm 5
  omega

-- Terminal (p,H,c) cases are all dominated at f=3. Theta has denominator
-- dividing H, so the exact inequality can be cleared using H*Theta.
def terminalBase (p H c thetaH : Nat) : Bool :=
  H*(H*p^3-1) > 2*p*(p+c)*(4*thetaH-H)

theorem allTerminalBases :
  terminalBase 11 3 1 7 = true ∧ terminalBase 11 3 4 7 = true ∧
  terminalBase 11 3 7 7 = true ∧ terminalBase 11 3 10 7 = true ∧
  terminalBase 11 9 7 33 = true ∧ terminalBase 11 5 4 11 = true ∧
  terminalBase 11 5 9 11 = true ∧ terminalBase 7 11 4 23 = true ∧
  terminalBase 11 7 3 15 = true ∧ terminalBase 11 7 10 15 = true ∧
  terminalBase 11 15 4 77 = true ∧ terminalBase 11 21 10 105 = true := by decide

#print axioms factorization
#print axioms secondClearing
#print axioms elevenSquaredDigit
#print axioms modThree
#print axioms scalarElevenModFive
#print axioms firstMargins
#print axioms digitMargins
#print axioms allTerminalBases
