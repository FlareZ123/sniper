import Lean

namespace QuotientThirteen34

def R12 (a : Int) : Int := 1+a+a^2+a^3+a^4+a^5+a^6+a^7+a^8+a^9+a^10+a^11
def R13 (a : Int) : Int := R12 a + a^12

theorem shifted_congruence (a h : Int) :
  let k := h-(a*a+a+1)
  (k-4)*(k+3)-h*(h-7) = (a-1)*(a+2)*(a*a+a+5-2*h) := by
  dsimp
  grind

theorem shifted_B (a h : Int) :
  1+a*(a-1)*(h-(a*a+a+1)) = 1+a-a^4+a*(a-1)*h := by grind

theorem shifted_seven_bezout (a : Int) :
  (66697960*a^3-11365476*a^2-488042628*a+461895761)*R13 a +
  (66697960*a^11+55332484*a^10+34175576*a^9+16325245*a^8+3117705*a^7-6258640*a^6-12766342*a^5-17005848*a^4-19509232*a^3-19515907*a^2-18110261*a-7376188)*(1-6*a+7*a^2-a^4) = 454519573 := by
  unfold R13 R12
  grind

theorem seven_small_checks :
  ([-243,-81,-27,-9,3,9,27,81,243] : List Int).all
    (fun a => 454519573 % (1-6*a+7*a^2-a^4).natAbs != 0) = true := by decide

theorem cubic_form (a k c : Int) :
  let q := a-1
  let B := 1+a*q*k
  let U := q*(1+c*a*q)
  let V := 1+q*(c-1)
  k*(a*k-1)*(1+q*(k-1+c*B)) = a*U*k^3+(a*V-U)*k^2-V*k := by
  dsimp
  grind

theorem rational_numerator (z d k : Int)
    (h : 3*d^4*k=z*(3*d^3*(z^6+z^3+1)-1)) :
    z = d*(3*d^2*z*(z^6+z^3+1)-3*d^3*k) := by grind

theorem signed_unit_three (z k d : Int) (h : d = 1 ∨ d = -1)
    (hz : 9 ∣ z)
    (he : 3*d^4*k=z*(3*d^3*(z^6+z^3+1)-1)) : 3 ∣ k := by
  obtain ⟨v,hv⟩ := hz
  rcases h with h | h <;> subst d <;> subst z <;> grind

theorem c_residue (k c : Int) (hk : k % 3 = 1 ∨ k % 3 = 2)
    (h : (k*(k+c-2)) % 3 = 1) : c % 3 = 2 := by
  have hc : c % 3 = 0 ∨ c % 3 = 1 ∨ c % 3 = 2 := by omega
  have he : (k*(k+c-2)) % 3 = (k % 3 * ((k % 3 + c % 3 - 2) % 3)) % 3 := by
    rw [Int.mul_emod]
    congr 1
    rw [Int.sub_emod, Int.add_emod]
    simp [Int.add_emod, Int.sub_emod]
  rw [he] at h
  rcases hk with h1 | h1 <;> rcases hc with h2 | h2 | h2 <;> simp_all

def ds (twos : List Nat) (fives : List Nat) (sevens : List Nat)
    (thirteens : List Nat) (seventythrees : List Nat) : List Nat :=
  twos.flatMap fun a => fives.flatMap fun b => sevens.flatMap fun c =>
    thirteens.flatMap fun d => seventythrees.map fun e => a*b*c*d*e

def oldPos := ds [1,2,4,8] [1,5] [1,7] [1,13] [1,73]
def oldNeg := ds [1,2,4] [1,5] [1,7] [1,13] [1,73]

def checkOld (a : Int) (M N P : Nat) (us vs : List Nat) (sgns : List Int) : Bool :=
  us.all fun u => vs.all fun v => sgns.all fun e => [1,N].all fun w =>
    if M % (u*v) = 0 ∧ (u%2 ≠ v%2) ∧ (if a>0 then u%8=0 else (u*v)%4=0) ∧
       ((u%13=0) = (e=1)) then
      let K : Int := e*u
      let D : Int := (if a>0 then e else -e)*v
      let E : Int := e*w
      let g := Nat.gcd (a*K-1-D).natAbs (1+a*(a-1)*K-E).natAbs
      g != 0 && P%g == 0
    else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pos_old_sieve : checkOld 3 265720 797161 400752 oldPos oldPos [1,-1] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem neg_old_sieve : checkOld (-3) 132860 398581 79430616720 oldNeg oldNeg [1] = true := by decide

#print axioms shifted_congruence
#print axioms shifted_B
#print axioms shifted_seven_bezout
#print axioms seven_small_checks
#print axioms cubic_form
#print axioms rational_numerator
#print axioms signed_unit_three
#print axioms c_residue
#print axioms pos_old_sieve
#print axioms neg_old_sieve
end QuotientThirteen34
