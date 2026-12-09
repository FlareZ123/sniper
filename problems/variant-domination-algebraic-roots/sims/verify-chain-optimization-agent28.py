from itertools import permutations, product, combinations
from collections import Counter

def eval_seq(E,r):
    m=len(E)-1
    assert m>=1 and r>=1
    a=[];b=[]
    for i,(u,v) in enumerate(zip(E,E[1:]),1):
        d=v-u
        aa=max(r if i==1 else 1,(r if i==m else 1)-d)
        a.append(aa);b.append(aa+d)
    C=sum(a)-E[0]
    return C,sum(a)+sum(b),a,b

def optimized(P,r):
    P=Counter(P); m=sum(P.values())-1; R=r-1
    assert min(P)==0 and m>=1
    if m<=2:
        vals=[eval_seq(E,r)[:2] for E in set(permutations(list(P.elements())))]
        return tuple(min(x[i] for x in vals) for i in range(2))
    best=[10**100,10**100]
    for a,b,c,d in product(P,repeat=4):
        need=Counter([a,b,c,d]); rem=P-need
        if sum(rem.values())!=m-3: continue
        L=min(b,c,*rem.keys()); U=max(b,c,*rem.keys())
        decreases=max(0,a-b)+(U-L-max(c-b,0))+max(0,c-d)
        penalties=max(0,R-max(0,a-b))+max(0,R-max(0,d-c))
        s=m+decreases+penalties-a
        assert s>=0
        n=2*s+a+d
        best[0]=min(best[0],s);best[1]=min(best[1],n)
    return tuple(best)

def check_graph(E,r):
    C,N,a,b=eval_seq(E,r)
    if N>20: return
    U=[]; V=[]; j=0
    for z in a: U.append(list(range(j,j+z)));j+=z
    for z in b: V.append(list(range(j,j+z)));j+=z
    assert j==N
    adj=[0]*N
    for i,u in enumerate(U):
        for v in V[i:]:
            for x in u:
                for y in v: adj[x]|=1<<y;adj[y]|=1<<x
    counts=Counter()
    for s in range(1,1<<N):
        if all(bool(adj[i]&s)!=bool(s>>i&1) for i in range(N)):
            counts[s.bit_count()]+=1
    assert counts==Counter(C+e for e in E)
    assert min(x.bit_count() for x in adj)==min(a[0],b[-1])

if __name__=='__main__':
    count=0
    for size in range(2,7):
        for E0 in combinations(range(size+4-1),size-1):
            E=[0]+[v-i for i,v in enumerate(E0)]
            if min(E)!=0: continue
            P=Counter(E)
            for r in range(1,5):
                values=[eval_seq(seq,r)[:2] for seq in set(permutations(E))]
                want=tuple(min(x[i] for x in values) for i in range(2))
                assert want==optimized(P,r),(E,r,want,optimized(P,r))
                if r==1: assert want==(size-1,2*(size-1)+max(E))
                count+=1
    for E,r in [([0,2,0],1),([0,1,1],2),([2,0,1],2),([2,0,2,1],1),([0,0],3)]:check_graph(E,r)
    print('Exact endpoint-optimization comparisons:',count,'; subset tests PASS')
