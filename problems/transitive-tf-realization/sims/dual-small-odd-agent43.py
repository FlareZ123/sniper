"""Exact finite certificates for the dual pure-negative construction, Agent 43.
Only integer group arithmetic, set operations and equitable refinement.
Run python3 dual-small-odd-agent43.py; no search or external packages.
"""
from itertools import product
from collections import Counter

# Keys are nondecreasing binary exponents, coordinates lexicographic.
HAAR = {
(1,1,1,1,1,1): [0,32,35,45,58,44,27,40,46,39,10,20,7,61,34,41],
(1,1,1,1,1,1,1): [0,104,83,88,52,75,42,34,100,24,78,45,64,46,117,109,35,110,41,10,14,74,60,101,115,43,32,87,38,73,108,12],
(1,1,1,1,1,2): [0,91,125,78,111,100,126,59,45,52,122,94,28,120,102,101,24,112,42,5,106,104,14,37,66,71,81,31,124,121,40,41],
(1,3): [0,13,12,2],
(2,2): [0,1,2,4,5,9],
(1,1,1,2): [0,20,21,1,18,16,7,25,3],
(1,1,3): [0,21,28,26,7],
(1,2,2): [0,30,25,7,14,10],
(1,4): [0,11,21,19],
(2,3): [0,29,7,27],
(1,1,1,1,2): [0,31,42,26,63,35,8,15,38,28,43,55,49,60,36,2],
(1,1,1,3): [0,54,34,27,59,61,37],
(1,1,2,2): [0,55,60,11,14,15,20],
(1,1,4): [0,3,55,60,17],
(1,2,3): [0,15,22,21,60],
(1,5): [0,11,1,43],
(2,2,2): [0,49,16,44,63,2],
(2,4): [0,25,48,62],
(3,3): [0,47,19,20,13],
(1,1,1,1,3): [0,21,28,118,27,113,47],
(1,1,1,2,2): [0,5,25,33,46,31,60,126],
(1,1,1,4): [0,105,58,31,30,52],
(1,1,2,3): [0,54,48,35,124,97],
(1,1,5): [0,15,41,63,78],
(1,2,2,2): [0,37,20,82,16,125,112],
(1,2,4): [0,106,76,124,125],
(1,3,3): [0,67,44,110,57],
(1,6): [0,87,45,116],
(2,2,3): [0,96,39,10,6],
(2,5): [0,109,86,52],
(3,4): [0,67,101,114],
}

# 35 (R,W) masks, ordered by canonical admissible (beta,c,v).
C4SQ = [
    (0x080044080aa8, 0x000000186c01),
    (0x0000c4000208, 0x084420894a18),
    (0x01234b402080, 0x249628810420),
    (0xac165e0e9820, 0x008380181e00),
    (0x0c8d302c0000, 0x159471a43c61),
    (0x0c4821103618, 0x0003c04e5000),
    (0x215000350000, 0x02c1986801a8),
    (0xa04002b00a28, 0x18820820e669),
    (0xb0e000b8c000, 0x1133690a564b),
    (0x152b2b095000, 0x500418022828),
    (0x3c4000307208, 0x1c7000522c08),
    (0x490a6820b000, 0x1110090a1040),
    (0x921000046208, 0xca030a434208),
    (0x410c30140248, 0x0010013903a0),
    (0x042c30a29860, 0x40c1022a038e),
    (0x185820103208, 0x204031202041),
    (0x140080c30000, 0x218a08110802),
    (0x556920043288, 0x1b08cd03154b),
    (0x081208288820, 0x81022c102688),
    (0x9602489e08e0, 0x461012024851),
    (0x004388004510, 0x102060810401),
    (0x000820080000, 0x24862a000a1c),
    (0x7582880402c8, 0x201814890048),
    (0x25b082000820, 0x2b430a466007),
    (0x900082cde000, 0x011207108041),
    (0x8b5620000018, 0x0cc856342041),
    (0x9aa000c68000, 0x008022001000),
    (0x009c08a81000, 0x52000081218e),
    (0x814000c38000, 0x9052a1612201),
    (0x020200028020, 0x97c4bb0d50e5),
    (0x145810d34410, 0x0f2040135000),
    (0x000c0028aa20, 0x803208015230),
    (0x410420145400, 0x10a0c0c71140),
    (0x482420441810, 0x424e06288e07),
    (0x2d3020355800, 0x240c200704b4),
]

def partitions(n,lo=1):
    if n==0:
        yield ()
    else:
        for i in range(lo,n+1):
            for p in partitions(n-i,i):
                yield (i,)+p

def tables(ds):
    p=list(product(*(range(d) for d in ds)))
    idx={x:i for i,x in enumerate(p)}
    add=[[idx[tuple((a+b)%d for a,b,d in zip(x,y,ds))] for y in p]for x in p]
    neg=[idx[tuple(-a%d for a,d in zip(x,ds))] for x in p]
    return p,idx,add,neg

