"""Exact direct witnesses, independent of the classification."""
from itertools import combinations

def check(n,reps):
    D=set(reps)|{(-x)%n for x in reps}
    d=len(D)
    P=[0]*n
    for a,b in combinations(sorted(D),2):
        P[(a+b)%n]+=1
    for a in D:
        P[2*a%n]+=1
    assert P[1:]==[1]*(n-1)
    assert n==1+d*d//2 and all(3*a%n!=0 for a in D)
    H=[sum(1<<((v+a)%n) for a in D) for v in range(n)]
    G=[((1<<n)-1)^H[v]^(1<<v) for v in range(n)]
    def peel(W):
        w=sum(1<<v for v in W)
        while w:
            for v in range(n):
                if w>>v&1:continue
                q=G[v]&w
                if q and not q&(q-1):
                    w^=q
                    break
            else:return False
        return True
    assert all(peel(w) for k in (1,2,3) for w in combinations(range(n),k))
    assert peel((0,1,2,4)) and not peel((0,1,2,3))
    assert all(not peel(w) for w in combinations(range(n),5))
    print(n,d,'perfect support, F=Z=',n-4)

if __name__=='__main__':
    check(9,(1,2))
    check(19,(1,7,8))
