"""Exact affine-clause construction for binary first-odd graph families.
Bit i of a polynomial is its coefficient of T^i. Bit 0 of a form is
constant, bits 1..N are variables. A clause means some form evaluates 1.
Run without arguments for the literal degree-51 positive control.
Run: python joint_graph_affine_agent39.py n g H c0 c1 c2 c3 > instance.smt2
H=0 gives A=P_(n-1); nonzero H defines a hyperplane of P_n.
External SMT solver is optional; no solver result is itself a field proof.
"""
import sys

def mul(a,b):
    c=0
    while b:
        if b&1: c^=a
        a<<=1; b>>=1
    return c

def div(a,b):
    q=0
    while a and a.bit_length()>=b.bit_length():
        j=a.bit_length()-b.bit_length(); q^=1<<j; a^=b<<j
    return q,a

def gcd(a,b):
    while b: a,b=b,div(a,b)[1]
    return a

def irred(p):
    x=2
    for _ in range((p.bit_length()-1)//2):
        x=div(mul(x,x),p)[1]
        if gcd(x^2,p)!=1: return False
    return True

def span(B):
    S=[0]
    for b in B: S += [x^b for x in S]
    return S

def rank(S):
    D={}
    for x in S:
        while x:
            k=x.bit_length()
            if k in D: x^=D[k]
            else: D[k]=x; break
    return len(D)

def rref(rows):
    D={}
    for x in rows:
        while x>1:
            k=x.bit_length()
            if k in D: x^=D[k]
            else: D[k]=x; break
        if x==1: return None  # impossible simultaneous zero: tautological clause
    for k in sorted(D):
        for j in D:
            if j>k and D[j]>>(k-1)&1: D[j]^=D[k]
    return tuple(sorted(D.values()))

def good_clause(cl,x):
    return any(((f&x).bit_count()^(f&1))&1 for f in cl)

class Problem:
    def __init__(self,n,g,corr,H=0,alphas=(1,2,4,8),shift=0):
        self.n=n; self.m=2*n+1; self.H=H; self.da=n if H else n-1
        self.df=2*n-1-self.da+shift; self.dq=self.m-self.df
        self.N=2*self.df+self.dq; self.g=g; self.corr=corr; self.alphas=alphas
        assert n>=max(a.bit_length() for a in alphas)+1
        assert 0<g and rank(alphas)==4 and 0<self.df<self.m
        assert all(x.bit_length()<=self.df for x in [g,*corr])
        assert 0<=H<1<<(n+1)
        self.A=[1<<i for i in range(n)] if not H else [
            (1<<i)^((1<<(H.bit_length()-1)) if H>>i&1 else 0)
            for i in range(n+1) if i!=H.bit_length()-1]
        assert rank(self.A)==n

    def extract(self,x):
        f=(1<<self.df)|((x>>1)&((1<<self.df)-1))
        q=(1<<self.dq)|((x>>(1+self.df))&((1<<self.dq)-1))
        t=(x>>(1+self.df+self.dq))&((1<<self.df)-1)
        p=mul(f,q)^t; B=[self.g]+[mul(f,a)^b for a,b in zip(self.alphas,self.corr)]
        return p,f,q,t,B

    def encode(self,f,q,t):
        assert f.bit_length()==self.df+1 and q.bit_length()==self.dq+1
        assert t.bit_length()<=self.df
        return ((f^(1<<self.df))<<1)|((q^(1<<self.dq))<<(1+self.df))|(t<<(1+self.df+self.dq))

    def eqs(self,a,b,a0,h,r,D):
        # numerator = a*q*h + b*t*h + b*f*r + a0*r
        d=D.bit_length()-1
        forms=[0]*(self.m+self.da+2*max([d,h.bit_length(),r.bit_length(),a.bit_length(),b.bit_length()])+8)
        def put(v,bit):
            while v:
                z=v&-v; forms[z.bit_length()-1]^=bit; v^=z
        aq=mul(a,h); bt=mul(b,h); bf=mul(b,r)
        put(mul(a0,r)^(aq<<self.dq)^(bf<<self.df),1)
        for j in range(self.df):
            put(bf<<j,1<<(1+j)); put(bt<<j,1<<(1+self.df+self.dq+j))
        for j in range(self.dq): put(aq<<j,1<<(1+self.df+j))
        Q=[0]*len(forms)
        for j in range(len(forms)-1,d-1,-1):
            v=forms[j]
            if not v: continue
            Q[j-d]=v
            for z in range(d+1):
                if D>>z&1: forms[j-d+z]^=v
        out=forms[:d]+Q[self.da+1:]
        if self.H:
            v=0
            for j in range(self.da+1):
                if self.H>>j&1: v^=Q[j]
            out.append(v)
        return out

    def build(self):
        alpha=span([0]+list(self.alphas)); beta=span([self.g]+list(self.corr))
        clauses=set()
        for i in range(1,32):
            for j in range(i+1,32):
                if j>=i^j: continue
                a,b,c,d=alpha[i],beta[i],alpha[j],beta[j]
                D=mul(a,d)^mul(b,c)
                if not D: return {()}  # universal collision, proved in manuscript
                k=max(a.bit_length(),c.bit_length())-1; e=max(b.bit_length(),d.bit_length())-1
                hm=self.da+max(self.df+k,e)-self.m
                for h in range(1<<max(0,hm+1)):
                    rm=max(self.da+e,self.df-1+h.bit_length()-1)-self.df
                    for r in range(1<<max(0,rm+1)):
                        if not h and not r: continue
                        cl=rref(self.eqs(d,c,d,h,r,D)+self.eqs(b,a,b,h,r,D))
                        if cl is None: continue
                        if not cl: return {()}
                        clauses.add(cl)
        return clauses

    def direct(self,x):
        p,f,q,t,B=self.extract(x); S=span(B)
        assert len(set(S))==32 and rank(self.A)==self.n
        return all(rank(div(mul(b,a),p)[1] for a in self.A for b in (S[i],S[j]))==2*self.n
                   for i in range(1,32) for j in range(i+1,32) if j<i^j)

    def smt2(self,clauses):
        forms=sorted({x for cl in clauses for x in cl}); names={x:f'l{i}' for i,x in enumerate(forms)}
        out=[f'(declare-const x{i} Bool)' for i in range(1,self.N+1)]
        for x in forms:
            terms=[f'x{i}' for i in range(1,self.N+1) if x>>i&1]
            if x&1: terms.append('true')
            expr=terms[0] if len(terms)==1 else '(xor '+' '.join(terms)+')'
            out.append(f'(define-fun {names[x]} () Bool {expr})')
        for cl in sorted(clauses): out.append('(assert (or '+' '.join(names[x] for x in cl)+'))' if cl else '(assert false)')
        out.append('(check-sat)'); out.append('(get-value ('+' '.join(f'x{i}' for i in range(1,self.N+1))+'))')
        return '\n'.join(out)

if __name__=='__main__':
    if len(sys.argv)>1:
        n,g,H,*c=map(int,sys.argv[1:]); assert len(c)==4
        P=Problem(n,g,c,H); print(P.smt2(P.build()))
    else:
        P=Problem(25,1,[0,52,22,56]); C=P.build()
        p=0x9c38818922fd3; f=66702874; q,t=div(p,f); x=P.encode(f,q,t)
        assert len(C)==7664 and all(good_clause(cl,x) for cl in C)
        assert irred(p) and P.direct(x)
        print('PASS 7664 affine clauses, 155 full-rank two-spaces, irreducible degree 51; positive control only')
