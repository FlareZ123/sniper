"""Exact structural diagnostics for the second-order domination-two asymptotic.
Run from sims/: python gamma2_asymptotic_agent33.py [N=150] [jointN=12].
The asymptotic remainder proof is analytic; numerical ratios are illustrative only.
"""
from collections import Counter, defaultdict
from math import factorial, sqrt
from gamma2_gap_agent33 import BT, TT, initial, step
import sys

def augmented_step(j, J):
    out = defaultdict(int)
    for (m,b,t,L,R,p,q), w in J.items():
        assert 1 <= p < q <= j and b <= p and (not t or q <= t <= j)
        assert m != BT or b > 0
        assert m != TT or p >= 2
        if L == 0:
            assert m != BT or b <= j-2
            assert m != TT or t == 0 or t >= 4
        for k in range(1,j+2):
            if m == TT and k == j+1: continue
            def sh(x): return x + (x >= k) if x else 0
            lp,rp = (0,0) if L < k <= R else (sh(L),sh(R))
            if m == BT:
                bp=sh(b)
                if k==1: mp,tp=TT,sh(t)
                elif k==j+1:
                    mp,tp=BT,sh(t) or k
                    if not lp: lp,rp=bp,k
                    else: lp,rp=max(lp,bp),min(rp,k)
                else: mp,tp=BT,t if 0<t<k else 0
            else:
                bp=sh(b) if b>=k else (k if k in (1,2) else 0)
                if k==1: mp,tp=BT,0
                else:
                    mp,tp=TT,sh(t)
                    if k==2 and t:
                        if not lp: lp,rp=k,tp
                        else: lp,rp=max(lp,k),min(rp,tp)
            if lp:
                assert (R-L==rp-lp) if L else (rp-lp>=3)
            out[mp,bp,tp,lp,rp,sh(p),sh(q)] += w
    return dict(out)

def projection(J):
    B,T,D=Counter(),Counter(),Counter()
    for (m,b,t,L,R,p,q),w in J.items():
        if L: B[m,R-L,b]+=w;T[m,R-L,t]+=w
        else: D[m,b,t]+=w
    return dict(B),dict(T),dict(D)

def stats(B,T,D):
    btot=sum(w for (m,g,b),w in B.items() if m==BT)+sum(w for (m,b,t),w in D.items() if m==BT)
    bad=sum(w for (m,g,b),w in B.items() if m==BT and b>1)+sum(w for (m,b,t),w in D.items() if m==BT and b>1)
    tpos=sum(w for (m,g,b),w in B.items() if m==TT and b)+sum(w for (m,b,t),w in D.items() if m==TT and b)
    U,U1=Counter(),Counter()
    W=W1=0
    for (m,g,t),w in T.items():
        if t and m==BT:
            U[t]+=w
            if g==1: U1[t]+=w
        if t and m==TT:
            W+=w
            if g==1: W1+=w
    W+=sum(w for (m,b,t),w in D.items() if m==TT and t)
    Lb=sum(w for (m,g,b),w in B.items() if m==BT and g==1)
    Lt=sum(w for (m,g,b),w in B.items() if m==TT and g==1)
    live=sum(B.values())
    H=live+sum(D.values())
    samezero=sum(w for (m,b,t),w in D.items() if t)
    overlap=W-samezero
    return btot,bad,tpos,U,U1,W,W1,Lb,Lt,live,H,overlap

def run(N=150,jointN=12):
    B,T,D=initial()
    J={(BT,1,2,1,2,1,2):1}
    prev=None
    exact=0
    for n in range(2,N+1):
        if n>2:
            oldB,oldT,oldD=B,T,D
            B,T,D=step(n-1,B,T,D)
            if n<=jointN: J=augmented_step(n-1,J)
        if n<=jointN:
            assert (B,T,D)==projection(J)
            exact+=len(J)
        assert all(g!=2 for m,g,b in B)
        assert all(m!=BT or b<=n-2 for m,b,t in D)
        assert all(m!=TT or t==0 or t>=4 for m,b,t in D)
        s=stats(B,T,D)
        btot,bad,tpos,U,U1,W,W1,Lb,Lt,live,H,overlap=s
        fresh=sum(w for (m,g,b),w in B.items() if g==n-1) if n>=3 else 0
        residual=live-Lb-Lt-fresh
        assert residual>=0 and overlap<=W1+residual
        if prev is not None:
            j=n-1
            pb,pbad,ptpos,pU,pU1,pW,pW1,pLb,pLt,plive,pH,pover=prev
            assert bad==j*pbad+ptpos
            assert W==sum(pU.values())+(j-1)*pW
            assert W1==sum(pU1.values())+(j-2)*pW1
            assert (Lb,Lt)==((j-1)*pLb+pLt,pLb+(j-2)*pLt)
            assert fresh==oldD.get((BT,1,0),0)
            assert U[n]==pb-sum(pU.values())
            assert all(U[t]==(n-t)*pU[t] for t in range(2,n))
            assert all(U1[t]==(n-t)*pU1[t] for t in range(2,n))
            assert U1[n]<=pLb
        prev=s
        if n in (10,20,50,100,N):
            print('n',n,'nI/H',float(n*(live+W-overlap)/H),'nL1/H',float(n*(Lb+Lt)/H),
                  'nFresh/H',float(n*fresh/H),'nW/H',float(n*W/H),
                  'nOverlap/H',float(n*overlap/H),'sqrt-scale residual',float(residual/factorial(n)*n**1.5))
    print('PASS:',exact,'augmented states through',min(N,jointN),'; exact scalar identities through',N,
          '; target limiting ratio',1+sqrt(5))

if __name__=='__main__': run(*map(int,sys.argv[1:]))
