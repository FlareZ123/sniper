#!/usr/bin/env python3
"""Complete GF16 k8 assignment reduction for the special-point/plane cover.
Usage: python ModelII16HalfUnrestricted30.py data.bin
"""
from ModelII16Directions30 import q,M,sq,inv,T,profile,parity,direction_counts
from ModelII16SuperHalfSpatial30 import pts,plns
B,R,ww=profile(0x5569,7);B=set(B)
DIR,plane=direction_counts(R,ww,parity(R,ww))
W={(a,b):w for a,row in ww.items() for b,w in enumerate(row) if w}
H={(x,sq[x],z) for x in range(q) for z in range(q) if not T[z]}
P={(x,y,z) for x in range(q) for y in range(q) for z in range(q) if (x,y) not in B and (x,y,z) not in H}
planes={(A,D,C) for (A,D),L in plane.items() for C in L}
assert len(P)==len(planes)==3840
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
    assert (n,ny,sum(map(len,es)))==(7976,832,10568) and keys==sorted(keys)
    assert set((a,b) for a,b,c in keys)==set(W) and set((a,c) for a,b,c in keys)==set(DIR)
    # Compressed augmented row span: one baseline w-subset plus offset swaps.
    basis={}
    for i,(a,b,c) in enumerate(keys):
        w=W[a,b];vs=vb[i];x=(1<<bc[a,b])|(1<<dc[a,c])
        for v in vs[:w]:x^=v
        add(basis,(x<<ny)|(1<<i))
        if len(vs)>w:
            for v in vs[1:]:add(basis,(v^vs[0])<<ny)
    assert (len(basis),sum(k>=ny for k in basis))==(3920,3514)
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
    assert len(eq)==426
    print("426 assignment parity constraints",flush=True)
    return keys,es,eq

def patterns(keys,eq):
    ny=len(keys);col=[sum(((v>>i)&1)<<j for j,(v,c) in enumerate(eq)) for i in range(ny)]
    target=sum(c<<j for j,(v,c) in enumerate(eq));by=defaultdict(list)
    for i,(a,b,c) in enumerate(keys):by[a,b].append(i)
    D=[]
    for a,w in sorted(set((a,w) for (a,b),w in W.items())):
        bs=sorted(b for aa,b in by if aa==a and W[a,b]==w);opts=[]
        def rec(k,used,l,s):
            if k==len(bs):opts.append((s,tuple(l)));return
            for i in by[a,bs[k]]:
                c=keys[i][2]
                if not(used>>c&1):rec(k+1,used|(1<<c),l+[i],s^col[i])
        rec(0,0,[],0);D.append(opts)
    assert propagate(D,target)
    assert [len(d) for d in D]==[2,4,720,4,720,4,720,4,720,24,8,4,720,4,720,4,720,4,720,4,720,4,720,4,720,4,720,2]
    for i,d in enumerate(D):
        bys=defaultdict(list)
        for x,l in d:bys[x].append(l)
        # Equal syndrome choices fix identical odd assignments. Store mask and multiplicity.
        opts=[]
        for x,ls in bys.items():
            os={sum(1<<i for i in l if W[keys[i][:2]]%2) for l in ls};assert len(os)==1
            opts.append((x,(next(iter(os)),len(ls))))
        D[i]=opts
    assert [len(d) for d in D]==[2,4,1,4,1,4,1,4,1,1,8,4,1,4,1,4,1,4,1,4,1,4,1,4,1,4,1,2]
    nodes=0;count=0;assignments=0;pat=set()
    def dfs(D):
        nonlocal nodes,count,assignments
        nodes+=1
        if not propagate(D,target):return
        if all(len(d)==1 for d in D):
            x=target;mult=1;od=0
            for d in D:
                s,(o,m)=d[0];x^=s;mult*=m;od|=o
            assert not x and od.bit_count()==72;count+=1;assignments+=mult;pat.add(od);return
        i=min((i for i in range(len(D)) if len(D[i])>1),key=lambda i:len(D[i]))
        for opt in D[i]:
            d=D.copy();d[i]=[opt];dfs(d)
    dfs(D)
    assert (nodes,count,len(pat),assignments)==(3543,1408,1408,655848989427974464100892672000000000000)
    print("1408 odd patterns in 3543 nodes",flush=True)
    return pat

def orbits(keys,pat):
    yn={k:i for i,k in enumerate(keys)}
    Bdual={(a,b) for a in range(q) for b in range(q) if (a,b) not in plane}
    gens=[]
    def fp(x,s):
        for _ in range(s):x=sq[x]
        return x
    def base(k,g,t,s,L):
        a,b,c=k
        a,b,c=(q if a==q else fp(a,s),fp(b,s),fp(c,s))
        if a==q:return q,M[g][b]^t,M[inv[sq[g]]][c]^sq[L]
        aa=M[g][a]
        return aa,M[sq[g]][b]^sq[t]^M[aa][t],M[inv[g]][c]^L^M[aa][sq[L]]
    def dual(k):
        a,b,c=k
        if a==0:return q,c,b
        if a==q:return 0,c,b
        return inv[a],M[c][inv[a]],M[b][inv[a]]
    # The affine and semilinear maps, possibly after point-plane duality,
    # are used only if they restore the normalized base and direction tables.
    for d in (0,1):
        BB=Bdual if d else B
        for s in range(4):
            for g in range(1,16):
                for t in range(16):
                    if {(M[g][fp(x,s)]^t,M[sq[g]][fp(y,s)]^sq[t]) for x,y in BB}!=B:continue
                    for L in range(16):
                        maps={k:base(dual(k) if d else k,g,t,s,L) for k in keys}
                        if set(maps.values())!=set(keys) or not all(W[k[:2]]==W[v[:2]] for k,v in maps.items()):continue
                        gens.append({yn[k]:1<<yn[v] for k,v in maps.items() if W[k[:2]]%2})
    assert len(gens)==32
    def apply(p,g):
        s=0
        while p:
            x=p&-p;p^=x;s|=g[x.bit_length()-1]
        return s
    U=set(pat);reps=[];hist=Counter()
    while U:
        x=min(U);O={x};Q=[x]
        for p in Q:
            for g in gens:
                v=apply(p,g);assert v in pat
                if v not in O:O.add(v);Q.append(v)
        U-=O;reps.append(x);hist[len(O)]+=1
    assert len(reps)==134 and hist==Counter({8:70,16:50,4:10,2:4})
    print('134 equivalence classes',dict(sorted(hist.items())),flush=True)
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
    print('PASS: half-size assignment reduction',flush=True)
