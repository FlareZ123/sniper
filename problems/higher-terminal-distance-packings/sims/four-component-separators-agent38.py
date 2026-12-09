#!/usr/bin/env python3
"""Exact all-weight coefficient certificate, plus exact s=2 evaluator.

Run without arguments for the 15,960 polynomial checks. Run with four
positive integers a b c d and a positive integer s for the exact maximum.
Only the Python standard library is used.
"""
import itertools as it
from collections import defaultdict
import sys

E=list(it.combinations(range(4),2))
T=list(it.combinations(range(4),3))
# Four pendant arms and the two rectangular coordinate cuts.
MASKS=(1,2,4,8,9,3)

def patterns():
    out=[]
    for l in it.product(range(3),repeat=6):
        # Doubled minimal lengths: 0, positive odd (1), positive even (2).
        ds=[sum(v for m,v in zip(MASKS,l) if bool(m>>i&1)!=bool(m>>j&1)) for i,j in E]
        if any(d==0 or d%2 for d in ds):continue
        c=[d//2 for d in ds];d=dict(zip(E,c))
        def D(i,j):return d[tuple(sorted((i,j)))]
        strict=tuple(t for t in T if all(D(i,j)+D(j,k)>D(i,k) for i,j,k in it.permutations(t)))
        inc=[]
        for i,j in E:
            ks=[k for k in range(4) if k not in (i,j) and D(i,k)+D(k,j)==D(i,j)]
            if len(ks)==2:
                k,m=ks
                if not(D(i,k)+D(k,m)+D(m,j)==D(i,j) or D(i,m)+D(m,k)+D(k,j)==D(i,j)):
                    inc.append((i,j,k,m))
        B=sum(l)-min(l[0]%2+l[2]%2,l[1]%2+l[3]%2)
        assert B%2==0
        out.append((l,c,strict,inc,B//2))
    assert len(out)==79
    assert [sum(p[-1]==s for p in out) for s in range(1,7)]==[1,17,33,21,6,1]
    return out

# Sparse integer polynomials in four nonnegative integer variables.
ZERO=(0,0,0,0)
class P(dict):
    def __init__(self,x=0):
        if isinstance(x,dict):super().__init__({k:v for k,v in x.items() if v})
        else:super().__init__({ZERO:x} if x else {})
    def __add__(a,b):
        if not isinstance(b,P):b=P(b)
        c=dict(a)
        for k,v in b.items():c[k]=c.get(k,0)+v
        return P(c)
    __radd__=__add__
    def __neg__(a):return P({k:-v for k,v in a.items()})
    def __sub__(a,b):return a+-P(b)
    def __rsub__(a,b):return P(b)+-a
    def __mul__(a,b):
        if not isinstance(b,P):b=P(b)
        c=defaultdict(int)
        for k,v in a.items():
            for l,w in b.items():c[tuple(i+j for i,j in zip(k,l))]+=v*w
        return P(c)
    __rmul__=__mul__
    def nonneg(a):
        # t^e = sum S(e,k) k! binom(t,k), e<=3.
        coeff=[[1],[0,1],[0,1,2],[0,1,6,6]]
        c=defaultdict(int)
        for exp,v in a.items():
            for deg in it.product(*(range(e+1) for e in exp)):
                w=v
                for e,k in zip(exp,deg):w*=coeff[e][k]
                c[deg]+=w
        return all(v>=0 for v in c.values())

def vars4():return [P({tuple(int(i==j) for i in range(4)):1}) for j in range(4)]

def cases():
    u,v,w,t=vars4()
    d=2+u;c=d+v;b=c+w;a=b+t;yield 'd>=2',(a,b,c,d)
    d=P(1);c=2+v;b=c+w;a=b+t;yield 'c>=2,d=1',(a,b,c,d)
    c=d=P(1);b=2+w;a=b+t;yield 'b>=2,c=d=1',(a,b,c,d)

def up_polys(x,p,s,order):
    l,c,strict,inc,s0=p
    cs=[sum(x[i] for i in range(4) if m>>i&1)*sum(x[i] for i in range(4) if not m>>i&1) for m in MASKS]
    base=sum(x[i]*x[j]*d for (i,j),d in zip(E,c))-sum(x[i]*x[j]*x[k] for i,j,k in strict)
    # order maps geometric labels to indices in descending weight order.
    base-=sum(x[i]*x[j]*x[k if order[k]>order[m] else m] for i,j,k,m in inc)
    return [base+(s-s0)*v for v,t in zip(cs,l) if t] if s>s0 else [base]

def certificate():
    pats=patterns();counts=[]
    for label,weights in cases():
        a,b,c,d=weights;r=sum(weights);pa=a*(r-a);pb=b*(r-b);q=(a+d)*(b+c)
        ct=0
        for p in pats:
            s=max(3,p[-1]);lo=[pa+pb+q+(s-3)*C for C in (pa,q)]
            for order in it.permutations(range(4)):
                x=[weights[i] for i in order]
                for upper in up_polys(x,p,s,order):
                    ct+=1
                    assert any((lower-upper).nonneg() for lower in lo),(label,p,order)
        counts.append(ct);print(label,ct)
    for a in [P(2)+vars4()[0],P(1)]:
        ct=0
        for p in pats:
            s=max(3,p[-1]);lo=3*a*s-2*a+2 if a!=P(1) else P(4*s-1)
            for order in it.permutations(range(4)):
                x=[(a,P(1),P(1),P(1))[i] for i in order]
                for upper in up_polys(x,p,s,order):
                    ct+=1
                    assert (lo-upper).nonneg(),(a,p,order)
        counts.append(ct);print('three unit weights, a=',a,ct)
    assert counts==[3192]*5
    print('PASS',sum(counts))

def A(n):return (n**3-n)//6

def s2_tree(x):
    r=sum(x);P2=sum(a*b for a,b in it.combinations(x,2));P3=sum(a*b*c for a,b,c in it.combinations(x,3))
    C=max(sum(x[i] for i in range(4) if m>>i&1)*sum(x[i] for i in range(4) if not m>>i&1) for m in range(1,15))
    split=A(r)+P2-P3+C
    bridge=max(A(r)+P2+x[a]*(x[b]+x[c])-(x[a]+x[m])*x[b]*x[c] for a,m,b,c in it.permutations(range(4)))
    return max(split,bridge)

def s2_cycle(x):
    best=-1;witness=None
    for y in set(it.permutations(x)):
        for l in it.product(*(range(1,a+1) for a in y)):
            p=[a-b for a,b in zip(y,l)];N=sum(l)+5
            offsets=[0,l[0]+1,l[0]+l[1]+2,l[0]+l[1]+l[2]+3]
            core=[u for o,b in zip(offsets,l) for u in range(o,o+b)]
            def d(a,b):return min(abs(a-b),N-abs(a-b))
            base=sum(d(a,b) for a,b in it.combinations(core,2))
            base+=sum(len(core)*q*(q+1)//2+A(q) for q in p)
            base+=sum(p[i]*p[j]*(p[i]+p[j]+2)//2 for i,j in E)
            dd={a:sum(d(a,b) for b in core) for a in core}
            for js in it.product(*(range(b) if q else (0,) for b,q in zip(l,p))):
                v=base+sum(p[i]*dd[offsets[i]+js[i]] for i in range(4))
                v+=sum(p[i]*p[j]*d(offsets[i]+js[i],offsets[j]+js[j]) for i,j in E)
                if v>best:best=v;witness=(y,l,js)
    return best,witness

def exact(x,s):
    assert len(x)==4 and min(x)>=1 and s>=1
    a,b,c,d=sorted(x,reverse=True);r=sum(x)
    if s==1:return A(r)+sum(u*v for u,v in it.combinations(x,2))-sum(u*v*w for u,v,w in it.combinations(x,3))
    if s==2:return max(s2_tree(x),s2_cycle(x)[0])
    if a==1:return 4*s+9
    if b==1:return A(r)+3*a*s-2*a+2
    pa=a*(r-a);pb=b*(r-b);q=(a+d)*(b+c)
    return A(r)+pa+pb+q+(s-3)*max(pa,q)

if __name__=='__main__':
    if len(sys.argv)==1:
        certificate()
        assert exact((1,1,1,1),2)==17
        assert exact((1,1,2,2),2)==49
        assert exact((2,2,2,2),2)==102
    else:
        *x,s=map(int,sys.argv[1:]);print(exact(x,s))
