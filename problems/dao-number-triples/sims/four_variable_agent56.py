#!/usr/bin/env python3
"""Four-variable Dao thresholds: exact finite-field diagnostics, not the proof."""
import functools
@functools.lru_cache(None)
def comps(n,k):
    if n==1:return ((k,),)
    return tuple((i,)+u for i in range(k+1) for u in comps(n-1,k-i))
def sub(u,v):return all(a>=b for a,b in zip(u,v))
def fourgens(a,b,c):
    D=max(4,a+2,2*b+3,c+3)
    p=a+1;q=c+1
    gs={(p,0,D-p,0),(0,p,D-p,0)}
    shift=D-(2*b+1)
    for u in [(b+1,b,0,0),(0,b+1,0,b),(b,0,0,b+1)]:
        gs.add((u[0]+1,u[1],0,u[3]+shift-1))
    shift=D-q
    gs.add((0,0,q+1,shift-1))
    gs.add((0,0,1,q+shift-1))
    gs.update(u for u in comps(4,D) if (u[0] or u[1]) and u[2] and u[3])
    return D,gs
def rankmod(cols,p):
    piv={}
    for col in cols:
        col={i:v%p for i,v in col.items() if v%p}
        while col:
            i=max(col)
            if i not in piv:
                inv=pow(col[i],-1,p)
                piv[i]={j:v*inv%p for j,v in col.items()}
                break
            v=col[i]
            for j,w in piv[i].items():
                n=(col.get(j,0)-v*w)%p
                if n:col[j]=n
                else:col.pop(j,None)
    return len(piv)
def test4(a,b,c):
    D,G=fourgens(a,b,c)
    @functools.lru_cache(None)
    def basis(k):return tuple(u for u in comps(4,k) if not any(sub(u,g) for g in G))
    endsoc=-10**9;endh={2:-10**9,101:-10**9}
    for k in range(D-1,D+b+2):
        N={u:i for i,u in enumerate(basis(k+1))}
        cols=[]
        for u in basis(k):
            col={}
            for j in range(4):
                v=tuple(x+int(j==i) for i,x in enumerate(u))
                if v in N: col[N[v]]=1
            cols.append(col)
        soc=sum(not col for col in cols)
        if soc:endsoc=k
        for p in endh:
            if len(cols)-rankmod(cols,p)>soc:endh[p]=k
    assert max(0,endsoc-D+1)==b,(a,b,c,endsoc,D)
    assert all(max(0,h-D+2)==c for h in endh.values()),(a,b,c,endh,D)
    return len(G)
if __name__=="__main__":
    results=[(a,b,c,test4(a,b,c)) for a in range(5) for b in range(a+1) for c in range(b+1)]
    print("PASS",len(results),"triples,",sum(x[-1] for x in results),"total generators; characteristics 2,101")
