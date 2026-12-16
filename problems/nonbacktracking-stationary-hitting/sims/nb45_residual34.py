"""Exact residual enumeration; standard library only."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from collections import Counter

RHO=F(16651,73260); LAM=F(19147,73260)

def missing_graphs(ds,i=0):
    n=len(ds)
    if i==n:
        yield ()
        return
    candidates=[j for j in range(i+1,n) if ds[j]>0]
    for nbrs in combinations(candidates,ds[i]):
        nxt=ds.copy(); nxt[i]=0
        for j in nbrs:nxt[j]-=1
        if any(nxt[j]>n-i-2 for j in range(i+1,n)):continue
        for tail in missing_graphs(nxt,i+1):
            yield tuple((i,j) for j in nbrs)+tail

def graphs(b4):
    # The unique stub is at vertex 0. Low vertices are distinguished;
    # all remaining degree-five vertices may be permuted.
    low = 2 if b4 else 3
    d = ([4,4] if b4 else [5,4,4])+[5]*(9-low)
    internal=d[:]; internal[0]-=1
    pairs=list(combinations(range(low),2))
    for mask in range(1<<len(pairs)):
        le=[e for i,e in enumerate(pairs) if mask>>i&1]
        rem=[internal[i]-sum(i in e for e in le) for i in range(low)]
        for sig in combinations_with_replacement(range(1<<low),9-low):
            if [sum(m>>i&1 for m in sig) for i in range(low)]!=rem:continue
            cross=[(i,j+low) for j,m in enumerate(sig) for i in range(low) if m>>i&1]
            # Missing degree in complete high-vertex graph.
            ds=[8-low-5+m.bit_count() for m in sig]
            if min(ds)<0:continue
            for absent in missing_graphs(ds):
                miss={(u+low,v+low) for u,v in absent}
                yield d,le+cross+[e for e in combinations(range(low,9),2) if e not in miss]

def solve(A,b):
    # Fraction-free Bareiss elimination, followed by rational back-substitution.
    a=[row[:]+[x] for row,x in zip(A,b)]; n=len(a); prev=1
    for k in range(n-1):
        pivot=a[k][k]; assert pivot>0
        for i in range(k+1,n):
            for j in range(k+1,n+1):
                num=pivot*a[i][j]-a[i][k]*a[k][j]
                assert num%prev==0
                a[i][j]=num//prev
            a[i][k]=0
        prev=pivot
    assert a[-1][-2]>0
    x=[F(0)]*n
    for i in range(n-1,-1,-1):
        x[i]=(F(a[i][-1])-sum(a[i][j]*x[j] for j in range(i+1,n)))/a[i][i]
    return x

def currents(edges,target,d,modified=False):
    verts=[u for u in range(9) if u!=target]; ix={v:i for i,v in enumerate(verts)}
    A=[[0]*8 for _ in range(8)]; incident=[]
    for u,v in edges:
        if modified and target in (u,v):
            w=F(132*d[v if u==target else u],d[v if u==target else u]-1)
        else:
            w=132/(1-F(1,d[u])-F(1,d[v]))
        assert w.denominator==1
        w=int(w)
        if u!=target:A[ix[u]][ix[u]]+=w
        if v!=target:A[ix[v]][ix[v]]+=w
        if u!=target and v!=target:
            A[ix[u]][ix[v]]-=w; A[ix[v]][ix[u]]-=w
        else:incident.append((v if u==target else u,w))
    b=[int(v==0) for v in verts]
    p=solve(A,b)
    # Directly check exact Kirchhoff equations independently of elimination.
    assert [sum(a*x for a,x in zip(row,p)) for row in A]==b
    result=[w*p[ix[v]] for v,w in sorted(incident)]
    assert sum(result)==1 and min(result)>=0
    return result

def main():
    for b4 in (0,1):
        cnt=0; min_gap=None; cross_checks=0
        for d,edges in graphs(b4):
            cnt+=1
            deg=Counter(v for e in edges for v in e)
            assert [deg[v]+int(v==0) for v in range(9)]==d
            J=F(0); base=[]
            for v in range(1,9):
                p=currents(edges,v,d); base.append(p); J+=sum(x*x for x in p)
            E=1-F(2,4)-F(7,5)+J
            gap=9*RHO-LAM-E
            if gap<=0:
                cross_checks+=1
                E=1-F(2,4)-F(7,5)
                for v,p in enumerate(base,1):
                    plus=currents(edges,v,d,True)
                    E+=sum(x*y for x,y in zip(p,plus))
                gap=9*RHO-LAM-E
            assert gap>0,(b4,edges,gap)
            if min_gap is None or gap<min_gap:min_gap=gap
        print('b4:',b4,'graphs:',cnt,'modified-network checks:',cross_checks)
        print('Minimum exact gap:',min_gap,float(min_gap))
if __name__=='__main__':main()
