#!/usr/bin/env python3
"""Exact W5 shared-anchor + cycle-patch density dual replay. Stdlib only."""
import base64,collections,functools,gzip,itertools,json,struct,sys
from fractions import Fraction
Z=(0,0,0,0)
T=((1,0,0,0),(0,1,0,0),(0,0,1,0),Z,(0,0,0,1),(2,2,1,-2))
REL=(2,2,1,-2,-2,-1)
N=("N",); ONE=("one",)
add=lambda a,b:tuple(x+y for x,y in zip(a,b))
sub=lambda a,b:tuple(x-y for x,y in zip(a,b))
neg=lambda a:tuple(-x for x in a)
def lin(w,cs):
    return tuple(sum(w[j]*cs[j][i] for j in range(4)) for i in range(4))
def v4(w):
    assert len(w)==4 and all(type(x)==int for x in w)
    return tuple(w)
PERMS=[]
for p in itertools.permutations(range(6)):
    if tuple(REL[i] for i in p) not in (REL,tuple(-v for v in REL)):continue
    B=T[p[3]]
    cs=tuple(sub(T[p[i]],B) for i in (0,1,2,4))
    assert all(lin(T[i],cs)==sub(T[p[i]],B) for i in range(6))
    PERMS.append((p,B,cs))
assert len(PERMS)==8
def m(i):
    assert 0<=i<8
    return ("m",0 if i in (0,1,3,4) else 1 if i<6 else 2)
def flags(i):
    assert 0<=i<8
    if i<6:
        t=T[i];d={(0,Z):1,(1,neg(t)):1}
        for s in T:
            if s!=t:d[1,neg(s)]=0;d[0,sub(s,t)]=0
    elif i==6:
        d={(0,Z):1};d.update({(1,neg(t)):0 for t in T})
    else:
        d={(1,Z):1};d.update({(0,t):0 for t in T})
    return d
EF=tuple(flags(i) for i in range(8))
def shiftflags(f,v):return {(s,add(x,v)):b for (s,x),b in f.items()}
def bad(f,g,w):return any(f.get((s,add(x,w)),b)!=b for (s,x),b in g.items())
@functools.lru_cache(None)
def key(i,j,w):
    if i==j and w==Z:return m(i)
    if bad(EF[i],EF[j],w):return None
    opts=[]
    for refl in (False,True):
        if refl:
            a,b=(i if i<6 else 13-i),(j if j<6 else 13-j)
            v=add(neg(w),sub(T[j] if j<6 else Z,T[i] if i<6 else Z))
        else:a,b,v=i,j,w
        for p,B,cs in PERMS:
            c,d=(p[a] if a<6 else a),(p[b] if b<6 else b)
            u=add(lin(v,cs),sub(neg(B) if b==7 else Z,neg(B) if a==7 else Z))
            opts.extend(((c,d,u),(d,c,neg(u))))
    return ("p",)+min(opts)
def clean(d):return {k:v for k,v in d.items() if v}
def accum(d,e,s=1):
    for k,v in e.items():d[k]+=s*v
    return d
def events(z):
    assert 0<=z<6
    return (None,(z,Z),(6,Z),(7,neg(T[z])))+tuple(e for i in range(6) if i!=z for e in ((i,Z),(i,sub(T[i],T[z]))))
AE=tuple(events(z) for z in range(6))
AF=tuple(({(0,Z):0,(1,neg(T[z])):0},)+tuple(shiftflags(EF[i],w) for i,w in AE[z][1:]) for z in range(6))
def am(z,a):
    assert 0<=z<6 and 0<=a<14
    return {m(z):1,ONE:-1} if a==0 else {m(AE[z][a][0]):1}
@functools.lru_cache(None)
def ap(z,a,y,b,w):
    assert 0<=z<6 and 0<=y<6 and 0<=a<14 and 0<=b<14
    if a and b:
        i,v=AE[z][a];j,u=AE[y][b]
        k=key(i,j,add(w,sub(u,v)))
        return {k:1} if k else {}
    d=collections.Counter()
    if not a and b:
        accum(d,am(y,b))
        for aa in range(1,14):accum(d,ap(z,aa,y,b,w),-1)
    elif a and not b:
        accum(d,am(z,a))
        for bb in range(1,14):accum(d,ap(z,a,y,bb,w),-1)
    else:
        d[N]=1
        for aa in range(1,14):accum(d,am(z,aa),-1)
        for bb in range(1,14):accum(d,am(y,bb),-1)
        for aa,bb in itertools.product(range(1,14),repeat=2):accum(d,ap(z,aa,y,bb,w))
    return clean(d)
def sevent(side,s):
    assert side in (0,1) and 0<=s<7
    return (s if s<6 or side==0 else 7,T[s] if side==1 and s<6 else Z)
SF=tuple(tuple(shiftflags(EF[i],v) for i,v in (sevent(side,s) for s in range(7)))+({(side,Z):0},) for side in range(2))
@functools.lru_cache(None)
def sp(side,s,side2,t,w):
    assert side in (0,1) and side2 in (0,1) and 0<=s<8 and 0<=t<8
    if s<7 and t<7:
        i,v=sevent(side,s);j,u=sevent(side2,t)
        k=key(i,j,add(w,sub(u,v)))
        return {k:1} if k else {}
    d=collections.Counter()
    if s==7 and t<7:
        d[m(t)]=1
        for ss in range(7):accum(d,sp(side,ss,side2,t,w),-1)
    elif s<7 and t==7:
        d[m(s)]=1
        for tt in range(7):accum(d,sp(side,s,side2,tt,w),-1)
    else:
        d[N]=1
        for ss in range(7):d[m(ss)]-=2
        for ss,tt in itertools.product(range(7),repeat=2):accum(d,sp(side,ss,side2,tt,w))
    return clean(d)