def rooted_exact(M):
    n=len(M)
    adj=[[] for _ in range(2*n)]
    for i,row in enumerate(M):
        for j,x in enumerate(row):
            if x:
                adj[i].append(n+j)
                adj[n+j].append(i)
    reached={0};stack=[0]
    while stack:
        x=stack.pop()
        for y in adj[x]:
            if y not in reached:
                reached.add(y);stack.append(y)
    assert len(reached)==2*n
    # Colors preserve sheets and fix the root. Counter is exact.
    color=[2]+[0]*(n-1)+[1]*n
    old=0
    while True:
        k=len(set(color))
        if k==2*n:return True
        if k<=old:return False
        old=k
        sig=[(color[i],tuple(sorted(Counter(color[j] for j in adj[i]).items())))for i in range(2*n)]
        index={x:i for i,x in enumerate(sorted(set(sig)))}
        color=[index[x]for x in sig]

def verify_haar():
    exc={(1,1),(1,1,1),(1,2),(1,1,1,1),(1,1,2),(1,1,1,1,1)}
    required={p for t in range(4,8) for p in partitions(t) if 2<=len(p) and p not in exc}
    assert set(HAAR)==required and len(HAAR)==31
    for p,S in sorted(HAAR.items()):
        pts,idx,add,neg=tables(tuple(2**i for i in p));n=len(pts)
        S=set(S)
        assert 4<=len(S)<n/2
        if p==(2,2):assert len(S)==6
        elif p==(1,1,1,2):assert len(S)==9
        else:assert len(S)<=n//4
        M=[[add[neg[i]][j] in S for j in range(n)]for i in range(n)]
        assert rooted_exact(M),p
        print("Haar",p,"size",len(S),"PASS")

def representatives():
    p,idx,add,neg=tables((4,4));n=16
    autos=[]
    for u,w in product(p,repeat=2):
        a=tuple(idx[((i*u[0]+j*w[0])%4,(i*u[1]+j*w[1])%4)]for i,j in p)
        if len(set(a))==n:autos.append(a)
    assert len(autos)==96
    ident=tuple(range(n));unseen=set();normal={}
    for b in autos:
        if tuple(b[b[x]]for x in range(n))!=ident:continue
        D={add[b[x]][neg[x]]for x in range(n)}
        norm=tuple(min(add[x][d]for d in D)for x in range(n));normal[b]=norm
        for c in range(n):
            if add[c][c]!=0 or b[c]!=c:continue
            for v in range(n):
                if add[v][b[v]]!=0 or norm[v]!=v:continue
                unseen.add((b,c,v))
    assert len(unseen)==208
    reps=[]
    while unseen:
        b,c,v=min(unseen);reps.append((b,c,v))
        for a in autos:
            ai=[0]*n
            for x,y in enumerate(a):ai[y]=x
            bb=tuple(a[b[ai[x]]]for x in range(n));cc=a[c];vv=normal[bb][a[v]]
            unseen.discard((bb,cc,vv))
    assert len(reps)==38
    positive=[]
    for b,c,v in reps:
        K={x for x in range(n)if add[x][b[x]]==0}
        D={add[b[x]][neg[x]]for x in range(n)}
        L=D|{add[v][x]for x in D}
        assert L<=K
        if L!=K or n>=4*len(K):positive.append((b,c,v,L))
    assert len(positive)==35
    return positive

def verify_c4sq():
    _,_,addB,negB=tables((4,4))
    p,idx,add,neg=tables((4,4,3));n=len(p)
    reps=representatives()
    assert len(reps)==len(C4SQ)
    for i,((beta,c,v,L),(r,w)) in enumerate(zip(reps,C4SQ)):
        R={x for x in range(n)if r>>x&1};W={x for x in range(n)if w>>x&1}
        psi=[negB[beta[x//3]]*3+x%3 for x in range(n)]
        theta=[addB[beta[x//3]][addB[v][c]]*3+(-x%3) for x in range(n)]
        assert all(x//3 not in L for x in R)
        assert {psi[x] for x in R}==R
        assert {theta[x] for x in W}==W
        D=[[add[neg[a]][b] in R for b in range(n)]for a in range(n)]
        P=[[add[a][b] not in W for b in range(n)]for a in range(n)]
        C=[[add[add[a][b]][3*c] not in W for b in range(n)]for a in range(n)]
        M=[D[a]+P[a]for a in range(n)]+[C[a]+D[a]for a in range(n)]
        alpha=[beta[x//3]*3+(-x%3)for x in range(n)]
        sig=alpha+[n+add[x][3*v]for x in alpha]
        assert all(sig[sig[x]]==x for x in range(2*n))
        assert all(not M[x][sig[x]] for x in range(2*n))
        assert all(M[x][sig[y]]==M[y][sig[x]]for x in range(2*n)for y in range(2*n))
        assert rooted_exact(M),(i,beta,c,v)
        print("C4^2 x C3 case",i,"PASS")

if __name__=="__main__":
    verify_haar();verify_c4sq()
    print("31 Haar certificates + 35 exact realizations PASS")
