from itertools import product
from math import prod
W={
(2,2,3):0x958,(2,8):0xe8a,(2,2,5):0x55100,(2,4,3):0xe0c630,
(2,2,2,3):0x4ca828,(2,2,7):0x1720800,(2,16):0xb9c488a0,
(4,8):0xa9a08620,(2,2,8):0xd6c93f00,(2,4,4):0xbc4d12d8,
(2,2,2,4):0xdf2d5c00,(2,2,9):0xca3966000,(2,2,3,3):0x2ace97000,
(2,4,5):0xe24fe280e0,(2,2,2,5):0xa900633240,(2,2,11):0x19434c60000,
(2,8,3):0xbe71e6600e18,(4,4,3):0xd9f8202d2420,(2,2,4,3):0x57a73c19c800,
(2,2,2,2,3):0xa11bf5a6b478,(2,2,13):0xfdbc4e7f12000,
(2,4,7):0x43d2ba60a02180,(2,2,2,7):0xcfbaa412f03480,
(2,2,3,5):0x946a099d6560000,(2,32):0x923fe54e828a0a82,
(4,16):0xf65c88029f772222,(2,2,16):0x12806dcc068c082a,
(8,8):0x6502e4aa3328782a,(2,4,8):0x53c80a75c80ad6aa,
(2,2,2,8):0x2fb71eac33ba2082,(4,4,4):0xdba5521210cc8042,
(2,2,4,4):0x3701003ff7453210,(2,2,2,2,4):0x5879f22433393138,
(2,2,2,2,2,2):0x17b98c28ca927d72}
NEG={(2,2),(2,4),(2,2,2),(4,4),(2,2,4),(2,2,2,2),(2,2,2,2,2)}
def parts(n,hi=None):
    if n==0:
        yield ()
        return
    for a in range(min(n,hi if hi is not None else n),0,-1):
        for rest in parts(n-a,a):yield (a,)+rest
def groups(n):
    factors=[];q=n
    for p in range(2,n+1):
        if q%p:continue
        a=0
        while q%p==0:q//=p;a+=1
        factors.append((p,a))
        if q==1:break
    for ps in product(*(list(parts(a)) for p,a in factors)):
        yield tuple(p**e for (p,a),es in zip(factors,ps) for e in reversed(es))
def adjacency(mods,mask):
    V=list(product(*(range(m) for m in mods)));N=len(V);I={x:i for i,x in enumerate(V)}
    E=[[] for _ in range(2*N)];assert 0<mask<1<<N
    S=[s for i,s in enumerate(V) if mask>>i&1]
    double={tuple(2*a%m for a,m in zip(x,mods)) for x in V}
    assert not(set(S)&double)
    for i,x in enumerate(V):
        for s in S:
            j=I[tuple((a+b)%m for a,b,m in zip(x,s,mods))]+N
            E[i].append(j);E[j].append(i)
    return E
def refine(E):
    N=len(E)//2;col=[0]+[1]*(N-1)+[2]*N;counts=[3]
    while True:
        keys=[(col[v],tuple(sorted(col[w] for w in E[v]))) for v in range(2*N)]
        d={k:i for i,k in enumerate(sorted(set(keys)))}
        if len(d)==counts[-1]:return counts
        counts.append(len(d));col=[d[k] for k in keys]
        if len(d)==2*N:return counts
def negative_c4_squared():
    V=list(product(range(4),repeat=2));ind={x:i for i,x in enumerate(V)}
    allowed=[i for i,(x,y) in enumerate(V) if x%2 or y%2];perms=[]
    for a,b,c,d in product(range(4),repeat=4):
        if (a*d-b*c)%2==0 or (a,b,c,d)==(1,0,0,1):continue
        for e,f in V:
            perms.append(tuple(1<<ind[((a*x+b*y+e)%4,(c*x+d*y+f)%4)] for x,y in V))
    assert len(perms)==1520
    for z in range(1<<len(allowed)):
        points=[p for j,p in enumerate(allowed) if z>>j&1];mask=sum(1<<p for p in points)
        assert any(sum(perm[p] for p in points)==mask for perm in perms),z
    print("C4^2: all 4096 loopless sets have nonidentity affine stabilizer")
if __name__=="__main__":
    required={mods for n in range(4,65,4) for mods in groups(n) if sum(m%2==0 for m in mods)>=2}
    assert len(required)==41 and required==set(W)|NEG and not set(W)&NEG
    for mods,mask in W.items():
        counts=refine(adjacency(mods,mask))
        assert counts[-1]==2*prod(mods),(mods,counts)
        print(mods,hex(mask),counts)
    print("All 34 positive groups verified; six unrestricted exceptions from Morris-Spiga Table 2.")
    negative_c4_squared()
