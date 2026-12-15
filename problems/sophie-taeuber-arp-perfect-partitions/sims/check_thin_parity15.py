"""Exact small width-two parity tilings; checks the combinatorial reductions.
Actual opposite-side/centre and corridor inequalities are geometric, not simulated.
"""
from collections import defaultdict, Counter
from itertools import combinations

def vertices(t):
    i,j,b=t
    return frozenset(((i,j),(i+1,j),(i,j+1)) if b==0 else ((i+1,j+1),(i+1,j),(i,j+1)))

def edges(v):
    return [frozenset(e) for e in combinations(v,2)]

def direction(e):
    (x,y),(u,v)=tuple(e)
    if y==v: return 0
    if x==u: return 1
    assert x+y==u+v
    return 2

def scan(X,p,c):
    Y=2; q=X+Y-c
    # side lengths of actual parity polygon, same parity (including zeros).
    sides=(X-p,Y-c,c,X-c,Y-p,p)
    if len(set(s%2 for s in sides))!=1 or min(sides)<0:return None
    inside=lambda v:0<=v[0]<=X and 0<=v[1]<=2 and p<=sum(v)<=q
    bd=lambda v:v[0] in (0,X) or v[1] in (0,2) or sum(v) in (p,q)
    ts=[(i,j,b) for i in range(X) for j in range(2) for b in range(2) if all(inside(v) for v in vertices((i,j,b)))]
    if not ts:return None
    et=defaultdict(list)
    for i,t in enumerate(ts):
        for e in edges(vertices(t)):et[e].append(i)
    # tile record: triangle mask, vertices, boundary edges, shared-diagonal direction (-1 for triangle).
    tiles=[]
    for i,t in enumerate(ts):
        vs=vertices(t)
        if sum(bd(v) for v in vs)>=2:tiles.append((1<<i,vs,frozenset(edges(vs)),-1))
    for e,ii in et.items():
        if len(ii)!=2:continue
        i,j=ii; v=vertices(ts[i])|vertices(ts[j]); es=frozenset((set(edges(vertices(ts[i])))|set(edges(vertices(ts[j]))))-{e})
        tiles.append(((1<<i)|(1<<j),v,es,direction(e)))
    at=defaultdict(list)
    for k,t in enumerate(tiles):
        for i in range(len(ts)):
            if t[0]>>i&1:at[i].append(k)
    # Different rhombi may not share an edge with both endpoints interior.
    conflict=[0]*len(tiles)
    for a,b in combinations(range(len(tiles)),2):
        u,v=tiles[a],tiles[b]
        if u[0]&v[0] or (u[3]>=0 and v[3]>=0 and u[3]!=v[3] and any(not any(bd(x) for x in e) for e in u[2]&v[2])) or (u[3]==v[3]==-1 and any(not all(bd(x) for x in e) for e in u[2]&v[2])):
            conflict[a]|=1<<b; conflict[b]|=1<<a
    left=max(0,p-1); right=min(X,q-1); M=right-left
    B=min(X,q)-max(0,p); T=min(X,q-2)-max(0,p-2)
    assert M>=1 and abs(B-M)<=1 and abs(T-M)<=1
    n=0; maxF=maxL=maxG=0; hist=Counter()
    def analyze(sel):
        nonlocal n,maxF,maxL,maxG
        # Midline interval: spanner with diagonal in midline, otherwise tile below and above.
        mid={k:[] for k in range(left,right)}
        sp=[]; T0=T1=0
        for k in sel:
            _,vs,es,d=tiles[k]
            ys={y for x,y in vs}
            if d==-1:
                h=[e for e in es if direction(e)==0]; assert len(h)==1
                e=h[0]; y=next(iter(e))[1]
                if y==1:T1+=1
                else:T0+=1
            if d>=0 and min(ys)==0 and max(ys)==2:
                assert d==0
                x=min(x for x,y in vs if y==1)
                mid[x].append(('S',d));sp.append(x)
            else:
                for e in es:
                    if all(y==1 for x,y in e):mid[min(x for x,y in e)].append(('T' if d==-1 else 'R',d))
        F=len(sp); L=T0+T1; r=len(sel)
        assert r==2*M-F+T0
        assert T0-T1==B+T-2*M+2*F
        assert T1<=2 and T0<=T1+2*F+2 and L<=2*T1+2*F+2
        assert 2*(F-1)<=T0
        goods=[]; bad=[]
        for x,vs in mid.items():
            if any(k=='S' for k,d in vs): assert len(vs)==1;bad.append(x)
            else:
                assert len(vs)==2
                if x==left or x==right-1:bad.append(x)
                else:
                    assert all(k=='R' for k,d in vs) and vs[0][1]==vs[1][1]
                    goods.append((x,vs[0][1]))
        runs=[]
        for x,d in goods:
            if runs and x==runs[-1][-1][0]+1:
                assert d==runs[-1][-1][1]
                runs[-1].append((x,d))
            else:runs.append([(x,d)])
        assert len(bad)<=F+2 and len(runs)<=F+3
        assert M<=F+2+(F+3)*max([len(rr) for rr in runs]+[0])
        # Spanning lozenges at non-end intervals must lift to actual
        # opposite-side tiles. Enforce at most one as a conditional filter.
        for x in sp:
            if left<x<right-1:
                k=x+1
                assert p<k<X and 0<k-1<X-c
        Fint=sum(left<x<right-1 for x in sp)
        if Fint<=1:
            assert F+T1<=3 and L<=8 and len(runs)<=2
            g=max([len(rr) for rr in runs]+[0])
            assert M<=3+2*g and r<=11+4*g
        n+=1; maxF=max(maxF,F);maxL=max(maxL,L);maxG=max(maxG,len(runs));hist[F]+=1
    def dfs(mask,blocked,sel):
        if not mask: analyze(sel);return
        i=(mask&-mask).bit_length()-1
        for k in at[i]:
            t=tiles[k]
            if not (blocked>>k&1) and t[0]&mask==t[0]:dfs(mask^t[0],blocked|conflict[k],sel+[k])
    dfs((1<<len(ts))-1,0,[])
    return n,maxF,maxL,maxG,hist

if __name__=='__main__':
    import sys
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 10
    n=boxes=0; maxF=maxL=maxG=0;hist=Counter()
    for X in range(2,lim+1):
        for p in range(3):
            for c in range(3):
                out=scan(X,p,c)
                if out is None:continue
                count,F,L,G,hs=out;boxes+=1;n+=count;maxF=max(maxF,F);maxL=max(maxL,L);maxG=max(maxG,G);hist.update(hs)
    print(f'PASS width-two parity polygons={boxes}, weak tilings={n}, max spanning rhombi={maxF}, max triangles={maxL}, max good runs={maxG}')
    print('spanning-rhombus histogram:',sorted(hist.items()))
