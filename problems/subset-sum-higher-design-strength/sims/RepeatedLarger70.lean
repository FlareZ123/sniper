import Std
namespace RepeatedLarger70
set_option maxRecDepth 100000
set_option maxHeartbeats 10000000

def scalarP (p u n t : Int) : Int :=
  2*p*(p-1)*t*t-(p-1)*(p+2*u)*n*t+u*(u-1)*n*n+u*(p-u)*(p+2)*n-2*p*u*(p-u)

def twiceN (p u m l : Int) : Int :=
  u*(u-1)*(m-1)*(m-2)-(p-1)*l*((p+2*u)*m-4*u-2*p*l)

theorem scalar_identity (p u m l : Int) :
  scalarP p u (p*m) (p*l+u) = p*p*twiceN p u m l := by grind [scalarP,twiceN]

theorem centered_identity (p u n t : Int) :
  let z := n-2*t
  let a := p-2*u
  2*(p-1)*z*(p*z-a*n)-(p*p-a*a)*(n-p)*(n-2) = 4*scalarP p u n t := by
  grind [scalarP]

def qA (q M : Int) := 2*((2*M*M-2*M+1)*q-4*M+3)
def qB (q M B : Int) := -((4*B*M*M-2*B*M+M)*q*q*q+(-6*B*M-2*M*M+3*M)*q*q+(-4*B*M+4*M*M-2*M)*q+8*B-8*M+4)
def qC (q M B : Int) := (B*q-1)*(B*M*M*q*q*q*q+(-B*M-M)*q*q*q+(-2*B*M+2*M*M-3*M)*q*q+(2*B-2*M+2)*q+2)

theorem substituted_identity (q M B t : Int) :
  let n := M*q*q
  let den := q+2
  let vn := 2*t-q*q*B+q
  2*q*(q-1)*t*t*den*den-(q-1)*(q*den+2*vn)*n*t*den+
    vn*(vn-den)*n*n+vn*(q*den-vn)*(q+2)*n-2*q*vn*(q*den-vn) =
  q*q*q*(qA q M*t*t+qB q M B*t+qC q M B) := by
  dsimp [qA,qB,qC]
  grind (ringSteps := 1000000) (splits := 0)

theorem resultant_common_root (A B C D E F t : Int)
  (hP : A*t*t+B*t+C=0) (hQ : D*t*t+E*t+F=0) :
  (A*F-C*D)*(A*F-C*D)-(A*E-B*D)*(B*F-C*E)=0 := by
  have hC : C = -(A*t*t+B*t) := by omega
  have hF : F = -(D*t*t+E*t) := by omega
  rw [hC,hF]
  grind

theorem rational_root_first (p u : Int) :
  p*(u-1)*(u-1)-(p-1)*(p+2*u)*(u-1)+2*(p-1)*u*(u-1) = p*(u-1)*(u-p) := by grind

theorem rational_root_second (p u : Int) :
  p*(p+u-1)*(p+u-1)-(p-1)*(p+2*u)*(p+u-1)+2*(p-1)*u*(u-1) = -p*u*(p-u-1) := by grind

