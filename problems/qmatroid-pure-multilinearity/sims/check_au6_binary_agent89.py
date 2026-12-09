#!/usr/bin/env python3
"""Exact binary AU6 recurrence and quotient certificate. Requires C++ compiler, AVX2."""
from collections import Counter
from pathlib import Path
import subprocess
import tempfile

def mulpoly(a,b):
    c=0
    while b:
        if b&1:c^=a
        a<<=1;b>>=1
    return c

def rempoly(a,b):
    while a and a.bit_length()>=b.bit_length():a^=b<<(a.bit_length()-b.bit_length())
    return a

def irreds(n):
    return [p for p in range((1<<n)+1,1<<(n+1),2)
            if all(rempoly(p,b) for k in range(1,n//2+1) for b in range(1<<k,1<<(k+1)))]

def companion(p):
    n=p.bit_length()-1
    return [1<<(i+1) for i in range(n-1)]+[p^(1<<n)]

def block(ps):
    cols=[]
    for p in ps:
        shift=len(cols);cols += [c<<shift for c in companion(p)]
    return cols

def app(cols,w):
    v=0
    for j,c in enumerate(cols):
        if w>>j&1:v^=c
    return v

def rref(rows):
    b={}
    for r in rows:
        while r:
            i=r.bit_length()-1
            if i in b:r^=b[i]
            else:b[i]=r;break
    for i in sorted(b):
        for j in b:
            if j>i and b[j]>>i&1:b[j]^=b[i]
    return b

def null(rows,n):
    b=rref(rows);ans=[]
    for i in range(n):
        if i in b:continue
        r=1<<i
        for j,v in b.items():
            if v>>i&1:r|=1<<j
        ans.append(r)
    return ans

def rank(rows):return len(rref(rows))

def cases():
    p2,=irreds(2);p3=irreds(3);p4=irreds(4);p6=irreds(6)
    assert [len(x) for x in ([p2],p3,p4,p6)]==[1,2,3,9]
    for p in p6:yield [p]
    for p in p4:yield [p2,p]
    yield p3
    for p in p3:
        yield [p,p]
        yield [mulpoly(p,p)]
    yield [p2,p2,p2]
    yield [p2,mulpoly(p2,p2)]
    yield [mulpoly(p2,mulpoly(p2,p2))]

def local_setup(a,O):
    b=[a[w]^w for w in range(64)]
    ai=[a.index(w) for w in range(64)];bi=[b.index(w) for w in range(64)]
    idx={w:i for i,w in enumerate(O)}
    rr=[(1<<idx[w])^(1<<idx[ai[w]])^(1<<idx[bi[w]]) for w in O]
    basis=null(rr,len(O));d=len(basis)
    phi=[sum(((u>>idx[w])&1)<<i for i,u in enumerate(basis)) for w in O]
    def row(w,v):return sum(v<<(d*i) for i in range(6) if w>>i&1)
    S=null([row(u,v) for w,v in zip(O,phi) for u in (w,a[w])],6*d)
    return phi,S,d

def setup(ps):
    A=block(ps);a=[app(A,w) for w in range(64)]
    phi,S,d=local_setup(a,list(range(1,64)))
    return A,a,[0]+phi,S,d

def orbit(a,w):
    O=[w];seen={w}
    for v in O:
        for u in (a[v],a[v]^v):
            if u not in seen:seen.add(u);O.append(u)
    return O

def coeff_to_map(c,S,d):
    v=app(S,c);return [(v>>(d*i))&((1<<d)-1) for i in range(6)]

def value(rows,w):return sum(((x&w).bit_count()%2)<<i for i,x in enumerate(rows))

def subspaces4(X):
    X=set(X)|{0};Y={frozenset({0})}
    for d in range(4):
        Z=set()
        for V in Y:
            for x in X-V:
                W=frozenset(v^x for v in V)|V
                if W<=X:Z.add(W)
        Y=Z
    return Y

def transpose(cols,n=6):return [sum(((c>>j)&1)<<i for i,c in enumerate(cols)) for j in range(n)]

def base(X):
    V=[]
    for x in X:
        if rank(V+[x])>len(V):V.append(x)
    return V

def rank4_low():
    return [m for m in range(65536) if rank([(m>>(4*i))&15 for i in range(4)])<=2]

def quotient_hit(U,A,low,s=1):
    R=base([s,app(A,s)]);assert len(R)==2
    Qbasis=base(R+[1<<i for i in range(6)]);assert len(Qbasis)==6
    inv=[0]*64
    for x in range(64):inv[app(Qbasis,x)]=x
    D=[sum((inv[app(C,t)]>>2)<<(4*i) for i,C in enumerate(U)) for t in range(64)]
    b=rref(D);assert len(b)==6
    def red(x):
        for j in sorted(b,reverse=True):
            if x>>j&1:x^=b[j]
        return x
    return len({red(x) for x in low})

def candidate_U(W,phi,S,d):
    B=base(sorted(W));assert len(B)==4
    r0=coeff_to_map(B[0],S,d);g=[value(r0,x) for x in phi];assert len(set(g))==64
    gi=[g.index(x) for x in range(64)]
    U=[]
    for b in B:
        rows=coeff_to_map(b,S,d)
        C=[value(rows,phi[gi[1<<j]]) for j in range(6)]
        assert all(app(C,g[w])==value(rows,phi[w]) for w in range(64))
        U.append(C)
    for z in range(1,16):
        assert len({app(C,t) for t in range(64)
                    for C in [[app([U[i][j] for i in range(4)],z) for j in range(6)]]})==64
    return U

def finite_recurrence(exe,low):
    expected={**{i:(6,4,15,{15:1},1) for i in (0,2,4,5,7,8)},
              **{i:(8,4,15,{15:1},1) for i in (1,3,6)},
              **{i:(12,22,0,{},0) for i in (9,10,11)},
              12:(12,24,366925,{1:13,13:28224},0),
              **{i:(15,24,38656,{1:12740,2:504,3:5092,7:1026,14:167,15:6,22:1},7) for i in (14,16)},
              19:(14,29,0,{},0)}
    alltypes=list(cases());assert len(alltypes)==20
    count=0
    for i,ps in enumerate(alltypes):
        if i not in expected:continue
        A,a,phi,S,d=setup(ps)
        ed,em,et,eh,ec=expected[i];assert (d,len(S))==(ed,em)
        piv=[]
        for w in range(1,64):
            if rank([phi[x] for x in piv]+[phi[w]])>len(piv):piv.append(w)
        assert len(piv)==d
        data=[f"{d} {len(S)}"," ".join(map(str,piv))]
        for s in S:
            rs=[(s>>(d*j))&((1<<d)-1) for j in range(6)]
            data.append(" ".join(str(value(rs,w)) for w in phi))
        out=subprocess.check_output([exe],input="\n".join(data)+"\n",text=True)
        lines=out.splitlines()
        total=int(lines[0].split("total permutation maps=")[1].split()[0])
        hist=dict(tuple(map(int,z.split(":"))) for z in lines[1].split())
        assert (total,hist)==(et,eh),(i,total,hist)
        num=0
        for line in lines[2:]:
            if not line.startswith("possible R "):continue
            maps=list(map(int,line.split()[-1].strip(",").split(",")))
            for W in subspaces4(maps):
                U=candidate_U(W,phi,S,d)
                assert quotient_hit(U,transpose(A),low)==1024
                num+=1
        assert num==ec
        count+=num
        print("PASS recurrence",i,[hex(p) for p in ps],total,hist,"candidate four-spaces",num,flush=True)
    assert count==23
    for i in (13,15):
        A,a,phi,S,d=setup(alltypes[i])
        seen=set()
        for w in range(1,64):
            if w in seen:continue
            O=orbit(a,w);seen.update(O)
            p,s,dd=local_setup(a,O)
            assert (len(O),dd,len(s),len(set(p)))==(7,3,10,7)
        assert len(seen)==63
    A,a,phi,S,d=setup(alltypes[18]);O=orbit(a,4);p,s,dd=local_setup(a,O)
    assert (len(O),rank(O),dd,len(s))==(12,4,4,11)
    print("PASS mixed Jordan local rank obstruction and semisimple cubic orbit nullities")

# GF(8) and scalar-head Plucker certificate.
def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1;a<<=1
        if a&8:a^=11
    return c
inv=[0]+[next(b for b in range(8) if mul(a,b)==1) for a in range(1,8)]
def pluck(P,Q,l1,l2):
    D=0
    for a in range(8):
        for b in range(1,8):
            x=app(P,a)^app(Q,b)
            z=((l1&a).bit_count()^(l2&b).bit_count()^(mul(mul(a,inv[b]),x)>>2))&1
            D|=z<<(a+8*b)
    out=0;i=0
    for j in range(6):
        for k in range(j+1,6):
            m=63^(1<<j)^(1<<k);s=m;v=0
            while True:
                v^=D>>s&1
                if not s:break
                s=(s-1)&m
            out|=v<<i;i+=1
    return out

def pr(v):
    rows=[0]*6;i=0
    for j in range(6):
        for k in range(j+1,6):
            if v>>i&1:rows[j]|=1<<k;rows[k]|=1<<j
            i+=1
    return rank(rows)

def scalar_cubic(low):
    zero=[0]*3;pb=[];qb=[];lb=[]
    for j in range(9):
        X=[0]*3;X[j//3]=1<<(j%3);pb.append(pluck(X,zero,0,0));qb.append(pluck(zero,X,0,0))
    for j in range(3):lb.append(pluck(zero,zero,1<<j,0))
    assert pb==[2240,1920,3520,1036,2072,1564,144,268,216]
    assert qb==[1,2,33,33,3,35,2,33,3]
    assert lb==[32,2,1]
    assert [pluck(zero,zero,0,1<<j) for j in range(3)]==[0,0,0]
    Qvalues={app(qb,b)^app(lb,l) for b in range(512) for l in range(8)}
    assert Qvalues=={0,1,2,3,32,33,34,35}
    cnt=Counter();passP=[]
    for p in range(512):
        P=[(p>>(3*j))&7 for j in range(3)]
        if rank(P)!=3:continue
        ds=Counter(pr(app(pb,p)^q) for q in Qvalues);cnt.update(ds)
        if ds[2]:
            assert all(app(P,x)==mul(P[0],x) for x in range(8))
            passP.append(p)
    assert cnt=={4:1176,6:112,2:49,0:7} and len(passP)==7
    A=[mul(2,1<<j) for j in range(3)]+[mul(2,1<<j)<<3 for j in range(3)]
    I=[1<<j for j in range(6)]
    A2=[mul(4,1<<j) for j in range(3)]+[mul(4,1<<j)<<3 for j in range(3)]
    ct=0
    for d in range(1,8):
        for e in range(8):
            if any(mul(x,x)^mul(e,x)^d==0 for x in range(8)):continue
            ct+=1
            C=[1<<(j+3) for j in range(3)]+[mul(d,1<<j)|(mul(e,1<<j)<<3) for j in range(3)]
            assert quotient_hit([I,A,A2,C],A,low)==1024
    assert ct==28
    print("PASS scalar cubic Plucker table",dict(cnt),"and 28 residual quotient codes")

if __name__=="__main__":
    low=rank4_low();assert len(low)==7576
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/"rec")
        cpp=Path(__file__).with_name("au6-binary-recurrence-agent89.cpp")
        subprocess.check_call(["g++","-O3","-mavx2",str(cpp),"-o",exe])
        finite_recurrence(exe,low)
    scalar_cubic(low)
    print("PASS: all nonquadratic binary head types covered (quadratic scalar via AUQuadratic89.lean)")
