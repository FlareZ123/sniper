"""Literal odd-block expansion and exact short alternating circuit exclusion."""
from pentagon_phase_logic_agent102 import Compiler,XOR,OR,AND,value,response,phase_components
from itertools import product
Q=[297,133,65,177,130,89,126,91,72,187,26,208,2,254,92,114,267,149,77,42,125,262,259,71,222,70,251,62,223,93,195,142,56,73,96,244,40,5,250,261,55,272,252,121,34,63,1,37,166,218,50,4,116,181,280,45,278,176,135,174,86,58,231,22,296,159,27,206,104,257,82,78,212,75,59,205,228,61,225,217,138,232,175,247,240,184,81,100,113,255,29,94,53,134,39,32,170,271,203,103,110,107,277,11,147,209,98,204,31,90,269,230,171,164,41,274,266,97,18,210,237,19,196,13,57,236,47,169,43,160,154,28,198,265,127,9,273,155,243,189,227,162,165,279,268,253,119,156,30,186,64,168,185,190,87,182,179,193,238,286,15,8,24,14,84,214,260,288,60,172,150,270,287,44,88,67,3,173,0,137,263,295,85,258,151,25,234,38,80,35,17,115,157,216,101,183,109,242,21,83,226,74,246,161,66,68,194,129,48,207,139,299,124,235,292,102,153,284,106,289,275,69,12,79,249,167,118,123,256,54,136,105,117,141,99,215,300,192,290,248,131,239,6,143,282,197,191,122,264,148,224,7,158,293,52,49,281,202,178,76,20,219,294,229,285,128,111,276,23,152,211,140,95,201,233,241,33,108,220,163,221,298,145,132,16,199,291,112,46,245,188,36,144,51,180,10,283,200,146,120,213]

def adjacencies(orders,cyclic=False):
    adj=[]
    for X in orders:
        a=[[] for _ in X]
        for u,v in zip(X,X[1:]+(X[:1] if cyclic else [])):
            a[u].append(v);a[v].append(u)
        adj.append(a)
    return adj

def short_cycle(orders,d=8,cyclic=False):
    adj=adjacencies(orders,cyclic);B=orders[1]
    for u,v in zip(B,B[1:]+(B[:1] if cyclic else [])):
        def dfs(w,c,seen,k):
            if k==0:return w==v
            if w==v:return False
            return any(dfs(z,1-c,seen|{z},k-1) for z in adj[c][w] if z not in seen)
        if any(dfs(u,0,{u},k) for k in range(1,d,2)):return True
    return False

def check_block(Q,d=8):
    n=len(Q);R=list(range(n));assert n%2==1 and sorted(Q)==R
    ports={0,n-1,Q[0],Q[-1]};assert len(ports)==4
    pm=[]
    for X in (R,Q):
        adj={}
        for a,b in zip(X[1::2],X[2::2]):adj[a]=b;adj[b]=a
        pm.append(adj)
    u=0;c=1;seen={u}
    while u in pm[c]:
        u=pm[c][u];assert u not in seen;seen.add(u);c=1-c
    assert len(seen)==n and u==Q[0]
    assert not short_cycle((R,Q),d)
    adj=adjacencies((R,Q))
    for p in ports:
        for c in (0,1):
            q={(p,c)}
            for k in range(d-2):
                q={(v,1-i) for u,i in q for v in adj[i][u]}
                assert not any(v!=p and v in ports for v,i in q),(p,k)

def scaffold(R,B):
    t=len(R);ren={u:i+4 for i,u in enumerate(R)};x=t+4
    return [0,1,2]+[ren[u] for u in R]+[3],[1,2,x]+[ren[u] for u in B]+[3,0],x,ren

def expand(R,B,x,Q=Q):
    ell=len(Q);assert ell%2==1
    block={u:list(range(i*ell,(i+1)*ell)) for i,u in enumerate(R)}
    xx=len(R)*ell
    def build(X,P):
        out=[]
        for i,u in enumerate(X):
            if u==x:out.append(xx);continue
            q=[block[u][j] for j in P]
            out.extend(q if i%2==0 else q[::-1])
        return out
    red=build(R,list(range(ell)));blue=build(B,Q)
    ren={u:i for i,u in enumerate(red)};ren[xx]=xx
    return xx,[ren[u] for u in blue],{u:{ren[v] for v in q} for u,q in block.items()}

if __name__=='__main__':
    check_block(Q);print('literal block PASS',len(Q),flush=True)
    formulas=['a',OR('a','b'),AND('a','b'),XOR('a','a'),AND(OR('a','b'),XOR('a','b'))]
    for f in formulas:
        R,B,C=Compiler().compile(f);RR,BB,x,ren=scaffold(R,B);m,p,block=expand(RR,BB,x)
        P,S=phase_components(m,p,0);P1,S1=phase_components(m,p,1)
        assert frozenset((2,4)) in P and frozenset((0,1)) in P
        assert frozenset((1,4)) in P1 and frozenset((0,3)) in P1
        C2={v:set().union(*(block[ren[u]] for u in c)) for v,c in C.items()}
        assert {frozenset(c) for c in C2.values()}=={frozenset(s) for s in S}
        for bits in product((False,True),repeat=len(C)):
            a=dict(zip(sorted(C),bits));W=set().union(*(C2[v] for v in C if a[v]))
            q=response(list(range(m)),p,W)
            assert q==('Y' if value(f,a) else 'I'),(f,a,q)
        n=m+3;red=[m+1,m,m+2]+list(range(m-1,-1,-1));blue=[m+1,m+2]+p[::-1]
        assert not short_cycle((red,blue),8,True)
        print('expanded',f,'n',n,'truth table, exact components, 2/4/6/8 exclusion PASS',flush=True)
