#!/usr/bin/env python3
"""Independent ideal-lattice dynamic program for Aires--Kahn 12.5/12.6 witnesses.
No binomial formulas, numerical integrations, or floating point tests are used.
"""
from fractions import Fraction

def moments(a,b,p,q,with_x):
    # p, q one-based pivot indices. Q has a_p<b_q; P has a_p<x<b_q.
    start=(0,0,0); goal=(a,b,int(with_x))
    def edges(s):
        i,j,h=s
        if i<a: yield (i+1,j,h),i
        if j<b and (j+1!=q or (h if with_x else i>=p)):
            yield (i,j+1,h),a+j
        if with_x and not h and i>=p and j<q:
            yield (i,j,1),a+b
    f={start:1}; states=[start]; layer=[start]
    for r in range(a+b+int(with_x)):
        nxt={}
        for s in layer:
            for t,y in edges(s): nxt[t]=nxt.get(t,0)+f[s]
        f.update(nxt); layer=list(nxt); states.extend(layer)
    g={goal:1}; rank=[0]*(a+b+int(with_x))
    for s in reversed(states[:-1]):
        r=sum(s)+1
        g[s]=0
        for t,y in edges(s):
            v=g.get(t,0); g[s]+=v; rank[y]+=f[s]*v*r
    assert g[start]==f[goal]
    assert sum(rank)==f[goal]*len(rank)*(len(rank)+1)//2
    return f[goal],rank

def test(a,b,p,q):
    ep,rp=moments(a,b,p,q,True); eq,rq=moments(a,b,p,q,False)
    n=a+b+1
    delta=[Fraction(rp[i],ep)-Fraction(rq[i],eq) for i in range(n-1)]
    norm=[Fraction(rp[i],ep*(n+1))-Fraction(rq[i],eq*n) for i in range(n-1)]
    positive=sum(max(d,0) for d in delta)
    normalized=sum(abs(d) for d in norm)
    return positive,normalized,ep,eq,sum(rp[a:a+b]),sum(rq[a:])

if __name__=='__main__':
    p,l1,ep,eq,tp,tq=test(101,101,51,51)
    assert ep==2036012270320863096856230694053445047184283586119307368799936
    assert eq==180200509365116430834121184084894227116588341829287927773320
    assert 2*tp==43797499915677656855969631347663131394908085692885500555454779984
    assert 2*tq==3798487669299346199331654402689312035977809235417975058945176696
    print('original witness', 'e(P)',ep,'e(Q)',eq, '2T',2*tp,'2U',2*tq)
    assert p>202 and l1>Fraction(202,204)
    print('positive raw',float(p),'normalized L1',float(l1))
    first_a=first_b=None
    for m in range(1,102,2):
        p,l1,*_=test(m,m,(m+1)//2,(m+1)//2);n=2*m+1
        if p>n-1 and first_a is None:
            first_a=(n,m,p); print('first central-odd raw witness',n,m,p,float(p))
        if l1>Fraction(n-1,n+1) and first_b is None:
            first_b=(n,m,l1); print('first central-odd normalized witness',n,m,l1,float(l1))
        if first_a and first_b: break
    assert first_a[0]==155 and first_b[0]==79
