#!/usr/bin/env python3
"""Exact rectangular high-profile and six-direction projected cover obstruction."""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product

# 4x3 matrices have 3 four-bit columns. Fix p as the standard injection.
p=1|(2<<4)|(4<<8)
def ev(m,x):
    return ((m&15) if x&1 else 0)^((m>>4&15) if x&2 else 0)^((m>>8&15) if x&4 else 0)
def span(bases):
    S=[0]
    for b in bases:S += [x^b for x in S]
    return S
def basis(S):
    b=[];s={0}
    for x in S:
        if x not in s:b.append(x);s|={x^y for y in s}
    assert s==set(S)
    return b
M=range(4096)
vals=[tuple(ev(m,x) for x in range(1,8)) for m in M]
full=[0 not in v for v in vals]
cosets=[m for m in M if m<(m^p) and full[m] and full[m^p]]
cs=set(cosets);assert len(cs)==752
space=defaultdict(list)
ann3={}
for a,b,c in combinations(range(1,16),3):
    if a^b^c==0:continue
    l=next(l for l in range(1,16) if not ((l&a).bit_count()&1 or (l&b).bit_count()&1 or (l&c).bit_count()&1))
    for x in permutations((a,b,c)):ann3[x]=l
for a,b in combinations(cosets,2):
    c=min(a^b,a^b^p)
    if c not in cs or c<=b:continue
    key=tuple(ann3[vals[p][x],vals[a][x],vals[b][x]] for x in range(7))
    space[key].append((a,b,c))
assert sum(map(len,space.values()))==30304 and len(space)==29653
keys=[];paircount=0
for key,ls in space.items():
    if len(ls)<2:continue
    ps=[(a,b) for a,b in combinations(ls,2) if not(set(a)&set(b))]
    if not ps:continue
    ext=[m for m in M if all((l&v).bit_count()&1 for l,v in zip(key,vals[m]))]
    if not ext:continue
    keys.append((key,ls,ps,ext));paircount+=len(ps)
assert len(keys)==paircount==196 and all(len(x[3])==64 for x in keys)
reps={};counts=Counter();ranks=[(sum(x==0 for x in v)+1).bit_length()-1 for v in vals]
for key,ls,ps,ext in keys:
    for a,b in ps:
        for a,b in [(a,b),(b,a)]:
            for aa in permutations(a):
                for bb in permutations(b):
                    for sa in range(4):
                        A=(aa[0]^((sa&1)*p),aa[1]^((sa>>1)*p));A=A+(A[0]^A[1],)
                        for sb in range(4):
                            B=(bb[0]^((sb&1)*p),bb[1]^((sb>>1)*p));B=B+(B[0]^B[1],)
                            h=tuple(ranks[a^b^(s*p)] for a in A for b in B for s in range(2))
                            assert (h.count(2),h.count(1),h.count(0))==(3,12,3)
                            assert sum(i%2 for i,x in enumerate(h) if x==2)%2==0
                            reps.setdefault(h,([A[0],A[1],B[0],B[1]],ext))
                            counts[h]+=1
assert len(reps)==168 and set(counts.values())=={1344}
# The p-stabilizer has size 168*8. Check trivial stabilizer of every representative.
G=[]
for col in product(range(1,8),repeat=3):
    img=[((col[0] if x&1 else 0)^(col[1] if x&2 else 0)^(col[2] if x&4 else 0)) for x in range(8)]
    if len(set(img))==8:G.append(img)
assert len(G)==168
for h,(bases,ext) in reps.items():
    stab=0
    for img in G:
        for z in range(8):
            ok=True
            for m in bases:
                for j in range(3):
                    v=(m>>(4*j))&15
                    av=img[v&7]^((8|z) if v&8 else 0)
                    if av!=ev(m,img[1<<j]):ok=False;break
                if not ok:break
            stab+=ok
    assert stab==1
print('168 exact high profiles, each a full orbit under the normalized stabilizer')