def C (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => C n k * (n-k)/(k+1)

theorem first_base_35 :
  9*35^6*(4*4^17)+7*105^3*(100*C 80 27) < (100*C 80 27)*(4*4^17) := by decide

theorem first_growth : 37^6<3*35^6 ∧ 37^3<4*35^3 := by decide

theorem second_base_71 :
  720^3*71^23*44+7*(4*C 191 64) < 44*(4*C 191 64) := by decide

theorem second_growth : 73^23 < 3*71^23 := by decide

-- Exact integer computation of the finite remainder. Native execution is
-- supplementary to the independent pure-Python sign and modular certificates.
abbrev Poly := Array Int

def coeffAt (a : Poly) (i : Nat) : Int := a[i]?.getD 0

def addP (a b : Poly) : Poly := (List.range (max a.size b.size)).toArray.map (fun i => coeffAt a i + coeffAt b i)
def negP (a : Poly) : Poly := a.map (fun x => -x)
def subP (a b : Poly) : Poly := addP a (negP b)
def mulP (a b : Poly) : Poly :=
  (List.range (a.size+b.size-1)).toArray.map fun k =>
    (List.range (k+1)).foldl (fun s i => s+coeffAt a i*coeffAt b (k-i)) 0

def resultP (p u M B : Nat) : Poly :=
  let p : Int := p; let u : Int := u; let M : Int := M; let B : Int := B
  let A : Poly := #[2*p*(p-1)]
  let b : Poly := #[0,0,-(p-1)*(p+2*u)*M]
  let c : Poly := #[-2*p*u*(p-u),0,u*(p-u)*(p+2)*M,0,u*(u-1)*M*M]
  let D : Poly := #[6-8*M,2*(2*M*M-2*M+1)]
  let E := negP #[8*B-8*M+4,-4*B*M+4*M*M-2*M,-6*B*M-2*M*M+3*M,4*B*M*M-2*B*M+M]
  let F := mulP #[-1,B] #[2,2*B-2*M+2,-2*B*M+2*M*M-3*M,-B*M-M,B*M*M]
  let v := subP (mulP A F) (mulP c D)
  let U := subP (mulP A E) (mulP b D)
  subP (mulP v v) (mulP U (subP (mulP b F) (mulP c E)))

def quotientP (r : Poly) (M : Nat) : Poly :=
  (List.range 9).reverse.foldl (fun b j =>
    b.set! j ((coeffAt r (j+2)+2*coeffAt b (j+2))/(Int.ofNat M))) (Array.replicate 9 0)

def primitiveP (a : Poly) : Poly :=
  let g := a.foldl (fun g x => Nat.gcd g x.natAbs) 0
  a.map (fun x => x / Int.ofNat g)

def shiftP (a : Poly) (x : Nat) : Poly := (List.range a.size).toArray.map fun i =>
  (List.range (a.size-i)).foldl (fun s j => s+coeffAt a (i+j)*Int.ofNat (C (i+j) i)*Int.ofNat (x^j)) 0

def evalP (a : Poly) (x : Nat) : Int := a.toList.reverse.foldl (fun s z => s*Int.ofNat x+z) 0

def primeB (n : Nat) : Bool := n>=2 && (List.range (n-2)).all (fun i => n%(i+2)!=0)

def rankCandidate (p d a : Nat) : Bool :=
  4*p*(720^3*p^20*d^6) >= (4*p-7)*(4*C (d*(p-1)-2) (p-2)*p^(a*(p-10)))

def floorRoot (p u M : Nat) : Nat :=
  let A := 2*p*(p-1)
  let B := (p-1)*(p+2*u)
  let D := M*M*(B*B-4*A*u*(u-1))
  let s := Nat.sqrt D
  (M*B-s-(if s*s==D then 0 else 1))/A

structure Profile where
  p : Nat
  d : Nat
  a : Nat
  u : Nat
  B : Nat
  deriving Repr

def ps := (List.range 71).filter (fun p => p>=11 && primeB p)
def ds (p : Nat) := (List.range 8).filter (fun d => d>=3 && primeB d && d*d<=p-2)
def rankProfiles := ps.flatMap fun p => (ds p).flatMap fun d =>
  (List.range 24).filterMap fun a => if rankCandidate p d a then some (p,d,a) else none

def profiles : List Profile := rankProfiles.flatMap fun (p,d,a) =>
  let M := d*p^(a+1)
  ((List.range p).filter (fun u => u>=2 && (u%(d*d)==0 || (p-u)%(d*d)==0))).flatMap fun u =>
    let b := floorRoot p u M
    ((List.range 7).map (fun i => b+i-3)).filterMap fun B =>
      if B>=2*p && B<=M then some {p,d,a,u,B} else none

def check (x : Profile) : Nat :=
  let M := x.d*x.p^(x.a+1)
  let R := resultP x.p x.u M x.B
  let f0 := quotientP R M
  if mulP f0 #[-2,0,Int.ofNat M] != R || f0.all (fun z=>z==0) then 0 else
  let f := primitiveP f0
  let g := shiftP f (x.p+1)
  if (coeffAt g 0>0 && g.all (fun z=>z>=0)) || (coeffAt g 0<0 && g.all (fun z=>z<=0)) then 1 else
  if ((List.range 62).filter primeB).any (fun ell => (List.range ell).all (fun r => evalP f r % Int.ofNat ell != 0)) then 2 else 0

def finiteSummary : Nat×Nat×Nat×Nat :=
  let c := profiles.map check
  (rankProfiles.length,profiles.length,(c.filter (·==1)).length,(c.filter (·==2)).length)

theorem finite_rank_cutoff : ps.all (fun p => (ds p).all (fun d => !(rankCandidate p d 24))) = true := by native_decide

theorem finite_certificate : finiteSummary = (53,620,613,7) := by native_decide

#print axioms scalar_identity
#print axioms centered_identity
#print axioms substituted_identity
#print axioms resultant_common_root
#print axioms rational_root_first
#print axioms rational_root_second
#print axioms first_base_35
#print axioms first_growth
#print axioms second_base_71
#print axioms second_growth
#print axioms finite_rank_cutoff
#print axioms finite_certificate
end RepeatedLarger70
