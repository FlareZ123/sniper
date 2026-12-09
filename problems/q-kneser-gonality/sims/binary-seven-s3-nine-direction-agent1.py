#!/usr/bin/env python3
"""Exact rectangular high-profile and nine-direction coupled projected cover obstruction."""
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

def ix(a,b,s):return 2*((a-1)*3+(b-1))+s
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
vs=list(range(9))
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

# Exact constant-dual rectangular orbit census.
def extensions(key):
    B=[0]*12;rhs=[0]*12
    for x,l in enumerate(key,1):
        row=sum(l<<(4*j) for j in range(3) if x>>j&1);c=1
        while row:
            j=row.bit_length()-1
            if not B[j]:B[j]=row;rhs[j]=c;break
            row^=B[j];c^=rhs[j]
        if not row and c:return []
    free=[j for j in range(12) if not B[j]];out=[]
    for bits in range(1<<len(free)):
        x=sum(1<<j for i,j in enumerate(free) if bits>>i&1)
        for j in range(12):
            if B[j] and ((B[j]&x).bit_count()&1)!=rhs[j]:x^=1<<j
        out.append(x)
    return out
valid={};ct=Counter()
for key,ls in space.items():
    ex=extensions(key)
    if not ex:continue
    assert all(all((l&v).bit_count()&1 for l,v in zip(key,vals[m])) for m in ex)
    ct[len(ex)]+=len(ls)
    for a,b,c in ls:
        for aa,bb in permutations((a,b,c),2):
            for sa,sb in product(range(2),repeat=2):
                k=(aa^(sa*p),bb^(sb*p));assert k not in valid;valid[k]=ex
assert ct=={32:23184,64:392} and len(valid)==565824

def act(m,img,z):
    out=0
    for j in range(3):
        x=img.index(1<<j);v=ev(m,x);av=img[v&7]^((8|z) if v&8 else 0);out|=av<<(4*j)
    return out
constant=[]
while valid:
    a,b=min(valid);ex=valid[(a,b)]
    orbit={(act(a,img,z),act(b,img,z)) for img in G for z in range(8)}
    assert len(orbit)==1344 and orbit<=valid.keys()
    constant.append((a,b,ex))
    for k in orbit:del valid[k]
assert len(constant)==421 and Counter(len(ex) for a,b,ex in constant)=={32:414,64:7}
print('421 constant-dual ordered rectangular code orbits')

# Joint parameter symmetry; all cross-grid positions are allowed.
transforms=[]
for r in permutations((1,2,3)):
    for c in permutations((1,2,3)):
        for swap in range(2):
            pp=[(r[a-1],c[b-1]) if not swap else (r[b-1],c[a-1]) for a in range(1,4) for b in range(1,4)]
            for s0,s1 in product(range(4),repeat=2):
                perm=[ix(u,v,s^((s0&a).bit_count()&1)^((s1&b).bit_count()&1)) for a in range(1,4) for b in range(1,4) for u,v in [pp[(a-1)*3+b-1]] for s in range(2)]
                transforms.append(perm)
assert len(transforms)==1152
pairs=set(product(reps,repeat=2));seen=set();orbits=[]
for pair in sorted(pairs):
    if pair in seen:continue
    o={(tuple(pair[0][i] for i in perm),tuple(pair[1][i] for i in perm)) for perm in transforms}
    assert o<=pairs;seen|=o;orbits.append(pair)
assert seen==pairs and len(orbits)==59
D=tuple(3 if a==b and s==0 else 0 for a in range(1,4) for b in range(1,4) for s in range(2))
const_stab=[perm for perm in transforms if tuple(D[i] for i in perm)==D]
assert len(const_stab)==48
seen=set();const_orbits=[]
for h in sorted(reps):
    if h in seen:continue
    o={tuple(h[i] for i in perm) for perm in const_stab};assert o<=set(reps)
    seen|=o;const_orbits.append(h)
assert seen==set(reps) and len(const_orbits)==15

# Relative alignment: G_j and the other layer have both T-lifts nonsingular.
def forced(v):return bool(v&32) or not(v&6) or not(v&24)
def align(P,Q,E,F):
    B=[0]*16;rk=0
    for v in range(1,32):
        if not forced(v):continue
        l,mu=ann[P[v]],ann[Q[v]];assert l and mu
        rk+=add(B,outer[l][mu])
    if rk==16:return
    for ea in E:
        PA=[ann[x^ea] for x in P];assert all(PA)
        for fa in F:
            QA=[ann[x^fa] for x in Q];assert all(QA)
            A=B[:];r=rk
            for l,m in zip(PA,QA):
                r+=add(A,outer[l][m])
                if r==16:break
            if r==16:continue
            for L in nullspace(A):
                if L in invertible:yield P+[x^ea for x in P],Q+[x^fa for x in Q],L

def options(P,Q,L,h,d):
    return [opts(P[s|(a<<1)|(b<<3)],Q[s|(a<<1)|(b<<3)],L,h[ix(a,b,s)],d[ix(a,b,s)]) for a in range(1,4) for b in range(1,4) for s in range(2)]

# Affine constraints on actual B_v from simultaneous Schur nonsingularity.
RB=1<<96;VM=RB-1
def linadd(B,x):
    while x&VM:
        j=(x&VM).bit_length()-1
        if not B[j]:B[j]=x;return 1
        x^=B[j]
    return -1 if x&RB else 0
def reduce(B,x):
    t=x&VM
    while t:
        j=t.bit_length()-1
        if B[j]:x^=B[j]
        t=x&((1<<j)-1)
    return x
