"""Exact trace formula for K_{3,3}-edge physical chain operator.
Only stdlib. Every branching arithmetic decision used in the characteristic-zero
enumeration is recorded; primes exceeding MAX_BAD preserve the calculation.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import reduce
from math import gcd, isqrt, lcm
from itertools import product
import argparse

# Variables x=AY,y=AZ,z=BX,w=CX,u=BY,v=BZ,s=CY,t=CZ, parameters a,c.
A=(1,1,0,0,0,0,0,0,1,0); X=(0,0,1,1,0,0,0,0,0,1)
B=(0,0,1,0,1,1,0,0,0,0); C=(0,0,0,1,0,0,1,1,0,0)
Y=(1,0,0,0,1,0,1,0,0,0); Z=(0,1,0,0,0,1,0,1,0,0)
ROWS=[tuple(int(i==j) for i in range(10)) for j in range(8)] + [
    tuple(x-y for x,y in zip(P,Q))
    for P,Q in [(A,Y),(A,Z),(X,B),(X,C),(B,Y),(B,Z),(C,Y),(C,Z)]]
BR=(1,1,0,0,0,0,0,0,0,0); DR=(0,0,1,1,0,0,0,0,0,0)
# Coefficients in ascending powers of field order.
G=(4883,-9115,8628,-5282,2247,-671,136,-17,1)
D=(-3221,4963,-3720,1697,-486,81,-6)
R=(-40,8)

class Certificate:
    def __init__(self):
        self.bad=set(); self.generic=Counter(); self.exceptions=defaultdict(Counter)
        self.quadratics=defaultdict(Counter); self.leaves=0
    def record(self,*xs):
        for x in xs:
            x=F(x)
            if x.numerator:self.bad.add(abs(x.numerator))
            self.bad.add(x.denominator)
    def norm(self,a):
        g=reduce(gcd,a,0)
        if not g:return a
        self.record(g)
        if next(x for x in a if x)<0:g=-g
        return tuple(x//g for x in a)
    def red(self,a,basis):
        for i,b in basis:
            self.record(a[i],b[i])
            if a[i]:a=self.norm(tuple(b[i]*x-a[i]*y for x,y in zip(a,b)))
        return a
    def redF(self,a,basis):
        a=list(map(F,a))
        for i,b in basis:
            self.record(a[i],b[i])
            if a[i]:
                v=a[i]/b[i];a=[x-v*y for x,y in zip(a,b)]
        self.record(*a)
        return tuple(a)
    def prim_poly(self,a):
        d=lcm(*(x.denominator for x in a));self.record(d,*a)
        return self.norm(tuple(int(x*d) for x in a))
    def add(self,r,k,v):
        assert k>=0
        self.record(r)
        if r:self.exceptions[r][k]+=v
    def roots(self,co):
        a,b,c=co;self.record(a,b,c)
        if not c:return [] if not b else [F(-a,b)]
        D=b*b-4*a*c;self.record(D)
        if D<0 or isqrt(D)**2!=D:return None
        t=isqrt(D); rr=list(set([F(-b+t,2*c),F(-b-t,2*c)]))
        self.record(*rr)
        if len(rr)==2:self.record(rr[0]-rr[1])
        return rr
    def leaf(self,basis,res,sign):
        self.leaves+=1;n=8-len(basis)
        # Base affine equations are feasible for all r, one r, or no r.
        roots=set();bad=False
        for a,b in res:
            self.record(a,b)
            if not b:
                if a:bad=True
            else:
                r=F(-a,b);self.record(r);roots.add(r)
        if len(roots)>1:
            s=sorted(roots);self.record(*(r-s[0] for r in s[1:]))
        if bad or len(roots)>1 or roots=={0}:return
        root=next(iter(roots)) if roots else None
        if root is None:self.generic[n]+=sign
        else:self.add(root,n,sign)
        # Subtract solutions with internal port sums d=r*b.
        R=self.redF(BR,basis); S=self.redF(DR,basis)
        vr=R[:8];vs=S[:8]
        pol=(S[8],S[9]-R[8],-R[9]);self.record(*pol)
        def consistent(r):
            v=pol[0]+pol[1]*r+pol[2]*r*r;self.record(v);return v==0
        if not any(vr) and not any(vs):
            p=self.prim_poly(pol)
            if root is not None:
                if consistent(root):self.add(root,n,-sign)
            elif not any(pol):self.generic[n]-=sign
            else:
                rr=self.roots(p)
                if rr is None:self.quadratics[p][n]-=sign
                else:
                    for r in rr:self.add(r,n,-sign)
            return
        # Remaining variable row is generically nonzero. Its only possible
        # vanishing ratio is r0, provided the two reduced rows are proportional.
        r0=None
        if any(vr):
            i=next(i for i,x in enumerate(vr) if x);r=vs[i]/vr[i]
            self.record(r,*(y-r*x for x,y in zip(vr,vs)))
            if all(y==r*x for x,y in zip(vr,vs)):r0=r
        if root is not None:
            if r0 is not None:self.record(root-r0)
            if root==r0:
                if consistent(root):self.add(root,n,-sign)
            else:self.add(root,n-1,-sign)
        else:
            self.generic[n-1]-=sign
            if r0:
                self.add(r0,n-1,sign)
                if consistent(r0):self.add(r0,n,-sign)
    def visit(self,i,basis,res,sgn):
        if i==len(ROWS):self.leaf(basis,res,sgn);return
        self.visit(i+1,basis,res,sgn)
        a=self.red(ROWS[i],basis)
        k=next((k for k in range(8) if a[k]),None)
        if k is None:self.visit(i+1,basis,res+[a[8:]],-sgn)
        else:
            self.record(a[k]);self.visit(i+1,basis+[(k,a)],res,-sgn)
    def run(self):
        self.visit(0,[],[],1)
        clean=lambda c:{i:x for i,x in sorted(c.items()) if x}
        gen=clean(self.generic)
        exc={r:clean(c) for r,c in self.exceptions.items() if clean(c)}
        qua={r:clean(c) for r,c in self.quadratics.items() if clean(c)}
        coeff=lambda a:{i:x for i,x in enumerate(a) if x}
        assert self.leaves==65536
        assert gen==coeff(G),(gen,G)
        assert exc=={F(-1):{0:-8},F(1):coeff(D),F(2):coeff(R),F(1,2):coeff(R)},exc
        assert qua=={(1,-1,1):{0:-8}},qua
        print('symbolic PASS:',self.leaves,'subsets; generic',G,'diagonal',D,'ratio 2 or inverse',R,'ratio -1 and Phi6: -8')
        print('nonzero recorded arithmetic magnitudes:',sorted(self.bad),'maximum',max(self.bad))
        return max(self.bad)

def poly(a,p):return sum(c*p**i for i,c in enumerate(a))
def formula(p,r):
    return (poly(G,p)+(poly(D,p) if r==1 else 0)-8*(r==p-1)
            +poly(R,p)*((r==2%p)+(r==pow(2,-1,p)))-8*((r*r-r+1)%p==0))

def direct(p):
    # Enumerate the 8 internal nonzero edges directly; sum each valid
    # assignment over external c=r with a=1, excluding d=r*b.
    out=[0]*p
    for x,y,z,w,u,v,s,t in product(range(1,p),repeat=8):
        b=(x+y)%p;d=(z+w)%p
        wa=(1+b)%p;wb=(z+u+v)%p;wc=(w+s+t)%p
        wy=(x+u+s)%p;wz=(y+v+t)%p
        if wa in (wy,wz) or wb in (wy,wz) or wc in (wy,wz):continue
        for r in range(1,p):
            if (r+d)%p not in (wb,wc) and d!=r*b%p:out[r]+=1
    return out

def mod_direct(p,r):
    # Independent modular elimination on original rows for each affine
    # system; the extra equality d=r*b is imposed as a mandatory row.
    rows=[tuple(x%p for x in row[:8])+((row[8]+r*row[9])%p,) for row in ROWS]
    extra=tuple((d-r*b)%p for b,d in zip(BR[:8],DR[:8]))+(0,)
    def count(mandatory):
        def rec(i,basis,sgn):
            if i==16:return sgn*p**(8-len(basis))
            v=rec(i+1,basis,sgn);a=list(rows[i])
            for k,b in basis:
                if a[k]:
                    v0=a[k];a=[(x-v0*y)%p for x,y in zip(a,b)]
            k=next((k for k in range(8) if a[k]),None)
            if k is None:
                return v if a[-1] else 0
            inv=pow(a[k],-1,p);a=tuple(x*inv%p for x in a)
            return v+rec(i+1,basis+[(k,a)],-sgn)
        if not mandatory:return rec(0,[],1)
        k=next(k for k in range(8) if extra[k]);iv=pow(extra[k],-1,p)
        return rec(0,[(k,tuple(x*iv%p for x in extra))],1)
    return count(False)-count(True)

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--modular',action='store_true');args=parser.parse_args()
    M=Certificate().run()
    for p in (5,7):
        actual=direct(p);expected=[0]+[formula(p,r) for r in range(1,p)]
        assert actual==expected,(p,actual,expected)
        print('literal PASS:',p,actual[1:])
    if args.modular:
        p=next(x for x in range(max(M+1,11),1000) if all(x%j for j in range(2,isqrt(x)+1)))
        for r in range(1,p):assert mod_direct(p,r)==formula(p,r),(p,r)
        print('independent modular PASS:',p,p-1,'ratios')
