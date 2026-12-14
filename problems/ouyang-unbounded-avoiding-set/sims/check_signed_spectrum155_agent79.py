#!/usr/bin/env python3
"""Exact certificate for signed-polynomial spectral exclusions in C155.
Only Python standard library is needed; no optimizer or floating point.
"""
from fractions import Fraction as F
from math import factorial
from itertools import combinations
from pathlib import Path
import gzip, json, sys
N=155
C=10**12
REFS={1:[0,1,3,9,56,90],2:[0,1,3,12,50,140],3:[0,1,3,14,39,113],4:[0,1,3,26,69,76],5:[0,1,3,30,104,122],6:[0,1,3,33,54,98],7:[0,1,3,35,47,105],8:[0,1,3,44,126,133],9:[0,1,3,45,119,144],10:[0,1,3,57,72,95],11:[0,1,3,73,99,138],12:[0,1,5,75,96,132]}

def atan_bounds(q,n=45):
    p=sum((F((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(n)),F(0))
    next_term=F((-1)**n,(2*n+1)*q**(2*n+1))
    return min(p,p+next_term),max(p,p+next_term)

def ceil(x):return -((-x.numerator)//x.denominator)
def floor(x):return x.numerator//x.denominator

def cosine_enclosures():
    a,b=atan_bounds(5),atan_bounds(239)
    lo,hi=16*a[0]-4*b[1],16*a[1]-4*b[0]
    assert 3<lo<hi<F(22,7)
    mid=(lo+hi)/2
    out=[]
    for h in range(N//2+1):
        x=2*h*mid/N
        err=h*(hi-lo)/N+F(22,7)**48/factorial(48)
        t=sum(((-1)**k*x**(2*k)/factorial(2*k) for k in range(24)),F(0))
        out.append((floor(C*(t-err)),ceil(C*(t+err))))
    return out

def cval(cos,j,h,sign=1):
    h=(j*h)%N;h=min(h,N-h)
    return cos[h][1] if sign>0 else cos[h][0]

def poly_upper(cos,j,p):
    return C*sum(b*b for t,b in p)+2*sum(a*b*cval(cos,j,x-y,a*b) for (x,a),(y,b) in combinations(p,2))

def min_sq(n,s):
    q,r=divmod(s,n)
    return n*q*q+(2*q+1)*r

def cor_lower(a,d):
    def ok(q,e):return q==0 or (e>=4 and 4*q<=e*((e-1)//3))
    vals=[(qa,qd) for qa in range(max(0,2*a-N),a+1) for qd in range(max(0,2*d-N),d+1)
          if ok(qd,N-2*a+qa) and ok(qa,N-2*d+qd)]
    if not vals:return None
    return min(x for x,y in vals),min(y for x,y in vals)

def check_class(cos,rec,D):
    c=rec['class'];S=rec['S'];assert S==REFS[c] and len(S)==6
    assert len({(s-t)%N for s in S for t in S if s!=t})==30
    q,p=rec['q'],rec['p']
    for h,m in q:assert 1<=h<N and isinstance(m,int) and m>0
    for m,poly in p:
        assert isinstance(m,int) and m>0 and len(poly)>0
        assert all(isinstance(t,int) and isinstance(b,int) and 0<=t<N and b!=0 for t,b in poly)
        assert len({t for t,b in poly})==len(poly)
    F2=[poly_upper(cos,j,[(s,1) for s in S]) for j in range(1,N//2+1)]
    cap=max(F2) # upper bound on the squared nontrivial singular value, scaled C
    alpha=max(D*F2[j-1]+sum(m*cval(cos,j,h) for h,m in q)+sum(m*poly_upper(cos,j,poly) for m,poly in p)
              for j in range(1,N//2+1))
    # alpha/(D*C) bounds F2 + sum(weight*constraint feature).
    def upper(d,L):
        V=d*(N-d)
        cost=sum(m*(N*L-d*d) for h,m in q)
        for m,poly in p:
            B=sum(b for t,b in poly);r=B*d//N
            cost+=m*((2*r+1)*d*B*N-N*N*r*(r+1)-B*B*d*d)
        return F(36*d*d*D*C+alpha*V-C*cost,N*D*C)
    survivors=[];initial=0
    for a in range(1,(N+1)//2+1):
        d=N+1-a
        if d>=N:continue
        # All positive surplus can be reduced to one. m <= a, m >= 0.
        if C*(6*a*d-N*a)**2>cap*a*d*(N-a)*(N-d):continue
        low=cor_lower(a,d)
        if low is None:continue
        LA,LD=low;Ua,Ud=upper(d,LD),upper(a,LA)
        for m in range(a+1):
            if C*(6*a*d-N*m)**2>cap*a*d*(N-a)*(N-d):continue
            initial+=1
            if m+min_sq(N-a,6*d-m)<=Ua and m+min_sq(N-d,6*a-m)<=Ud:
                # m-6 is complementary edge count. Formula for second moment on each side.
                base_a=m+36*(N-a)-12*(m-6)+(m-6)
                base_d=m+36*(N-d)-12*(m-6)+(m-6)
                survivors.append((a,d,m,floor((Ua-base_a)/2),floor((Ud-base_d)/2)))
    expected=[(78,78,78,2,2)] if c==7 else []
    assert survivors==expected,(c,survivors)
    print('class',c,'initial',initial,'survivors',survivors,'balanced upper <',ceil(upper(78,17)*1000),'/1000','polynomials',len(p))
    return survivors

def replay_tree(tokens):
    S=REFS[7];V=2*N;K=6;target=78;cap=2
    adj=[set(N+(x-s)%N for s in S) for x in range(N)]+[set((x+s)%N for s in S) for x in range(N)]
    sides=[set(range(N)),set(range(N,2*N))]
    def side(v):return int(v>=N)
    def close(P,Z):
        P,Z=set(P),set(Z)
        while True:
            if P&Z:return None
            U=set(range(V))-P-Z
            dP=[len(adj[v]&P) for v in range(V)]
            dZ=[len(adj[v]&Z) for v in range(V)]
            dU=[len(adj[v]&U) for v in range(V)]
            wp=[sum(dZ[v]*(dZ[v]-1)//2 for v in Z&s) for s in sides]
            if max(wp)>cap:return None
            addP=set();addZ=set()
            for s in sides:
                if len(P&s)>target or len(Z&s)>N-target:return None
                if len(P&s)==target:addZ|=U&s
                if len(Z&s)==N-target:addP|=U&s
            for v in P:
                if dP[v]>1 or dP[v]+dU[v]<1:return None
                if dP[v]==1:addZ|=adj[v]&U
                elif dU[v]==1:addP|=adj[v]&U
            for v in U:
                if dP[v]>1 or dP[v]+dU[v]==0:addZ.add(v)
                s=side(v)
                if wp[s]+dZ[v]*(dZ[v]-1)//2>cap or wp[1-s]+sum(dZ[u] for u in adj[v]&Z)>cap:addP.add(v)
            if (P|addP)&(Z|addZ):return None
            # Positive surplus gives at least one representation of each label.
            for s in S:
                edges=[(a,N+(a-s)%N) for a in range(N) if a not in Z and N+(a-s)%N not in Z]
                if not edges:return None
                if len(edges)==1:addP.update(edges[0])
            if (P|addP)&(Z|addZ):return None
            if not (addP-P or addZ-Z):return P,Z
            P|=addP;Z|=addZ
    i=0;nodes=0;leaves=0
    def skip():
        nonlocal i
        assert i<len(tokens);t=tokens[i];i+=1
        if t!=-1:assert 0<=t<V;skip();skip()
    def visit(P,Z):
        nonlocal i,nodes,leaves
        assert i<len(tokens);v=tokens[i];i+=1;nodes+=1
        r=close(P,Z)
        if v==-1:
            assert r is None,('unproved leaf',i)
            leaves+=1;return
        assert 0<=v<V
        if r is None: # verifier is permitted to close a branch earlier than generator
            skip();skip();leaves+=1;return
        P,Z=r
        if v in Z:skip();visit(P,Z);return
        if v in P:visit(P,Z);skip();return
        visit(P|{v},Z);visit(P,Z|{v})
    visit({0,N},set())
    assert i==len(tokens),('trailing tree',i,len(tokens))
    print('class 7 exact tree: all',len(tokens),'tokens consumed;',nodes,'visited;',leaves,'checked contradictions')

def main(path):
    with gzip.open(path,'rt') if str(path).endswith('.gz') else open(path) as f:d=json.load(f)
    assert d['N']==N and isinstance(d['den'],int) and d['den']>0
    assert [r['class'] for r in d['classes']]==list(REFS)
    cos=cosine_enclosures()
    for rec in d['classes']:check_class(cos,rec,d['den'])
    replay_tree(d['tree'])
    print('PASS: all twelve order-155 classes excluded')
if __name__=='__main__':
    main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('signed_spectrum155_certificate79.json.gz'))