def eqrow(v,l,w):
    e=outer[l][w];return sum(e<<(16*j) for j in range(6) if v>>j&1)
def base_B(P,Q,L):
    B=[0]*96
    for v in range(1,64):
        if not forced(v):continue
        l,mu=ann[P[v]],ann[Q[v]];w=mat_eval(L,mu);assert l and mu and not((l&w).bit_count()&1)
        if linadd(B,eqrow(v,l,w)|RB)<0:return None
    return B

def colspace(rows):
    S={0}
    for j in range(96):
        c=sum(((r>>j)&1)<<i for i,r in enumerate(rows))
        if c not in S:S|={a^c for a in S}
    return S

def coupled_options(P,Q,L,h,d,v,B):
    S=span(basis([mat_eval(L,x) for x in annih(Q)]));D0=span(basis(annih(P)))
    n=1+d;m=1+h;assert len(S)==1<<n and len(D0)==1<<m
    e=sum(((S[1<<i]&D0[1<<j]).bit_count()&1)<<(m*i+j) for i in range(n) for j in range(m))
    rr=[reduce(B,eqrow(v,D0[1<<j],S[1<<i])) for i in range(n) for j in range(m)]
    offset=sum(bool(r&RB)<<j for j,r in enumerate(rr));rows=[r&VM for r in rr]
    out=[]
    def induced(A,x):
        a=0
        for i in range(n):
            if x>>i&1:a^=(A>>(m*i))&((1<<m)-1)
        return a
    for a in sorted(colspace(rows)):
        A=a^offset;Ap=A^e;aa=[induced(A,x) for x in range(1<<n)];bb=[induced(Ap,x) for x in range(1<<n)]
        l=[x for x in range(1,1<<n) if aa[x]==0];r=[x for x in range(1,1<<n) if bb[x]==0]
        mx=h+max((len(l)+1).bit_length()-1,(len(r)+1).bit_length()-1)
        w=[0]*30
        for x in l:w[S[x]-1]+=1<<h
        for x in r:w[S[x]-1]+=1<<h
        for j in range(1,1<<m):
            if all(not (j&x).bit_count()&1 for x in aa):w[14+D0[j]]+=1<<d
            if all(not (j&x).bit_count()&1 for x in bb):w[14+D0[j]]+=1<<d
        if max(w)<=8:out.append((tuple(w),mx,a))
    return rows,out

def coupled_prop(rows,dom):
    B=[0]*96
    while True:
        change=False
        for i,rs in enumerate(rows):
            rr=[reduce(B,r) for r in rs];c=sum(bool(r&RB)<<j for j,r in enumerate(rr));S=colspace([r&VM for r in rr])
            new=[o for o in dom[i] if o[2]^c in S]
            if not new:return False
            change|=len(new)!=len(dom[i]);dom[i]=new
            a0=new[0][2];dif={o[2]^a0 for o in new}
            # Enumerating every functional on the at-most-nine-dimensional local A
            # space is exact; those annihilating the option differences are forced.
            for lam in range(1,1<<len(rs)):
                if any((lam&d).bit_count()&1 for d in dif):continue
                eq=0
                for j,r in enumerate(rs):
                    if lam>>j&1:eq^=r
                if (lam&a0).bit_count()&1:eq^=RB
                result=linadd(B,eq)
                if result<0:return False
                change|=result>0
        if any(not a for a in dom):return False
        lo=[tuple(map(min,zip(*(w for w,m,a in o)))) for o in dom];hi=[tuple(map(max,zip(*(w for w,m,a in o)))) for o in dom]
        L=tuple(map(sum,zip(*lo)));H=tuple(map(sum,zip(*hi)))
        if max(L)>8 or min(H)<8:return False
        r=[min(m for w,m,a in o) for o in dom];new=[]
        for i,o in enumerate(dom):
            low=[8-H[j]+hi[i][j] for j in range(30)];high=[8-L[j]+lo[i][j] for j in range(30)]
            cap=min([7]+[7-r[j] for j in adj[i]])
            new.append([(w,m,a) for w,m,a in o if m<=cap and all(low[j]<=w[j]<=high[j] for j in range(30))])
        change|=any(len(a)!=len(b) for a,b in zip(dom,new));dom=new
        if not change:return True

count=Counter()
for h,d in orbits:
    P=span([p]+reps[h][0]);Q=span([p]+reps[d][0]);E=ext_reps(reps[h][1],P);F=reps[d][1]
    for PP,QQ,L in align(P,Q,E,F):
        count['nonconstant alignments']+=1
        if not prop(options(PP,QQ,L,h,d)):count['cover rejection']+=1;continue
        B=base_B(PP,QQ,L);assert B is not None
        data=[coupled_options(PP[v],QQ[v],L,h[i],d[i],v,B) for i,v in enumerate(s|(a<<1)|(b<<3) for a in range(1,4) for b in range(1,4) for s in range(2))]
        assert not coupled_prop([rs for rs,o in data],[o for rs,o in data]),(h,d,L)
        count['coupled rejection']+=1
assert count=={'nonconstant alignments':146,'cover rejection':78,'coupled rejection':68}
print('Nonconstant dual:',dict(count))
ct=0
for h in const_orbits:
    P=span([p]+reps[h][0]);E=ext_reps(reps[h][1],P)
    for a,b,F in constant:
        Q=span([p,a,b,a,b])
        for PP,QQ,L in align(P,Q,E,F):
            ct+=1;assert not prop(options(PP,QQ,L,h,D))
assert ct==96
print('All 96 constant-dual alignments rejected by the independent cover.')