def mask(b,n,nonempty=True):
    assert type(b)==int and (0<b if nonempty else 0<=b) and b<(1<<n)
    return tuple(i for i in range(n) if b>>i&1)
def beta(z,bm,w):
    d=collections.Counter();B=mask(bm,14)
    for a in B:accum(d,am(z,a))
    for a,b in itertools.product(B,repeat=2):accum(d,ap(z,a,z,b,w),-1)
    return clean(d)
def union_row(f,K,v,u,bm,cm,dm):
    B,C=mask(bm,K),mask(cm,K);D=set(mask(dm,K,False))
    d=collections.Counter()
    for a,b in itertools.product(B,C):accum(d,f(0,a,1,b,v))
    for t in range(K):
        if t in D:
            for a in B:accum(d,f(0,a,2,t,u),-1)
        else:
            for b in C:accum(d,f(1,b,2,t,sub(u,v)),-1)
    return clean(d)
def legal_patterns(nodes):
    n=len(nodes);pairs=tuple(itertools.combinations(range(n),2));compat={}
    for i,j in pairs:
        s,v=nodes[i];t,u=nodes[j];w=sub(u,v)
        compat[i,j]=tuple(sum(1<<b for b in range(8) if not bad(SF[s][a],SF[t][b],w)) for a in range(8))
    def visit(a,dom):
        i=len(a)
        if i==n:yield tuple(a);return
        for s in range(8):
            if not dom[i]>>s&1:continue
            ds=dom[:]
            for j in range(i+1,n):
                ds[j]&=compat[i,j][s]
                if not ds[j]:break
            else:yield from visit(a+[s],ds)
    return pairs,visit([],[255]*n)
def row(meta,raw):
    typ,*args=meta;d=collections.Counter();b=0;eq=False
    if typ=="one":
        assert not args;return {ONE:1},1,True
    if typ=="size":
        assert not args;return {N:1,("m",0):-8,("m",1):-4,("m",2):-2,ONE:1},0,True
    if typ=="pair":
        z,a,y,b,w,iszero=args;w=v4(w)
        assert not iszero # this certificate uses only genuine nonnegativity rows
        return {k:-v for k,v in ap(z,a,y,b,w).items()},0,False
    if typ=="beta":
        z,bm,u,v=args;u,v=v4(u),v4(v)
        accum(d,beta(z,bm,add(u,v)));accum(d,beta(z,bm,u),-1);accum(d,beta(z,bm,v),-1)
    elif typ=="union":
        z,y,k,v,u,bm,cm,dm=args;v,u=v4(v),v4(u);anchors=(z,y,k)
        d=union_row(lambda i,a,j,b,w:ap(anchors[i],a,anchors[j],b,w),14,v,u,bm,cm,dm)
    elif typ=="sideunion":
        v,u,bm,cm,dm=args;v,u=v4(v),v4(u)
        d=union_row(lambda i,a,j,b,w:sp(0,a,0,b,w),8,v,u,bm,cm,dm)
    elif typ=="patchraw":
        nodes,fmt,off,sz,mn=args
        nodes=tuple((s,v4(v)) for s,v in nodes)
        assert len(nodes)==5 and len(set(nodes))==5 and all(s in (0,1) for s,v in nodes)
        assert fmt in ("b","h","i") and type(off)==int and type(sz)==int and type(mn)==int
        assert 0<=off<=off+sz<=len(raw)
        pairs,patterns=legal_patterns(nodes);n=64*len(pairs)
        assert sz==struct.calcsize("<"+fmt*n)
        c=struct.unpack("<"+fmt*n,raw[off:off+sz])
        minimum=None;count=0
        for word in patterns:
            v=sum(c[64*j+8*word[a]+word[b]] for j,(a,b) in enumerate(pairs))
            minimum=v if minimum is None else min(minimum,v);count+=1
        assert minimum==mn and count>0,(minimum,mn)
        d[N]=mn
        for j,(a,b) in enumerate(pairs):
            s,v=nodes[a];t,u=nodes[b];w=sub(u,v)
            for x,y in itertools.product(range(8),repeat=2):
                k=c[64*j+8*x+y]
                if k:accum(d,sp(s,x,t,y,w),-k)
    else:raise ValueError(typ)
    return clean(d),0,False
def verify(encoded):
    x=gzip.decompress(base64.b64decode(encoded));n=struct.unpack("<I",x[:4])[0]
    cert=json.loads(x[4:4+n]);raw=x[4+n:];D=cert["scale"]
    assert type(D)==int and D>0
    C=collections.Counter();R=0;types=collections.Counter()
    for w,meta in cert["rows"]:
        assert type(w)==int
        d,b,eq=row(meta,raw)
        assert eq or w<=0
        accum(C,d,w);R+=w*b;types[meta[0]]+=1
    # Weighted combination gives C >= R*delta. Every canonical count <= N.
    residual=collections.Counter({k:-v for k,v in C.items()});residual[N]+=D
    loss=sum(max(0,-v) for v in residual.values())
    # ONE, both matched marginal classes >= delta.
    extra=sum(max(0,residual[k]) for k in (ONE,("m",0),("m",1)))
    bound=Fraction(R+extra,D+loss)
    assert bound==Fraction(cert["num"],cert["den"])
    assert bound>=76
    print("EXACT PASS",sum(types.values()),"rows",dict(types),"N/delta >=",bound,
          "negative residual bound",loss,"scale",D)
    return bound
if __name__=="__main__":
    with open(sys.argv[1],"r",encoding="ascii") as f:verify(f.read())
