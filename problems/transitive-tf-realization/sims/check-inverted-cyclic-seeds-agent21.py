#!/usr/bin/env python3
"""Dense seeds with extra diagonal avoidance for split inverted cyclic rotations."""
import sys

def forms(r):
    for k in range(r//2+1):
        m=r-2*k; I=[1<<i for i in range(k)]; F=[1<<(k+i) for i in range(m)]
        cs=[(0,False)]
        if k:cs.append((I[0],False))
        if m:cs.append((F[0],True))
        for c,outside in cs:
            vs=[0]
            if m:vs.append(F[0])
            if outside and m>1:vs.append(F[1])
            for v in vs:
                for cc in (0,1):yield k,c,v,cc

def orbits(S,f):
    S=set(S);out=[]
    while S:
        x=min(S);o={x,f[x]};assert o<=S;S-=o;out.append(o)
    return out

def masks(a,r,i,trial,RO,FO):
    mask=(1<<64)-1;state=(0x2112<<48)^(a<<44)^(r<<40)^(i<<20)^trial
    def take():
        nonlocal state
        state=(state+0x9e3779b97f4a7c15)&mask
        x=state;x=((x^(x>>30))*0xbf58476d1ce4e5b9)&mask
        x=((x^(x>>27))*0x94d049bb133111eb)&mask
        return ((x^(x>>31))&15)<10
    return (set().union(*(o for o in RO if take())),set().union(*(o for o in FO if take())))

def certify(n,A,N,g,c,v,P,R,F):
    H=2*n;degree=len(R)+len(F)
    if not (9*H<=16*degree<=11*H):return False
    D={A[g[x]][N[x]] for x in range(n)};L=D|{A[v][x] for x in D}
    assert L<=P and not R&P and {N[g[x]] for x in R}==R and {A[g[x]][A[v][c]] for x in F}==F
    # Build right-Haar relation by the multiplication formula. All entries exact.
    T=R|{n+x for x in F};sig=list(g)+[n+A[g[x]][v] for x in range(n)]
    assert all(sig[sig[x]]==x for x in range(H))
    # Direct formula for M; invariance by right translations follows from group law.
    M=[];adj=[[] for _ in range(2*H)]
    for e in range(2):
        for x in range(n):
            row=[];xx=e*n+x
            for f in range(2):
                for y in range(n):
                    z=A[y][N[x]] if e==f else A[y][A[x][c if e else 0]]
                    yes=z in (R if e==f else F);row.append(yes)
                    if yes:yy=f*n+y;adj[xx].append(H+yy);adj[H+yy].append(xx)
            M.append(row)
    X=[[M[x][sig[y]] for y in range(H)] for x in range(H)]
    assert all(not X[x][x] and sum(X[x])==degree for x in range(H))
    assert all(X[x][y]==X[y][x] for x in range(H) for y in range(H))
    seen={0};todo=[0]
    while todo:
        for y in adj[todo.pop()]:
            if y not in seen:seen.add(y);todo.append(y)
    if len(seen)!=2*H:return False
    colors=[2]+[0]*(H-1)+[1]*H;prev=0
    while len(set(colors))!=2*H:
        k=len(set(colors))
        if k==prev:return False
        prev=k;d={};keys=[(colors[i],tuple(sorted(colors[j] for j in adj[i]))) for i in range(2*H)]
        colors=[d.setdefault(s,len(d)) for s in keys]
    assert len({tuple(row) for row in X})==H
    assert len({tuple(X[x][y] or x==y for y in range(H)) for x in range(H)})==H
    return True

TRIALS={(3,4):{5:1,12:2,13:2,14:1,20:6,21:3,22:1,23:2,24:1,25:5},
        (3,5):{12:1,16:2,27:3,28:1,29:1,32:1,35:2},
        (4,4):{7:2,8:1,12:3,16:11,17:6,18:1,20:2,22:8,24:10,25:5,27:2},
        (4,5):{21:1,26:9,27:5,30:3,31:1,35:2}}

def run(a,r,search=False):
    q=1<<a;m=1<<r;n=q*m;I=range(n);E=set(I)
    A=[[((x//m+y//m)%q)*m+((x%m)^(y%m)) for y in I] for x in I]
    N=[(-(x//m)%q)*m+x%m for x in I]
    fs=list(forms(r));count=0;overrides={};used=set();degrees=[]
    for i,(k,c0,v,cc) in enumerate(fs):
        c=c0+cc*(q//2)*m;f=r-2*k
        beta=lambda e:e^(e>>(k+f))
        g=[(-(x//m)%q)*m+beta(x%m) for x in I]
        LE=set(range(1<<k))|{v^x for x in range(1<<k)}
        P={x for x in I if x%m in LE};assert len(P)*8<=2*n
        assert all(g[g[x]]==x for x in I) and g[c]==c and A[c][c]==0 and A[g[v]][v]==0
        assert all(g[A[x][y]]==A[g[x]][g[y]] for x in I for y in I)
        p=[N[g[x]] for x in I];t=[A[g[x]][A[v][c]] for x in I];RO=orbits(E-P,p);FO=orbits(E,t)
        if search:
            for trial in range(1000):
                R,F=masks(a,r,i,trial,RO,FO)
                if certify(n,A,N,g,c,v,P,R,F):break
            else:raise AssertionError((a,r,i,k,c,v))
            if trial:overrides[i]=trial
        else:
            trial=TRIALS[a,r].get(i,0);R,F=masks(a,r,i,trial,RO,FO)
            assert certify(n,A,N,g,c,v,P,R,F),(a,r,i,trial)
            if i in TRIALS[a,r]:used.add(i)
        degrees.append(len(R)+len(F));count+=1
    assert count==len(fs)==(28 if r==4 else 36)
    if not search:assert used==set(TRIALS[a,r])
    print('PASS',a,r,'forms',count,'degrees',min(degrees),max(degrees),flush=True)
    if search:print('overrides',a,r,overrides,flush=True)

if __name__=='__main__':
    selected=[tuple(map(int,s.split('.'))) for s in sys.argv[1:] if s!='--search'] or list(TRIALS)
    for a,r in selected:run(a,r,'--search' in sys.argv)
