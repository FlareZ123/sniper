"""Exact arithmetic certificate for signed-capacity bounds on F_p^3."""
from collections import Counter
from itertools import product, permutations


def directions(p):
    return [e for e in product((-1,0,1), repeat=3)
            if any(e) and next(x for x in e if x)==1]


def line(p,b,e):
    return tuple(sorted(tuple((x+t*y)%p for x,y in zip(b,e)) for t in range(p)))


def dual(p):
    if p==5:
        data=[((1,2,0),(0,0,1),24,2),((1,0,2),(0,1,-1),48,1),
              ((0,0,0),(1,-1,-1),4,3),((0,0,0),(0,1,-1),6,6),
              ((0,0,0),(0,0,1),3,6)]
        c,k,B=6,60,12
    else:
        data=[((1,2,0),(0,0,1),72,10),((1,0,3),(0,1,-1),72,8),
              ((1,0,2),(0,1,-1),72,5),((0,1,3),(1,-1,-1),48,9),
              ((0,0,0),(1,-1,-1),4,39),((0,0,0),(0,1,-1),6,54),
              ((0,0,0),(0,0,1),3,54)]
        c,k,B=54,588,84
    counts=Counter(); used=set(); wsum=0
    for b,e,n,w in data:
        orb=set()
        for pi in permutations(range(3)):
            for sg in product((-1,1),repeat=3):
                for t in range(1,p):
                    # Common scaling changes direction only by a unit.
                    bb=tuple(t*sg[i]*b[pi[i]] for i in range(3))
                    ee=tuple(sg[i]*e[pi[i]] for i in range(3))
                    orb.add(line(p,bb,ee))
        assert len(orb)==n and not (used&orb)
        used.update(orb); wsum+=n*w
        for L in orb:
            for x in L: counts[x]+=w
    for x in product(range(p),repeat=3):
        assert counts[x]==c+k*(x==(0,0,0))
    assert wsum-c*p*p==B
    # 0 <= sum w*slack = c*r + B*a - k*f(0).
    return c,B,k


def geometry(p):
    D=directions(p)
    W=[{1:2,2:4,3:3}[sum(x!=0 for x in e)] for e in D]
    assert len(D)==13 and sorted(W)==[2]*3+[3]*4+[4]*6
    for h in product(range(p),repeat=3):
        if not any(h): continue
        s=sum(w for e,w in zip(D,W) if sum(a*b for a,b in zip(e,h))%p==0)
        assert 1<=s<=12
    return W


def parts_budget(B,lo=1):
    yield ()
    for m in range(lo,B+1):
        c=m*(m+1)
        if c>B: break
        for x in parts_budget(B-c,m): yield (m,)+x


def gap(r,c):
    q,t=divmod(r,c)
    return r*r-q*c*c-t*t


def options(A,p,a,r):
    # All possible duplicate-site submultisets on one p-point line.
    items=list(Counter(A).items()); opts={}
    def dfs(i,k,t,s):
        if i==len(items):
            pair=(t*t-s)//2
            g=gap(r,a+t)
            opts[pair]=min(opts.get(pair,10**9),g)
            return
        m,n=items[i]
        for j in range(min(n,p-k)+1): dfs(i+1,k+j,t+j*m,s+j*m*m)
    dfs(0,0,0,0)
    # Remove only dominated options, preserving the minimum.
    ret=[]; prev=10**9
    for pair,g in sorted(opts.items()):
        if g<prev: ret.append((pair,g)); prev=g
    return ret


def test(p,a,r,W):
    Gmax=p*r*r-p*p*a*(p-a)-(2*a-p)*r
    if Gmax<0: return 0,0
    parts=list(parts_budget(Gmax//p))
    survivors=0
    for A in parts:
        E=sum(m*(m+1) for m in A); G=Gmax-p*E
        assert G>=0
        P=(sum(A)**2-sum(m*m for m in A))//2
        opts=[(c,g) for c,g in options(A,p,a,r) if g<=G]
        if not opts or 42*min(g for c,g in opts)>12*G: continue
        dp=[10**9]*(P+1); dp[0]=0
        for w in W:
            ndp=[10**9]*(P+1)
            for c,g in opts:
                for i in range(P-c+1):
                    ndp[i+c]=min(ndp[i+c],dp[i]+w*g)
            dp=ndp
        if min(dp)<=12*G: survivors+=1
    return len(parts),survivors


if __name__=='__main__':
    ds={p:dual(p) for p in (5,7)}; ws={p:geometry(p) for p in (5,7)}
    # All deficits below each displayed bound. The a=1 bounds come from
    # earlier certificates, not from this DP. The p=5,a=4 cover is separate.
    bounds={(5,2):8,(5,3):8,(7,2):11,(7,3):12,(7,4):12,(7,5):10}
    for (p,a),R in bounds.items():
        c,B,k=ds[p]
        for r in range(R):
            assert c*r+B*a<2*k
            n,s=test(p,a,r,ws[p]); print(p,a,r,n,s)
            assert s==0
    c,B,k=ds[5]; assert c*10+B*4<2*k
    print('PASS')
