import DicksonOrder48

set_option maxHeartbeats 0
set_option maxRecDepth 1000000

namespace DicksonOrder48

/-- Finite binary modular exponentiation for constructing a witness. The
certificate itself is checked independently, so no correctness hypothesis
about this generator is used by n7_counterexample. -/
def modExp : Nat → Nat → Nat → Nat → Nat → Nat
  | 0, _, _, _, acc => acc
  | fuel+1, n, x, e, acc =>
    if e=0 then acc else
      modExp fuel n ((x*x)%n) (e/2) (if e%2=1 then (acc*x)%n else acc)

def invAux : Nat → Int → Int → Int → Int → Int
  | 0, _, _, t, _ => t
  | fuel+1, r, s, t, u =>
    if s=0 then t else invAux fuel s (r%s) u (t-(r/s)*u)

def invMod (a n : Nat) : Nat := ((invAux 50000 n a 0 1)%(n:Int)).toNat

def makeWitness (n b p g1 g2 : Nat) : Witness :=
  let N := sourceN b n
  let q := N/p
  let H := 2^(2^n)
  let z1 := modExp 50000 p g1 ((p-1)/H) 1
  let z2 := modExp 50000 q g2 ((q-1)/H) 1
  let t := (((z1:Int)-(z2:Int))*(invMod q p:Int))%(p:Int)
  let z := z2+q*t.toNat
  ⟨n,b,p,z,invMod z N⟩

/-- The n=7 witness uses five small input parameters, not a literal giant
modulus or unproved probable-prime assumption. -/
def W7 : Witness := makeWitness 7 69650321979931910130518296056249604838410
  196002643346460554954903773880698489798657 5 3

-- Large arithmetic checks use ordinary kernel reduction; no native_decide.
theorem W7_arithmetic : 0<W7.b ∧ W7.b%2=0 ∧ 2≤W7.n ∧ 2<W7.a ∧
  1<W7.p ∧ W7.p<W7.N ∧ W7.N%W7.p=0 ∧
  Cong W7.N W7.a ((W7.z:Int)+(W7.w:Int)) ∧
  Cong W7.N ((W7.z:Int)*(W7.w:Int)) 1 ∧
  index W7.b W7.n=2^W7.r*(2*W7.j+1) ∧
  Cong W7.N (squareMod W7.N W7.z (W7.r+1)) (-1) := by decide

theorem W7_jminus : jacobi 50000 (W7.a-2) W7.N = some (-1) := by decide

theorem W7_jplus : jacobi 50000 (W7.a+2) W7.N = some (-1) := by decide

theorem n7_counterexample {J : Nat → Nat → Int} (L : JacobiLaws J) : counterexampleAt J 7 := by
  obtain ⟨hb,he,hn,ha,hp,hpn,hd,htrace,hunit,hindex,hsq⟩ := W7_arithmetic
  refine ⟨W7.b,W7.a,hb,he,hn,ha,jacobi_correct L W7_jminus,jacobi_correct L W7_jplus,?_,?_⟩
  · intro hprime
    exact hprime.2 W7.p hp hpn hd
  · exact source_accepts_certificate htrace hunit hindex hsq

#print axioms W7_arithmetic
#print axioms W7_jminus
#print axioms W7_jplus
#print axioms n7_counterexample

end DicksonOrder48
