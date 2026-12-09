#!/usr/bin/env python3
"""Complete unrestricted GF16 k12 exclusion, data generator and orbit sieve.
Run: python3 ModelII16Unrestricted30.py data.bin
Then compile and run ModelII16Fourier30.cpp and ModelII16Fixed30.cpp (see proof).
Shared modules provide the forced direction table and exact binary elimination.
"""
from ModelII16SuperHalfSpatial30 import q,M,sq,inv,T,K,B,W,DIR,P,planes,mass,pts,plns
from ModelII16ShearParity30 import add,propagate
from collections import defaultdict,Counter
import struct,sys

def data():
    pp={p:i for i,p in enumerate(sorted(P))};qq={p:len(pp)+i for i,p in enumerate(sorted(planes))}
    BD=sorted(W);DD=sorted(DIR)
    bc={p:i+len(pp)+len(qq) for i,p in enumerate(BD)}
    dc={p:i+len(pp)+len(qq)+len(BD) for i,p in enumerate(DD)}
    n=len(pp)+len(qq)+len(BD)+len(DD);keys=[];es=[];vb=[]
    first=min(b for a,b in W if a==0)
    for a,b in BD:
        w=W[a,b]
        for aa,c in DD:
            if a!=aa or DIR[a,c]!=w:continue
            cand=[]
            for e in range(q):
                L=a,b,c,e;p=pts(L);Q=plns(L)
                if p<=P and Q<=planes:cand.append((e,sum(1<<pp[x] for x in p)|sum(1<<qq[x] for x in Q)))
            if a==0 and b==first:cand=cand[:1]
            if len(cand)<w:continue
            keys.append((a,b,c));es.append([e for e,v in cand]);vb.append([v for e,v in cand])
    ny=len(keys)
    assert (n,ny,sum(map(len,es)))==(7820,620,8004) and keys==sorted(keys)
    assert set((a,b) for a,b,c in keys)==set(W) and set((a,c) for a,b,c in keys)==set(DIR)
    # Compressed augmented row span: one baseline w-subset plus offset swaps.
    basis={}
    for i,(a,b,c) in enumerate(keys):
        w=W[a,b];vs=vb[i];x=(1<<bc[a,b])|(1<<dc[a,c])
        for v in vs[:w]:x^=v
        add(basis,(x<<ny)|(1<<i))
        if len(vs)>w:
            for v in vs[1:]:add(basis,(v^vs[0])<<ny)
    assert (len(basis),sum(k>=ny for k in basis))==(3553,3328)
    x=((1<<n)-1)<<ny
    while x>>ny:
        k=x.bit_length()-1;assert k in basis;x^=basis[k]
    low={k:v for k,v in basis.items() if k<ny};eq=[]
    for j in range(ny):
        if j in low:continue
        y=1<<j
        for k,v in sorted(low.items()):
            if (v&y).bit_count()%2:y^=1<<k
        assert all((v&y).bit_count()%2==0 for v in low.values())
        eq.append((y,(x&y).bit_count()%2))
    assert len(eq)==395
    print('7820 columns, 620 assignment keys, 8004 individual lines; 395 exact binary constraints',flush=True)
    return keys,es,eq

def patterns(keys,eq):
    ny=len(keys);col=[sum(((v>>i)&1)<<j for j,(v,c) in enumerate(eq)) for i in range(ny)]
    target=sum(c<<j for j,(v,c) in enumerate(eq));by=defaultdict(list)
    for i,(a,b,c) in enumerate(keys):by[a,b].append(i)
    D=[]
    for a in range(q+1):
        bs=sorted(b for aa,b in by if aa==a);opts=[]
        def rec(k,used,l,s):
            if k==len(bs):opts.append((s,tuple(l)));return
            for i in by[a,bs[k]]:
                c=keys[i][2]
                if not(used>>c&1):rec(k+1,used|(1<<c),l+[i],s^col[i])
        rec(0,0,[],0);D.append(opts)
    assert propagate(D,target)
    for i,d in enumerate(D):
        bys=defaultdict(list)
        for x,l in d:bys[x].append(l)
        # Equal syndrome choices fix identical odd assignments. Store mask and multiplicity.
        opts=[]
        for x,ls in bys.items():
            os={sum(1<<i for i in l if W[keys[i][:2]]%2) for l in ls};assert len(os)==1
            opts.append((x,(next(iter(os)),len(ls))))
        D[i]=opts
    assert [len(d) for d in D]==[24,288,24,24,24,24,288,288,24,24,24,24,24,24,24,24,24]
    nodes=0;count=0;assignments=0;pat=set()
    def dfs(D):
        nonlocal nodes,count,assignments
        nodes+=1
        if not propagate(D,target):return
        if all(len(d)==1 for d in D):
            x=target;mult=1;od=0
            for d in D:
                s,(o,m)=d[0];x^=s;mult*=m;od|=o
            assert not x and od.bit_count()==80;count+=1;assignments+=mult;pat.add(od);return
        i=min((i for i in range(len(D)) if len(D[i])>1),key=lambda i:len(D[i]))
        for opt in D[i]:
            d=D.copy();d[i]=[opt];dfs(d)
    dfs(D)
    assert (nodes,count,len(pat),assignments)==(183721,155648,155648,45474552301818671529984)
    print('155648 complete odd assignment patterns, 183721 branching nodes',flush=True)
    return pat

