import Lean

namespace QuotientSeventeen34

def R16 (a : Int) : Int := 1+a+a^2+a^3+a^4+a^5+a^6+a^7+a^8+a^9+a^10+a^11+a^12+a^13+a^14+a^15
def R17 (a : Int) : Int := 1+a*R16 a
def B (a k : Int) : Int := 1+a*(a-1)*k
def C (a k : Int) : Int := a*k-1
def Normalized (a k c : Int) : Prop :=
  a^17=1+(a-1)*B a k+(k-1)*B a k*(B a k-1)+c*B a k*(B a k-1)*(B a k-a)

theorem repunit17 (a : Int) : (a-1)*R17 a=a^17-1 := by
  unfold R17 R16
  grind

theorem factor_B (a k c : Int) (ha : a ≠ 1) (h : Normalized a k c) :
  R17 a=B a k*(1+a*k*(k-1)+c*a*k*(B a k-a)) := by
  have hr := repunit17 a
  have hb : (a-1)*R17 a=(a-1)*(B a k*(1+a*k*(k-1)+c*a*k*(B a k-a))) := by
    rw [hr]
    unfold Normalized at h
    rw [h]
    unfold B
    grind
  have hh : (a-1)*(R17 a-B a k*(1+a*k*(k-1)+c*a*k*(B a k-a)))=0 := by
    rw [Int.mul_sub, hb]
    omega
  rcases Int.mul_eq_zero.mp hh with h0 | h0
  · omega
  · omega

theorem factor_adj (a k c : Int) (ha : a ≠ 0) (hq : a ≠ 1) (h : Normalized a k c) :
  R16 a=k*C a k*(1+(a-1)*(k-1+c*B a k)) := by
  have hb := factor_B a k c hq h
  have ht : B a k*(1+a*k*(k-1)+c*a*k*(B a k-a)) =
      1+a*(k*C a k*(1+(a-1)*(k-1+c*B a k))) := by
    unfold B C
    grind
  rw [ht] at hb
  unfold R17 at hb
  have hh : a*(R16 a-k*C a k*(1+(a-1)*(k-1+c*B a k)))=0 := by
    rw [Int.mul_sub]
    omega
  rcases Int.mul_eq_zero.mp hh with h0 | h0
  · contradiction
  · omega

theorem q_congruence (a k c : Int) (ha : a ≠ 0) (hq : a ≠ 1) (h : Normalized a k c) :
  a-1 ∣ k*k-k-16 := by
  have hr := factor_adj a k c ha hq h
  have rep : ∀ a : Int, a-1 ∣ R16 a-16 := by
    intro a
    refine ⟨15+14*a+13*a^2+12*a^3+11*a^4+10*a^5+9*a^6+8*a^7+7*a^8+6*a^9+5*a^10+4*a^11+3*a^12+2*a^13+a^14, ?_⟩
    unfold R16
    grind
  obtain ⟨r,hr0⟩ := rep a
  refine ⟨r-k*k-k*C a k*(k-1+c*B a k), ?_⟩
  calc
    k*k-k-16 = (R16 a-16)-(a-1)*(k*k+k*C a k*(k-1+c*B a k)) := by
      rw [hr]
      unfold C B
      grind
    _ = (a-1)*r-(a-1)*(k*k+k*C a k*(k-1+c*B a k)) := by rw [hr0]
    _ = (a-1)*(r-k*k-k*C a k*(k-1+c*B a k)) := by grind

theorem B_divides_repunit (a k c : Int) (hq : a ≠ 1) (h : Normalized a k c) : B a k ∣ R17 a :=
  ⟨_, factor_B a k c hq h⟩

theorem adj_divides_repunit (a k c : Int) (ha : a ≠ 0) (hq : a ≠ 1) (h : Normalized a k c) :
  k*C a k ∣ R16 a := ⟨_, factor_adj a k c ha hq h⟩

