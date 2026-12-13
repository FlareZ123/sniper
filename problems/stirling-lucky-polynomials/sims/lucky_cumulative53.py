"""Independent literal diagnostics for cumulative lucky-coefficient expansion."""
from itertools import product
from collections import Counter

def step(h, g):
    z = sorted([x+2*(x>g) for x in h]+[g+1, g+2])
    return tuple(z[1:]), int(not h or g<h[0])

def C(h,p):
    return sum(x<=p for x in h)

def run(gs):
    h=(); score=0; parents=[]
    for g in gs:
        parents.append(h)
        h,a=step(h,g);score+=a
    return score, parents

def check_local(N=9):
    D={()}; states=rows=0
    for m in range(N+1):
        E=set()
        for h in D:
            states+=1
            for g in range(2*m+1):
                nh,_=step(h,g)
                E.add(nh)
                for p in range(2*m+4):
                    u=max(C(h,p)-1,0) if p<=g else C(h,g) if p==g+1 else C(h,p-2)+1
                    assert C(nh,p)==u
                    assert u+int(C(h,p)>0)<=C(h,p)+2*int(g<p)
                    rows+=1
        D=E
    return states,rows

def check_expansion(N=6):
    total=edges=0
    for n in range(1,N+1):
        histories={gs:run(gs) for gs in product(*(range(2*j+1) for j in range(n)))}
        rank=Counter(v[0] for v in histories.values())
        out=Counter(); incoming=Counter()
        for gs,(L,parents) in histories.items():
            total+=1
            for j,(g,h) in enumerate(zip(gs,parents)):
                if h and g>=h[0]:
                    for a in range(h[0]):
                        target=gs[:j]+(a,)+gs[j+1:]
                        K=histories[target][0]
                        assert K<=L+1
                        out[L]+=1;incoming[target]+=1;edges+=1
            for p in range(1,2*n+1):
                m=n//2
                busy=sum(C(h,p)>0 for h in parents[m:])
                early=sum(g<p for g in gs[m:])
                assert busy<=C(parents[m],p)+2*early
        for gs,v in incoming.items():
            L=histories[gs][0]
            assert v<=2*n*L
        for k in range(1,n):
            assert sum(out[j] for j in range(1,k+1))<=2*n*(k+1)*sum(rank[j] for j in range(1,k+2))
    return total,edges

if __name__=='__main__':
    print('literal state/prefix rows',check_local())
    print('whole histories/directed cumulative flips',check_expansion())
    print('PASS')
