"""Generate ordinary Lean kernel proofs of strict induction margin; no native_decide."""
import sympy as sp
from pathlib import Path
HEADER='''import Lean

set_option maxRecDepth 4096
set_option maxHeartbeats 0
namespace Kemeny11

def energy6 (N r : Int) : Int :=
  (2*N+r*(r-1))^3-(2*N+r*(r-1))-(r*(r+1))^3+r*(r+1)+6*r^3

def slope (N r : Int) : Int :=
  4*N^2+4*N*r^2-5*r^3-10*r^2-8*r-3

def interp6 (N r j : Int) : Int := energy6 N r+6*j*slope N r

def volume (r l j : Int) : Int := 2*(r+l)+r*(r-1)+2*j

def margin6 (r l j d rp jp : Int) : Int :=
  d*r*(interp6 (r+l) r j-interp6 (r+l-1) rp jp)
  -6*r*(volume r l j-d)^2-6*d*r*(volume r l j-3*d+1)
  -6*d*j*(r-j)*(4*r*(l-1)+1)

theorem slope_correct (N r : Int) :
  energy6 N (r+1)-energy6 N r=6*r*slope N r := by
  unfold energy6 slope
  grind

theorem exceptional (n : Int) :
  interp6 (n-1) (n-2) (n-3)-6*(n-2)*(n*n+1)=6*n*(n-3)*(n-2) := by
  unfold interp6 energy6 slope
  grind
'''
# Each tree has a Lean expression and a proof that it is >= 0.
def const(k):
    assert k>=0
    return str(k), '(by decide)'
def add(u,v):
    return '('+u[0]+' + '+v[0]+')', '(Int.add_nonneg '+u[1]+' '+v[1]+')'
def mul(u,v):
    return '('+u[0]+' * '+v[0]+')', '(Int.mul_nonneg '+u[1]+' '+v[1]+')'
def var(v,k):
    return (v if k==1 else f'{v}^{k}'), ('h'+v if k==1 else f'(Int.pow_nonneg h{v})')
def horner(P,vs):
    if not vs:
        return const(int(P))
    v=vs[0]
    p=sp.Poly(P,v)
    terms=sorted(p.terms())
    ans=None
    for (k,),c in terms:
        z=horner(c,vs[1:]); z=mul(var(str(v),k),z) if k else z
        ans=z if ans is None else add(ans,z)
    return ans

def generate():
    a,b,c,t,N,r,j,d,l=sp.symbols('a b c t N r j d l')
    S=lambda v:(4*v**3-v)/3
    E=lambda N,r:S(N+r*(r-1)/2)-S(r*(r+1)/2)+r**3
    I=lambda N,r,j:E(N,r)+j*(4*N**2+4*N*r**2-5*r**3-10*r**2-8*r-3)
    s=2*N+r*(r-1)+2*j
    records=[('A1',r,j-d+1,{d:2+b,r:2+b+a+c,j:1+b+a,l:2+t},'margin6 (2+b+a+c) (2+t) (1+b+a) (2+b) (2+b+a+c) a',194),('A2',r,j-d+1,{d:2+b,r:3+b+c,j:1+b,l:1},'margin6 (3+b+c) 1 (1+b) (2+b) (3+b+c) 0',92),('B',r-1,r-d+j,{d:2+a+b,r:2+a+b+c,j:a,l:1+t},'margin6 (2+a+b+c) (1+t) a (2+a+b) (1+a+b+c) (a+c)',104)]
    out=HEADER
    for name,rp,jp,sub,goal,K in records:
        Q=6*(d*r*(I(N,r,j)-I(N-1,rp,jp))-r*(s-d)**2-d*r*(s-3*d+1)-d*j*(r-j)*(4*r*(l-1)+1))
        Q=sp.expand(Q.subs(N,r+l).subs(sub,simultaneous=True))-6*K
        assert all(co>0 and co.is_Integer for co in sp.Poly(Q,a,b,c,t).coeffs())
        ex,pf=horner(Q,[t,c,b,a])
        out+=f'''\ntheorem case_{name} (a b c t : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (ht : 0 ≤ t) :
  0 < {goal} := by
  have h : {goal} = {6*K} + {ex} := by
    unfold margin6 interp6 energy6 slope volume
    grind (ringSteps := 1000000)
  have hnn : 0 ≤ {ex} := {pf}
  omega
'''
    out+='\nend Kemeny11\n'+''.join(f'#print axioms Kemeny11.{x}\n' for x in ['slope_correct','exceptional','case_A1','case_A2','case_B'])
    return out
if __name__=='__main__': Path('Kemeny11.lean').write_text(generate())