theorem cubic_form (a k c : Int) :
  let q := a-1
  let U := q*(1+c*a*q)
  let V := 1+q*(c-1)
  k*C a k*(1+q*(k-1+c*B a k))=a*U*k^3+(a*V-U)*k^2-V*k := by
  dsimp [C,B]
  grind

theorem c_residue (k c : Int) (h : (k*(k+c-2)) % 3 = 1) :
  (k % 3 = 1 ∨ k % 3 = 2) ∧ c % 3 = 2 := by
  have hk : k % 3 = 0 ∨ k % 3 = 1 ∨ k % 3 = 2 := by omega
  have hc : c % 3 = 0 ∨ c % 3 = 1 ∨ c % 3 = 2 := by omega
  have he : (k*(k+c-2)) % 3 = (k % 3 * ((k % 3 + c % 3 - 2) % 3)) % 3 := by
    rw [Int.mul_emod]
    congr 1
    rw [Int.sub_emod, Int.add_emod]
    simp [Int.add_emod, Int.sub_emod]
  rw [he] at h
  rcases hk with h1 | h1 | h1 <;> rcases hc with h2 | h2 | h2 <;> simp_all

-- All exact old divisor pairs: distribute each odd prime to neither
-- factor, u, or v. The full two-part is allocated to one factor.
def distribute (p : Nat) (xs : List (Nat × Nat)) : List (Nat × Nat) :=
  xs.flatMap fun (u,v) => [(u,v),(p*u,v),(u,p*v)]
def oddPairs := distribute 193 (distribute 41 (distribute 5 [(1,1)]))
def posPairs (e : Int) : List (Nat × Nat) :=
  oddPairs.flatMap fun (u,v) =>
    if e=1 then [(32*17*u,v)] else [(32*u,v),(32*u,17*v)]
def negPairs : List (Nat × Nat) :=
  oddPairs.flatMap fun (u,v) => [(16*17*u,v),(17*u,16*v)]
def wsPos : List Nat := [1,1871,34511,1871*34511]
def wsNeg : List Nat := [1,103,307,1021,103*307,103*1021,307*1021,103*307*1021]

def checkPairs (a e : Int) (P : Nat) (uv : List (Nat × Nat)) (ws : List Nat) : Bool :=
  uv.all fun (u,v) => ws.all fun w =>
    let K : Int := e*u
    let D : Int := (if a>0 then e else -e)*v
    let E : Int := e*w
    let g := Nat.gcd (a*K-1-D).natAbs (1+a*(a-1)*K-E).natAbs
    g != 0 && P%g == 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pos_old_sieve :
  checkPairs 3 1 114594480 (posPairs 1) wsPos=true ∧
  checkPairs 3 (-1) 114594480 (posPairs (-1)) wsPos=true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem neg_old_sieve : checkPairs (-3) 1 428229997637383332190800 negPairs wsNeg=true := by decide

-- Quotient 17's exceptional exponent prime 17, positive base.
-- New adjacent factors are 1 mod 17, except powers of 17 itself.
def smallOdd : List Nat := [1,5,41,193,5*41,5*193,41*193,5*41*193]
theorem seventeen_pos_even_k : smallOdd.all (fun v => v%17 != 16)=true := by decide
theorem seventeen_neg_even_k : smallOdd.all (fun u => (32*u)%17 != 6)=true := by decide

theorem discrim_no17 : (List.range 17).all (fun k => (k*k+17-k)%17 != 16)=true := by decide

#print axioms repunit17
#print axioms factor_B
#print axioms factor_adj
#print axioms q_congruence
#print axioms B_divides_repunit
#print axioms adj_divides_repunit
#print axioms cubic_form
#print axioms c_residue
#print axioms pos_old_sieve
#print axioms neg_old_sieve
#print axioms seventeen_pos_even_k
#print axioms seventeen_neg_even_k
#print axioms discrim_no17
end QuotientSeventeen34
