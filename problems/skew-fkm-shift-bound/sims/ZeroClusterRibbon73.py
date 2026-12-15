"""Exact labelled-cut certificates for ribbons with arbitrary zero clusters.
The all-row-count theorem is analytic; these are finite diagnostics of the
atom regrouping, signed recurrence, effective-cut collapse and integer carry.
Only the Python standard library is needed.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import accumulate, product
from math import comb, factorial, prod
import argparse

fac = lru_cache(None)(factorial)
ALPHA_MAX = F(401, 400)
C = [None, F(1,2), F(3,8), F(5,16), F(9,32), F(1,4)]


def intervals(mask, m):
    p = [0] + [i+1 for i in range(m-1) if mask >> i & 1] + [m]
    return list(zip(p, p[1:]))


def subsets(mask):
    c = mask
    while True:
        yield c
        if not c: break
        c = (c-1) & mask


def bits(mask):
    return tuple(1 << i for i in range(mask.bit_length()) if mask >> i & 1)


def polynomial_product(f, g):
    out = [F(0)] * (len(f)+len(g)-1)
    for i, x in enumerate(f):
        for j, y in enumerate(g): out[i+j] += x*y
    return out


def coordinates(mask, m, B):
    k = mask.bit_count()
    p, debt = [F(1)], [F(0)]*m
    for a,b in intervals(mask,m):
        for j in range(1,b-a):
            p = polynomial_product(p,[F(j),-1-F(j,B)])
    if k % 2:
        debt = [F(2**k)]
        for j in range(1,m):
            if not (mask >> (j-1) & 1):
                debt = polynomial_product(debt,[F(j),1-F(j,B)])
        debt = [F(0)]*k+debt
    return [F(0)]*k+p, debt


def cube_vertices(base, selections):
    for subset in range(1 << len(selections)):
        yield base | sum(b for j,b in enumerate(selections) if subset >> j & 1), (-1)**(len(selections)-subset.bit_count())


def adddiff(out, base, fine, amount):
    assert base and base & fine == base and amount >= 0
    for b in bits(fine ^ base):
        out[base,(b,)] += amount
        base |= b


@lru_cache(None)
def pure_zero(k, B):
    s = sum(k); z = F(1)
    for u in k[:-1]:
        z *= F(u,s)*(1-F(s-u,B))
        s -= u
    return z


def pure_zero_direct(k, B):
    n = len(k); z = [F(1)]
    for j in range(1,n+1):
        ans = F(0)
        for i in range(j):
            pref = list(accumulate(k[i:j]))
            w = F(prod(k[i:j]),pref[-1])*prod(F(1,p)+F(1,B) for p in pref[:-1])
            ans += (-1)**(j-i-1)*w*z[i]
        z.append(ans)
    return z[-1]


def check_zero_identity():
    count=0
    for n in range(1,8):
        for k in product((1,2,3),repeat=n):
            for B in (sum(k)+1,37):
                assert pure_zero(k,B)==pure_zero_direct(k,B)>0
                count += 1
    print('PASS pure-zero signed composition product',count,flush=True)


class Label:
    def __init__(self,a,D,L,B):
        self.a,self.D,self.L,self.B=a,D,L,B
        self.m=len(a); self.q=self.m-1; self.H=max(8,self.m)
        self.groups=intervals(D,self.m); self.n=len(self.groups)
        self.ks=[j-i for i,j in self.groups]
        self.reg=[sum(a[i:j])>0 for i,j in self.groups]
        self.cuts=bits(D)
        self.om={}; self.span={}; self.rows={}
        for i in range(self.n):
            for j in range(i+1,self.n+1):
                p=list(accumulate(self.ks[i:j])); k=p[-1]; s=sum(a[self.groups[i][0]:self.groups[j-1][1]])
                self.rows[i,j]=k; self.span[i,j]=s
                self.om[i,j]=F(fac(k-1)*L**k,prod(s+h for h in range(1,k+1))*prod(p[:-1]))*prod(1+F(h,B) for h in p[:-1])
        self.fine=prod(self.om[i,i+1] for i in range(self.n))
        self.alpha=1+F(1,20*self.H**2)
        for i in range(self.n):
            for j in range(i+1,self.n):
                for k in range(j+1,self.n+1):
                    ratio=self.om[i,k]/(self.om[i,j]*self.om[j,k])
                    u,v=self.rows[i,j],self.rows[j,k];s,t=self.span[i,j],self.span[j,k]
                    assert 0<ratio<=1
                    if s and t:
                        lam=F(v*comb(u+v,u)*u**u*v**v,(u+v)**(u+v+1))
                        assert ratio<=self.alpha*lam
                    elif s or t:
                        assert ratio<=2*F(self.m,L)**(v if s else u)

    def block(self,i,j):
        """(sign, atom tuple). Atom=(start,end,kind,internal base cuts,selection)."""
        n=j-i; reg=self.reg[i:j]
        if not any(reg):
            return [((-1)**(n-1),tuple((k,k+1,'z',0,0) for k in range(i,j)))]
        if all(reg):
            if n%2: return [(1,((i,j,'o',0,0),))]
            return [(1,((i,j,'d',0,self.cuts[j-2]),)),(-1,((i,j-1,'o',0,0),(j-1,j,'o',0,0)))]
        if n%2: return [(1,((i,j,'p',0,0),))]
        # Positive difference telescopes from coarse to all-fine; the remaining
        # negative word consists entirely of singleton group atoms.
        opts=[]; base=0
        for k in range(i,j-1):
            b=self.cuts[k];opts.append((1,((i,j,'p',base,b),)));base|=b
        opts.append((-1,tuple((k,k+1,'o' if self.reg[k] else 'z',0,0) for k in range(i,j))))
        return opts

    def reserve(self,atom):
        i,j,kind,_,_=atom;u=self.rows[i,j]
        return C[min(u,5)]-(F(self.groups[i][0]+1,20*self.H**2) if u==1 else 0)

    def scalar(self,atoms):
        """Independent interval recurrence, on a segment without positive mixed atoms."""
        z=[F(1)]; h=0
        for j,aj in enumerate(atoms,1):
            a,b,kind,_,_=aj
            if kind=='z':
                if j==1 or atoms[j-2][2]!='z': h=j-1
                val=F(0)
                for i in range(h,j):
                    ai=atoms[i][0]
                    ratio=self.om[ai,b]/prod(self.om[x,y] for x,y,*_ in atoms[i:j])
                    val+=(-1)**(j-i-1)*ratio*z[i]
            else:
                val=z[j-1]
                if j>=2:
                    ai,bi,ki,*_=atoms[j-2]
                    if ki==kind=='o' and b-a==1 and not (ai==0 and b==self.n):
                        edge=self.om[ai,b]/(self.om[ai,bi]*self.om[a,b])
                        assert edge<=self.reserve(atoms[j-2])*(1-self.reserve(aj))-F(1,200*self.H**2)
                        val-=edge*z[j-2]
            # Negative mixed intervals consume singleton groups only.
            for i in range(j-2,-1,-1):
                part=atoms[i:j]
                if any(y-x!=1 or k not in ('o','z') for x,y,k,*_ in part): break
                ai=part[0][0]
                if ai==0 and b==self.n: continue
                if len(part)%2==0 and any(x[2]=='z' for x in part) and any(x[2]=='o' for x in part):
                    ratio=self.om[ai,b]/prod(self.om[x,y] for x,y,*_ in part)
                    val-=ratio*z[i]
            assert val>0, (self.a,self.D,atoms,j)
            if kind=='z':
                k=tuple(self.ks[x] for x,y,*_ in atoms[h:j])
                zz=pure_zero(k,self.B)
                assert zz*z[h]/2<=val<=zz*z[h]
                assert val>=z[j-1]*F(1,4*self.m)**self.rows[a,b]
            else:
                assert val>=self.reserve(aj)*z[j-1]
            z.append(val)
        return z[-1]

    def expansion(self,w0):
        grouped=defaultdict(F)
        # Omit the full original block: its exact integral treatment is separate.
        for c in range(1,1<<(self.n-1)):
            blocks=intervals(c,self.n)
            coeff=prod(self.om[i,j] for i,j in blocks)
            for choices in product(*(self.block(i,j) for i,j in blocks)):
                key=tuple(atom for _,ats in choices for atom in ats)
                grouped[key]+=coeff*prod(s for s,_ in choices)
        out=defaultdict(F)
        for atoms,coeff in grouped.items():
            direct=prod(self.om[i,j] for i,j,*_ in atoms)
            segment=[]; ratio=F(1)
            for atom in atoms:
                if atom[2]=='p':
                    ratio*=self.scalar(segment);segment=[]
                else: segment.append(atom)
            ratio*=self.scalar(segment)
            assert coeff==direct*ratio>0, (self.a,self.D,atoms,coeff,direct*ratio)
            base=sum(self.cuts[j-1] for i,j,*_ in atoms[:-1])|sum(b for i,j,k,b,s in atoms)
            sel=tuple(s for i,j,k,b,s in atoms if s)
            assert base and (base|sum(sel)) & self.D == base|sum(sel)
            out[base,sel]+=coeff
        # Pay exceptional all-merged debt by telescoping refinements.
        r=self.D.bit_count(); m=self.m;B=self.B
        for c in subsets(self.D):
            if c.bit_count()%2:
                debt=w0*2**c.bit_count()*prod(j for j in range(1,m) if not self.D>>(j-1)&1)*prod(1-F(j,B) for j in range(1,m) if (self.D^c)>>(j-1)&1)
                adddiff(out,c,self.D,debt);out[self.D,()]-=debt
        assert out[self.D,()]>self.fine*F(1,8*(4*m)**m)
        share=out[self.D,()]/(2**r-1);out[self.D,()]=F(0)
        for c in subsets(self.D):
            if c:
                out[c,()]+=share;adddiff(out,c,self.D,share)
        return out


def certificate(a,L,round_integer=False):
    m=len(a);q=m-1;B=L
    assert m>=4 and a[0]>=L and a[-1]>=L and all(x==0 or x>=L for x in a)
    long=[i for i,x in enumerate(a) if x]
    rep=sum(1<<i for i in long[:-1])
    gaps=[(1<<j)-(1<<i) for i,j in zip(long,long[1:])]
    def eff(mask):return sum(1<<i for i,g in zip(long,gaps) if mask&g)
    w={c:F(L**m,prod(prod(sum(a[i:j])+h for h in range(1,j-i+1)) for i,j in intervals(c,m))) for c in range(1<<q)}
    out=[defaultdict(F) for _ in range(m)]
    for D in range(1,1<<q):
        for key,z in Label(a,D,L,B).expansion(w[0]).items():out[D.bit_count()][key]+=z
    eps=F(1,8*(8*m)**m);gamma=eps/2**(q+2)
    target=[defaultdict(F) for _ in range(m)]
    for c in range(1,1<<q):
        p,d=coordinates(c,m,B)
        for r in range(m):target[r][eff(c)]+=w[c]*p[r]-w[0]*d[r]
    K=0
    for r in range(1,m):
        actual=defaultdict(F)
        for (c,sel),z in out[r].items():
            assert z>=0 and c and (c|sum(sel)).bit_count()<=r
            blocks=[(1<<(j-1))-(1<<i) for i,j in intervals(c,m)]
            ids=[next(i for i,b in enumerate(blocks) if d&~b==0) for d in sel]
            assert len(ids)==len(set(ids)) and len(sel)==len(set(sel))
            for D,s in cube_vertices(c,sel):actual[eff(D)]+=s*z
        assert all(actual[e]==target[r][e] for e in set(actual)|set(target[r]))
        for e in subsets(rep):
            if e and e.bit_count()<=r:
                # Move ordinary coefficients to a canonical representative.
                reserve=sum(out[r].pop((c,()),F(0)) for c in range(1,1<<q) if eff(c)==e)
                assert reserve>eps*w[e]
                cost=gamma*w[e]*sum(comb(q-s,r-s)*F(B-1,B)**(r-s) for s in range(e.bit_count(),r+1))
                out[r][e,()]=reserve-cost
                assert out[r][e,()]>0
        K+=len(out[r])
    assert K<=(100*m)**(10*m)
    assert (K*(4*B)**q*gamma.denominator).bit_length()<L
    if round_integer:
        A=sum(a);T=F(fac(A+m),L**m)
        mu={c:prod(fac(sum(a[i:j])) for i,j in intervals(c,m)) for c in range(1<<q)}
        residual={e:[0]*m for e in subsets(rep) if e}
        for c in range(1,1<<q):
            p,d=coordinates(c,m,1);e=eff(c);assert mu[c]==mu[e]
            for r in range(m):
                x=T/mu[c]*(w[c]*p[r]-w[0]*d[r]);assert x.denominator==1
                residual[e][r]+=int(x)
        for r in range(1,m):
            for (c,sel),z in out[r].items():
                mult=(T*z/(mu[c]*B**(q-r))).__floor__()
                for D,sign in cube_vertices(c,sel):
                    e=eff(D);assert mu[c]%mu[e]==0
                    for s in range(r,m):residual[e][s]-=mult*sign*(mu[c]//mu[e])*comb(q-r,s-r)*B**(q-s)*(-(B-1))**(s-r)
        assert all(min(xs)>=0 and not any(xs[:e.bit_count()]) for e,xs in residual.items())
    print('PASS zero-cluster certificate',m,'positive rows',long,'L',L,'K',K,'integer rounding',round_integer,flush=True)


def literal_test(a):
    m=len(a)
    for t in (1,2,3):
        v=[1]*t
        for i,k in enumerate(a):
            for _ in range(k):v=list(accumulate(v))
            if i+1<m:v=list(reversed(list(accumulate(reversed(v)))))
        cut=sum((-1)**(m-1-c.bit_count())*prod(comb(t+sum(a[i:j]),sum(a[i:j])+j-i) for i,j in intervals(c,m)) for c in range(1<<(m-1)))
        assert sum(v)==cut


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--max-rows',type=int,default=7);args=ap.parse_args()
    check_zero_identity()
    for m in range(4,args.max_rows+1):
        L=10**7*max(8,m)**2*m*m
        patterns={tuple([1]+[0]*(m-2)+[1]),tuple([1]+[int(i%3==0) for i in range(1,m-1)]+[1]),tuple([1]*m)}
        if m>=6:patterns.add(tuple([1,0,0,1]+[0]*(m-5)+[1]))
        for pattern in sorted(patterns):
            a=[L*(1+10**i) if x else 0 for i,x in enumerate(pattern)]
            certificate(a,L)
            certificate([L*x for x in pattern],L)
            literal_test([3*x for x in pattern])
            if m<=5:
                # Exact certificate at a much smaller diagnostic scale, not a
                # claim that the analytic threshold has this size.
                certificate([6000*x for x in pattern],6000,True)
    print('PASS all labelled zero-cluster tests',flush=True)

if __name__=='__main__':main()
