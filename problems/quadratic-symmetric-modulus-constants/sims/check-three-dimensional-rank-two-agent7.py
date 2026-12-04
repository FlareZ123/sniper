"""Exact rank-two Lyapunov dual certificate. No floating point arithmetic.

Extends Agent 33's coefficient copositivity approach by using tr(Y^2)>=1/2.
The upper bound is for two-component Hermitian tuples in dimension three.
"""
import sympy as S
from itertools import combinations
from math import lcm
import argparse
parser=argparse.ArgumentParser();parser.add_argument('--mu',default='679/1000');parser.add_argument('--nu',default='231/500');parser.add_argument('--theta',default='4/5');parser.add_argument('--max-power',type=int,default=150);args=parser.parse_args()
mu=S.Rational(args.mu);nu=S.Rational(args.nu);theta=S.Rational(args.theta)
assert mu>0 and nu>0 and 0<theta<1
kap=2*mu*nu-S.Rational(1,2)
a,b,c=S.symbols('a b c');P=lambda x:S.Poly(x,a,b,c,domain=S.QQ)
k=[P(a),P(a+b),P(a+b+c)];p=S.numer(theta);q=S.denom(theta)
inds=list(combinations(range(3),2));allinds=[(i,j) for i in range(3) for j in range(i,3)]
D=[[k[i]+k[j] for j in range(3)] for i in range(3)]
R=[[2*q*k[2]-p*D[i][j] for j in range(3)] for i in range(3)]
L=S.prod(D[i][j] for i,j in allinds);Rd=S.prod(R[i][i] for i in range(3));Ro=S.prod(R[i][j] for i,j in inds)
C0=[[L.exquo(D[i][j]) for j in range(3)] for i in range(3)]
B0=[2*q*k[2]*D[i][i]*Rd.exquo(R[i][i]) for i in range(3)];s0=sum(B0)
A0=[[(kap*C0[i][i] if i==j else P(0))-S.Rational(1,2)*C0[i][j] for j in range(3)] for i in range(3)]
V0=[2*nu**2*L*Rd+sum(A0[i][j]*B0[j] for j in range(3)) for i in range(3)]
# Positive denominator L^2 Rd Ro s0 (2 q kmax).
K=2*q*k[2];F=L**2*Rd*Ro*s0*K
M=[[4*mu**2*nu**2*F.exquo(D[i][j])+2*nu**4*p*F.exquo(K)
    -(kap**2*K*F.exquo(D[i][j]*R[i][j]) if i!=j else P(0))
    -Ro*s0*K*sum(A0[i][z]*B0[z]*A0[z][j] for z in range(3))
    +Ro*K*V0[i]*V0[j] for j in range(3)] for i in range(3)]
# Extract integer coefficient matrices once, then multiply by a+b+c using
# exact recurrence. A common positive scalar removes all denominators.
scale=lcm(*[int(S.denom(co)) for row in M for f in row for co in f.coeffs()]);coef={}
for i in range(3):
 for j in range(i,3):
  for mon,val in M[i][j].terms():
   if mon not in coef:coef[mon]=[0]*6
   coef[mon][allinds.index((i,j))]=int(val*scale)
print('parameters',mu,nu,theta,'bound',mu+nu,'degree',M[0][0].total_degree(),'initial coefficients',len(coef),flush=True)
def det(M):
 n=len(M)
 if n==1:return M[0][0]
 return sum((-1)**i*M[0][i]*det([r[:i]+r[i+1:] for r in M[1:]]) for i in range(n))
# For a symmetric 3x3 matrix, check all faces using exact Cramer's rule.
def copos(v):
 aa,bb,cc,dd,ee,ff=v
 if min(aa,dd,ff)<0:return False
 if (bb<0 and aa*dd<bb*bb) or (cc<0 and aa*ff<cc*cc) or (ee<0 and dd*ff<ee*ee):return False
 if min(bb,cc,ee)>=0:return True
 if aa*dd>=bb*bb and aa*ff>=cc*cc and dd*ff>=ee*ee and aa*dd*ff+2*bb*cc*ee-aa*ee*ee-dd*cc*cc-ff*bb*bb>=0:return True
 m=[[aa,bb,cc],[bb,dd,ee],[cc,ee,ff]]
 # 1/2-coordinate supports already checked. If full bordered system is singular,
 # an interior negative minimum has a lower-dimensional minimizer as well.
 B0=[r+[-1] for r in m]+[[1,1,1,0]];den=det(B0)
 if not den:return True
 rhs=[0,0,0,1];numer=[det([r[:j]+[rhs[i]]+r[j+1:] for i,r in enumerate(B0)]) for j in range(4)]
 return not(all(x*den>0 for x in numer[:3]) and numer[-1]*den<0)
def check(coef):return [(mon,v) for mon,v in coef.items() if not copos(v)]
for power in range(args.max_power+1):
 bad=check(coef)
 if power%5==0 or not bad: print('power',power,'coefficients',len(coef),'bad',len(bad),'example',bad[0][0] if bad else None,flush=True)
 if not bad:
  print('PASS: all',len(coef),'integer coefficient matrices copositive, multiplier (a+b+c)^'+str(power),flush=True);break
 nc={}
 for mon,v in coef.items():
  for i in range(3):
   u=list(mon);u[i]+=1;u=tuple(u)
   if u not in nc:nc[u]=v.copy()
   else:
    old=nc[u]
    for j in range(6):old[j]+=v[j]
 coef=nc
else:raise AssertionError('no coefficient certificate within power limit')
