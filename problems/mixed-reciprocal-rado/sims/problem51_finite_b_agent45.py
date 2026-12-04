from fractions import Fraction as F
from itertools import combinations_with_replacement
from functools import lru_cache

def test(k,l):
    n=(k+1)*l
    E=set()
    for y in range(1,k+2):
        for z,s in [(y,0)]+[(z,s) for z in range(y+1,n+1) for s in range(1,l)]:
            R=F(1,y)-F(s,z); t=l-s
            if R<=0 or R<F(t,n):continue
            M=t/R
            base=(1<<y)|(1<<z if s else 0)
            if M.denominator==1 and y<M<=n:
                E.add(base|(1<<int(M)))
            for x in range(y+1,min(n,(M.numerator-1)//M.denominator)+1):
                for a in range(1,t):
                    Q=R-F(a,x)
                    if Q<=0:continue
                    w=F(t-a)/Q
                    if w.denominator!=1 or not x<w<=n:continue
                    assert F(s,z)+F(a,x)+F(t-a,w)==F(1,y)
                    E.add(base|(1<<x)|(1<<int(w)))
    clauses=[]
    for e in sorted(E,key=lambda m:(m.bit_count(),m)):
        if not any((e&d)==d for d in clauses):clauses.append(e)
    allmask=(1<<(n+1))-2
    @lru_cache(None)
    def add(R):
        red=[x for x in range(1,n+1) if R>>x&1]
        S=[1]
        for j in range(k):
            q=0
            for x in red:q|=S[-1]<<x
            S.append(q&((1<<(n+1))-1))
        B=S[k]&allmask
        for x in range(1,n+1):
            if any((S[k-m]<<(m*x))&R for m in range(1,k+1)):B|=1<<x
        return B
    nodes=0
    def dfs(R,B):
        nonlocal nodes
        nodes+=1
        while True:
            old=(R,B);B|=add(R)
            if R&B:return False
            active=[]
            for e in clauses:
                if e&R:continue
                u=e&~B
                if not u:return False
                if u&(u-1)==0:R|=u
                else:active.append(u)
            if R&B:return False
            if old==(R,B):break
        if not active:return True
        e=min(active,key=lambda m:m.bit_count());p=e&-e
        return dfs(R|p,B) or dfs(R,B|p)
    assert not dfs(0,0),(k,l)
    return len(E),nodes

if __name__=='__main__':
    total=0
    for k,L,D in [(2,6,18),(3,6,18),(4,8,10),(5,10,10),(6,12,12)]:
        sums=[0,0]
        for l in range(L,D+1):
            e,n=test(k,l);sums[0]+=e;sums[1]+=n;total+=1
        print('FINITE UNSAT',k,L,D,*sums,flush=True)
    assert total==31
    R={1,3,10,12,14};B=set(range(1,16))-R
    assert not any(a+b in R for a in R for b in R)
    assert not any(sum(F(1,x) for x in tup)==F(1,y) for y in B for tup in combinations_with_replacement([x for x in B if x>y],5))
    print('LOWER k=2,l=5 PASS')