# A missing grid row: 6 directions (mask 63). Two-sided profiles coincide outside.
mask=63
def ix(a,b,s):return 2*((a-1)*3+(b-1))+s
hs=list(reps)
absent=[i for i in range(18) if not(mask>>(i//2)&1)]
ds=defaultdict(list)
for h in hs:ds[tuple(h[i] for i in absent)].append(h)
pairs={(h,d) for h in hs for d in ds[tuple(h[i] for i in absent)]}
assert len(pairs)==1248
transforms=[]
for r in permutations((1,2,3)):
    for c in permutations((1,2,3)):
        for swap in range(2):
            pp=[(r[a-1],c[b-1]) if not swap else (r[b-1],c[a-1]) for a in range(1,4) for b in range(1,4)]
            out=sum(1<<((u-1)*3+v-1) for i,(u,v) in enumerate(pp) if mask>>i&1)
            if out!=mask:continue
            for s0,s1 in product(range(4),repeat=2):
                perm=[ix(u,v,s^((s0&a).bit_count()&1)^((s1&b).bit_count()&1)) for a in range(1,4) for b in range(1,4) for u,v in [pp[(a-1)*3+b-1]] for s in range(2)]
                transforms.append(perm)
assert len(transforms)==192
seen=set();orb=[]
for pair in sorted(pairs):
    if pair in seen:continue
    o={(tuple(pair[0][i] for i in perm),tuple(pair[1][i] for i in perm)) for perm in transforms}
    assert o<=pairs
    seen|=o;orb.append((pair,len(o)))
assert seen==pairs and len(orb)==22

def rank4(mat):
    b=[0]*4;r=0
    for j in range(4):
        x=(mat>>(4*j))&15
        while x:
            k=x.bit_length()-1
            if b[k]:x^=b[k]
            else:b[k]=x;r+=1;break
    return r
invertible={m for m in range(1<<16) if rank4(m)==4}
assert len(invertible)==20160
def annih(m):return [l for l in range(16) if all(not ((l&((m>>(4*j))&15)).bit_count()&1) for j in range(3))]
ann=[(s[1] if len(s)==2 else 0) for m in M for s in [annih(m)]]
outer=[[sum(l<<(4*j) for j in range(4) if mu>>j&1) for mu in range(16)] for l in range(16)]
def add(B,x):
    while x:
        j=x.bit_length()-1
        if B[j]:x^=B[j]
        else:B[j]=x;return 1
    return 0
def nullspace(B):
    bs=[]
    for i in range(16):
        if B[i]:continue
        x=1<<i
        for j in range(i+1,16):
            if B[j] and (B[j]&x).bit_count()&1:x|=1<<j
        bs.append(x)
    return span(bs)
def ext_reps(ext,S):
    seen=set();ret=[]
    for e in ext:
        if e in seen:continue
        seen|={e^s for s in S};ret.append(e)
    assert len(seen)==64 and len(ret)==2
    return ret

def mat_eval(M,x):
    return ((M&15) if x&1 else 0)^((M>>4&15) if x&2 else 0)^((M>>8&15) if x&4 else 0)^((M>>12&15) if x&8 else 0)
def opts(P,Q,L,h,d):
    S=span(basis([mat_eval(L,x) for x in annih(Q)]))
    D=span(basis(annih(P)))
    assert len(S)==1<<(1+d) and len(D)==1<<(1+h)
    n=1+d;m=1+h
    e=sum(((S[1<<i]&D[1<<j]).bit_count()&1)<<(m*i+j) for i in range(n) for j in range(m))
    def induced(A,x):
        a=0
        for i in range(n):
            if x>>i&1:a^=(A>>(m*i))&((1<<m)-1)
        return a
    out=[]
    for A in range(1<<(n*m)):
        Ap=A^e
        if A>Ap:continue # exchange T lifts
        aa=[induced(A,x) for x in range(1<<n)];bb=[induced(Ap,x) for x in range(1<<n)]
        l=[x for x in range(1,1<<n) if aa[x]==0];r=[x for x in range(1,1<<n) if bb[x]==0]
        mx=h+max((len(l)+1).bit_length()-1,(len(r)+1).bit_length()-1)
        w=[0]*30
        for x in l:w[S[x]-1]+=1<<h
        for x in r:w[S[x]-1]+=1<<h
        for j in range(1,1<<m):
            if all(not (j&x).bit_count()&1 for x in aa):w[14+D[j]]+=1<<d
            if all(not (j&x).bit_count()&1 for x in bb):w[14+D[j]]+=1<<d
        if max(w)<=8:out.append((tuple(w),mx))
    return list(set(out))
vs=[i for i in range(9) if mask>>i&1]
cells=[i for i in vs for s in range(2)]
adj=[[j for j,y in enumerate(cells) if i!=j and (x//3==y//3 or x%3==y%3)] for i,x in enumerate(cells)]
def prop(dom):
    while True:
        if any(not a for a in dom):return False
        lo=[tuple(map(min,zip(*(w for w,m in a)))) for a in dom]
        hi=[tuple(map(max,zip(*(w for w,m in a)))) for a in dom]
        L=tuple(map(sum,zip(*lo)));H=tuple(map(sum,zip(*hi)))
        if max(L)>8 or min(H)<8:return False
        r=[min(m for w,m in a) for a in dom]
        new=[]
        for i,a in enumerate(dom):
            low=[8-H[j]+hi[i][j] for j in range(30)]
            high=[8-L[j]+lo[i][j] for j in range(30)]
            cap=min([7]+[7-r[j] for j in adj[i]])
            new.append([(w,m) for w,m in a if m<=cap and all(low[j]<=w[j]<=high[j] for j in range(30))])
        if all(len(x)==len(y) for x,y in zip(dom,new)):return True
        dom=new
ext_pairs=alignments=0
for (h,d),weight in orb:
    P=span([p]+reps[h][0]);Q=span([p]+reps[d][0])
    E=ext_reps(reps[h][1],P);F=reps[d][1]
    B=[0]*16;rk=0
    for v in range(1,32):
        a=(v>>1)&3;b=v>>3
        forced=(not a or not b) or (not(mask>>((a-1)*3+b-1)&1) and h[ix(a,b,v&1)]==0)
        if forced:
            assert ann[P[v]] and ann[Q[v]]
            rk+=add(B,outer[ann[P[v]]][ann[Q[v]]])
    if rk==16:continue
    for ea in E:
        PA=[ann[x^ea] for x in P];assert all(PA)
        for fa in F:
            QA=[ann[x^fa] for x in Q];assert all(QA)
            A=B[:];r=rk
            for l,m in zip(PA,QA):
                r+=add(A,outer[l][m])
                if r==16:break
            if r==16:continue
            good=[L for L in nullspace(A) if L in invertible]
            if not good:continue
            ext_pairs+=1;alignments+=len(good)
            for L in good:
                assert all(not ((l&mat_eval(L,m)).bit_count()&1) for l,m in zip(PA,QA))
                options=[]
                for i in vs:
                    a=i//3+1;b=i%3+1
                    for s in range(2):
                        v=s|(a<<1)|(b<<3);k=2*i+s
                        options.append(opts(P[v],Q[v],L,h[k],d[k]))
                assert not prop(options), (h,d,ea,fa,L)
assert (ext_pairs,alignments)==(36,202)
print('1248 compatible pairs -> 22 orbits -> 36 extension pairs -> 202 alignments')
print('All 202 fail the simultaneous projected kernel cover by exact propagation.')
