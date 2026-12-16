"""Exact local certificate for A94's M<=2 theorem (no LP/float)."""
from itertools import combinations

def make(kind, L=2, R=2):
    n = 5 if kind in ('A','C','F') else 4 if kind in ('B','E') else 3
    if kind=='A': e=[(i,(i+1)%5) for i in range(5)]
    elif kind in ('B','C'):e=[(0,1),(1,2),(2,3),(3,0)]+([(0,4),(1,4)] if kind=='C' else [])
    else:e=[(0,1),(0,2),(1,2)]+([(0,3),(1,3)] if kind in ('E','F') else [])+([(0,4),(2,4)] if kind=='F' else [])
    ed=[(f'v{a}',f'v{b}') for a,b in e]+[(f'v{i}',f'p{i}') for i in range(n)]
    paths=[]
    if kind=='B':paths=[('q',0,1,L)]
    if kind=='E':paths=[('q',0,2,L)]
    if kind=='D':paths=[('r',0,1,R),('q',0,2,L)]
    for q,a,b,l in paths:
        seq=[f'v{a}']+[f'{q}{i}' for i in range(1,l)]+[f'v{b}']
        ed.extend(zip(seq,seq[1:]))
    adj={x:set() for uv in ed for x in uv}
    for a,b in ed:adj[a].add(b);adj[b].add(a)
    return adj

def check(adj,fs,den,total):
    assert sum(w for f,w in fs)==total
    for f,w in fs:
        f=set(f);assert f and f<=adj.keys() and w>0
        assert all(len(adj[x]&f)!=1 for x in adj.keys()-f),(f,[(x,adj[x]&f) for x in adj.keys()-f if len(adj[x]&f)==1])
    assert all(sum(w for f,w in fs if x in f)<=den for x in adj)

def onelong(kind,m,odd=False):
    if kind=='B':
        P='v1 v3 p1 p3';Q='v0 v2 p0 p2'
        OO=['p0 p1','v1 p1 p2','v0 p0 p3']; DD=['v2 p1 p2 p3','v3 p0 p2 p3']
    else:
        P='v2 v3 p2 p3';Q='v0 v1 p0 p1'
        OO=['p0 p2','v0 v3 p0 p3','v0 v1 p0 p1']; DD=['v1 v3 p1 p2 p3']*2
        if kind=='D':
            def sub(s):return ' '.join(dict.fromkeys('r1' if x in ('v3','p3') else x for x in s.split()))
            P,Q=sub(P),sub(Q);OO=list(map(sub,OO));DD=list(map(sub,DD))
    if odd:
        fs=[(P.split()+[f'q{i}' for i in range(1,2*m+1,2)],1),(Q.split()+[f'q{i}' for i in range(2,2*m+1,2)],1)]
        check(make(kind,2*m+1),fs,1,2);return
    O=[f'q{i}' for i in range(1,2*m,2)]
    fs=[]
    for j in range(1,m):
        X=[f'q{i}' for i in range(1,2*j,2)]+[f'q{i}' for i in range(2*j,2*m,2)]
        Y=[f'q{i}' for i in range(2,2*j+1,2)]+[f'q{i}' for i in range(2*j+1,2*m,2)]
        fs.extend([(P.split()+X,3),(Q.split()+Y,3)])
    fs.extend((s.split()+O,1) for s in OO);fs.extend((s.split(),1) for s in DD)
    check(make(kind,2*m),fs,3*m,6*m-1)

def fixed():
    A=[(f'v{i} p{i} p{(i-1)%5} p{(i+1)%5}'.split(),1) for i in range(5)]
    C=[(s.split(),w) for s,w in [('v3 p0 p2 p3',1),('v1 v4 p1 p2 p4',2),('v0 v4 p0 p3 p4',1),('v0 v1 v3 p0 p1 p3',1)]]
    F=[(s.split(),1) for s in ['v2 v4 p1 p2 p4','v1 v4 p1 p3 p4','v0 v2 p0 p2 p3','v0 v3 v4 p0 p3 p4','v0 v1 v2 p0 p1 p2']]
    for k,fs in [('A',A),('C',C),('F',F)]:check(make(k),fs,3,5)
    fs=[(s.split(),1) for s in ['v2 p1 p2 q1 q2','v1 p1 p2 r1 r2','v0 p0 r2 r3 q2 q3','v0 p0 r1 r3 q1 q3']]
    check(make('D',4,4),fs,2,4)

def exactsmall(adj):
    vs=list(adj);n=len(vs);a=[sum(1<<vs.index(y) for y in adj[x]) for x in vs];ff=[]
    for m in sorted(range(1,1<<n),key=int.bit_count):
        if any(m&f==f for f in ff):continue
        if all(m>>i&1 or (a[i]&m).bit_count()!=1 for i in range(n)):ff.append(m)
    return vs,ff

def uppercheck(kind,L=2,R=2):
    adj=make(kind,L,R);vs,ff=exactsmall(adj)
    if kind in 'ACF':w={v:1 for v in vs if v[0]=='p'};den=3;num=5
    elif kind=='D' and R>2 and L>2:w={v:1 for v in ('p1','p2',f'r{R-1}',f'q{L-1}')};den=2;num=4
    elif L%2==0:
        m=L//2;w={v:m for v in vs if v[0]=='p' or v=='r1'};w.update({v:1 for v in vs if v[0]=='q'});den=3*m;num=6*m-1
    else:return
    assert sum(w.values())==num
    assert all(sum(w.get(v,0) for i,v in enumerate(vs) if f>>i&1)>=den for f in ff)
    pair=any(not f&g for f,g in combinations(ff,2))
    assert pair==(kind=='D' and (R%2==1 or L%2==1))

if __name__=='__main__':
    fixed();c=4
    for kind in ('B','D','E'):
        for m in range(1,101):
            onelong(kind,m);onelong(kind,m,True);c+=2
    for kind in ('A','C','F'):uppercheck(kind)
    for kind in ('B','D','E'):
        for l in (2,4,6,8):uppercheck(kind,l)
    for l,r in [(4,4),(4,6),(6,4),(6,6),(3,3),(3,4),(4,3)]:uppercheck('D',l,r)
    print('PASS',c,'explicit integer packing certificates; 22 finite cover/disjointness comparisons')
