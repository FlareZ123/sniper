#!/usr/bin/env python3
"""Exact trace/cotrace and norm-ratio/trace recurrence + subfield check.
Only Python standard library. The field implementation certifies a primitive
polynomial by a full cycle of all nonzero polynomial-basis vectors.
"""
from collections import Counter
from math import gcd, comb
from functools import lru_cache


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]


class Field:
    def __init__(self,p,n):
        self.p=p; self.n=n; self.size=p**n; self.order=self.size-1
        if n==1:
            # construct primitive generator in the prime field
            for gen in range(1,p):
                exp=[1]
                for _ in range(1,self.order): exp.append(exp[-1]*gen%p)
                if len(set(exp))==self.order:
                    self.exp=exp; self.log={x:i for i,x in enumerate(exp)}; return
            raise RuntimeError('no prime-field generator')
        for poly in range(1,self.size):
            if poly%p==0: continue
            # monic X^n + poly; multiply by X modulo it
            v=1; exp=[]; seen=set(); top=p**(n-1)
            if p==2:
                for _ in range(self.order):
                    if v in seen or v==0: break
                    exp.append(v); seen.add(v)
                    v=(v<<1) ^ ((self.size+poly) if v&top else 0)
            else:
                negpoly=self.scale(poly,p-1)
                for _ in range(self.order):
                    if v in seen or v==0: break
                    exp.append(v); seen.add(v)
                    z=v//top; v=(v%top)*p
                    if z: v=self.add(v,self.scale(negpoly,z))
            if len(exp)==self.order and v==1:
                self.exp=exp; self.log={x:i for i,x in enumerate(exp)}; return
        raise RuntimeError('no primitive polynomial')

    def add(self,a,b):
        if self.p==2: return a^b
        v=0; place=1; p=self.p
        while a or b:
            v+=((a%p+b%p)%p)*place; a//=p;b//=p;place*=p
        return v
    def scale(self,a,k):
        p=self.p;k%=p
        if k==0:return 0
        if k==1:return a
        v=0;place=1
        while a:
            v+=(a%p*k%p)*place;a//=p;place*=p
        return v
    def neg(self,a):return self.scale(a,-1)
    def sub(self,a,b):return self.add(a,self.neg(b))
    def mul(self,a,b):return 0 if a==0 or b==0 else self.exp[(self.log[a]+self.log[b])%self.order]
    def pow(self,a,k):
        if a==0:
            require(k>=0,'zero inverse');return 1 if k==0 else 0
        return self.exp[(self.log[a]*k)%self.order]
    def inv(self,a):return self.pow(a,-1)
    def div(self,a,b):return self.mul(a,self.inv(b))
    def tr(self,x,g,k):
        v=0
        for _ in range(k):
            v=self.add(v,x);x=self.pow(x,self.p**g)
        return v
    def norm(self,x,g,k):return self.pow(x,(self.p**(g*k)-1)//(self.p**g-1))
    def subfield(self,g):
        require(self.n%g==0,'bad subfield degree')
        h=self.order//(self.p**g-1)
        return [0]+[self.exp[i*h] for i in range(self.p**g-1)]


def convolution(F,A,B,kind):
    out=Counter()
    for (x,y),a in A.items():
        if not a:continue
        for (z,w),b in B.items():
            if not b:continue
            out[(F.mul(x,z) if kind=='norm' else F.add(x,z),F.add(y,w))]+=a*b
    return +out if all(v>=0 for v in out.values()) else Counter({k:v for k,v in out.items() if v})


def group_series(F,base,kmax,kind):
    """B_k via formal logarithmic derivative, no extension enumeration."""
    P=len(base); nonzero=base[1:]; identity=(1,0) if kind=='norm' else (0,0)
    A1=Counter(); A2=Counter()
    if kind=='norm':
        for v in nonzero:
            if v!=1:A1[(F.div(F.sub(v,1),v),v)]+=1
        for x in nonzero:
            for y in nonzero:A2[(F.div(y,x),F.sub(F.add(1,x),y))]+=1
        G=[(x,y) for x in nonzero for y in base]
    else:
        for v in nonzero:A1[(v,F.inv(v))]+=1
        for x in nonzero:
            for y in base:A2[(F.neg(y),F.div(F.neg(y),x))]+=1
        G=[(x,y) for x in base for y in base]
    C1=A1.copy();C1[identity]-=P
    C2=A2.copy()
    for z,v in A1.items():C2[z]-=P*v
    C3=Counter({z:P-1 for z in G})
    for z,v in A2.items():C3[z]-=P*v
    C=[Counter({identity:1}),C1,C2,C3]
    D=[None]; B=[None]
    for k in range(1,kmax+1):
        out=Counter({z:k*v for z,v in C[k].items()}) if k<=3 else Counter()
        for i in range(1,min(3,k-1)+1):
            for z,v in convolution(F,C[i],D[k-i],kind).items():out[z]-=v
        D.append(out)
        hist=out.copy();hist[identity]+=P**k
        require(all(v>=0 for v in hist.values()),('negative group-ring count',kind,P,k))
        require(sum(hist.values())==P**k-(2 if kind=='norm' else 1),('count total',kind,P,k))
        B.append(+hist)
    return B


def marked(F,base_deg,relative,step):
    """Direct norm-one double-zero slopes in the ambient field.
    Enumerate ratio u, not representatives x. Evaluate the ordered sum for c.
    """
    P=F.p**base_deg; N=(F.size-1)//(P-1); sig=P**step
    out={}
    for j in range(N):
        x=F.exp[j]; u=F.div(F.pow(x,sig),x)
        xs=[x]
        for _ in range(1,relative):xs.append(F.pow(xs[-1],sig))
        A=0; B=0
        for z in xs:A=F.add(A,z);B=F.add(B,F.inv(z))
        if A or B:continue
        c=0; acc=0
        for z in xs[1:]:
            acc=F.add(acc,F.inv(z));c=F.sub(c,F.mul(z,acc))
        require(F.pow(c,P)==c,('mark not in base',F.p,base_deg,relative,step,u,c))
        require(u not in out,'duplicate ratio')
        out[u]=c
    return out


def lower_marked(F,g,k,step_abs):
    """Compute lower marks in the actual subfield, using restricted sigma."""
    P=F.p**g;size=P**k; N=(size-1)//(P-1)
    h=F.order//(size-1); sig=F.p**step_abs
    out={}
    for j in range(N):
        x=F.exp[h*j];u=F.div(F.pow(x,sig),x)
        xs=[x]
        for _ in range(1,k):xs.append(F.pow(xs[-1],sig))
        A=B=0
        for z in xs:A=F.add(A,z);B=F.add(B,F.inv(z))
        if A or B:continue
        c=acc=0
        for z in xs[1:]:acc=F.add(acc,F.inv(z));c=F.sub(c,F.mul(z,acc))
        out[u]=c
    return out


def solve_v_direct(F,u,sig):
    # Diagnostic independent of the ordered-sum expression: enumerate affine fibre.
    for v in range(F.size):
        if F.sub(F.pow(v,sig),F.mul(u,v))==1:return v
    raise RuntimeError('no solution')


def check_field(p,a,b,steps):
    F=Field(p,a*b);Q=p**a; ns=nr=nm=nv=0
    for s in steps:
        require(gcd(s,b)==1,'bad generator')
        marks=marked(F,a,b,s);sig=Q**s
        # Independent literal solutions for a deterministic sample (all when small).
        for u,c in list(marks.items())[:min(len(marks),40)]:
            v=solve_v_direct(F,u,sig)
            require(c==F.neg(F.tr(v,a,b)),('literal mark mismatch',p,a,b,s,u,c))
            nv+=1
        # Inverse orientation and reciprocal symmetry.
        for u,c in marks.items():
            require(marks.get(F.inv(u))==F.sub(F.scale(1,-b),c),'reciprocal mark mismatch')
        for e in divisors(a*b):
            g=gcd(a,e);k=e//g;t=b//k;P=p**g;M=F.subfield(e);base=F.subfield(g)
            lower=lower_marked(F,g,k,a*s)
            actual={u:c for u,c in marks.items() if F.pow(u,p**e)==u}
            pred={}
            for u in M[1:]:
                D=F.norm(u,g,k)
                if F.pow(D,t)!=1:continue
                if D!=1:
                    # exact restricted affine solve; independent of upper mark
                    v=next(v for v in M if F.sub(F.pow(v,sig),F.mul(u,v))==1)
                    pred[u]=F.scale(F.neg(F.tr(v,g,k)),t)
                elif t%p:
                    if u in lower:pred[u]=F.scale(lower[u],t)
                else:
                    # choose an actual lower Hilbert-90 representative
                    w=next(w for w in M[1:] if F.div(F.pow(w,sig),w)==u)
                    pred[u]=F.scale(F.mul(F.tr(w,g,k),F.tr(F.inv(w),g,k)),-comb(t,2))
            require(pred==actual,('subfield descent mismatch',p,a,b,s,e,len(pred),len(actual)))
            ns+=1
            # Base-field recurrence vs direct trace/cotrace and norm-ratio/trace.
            T=group_series(F,base,k,'trace')[k]; R=group_series(F,base,k,'norm')[k]
            directT=Counter((F.tr(v,g,k),F.tr(F.inv(v),g,k)) for v in M[1:]);directR=Counter((F.norm(F.div(F.sub(v,1),v),g,k),F.tr(v,g,k)) for v in M[1:] if v!=1)
            require(T==directT,('trace/cotrace recurrence mismatch',p,a,b,s,e))
            require(R==directR,('norm-ratio recurrence mismatch',p,a,b,s,e))
            nr+=2
            # Histogram formula from the two group-ring distributions and lower marks.
            H=Counter();J=T[(0,0)]//(P-1);N=(p**e-1)//(P-1)
            require(T[(0,0)]%(P-1)==0 and len(lower)==J,'lower J count')
            Ds=[D for D in base[1:] if D!=1 and F.pow(D,t)==1]
            if t%p:
                H.update(F.scale(c,t) for c in lower.values())
                for D in Ds:
                    for z in base:H[F.scale(F.neg(z),t)]+=R[(D,z)]
            else:
                H[0]+=len(Ds)*N
                if comb(t,2)%p==0:H[0]+=N
                else:
                    require(p==2,'exceptional binomial in odd characteristic')
                    H[0]+=2*((p**(g*(k-1))-1)//(P-1))-J
                    for z in base[1:]:H[z]+=T[(1,z)]
            require(+H==Counter(actual.values()),('marked histogram mismatch',p,a,b,s,e))
            formula=(gcd(t,P-1)-1)*N+(N if t%p==0 else J)
            require(formula==len(actual),'total fixed count mismatch')
            nm+=len(actual)
    return ns,nr,nm,nv


@lru_cache(None)
def joint_counts(p,a,b):
    F=Field(p,a);return group_series(F,list(range(F.size)),b,'trace')[b]


def J(p,a,b):
    v=joint_counts(p,a,b)[(0,0)];P=p**a
    require(v%(P-1)==0,'noninteger J');return v//(P-1)


def fixed(p,a,b,e):
    g=gcd(a,e);k=e//g;t=b//k;P=p**g;N=(P**k-1)//(P-1)
    return (gcd(t,P-1)-1)*N+(N if t%p==0 else J(p,g,k))


def exact_degrees(p,a,b):
    out={}
    for e in divisors(a*b):
        out[e]=fixed(p,a,b,e)-sum(v for d,v in out.items() if e%d==0)
        require(out[e]>=0 and out[e]%e==0,('orbit arithmetic',p,a,b,e,out[e]))
    return out


if __name__=='__main__':
    # Characteristic-two quotient 2,4,6; odd characteristic dividing quotient;
    # nontrivial norm of order 2,3,5; subfields with g<a; multiple generators.
    cases=[(2,1,3,[1,2]),(2,1,4,[1,3]),(2,1,5,[1,2,4]),(2,1,6,[1,5]),(2,1,8,[1,3,7]),(2,1,10,[1,3,7]),(2,1,12,[1,5,7]),(2,2,3,[1,2]),(2,2,4,[1,3]),(2,2,6,[1,5]),(2,3,3,[1,2]),(2,3,4,[1,3]),(3,1,3,[1,2]),(3,1,4,[1,3]),(3,1,6,[1,5]),(3,2,3,[1,2]),(5,1,4,[1,3]),(5,1,5,[1,2,4]),(7,1,3,[1,2])]
    totals=[0]*4
    for p,a,b,s in cases:
        counts=check_field(p,a,b,s)
        totals=[x+y for x,y in zip(totals,counts)]
        print('field',p,a,b,'generators',s,'checks',counts,'PASS',flush=True)
    print('TOTAL',len(cases),'fields;',totals,'(subfields, ring histograms, marked fixed points, literal affine solves) PASS')
    for p,a in [(2,1),(3,1),(5,1),(7,1),(2,2),(3,2),(2,3)]:
        print('FULL DEGREE',p,a,[(b,J(p,a,b),exact_degrees(p,a,b)[a*b]) for b in range(2,14)])