def orbits(keys,pat):
    yn={y:i for i,y in enumerate(keys)};oddkeys={y for y in keys if W[y[:2]]%2};assert len(oddkeys)==416
    gens=[]
    def addgen(f):
        maps={y:f(*y) for y in keys}
        assert set(maps.values())==set(keys)
        assert all(W[y[:2]]==W[z[:2]] for y,z in maps.items())
        gens.append({yn[y]:1<<yn[maps[y]] for y in oddkeys})
    for A in sorted(K-{0}):addgen(lambda a,b,c,A=A:(a,b,c^(sq[A] if a==q else A^M[a][sq[A]])))
    for t in sorted(K-{0}):addgen(lambda a,b,c,t=t:(a,b^(t if a==q else sq[t]^M[a][t]),c))
    for g in sorted(K-{0,1}):
        t=M[2][1^g];assert {(M[g][x]^t,M[sq[g]][y]^sq[t]) for x,y in B}==B
        addgen(lambda a,b,c,g=g,t=t:(q,M[g][b]^t,M[inv[sq[g]]][c]) if a==q else(M[g][a],M[sq[g]][b]^sq[t]^M[M[g][a]][t],M[inv[g]][c]))
    assert {(sq[x],sq[y]) for x,y in B}==B
    addgen(lambda a,b,c:(q if a==q else sq[a],sq[b],sq[c]))
    # Dual points are the primal active nonvertical planes. Translate by (2,4)
    # and shear z by 2x+4y to return to the normalized projection/directions.
    Bdual={p for p,v in mass.items() if not v};assert {(x^2,y^sq[2]) for x,y in Bdual}==B
    def dual(a,b,c):
        if a==0:a,b,c=q,c,b
        elif a==q:a,b,c=0,c,b
        else:a,b,c=inv[a],M[c][inv[a]],M[b][inv[a]]
        return (q,b^2,c^sq[2]) if a==q else(a,b^sq[2]^M[a][2],c^2^M[a][sq[2]])
    addgen(dual)
    def apply(p,perm):
        s=0
        while p:
            v=p&-p;p^=v;s|=perm[v.bit_length()-1]
        return s
    U=set(pat);reps=[];hist=Counter()
    while U:
        x=min(U);O={x};Q=[x]
        for p in Q:
            for perm in gens:
                z=apply(p,perm);assert z in pat
                if z not in O:O.add(z);Q.append(z)
        U-=O;reps.append(x);hist[len(O)]+=1
    assert len(reps)==1820 and hist==Counter({96:1451,48:318,24:41,12:6,4:2,16:1,8:1})
    print('1820 inequivalent patterns; orbit size census',dict(sorted(hist.items())),flush=True)
    return reps

if __name__=='__main__':
    keys,es,eq=data();reps=orbits(keys,patterns(keys,eq))
    with open(sys.argv[1],'wb') as f:
        f.write(struct.pack('<II',len(keys),len(reps)))
        for (a,b,c),E in zip(keys,es):
            w=W[a,b];tr=T[E[0]] if w==1 else 0
            if w==1:assert all(T[e]==tr for e in E)
            f.write(bytes((a,b,c,w,tr)));f.write(struct.pack('<H',sum(1<<e for e in E)))
        for x in reps:f.write(bytes((x>>i)&1 for i in range(len(keys))))
    print('PASS: complete assignment/orbit data',flush=True)
