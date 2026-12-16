"""Generate every maximal joint input/output support for the 11 rank-three forms."""
from rank3 import rank,dot,evalF
from templates import maximal_cliques
from itertools import product,combinations_with_replacement
from collections import Counter
from pathlib import Path
FORMS=[(2,(1,2,5)),(2,(1,2,7)),(2,(3,1,5)),(2,(3,1,6)),(3,(0,0,3,3,4,1)),(3,(0,0,3,3,4,5)),(3,(0,0,3,4,0,1)),(3,(0,0,3,7,0,5)),(3,(1,0,0,2,0,4)),(3,(1,0,0,2,4,6)),(3,(1,2,4,5,6,7))]
def enumerate_templates(s,vals):
    p=list(combinations_with_replacement(range(s),2));N=1<<s
    F=[[evalF(vals,p,u,w) for w in range(N)]for u in range(N)]
    for mask in range(1,1<<N):
        U=[u for u in range(N) if mask>>u&1]
        if rank(U)!=s:continue
        V=sorted({F[u][w] for u,w in product(U,repeat=2)})
        assert rank(V)==3
        VM=sum(1<<v for v in V)
        for c,d in product(V,repeat=2):
            def ok(x,y):
                v,u=divmod(x,8);w,z=divmod(y,8)
                return F[u][z]==(d if dot(v,w) else c)
            T=[8*v+u for v,u in product(V,U) if ok(8*v+u,8*v+u)]
            if {x//8 for x in T}!=set(V):continue
            adj={x:{y for y in T if x!=y and ok(x,y)} for x in T}
            for W in maximal_cliques(adj,T):
                if {x//8 for x in W}==set(V):yield mask,VM,c,d,tuple(sorted(W))
if __name__=='__main__':
    out=[]
    for i,(s,v) in enumerate(FORMS):
        ts=list(enumerate_templates(s,v));print(i,s,v,len(ts),'max joint',max(map(lambda t:len(t[-1]),ts),default=0),flush=True)
        for U,V,c,d,W in ts:out.append((i,U,V,c,d,len(W),*W))
    Path('rank3_templates.dat').write_text(''.join(' '.join(map(str,t))+'\n' for t in out))
    print('TOTAL',len(out))
