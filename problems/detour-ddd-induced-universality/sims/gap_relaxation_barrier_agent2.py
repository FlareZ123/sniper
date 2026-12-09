"""Diagnostic for Agent2's sharp bare-row relaxation construction.
Uses the full exact complementary-chain formula, not the simplified proof.
No finite diagnostic is a premise of the all-order proof.
"""
from collections import Counter

def gaps(k,a=17):
    assert k>=2 and 17<=a<=20
    def strand(p):
        return [v for j in range(p,k,2)
                for v in (a+4*j+2,a+4*j,a+4*j+1,a+4*j)]
    return [a]*(a-2)+strand(0)+[a+4*k]*2+strand(1)[::-1]

def chain(w):
    L=len(w)
    ps=[10**30]
    for v in w: ps.append(min(ps[-1],v))
    ss=[0]*(L+1)
    for j in range(L-1,-1,-1): ss[j]=ss[j+1]+w[j]
    return [ss[0]+L]+[min(w[j-1],w[j]+ps[j-1],ss[j]+L-j)
                        for j in range(1,L)]+[0]

def check(g,allrows=True):
    m=len(g); a=min(g)
    assert max(abs(g[i]-g[i-1]) for i in range(m))<=10
    cc=Counter(g); c=0
    for h in range(m-1):
        c+=cc[h]
        assert c<=h,(h,c)
        if c==h:
            for i,v in enumerate(g):
                if v==h+1:
                    for d in (-1,1):
                        assert g[(i+d)%m]<=h
                        assert g[(i+d)%m]==h or g[(i+2*d)%m]<=h
    rows=0
    for i,gi in enumerate(g):
        w=(g+g)[i+1:i+m]
        C=chain(w); D=chain(w[::-1])[::-1]
        for r in range(gi) if allrows else (0,1,gi//2,gi-1):
            q=gi-1-r
            b=sorted(min(r+x,q+y) for x,y in zip(C,D))
            assert all(x>=j for j,x in enumerate(b)),(m,i,r,b)
            rows+=1
    assert sum(g)-m*(m+1)//2 == a*(a-1)//2+(m-a)//4
    return rows

if __name__=='__main__':
    total=0
    for a in range(17,21):
        for k in range(2,26):
            total+=check(gaps(k,a))
    for k in [50,100]:
        total+=check(gaps(k,17),False)
    print("PASS",total,"exact chain rows")
