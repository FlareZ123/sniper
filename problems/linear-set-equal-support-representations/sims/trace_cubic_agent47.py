#!/usr/bin/env python3
"""Exact finite diagnostics for trace cylinder rigidity and root-two cubic counts.
No external libraries. Finite tests, not premises of the unbounded proofs.
"""
from itertools import product, combinations
from math import gcd
from fractions import Fraction

class Field:
    def __init__(self,p,n):
        self.p,self.n,self.size=p,n,p**n
        self.inf=self.size
        self.digits=[tuple((x//p**i)%p for i in range(n)) for x in range(self.size)]
        # A monic polynomial for which X generates all nonzero elements.
        for poly in range(1,self.size):
            if poly%p==0: continue
            seen=set(); powers=[]; x=1
            while x not in seen:
                seen.add(x); powers.append(x)
                a=self.digits[x][-1]
                x=(x*p)%self.size
                if a: x=self.sub(x,self.mul_const(poly,a))
                if not x: break
            if len(powers)==self.size-1 and x==1:
                self.exp=powers; self.log={a:i for i,a in enumerate(powers)}; break
        else: raise AssertionError('primitive polynomial not found')
    def add(self,a,b):
        if self.p==2: return a^b
        return sum(((x+y)%self.p)*self.p**i for i,(x,y) in enumerate(zip(self.digits[a],self.digits[b])))
    def sub(self,a,b):
        if self.p==2: return a^b
        return sum(((x-y)%self.p)*self.p**i for i,(x,y) in enumerate(zip(self.digits[a],self.digits[b])))
    def mul_const(self,a,b):
        return sum((x*b%self.p)*self.p**i for i,x in enumerate(self.digits[a]))
    def mul(self,a,b):
        return self.exp[(self.log[a]+self.log[b])%(self.size-1)] if a and b else 0
    def pow(self,a,k):
        if not a:
            assert k>=0
            return int(k==0)
        return self.exp[self.log[a]*k%(self.size-1)]
    def div(self,a,b):
        assert b
        return self.exp[(self.log[a]-self.log[b])%(self.size-1)] if a else 0
    def neg(self,a): return self.sub(0,a)
    def normmat(self,M):
        a=next(x for x in M if x)
        return tuple(self.div(x,a) for x in M)
    def mm(self,M,N):
        a,b,c,d=M;e,f,g,h=N
        return self.normmat((self.add(self.mul(a,e),self.mul(b,g)),self.add(self.mul(a,f),self.mul(b,h)),self.add(self.mul(c,e),self.mul(d,g)),self.add(self.mul(c,f),self.mul(d,h))))
    def det(self,M):
        a,b,c,d=M
        return self.sub(self.mul(a,d),self.mul(b,c))
    def act(self,M,t):
        a,b,c,d=M
        if t==self.inf: return self.div(d,b) if b else self.inf
        den=self.add(a,self.mul(b,t)); num=self.add(c,self.mul(d,t))
        if not den: assert num; return self.inf
        return self.div(num,den)
    def frob(self,t,j): return t if t==self.inf else self.pow(t,self.p**j)
    def field(self,k): return [a for a in range(self.size) if self.frob(a,k)==a]
    def trace(self,x,k):
        a=0
        for i in range(0,self.n,k): a=self.add(a,self.frob(x,i))
        return a

def cylinder(p,n,k):
    F=Field(p,n); Q=p**k; L=F.field(k); H=[x for x in range(F.size) if F.trace(x,k)==0]
    fibre={d:[x for x in range(F.size) if F.trace(x,k)==d] for d in L}
    reps={d:xs[0] for d,xs in fibre.items()}; scales=F.exp[:(F.size-1)//(Q-1)]
    count=bad=sharp=0
    for s in range(1,Q):
        for D0 in combinations(L,s):
            D=set(D0); C={x for d in D for x in fibre[d]}
            # u+v/(x-w) only depends on u modulo arbitrary output shifts,
            # w modulo H and v modulo L*, for testing H-periodicity.
            for d in set(L)-D:
                w=reps[d]
                for v in scales:
                    image={F.div(v,F.sub(x,w)) for x in C}
                    if len({F.trace(x,k) for x in image})*len(H)==len(image):
                        if s<=len(H)-2: bad+=1
                        else: sharp+=1
                    if s<=len(H)-2: count+=1
    assert bad==0
    if n==2*k: assert sharp>0
    print('cylinder',p,n,k,'nonaffine tests',count,'violations',bad,'sharp boundary',sharp)

I=(1,0,0,1)
def cubic(p,f):
    N=6*f; q=p**f; F=Field(p,N); ell=F.size; J=F.field(2*f); norms=F.field(f)[1:]
    add,sub,mul,div,neg=F.add,F.sub,F.mul,F.div,F.neg
    three=3%p; nine=9%p; two=2%p; six=6%p
    def P(C): return add(sub(mul(C,C),mul(three,C)),nine)
    def O(z): return F.normmat((neg(z),1,add(1,z),z))
    R=(1,neg(1),1,two)
    H=set()
    if p!=3:
        for A in J:
            if not A: continue
            k=div(sub(F.frob(A,f),A),three)
            M=(add(A,k),neg(k),k,add(A,mul(two,k)))
            if F.det(M): H.add(F.normmat(M))
    def maps(C,E):
        plus=[]; minus=[]
        if C==E:
            plus=list(H) if p!=3 and C==three else [I]
            if p!=3 and C==three: minus=[F.mm(M,O(1)) for M in H]
            elif P(C): minus=[O(div(neg(three),C))]
        elif p!=3 and mul(C,E)==nine:
            minus=[O(1)]
            if P(C):
                den=add(C,three)
                plus=[F.normmat((div(sub(C,six),den),neg(1),1,div(sub(mul(two,C),three),den)))]
        assert len(set(plus+minus))==len(plus)+len(minus)
        assert all(F.det(M) for M in plus+minus)
        return plus,minus
    # Generate only the allowed projective closure of nonzero finite slopes.
    X={C:set(range(1,ell)) for C in norms}
    for C in norms:
        for D in norms:
            for M in sum(maps(C,D),[]):
                for t in (0,F.inf):
                    if F.act(M,t) not in (0,F.inf): X[C].add(t)
    for C in norms:
        for D in norms:
            for M in sum(maps(C,D),[]):
                assert all(F.act(M,t) in X[D] for t in X[C])
    assert all(F.frob(t,1) in X[F.frob(C,1)] for C in norms for t in X[C])
    # Orbit labels via direct groupoid orbit construction, no fixed-point formulas.
    def orbit_partition(signed):
        todo={(C,t,e) for C in norms for t in X[C] for e in range(2 if signed else 1)}
        idx={}; orbits=[]
        while todo:
            C,t,e=next(iter(todo)); orb=set()
            for D in norms:
                for k,mm in enumerate(maps(C,D)):
                    for M in mm: orb.add((D,F.act(M,t),e^k if signed else 0))
            assert orb and orb<=todo
            for u in orb: idx[u]=len(orbits)
            orbits.append(orb); todo-=orb
        perm=[idx[(F.frob(C,1),F.frob(t,1),e)] for orb in orbits for C,t,e in [next(iter(orb))]]
        seen=set(); period={}; nsemi=0
        for a in range(len(orbits)):
            if a in seen: continue
            b=a; path=[]
            while b not in seen:
                seen.add(b); path.append(b); b=perm[b]
            assert b==a
            period[len(path)]=period.get(len(path),0)+1; nsemi+=1
        return orbits,perm,nsemi,period
    orbits,perm,semi,period=orbit_partition(False)
    signed_orbits,sp,semi_signed,speriod=orbit_partition(True)
    if p==3: predicted=(q-1)*(ell+1)//2
    else:
        h=q+1 if q%3==1 else q-1; assert len(H)==h
        eps=int(q%3==1); kap=1 if p==2 else 2
        g=(q-1+(1 if p==2 else 2))//2-1-eps
        predicted=g*(ell+1+kap)//2+eps*(ell+1-int(p==2))+(ell+1+2*(h-1)+h*kap)//(2*h)-int(q==2)
    assert predicted==len(orbits),(p,f,predicted,len(orbits))
    # Independent finite test of the semilinear norm/descent fixed-point formula.
    # Nontrivial norms: only test the <=2 projective fixed points of the norm.
    # Roots found by literal finite scans here; manuscript gives degree-two test.
    fixed_cache={}; norm_checks=0
    def fixed(M,j,domain):
        nonlocal norm_checks
        key=(M,j)
        if key not in fixed_cache:
            g=gcd(j,N); m=N//g; A=I
            for i in range(m): A=F.mm(A,tuple(F.frob(x,j*i) for x in M))
            literal={t for t in range(ell+1) if F.act(M,F.frob(t,j))==t}
            if A==I: assert len(literal)==p**g+1
            else:
                roots={t for t in range(ell+1) if F.act(A,t)==t}
                assert len(roots)<=2
                assert literal=={t for t in roots if F.act(M,F.frob(t,j))==t}
            fixed_cache[key]=literal; norm_checks+=1
        return len(fixed_cache[key]&domain)
    totals=[]; stotals=[]
    for j in range(N):
        fu=Fraction(0); fs=Fraction(0)
        for C in norms:
            den=sum(len(sum(maps(C,D),[])) for D in norms)
            plus,minus=maps(F.frob(C,j),C)
            fu+=Fraction(sum(fixed(M,j,X[C]) for M in plus+minus),den)
            fs+=Fraction(2*sum(fixed(M,j,X[C]) for M in plus),den)
        def fp(per):
            return sum(1 for i in range(len(per)) if it(per,i,j)==i)
        def it(per,i,j):
            for _ in range(j): i=per[i]
            return i
        assert fu==fp(perm),(p,f,j,fu,fp(perm))
        assert fs==fp(sp),(p,f,j,fs,fp(sp))
        totals.append(fu); stotals.append(fs)
    assert sum(totals)/N==semi and sum(stotals)/N==semi_signed
    print('cubic',q,'PGL',len(orbits),'PGammaL',semi,'signed PGammaL',semi_signed,'one/two',2*semi-semi_signed,semi_signed-semi,'periods',period,'norm tests',norm_checks)

if __name__=='__main__':
    for args in [(2,4,2),(2,6,3),(3,4,2),(2,3,1),(3,3,1)]: cylinder(*args)
    for args in [(2,1),(3,1),(2,2),(5,1)]: cubic(*args)
