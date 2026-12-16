#!/usr/bin/env python3
"""Exact finite certificates for the 42-layer divisible-core obstruction."""
from itertools import combinations, permutations
from collections import Counter

E = tuple(combinations(range(6), 2))
EI = {e:i for i,e in enumerate(E)}

def graph_types():
    out = []
    for m in range(4):
        q = (2,)*m + (3,)*(6-2*m) + (4,)*m
        diff = tuple(q[i]+q[j]-6 for i,j in E)
        maps = [tuple(EI[tuple(sorted((p[i],p[j])))] for i,j in E)
                for p in permutations(range(6)) if tuple(q[i] for i in p)==q]
        reps = set()
        count = 0
        def visit(k,a,d1,d0,doubled):
            nonlocal count
            if k==15:
                if any(d1) or any(d0): return
                count += 1
                reps.add(min(tuple(a[j] for j in p) for p in maps))
                return
            i,j = E[k]
            for x in range(3):
                y=x+diff[k]
                if not 0<=y<=2 or x>min(d1[i],d1[j]) or y>min(d0[i],d0[j]): continue
                if max(x,y)==2 and doubled: continue
                b,c=d1.copy(),d0.copy()
                b[i]-=x;b[j]-=x;c[i]-=y;c[j]-=y
                visit(k+1,a+[x],b,c,doubled or max(x,y)==2)
        visit(0,[],[9-2*x for x in q],[2*x-3 for x in q],False)
        assert (count,len(reps))==[(250,3),(3,1),(0,0),(0,0)][m]
        for a in sorted(reps): out.append((q,a,tuple(a[j]+diff[j] for j in range(15))))
    return out

def check_layers(q,g1,g0):
    g=tuple(z for pair in zip(g0,g1) for z in pair)
    double=next((e for e in range(15) if max(g[2*e:2*e+2])==2),None)
    # Classify by graphs, without relying on an arbitrary representative order.
    if double is not None:
        kind='double';assert g0==g1 and g0[double]==2
    elif q[0]==2:
        kind='mixed'
    else:
        triangles=[s for s in combinations(range(6),3) if all(g1[EI[e]] for e in combinations(s,2))]
        kind='prism' if triangles else 'bipartite'
        if kind=='prism':
            assert len(triangles)==2 and set(triangles[0]).isdisjoint(triangles[1])
            matching={EI[e] for e in E if g1[EI[e]] and not any(set(e)<=set(s) for s in triangles)}
            assert len(matching)==3
    masks=[]
    for b in range(64):
        w=b.bit_count()
        if w not in (2,3,4): continue
        if double is not None and w!=3:
            minority=b if w==2 else b^63
            if minority!=sum(1<<j for j in E[double]):continue
        inc=tuple(2*e+(b>>i&1) for e,(i,j) in enumerate(E) if (b>>i&1)==(b>>j&1))
        masks.append(((w-3)**2,inc))
    x=[0]*30;count=0;nodes=0;minimum=999
    def visit(k,start,U,D):
        nonlocal count,nodes,minimum
        nodes+=1
        if k==7:
            if U+D+x.count(0)>6:return
            if double is not None:
                if any(x[2*double+c]<2 for c in (0,1)):return
                if any(v not in (1,2) for j,v in enumerate(x) if j//2!=double):return
            count+=1
            r=[v*(v-1)//2 for v in x]
            if kind=='prism':
                M=sum(r[2*j]+r[2*j+1] for j in matching)
                T=sum(r)-M
                val=2*T+3*M; assert val>=30
            elif kind=='mixed':
                B=sum(r[2*EI[(0,5)]:2*EI[(0,5)]+2])
                val=sum(r)+2*B; assert val>=16
            else:
                raise AssertionError('unexpected admissible layer in '+kind)
            minimum=min(minimum,val)
            return
        for h in range(start,len(masks)):
            u,inc=masks[h]
            if any(x[j]>=(3 if g[j] else 1) for j in inc):continue
            ex=sum(x[j]==2 for j in inc)
            if U+u+D+ex>6:continue
            for j in inc:x[j]+=1
            visit(k+1,h,U+u,D+ex)
            for j in inc:x[j]-=1
    visit(0,0,0,0)
    assert (count,nodes,minimum)=={'double':(0,2808,999),'bipartite':(0,15088,999),'prism':(834,43969,30),'mixed':(1292,111651,16)}[kind]
    return kind,count,nodes,minimum

if __name__=='__main__':
    results=[check_layers(*g) for g in graph_types()]
    assert Counter(t[0] for t in results)==Counter(['double','bipartite','prism','mixed'])
    for t in results:print(*t)
    print('PASS: all four quotient capacity graphs excluded; integer inequalities 294<300 and 154<160.')
