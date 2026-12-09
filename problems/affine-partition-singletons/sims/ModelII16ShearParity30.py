#!/usr/bin/env python3
"""Complete w=6 single-shear obstruction by exact assignment-parity splitting.
Usage: python ModelII16ShearParity30.py /path/to/ExactCover30 [workers]
The shared base module supplies the proven unique direction/profile table.
"""
from ModelII16SuperHalfSpatial30 import q,M,sq,T,W,DIR,P,planes,pts,plns
from collections import defaultdict,Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import subprocess,sys,tempfile

def matrix():
    # Same exact quotient as ModelII16SingleShear30, retaining assignment keys.
    G=(0,1);C={0:0,1:6};assert not T[6]
    def gp(p,t):
        x,y,z=p;return x^t,y^sq[t],z^M[sq[t]][x]^M[t][y]^C[t]
    def gl(l,t):
        a,b,c,e=l
        if a==q:
            bb=b^t;cc=c^t;ee=e^M[sq[t]][b]^C[t]^M[cc][sq[t]]
        else:
            bb=b^sq[t]^M[a][t];cc=c^sq[t]^M[t][a];ee=e^M[t][b]^C[t]^M[cc][t]
        return a,bb,cc,ee
    def gn(p,t):
        A,D,Z=p;AA=A^sq[t];DD=D^t
        return AA,DD,Z^C[t]^M[AA][t]^M[DD][sq[t]]
    rp={p:min(gp(p,t) for t in G) for p in P}
    rq={p:min(gn(p,t) for t in G) for p in planes}
    assert set(rp.values())<=P and set(rq.values())<=planes
    pp={p:i for i,p in enumerate(sorted(set(rp.values())))}
    qq={p:i+len(pp) for i,p in enumerate(sorted(set(rq.values())))}
    def brep(a,b):return min(gl((a,b,0,0),t)[:2] for t in G)
    def drep(a,c):return min((a,gl((a,0,c,0),t)[2]) for t in G)
    BD=sorted({brep(a,b) for a,b in W});DD=sorted({drep(a,c) for a,c in DIR})
    bc={p:i+len(pp)+len(qq) for i,p in enumerate(BD)}
    dc={p:i+len(pp)+len(qq)+len(BD) for i,p in enumerate(DD)}
    rows=[];keys=[]
    for a,b in BD:
        w=W[a,b];BO={gl((a,b,0,0),t)[:2] for t in G}
        assert all(W[B0]==w for B0 in BO)
        found={}
        for c in range(q):
            if DIR.get((a,c),0)!=w:continue
            es=list(range(q))
            if a==0 and b==min(x for aa,x in W if aa==0):
                es=[min(e for e in es if pts((a,b,c,e))<=P)]
            cand=[];seen=set()
            for e in es:
                O=tuple(sorted({gl((a,b,c,e),t) for t in G}))
                if O in seen:continue
                seen.add(O)
                if any(len({l[2] for l in O if l[:2]==B0})!=1 for B0 in BO):continue
                if any(W.get(l[:2],0)!=w or DIR.get((l[0],l[2]),0)!=w for l in O):continue
                nr=len(O)//len(BO)
                if nr>w:continue
                p=[v for l in O for v in pts(l)];Q=[v for l in O for v in plns(l)]
                if len(set(p))!=len(p) or not all(v in P for v in p) or len(set(Q))!=len(Q) or not all(v in planes for v in Q):continue
                p0={pp[rp[v]] for v in p};Q0={qq[rq[v]] for v in Q}
                assert len(p0)*2==len(p) and len(Q0)*2==len(Q)
                cand.append((nr,sum(1<<j for j in p0|Q0),O))
            def rec(i,left,mask,ls):
                if not left:
                    cols=[]
                    while mask:
                        z=mask&-mask;mask^=z;cols.append(z.bit_length()-1)
                    found[tuple(sorted(ls))]=cols+[bc[a,b],dc[drep(a,c)]];return
                for j in range(i,len(cand)):
                    nr,bits,O=cand[j]
                    if nr<=left and not(bits&mask):rec(j+1,left-nr,mask|bits,ls+O)
            rec(0,w,0,())
        for ls,row in sorted(found.items()):rows.append(row);keys.append(min(ls)[:3])
    n=len(pp)+len(qq)+len(BD)+len(DD)
    assert (len(pp),len(qq),len(BD),len(DD))==(1888,1888,72,72)
    assert n==3920 and len(rows)==52884 and sum(map(len,rows))==4535720
    return n,rows,keys

def add(B,x):
    while x:
        k=x.bit_length()-1
        if k in B:x^=B[k]
        else:B[k]=x;return

def remainder(B,x):
    while x:
        k=x.bit_length()-1
        if k in B:x^=B[k]
        else:return x
    return x

def assignment_constraints(n,rows,keys):
    ys=sorted(set(keys));yn={y:i for i,y in enumerate(ys)};ny=len(ys);assert ny==288
    B={}
    for row,y in zip(rows,keys):add(B,(sum(1<<j for j in row)<<ny)|(1<<yn[y]))
    assert len(B)==1729 and sum(k>=ny for k in B)==1626
    x=((1<<n)-1)<<ny
    while x>>ny:
        k=x.bit_length()-1;assert k in B;x^=B[k]
    low={k:v for k,v in B.items() if k<ny};assert len(low)==103
    eq=[]
    for j in range(ny):
        if j in low:continue
        y=1<<j
        for k,v in sorted(low.items()):
            if (v&y).bit_count()%2:y^=1<<k
        assert all((v&y).bit_count()%2==0 for v in low.values())
        eq.append((y,(x&y).bit_count()%2))
    assert len(eq)==185
    return ys,yn,eq

def local_domains(ys,eq):
    ny=len(ys);col=[sum(((v>>i)&1)<<j for j,(v,c) in enumerate(eq)) for i in range(ny)]
    target=sum(c<<j for j,(v,c) in enumerate(eq));by=defaultdict(list)
    for i,(a,b,c) in enumerate(ys):by[a,b].append(i)
    def dc(i):
        a,b,c=ys[i];d=1 if a==q else 1^a;return min(c,c^d)
    domains=[]
    for a in range(q+1):
        bs=sorted(b for aa,b in by if aa==a);opts=[]
        def rec(k,used,l,s):
            if k==len(bs):opts.append((s,tuple(l)));return
            for i in by[a,bs[k]]:
                c=dc(i)
                if c not in used:rec(k+1,used|{c},l+[i],s^col[i])
        rec(0,set(),[],0);domains.append(opts)
    assert [len(d) for d in domains]==[8,2,64,64,64,64,768,768,64,64,64,64,64,64,64,64,8]
    return domains,target

def span(ds):
    B={};s=ds[0][0]
    for x,l in ds[1:]:add(B,x^s)
    return s,B

def propagate(D,target):
    # Any XOR choice from other domains lies in the sum of their affine spans.
    # This is only a necessary filter; exhaustive branching tests exact XOR.
    while True:
        sp=[span(d) for d in D];base=target
        for s,B in sp:base^=s
        allB={}
        for s,B in sp:
            for x in B.values():add(allB,x)
        if remainder(allB,base):return False
        change=False
        for i,d in enumerate(D):
            if len(d)==1:continue
            B={}
            for j,(s,A) in enumerate(sp):
                if i!=j:
                    for x in A.values():add(B,x)
            t=base^sp[i][0];new=[(x,l) for x,l in d if not remainder(B,t^x)]
            if not new:return False
            if len(new)!=len(d):D[i]=new;change=True
        if not change:return True

def patterns(D,target,ys):
    assert propagate(D,target)
    assert [len(d) for d in D]==[4,2,32,32,32,32,16,16,32,32,32,32,32,32,32,32,4]
    for i,d in enumerate(D):
        by=defaultdict(list)
        for x,l in d:by[x].append(l)
        D[i]=[(x,tuple(ls)) for x,ls in by.items()]
    assert [len(d) for d in D]==[4,2,4,4,4,4,8,8,4,4,4,4,4,4,4,4,4]
    out=[];nodes=0;assignments=0;odd=set()
    def dfs(D):
        nonlocal nodes,assignments
        nodes+=1
        if not propagate(D,target):return
        if all(len(d)==1 for d in D):
            x=target;mult=1;od=[];allowed=set()
            for d in D:
                x^=d[0][0];ls=d[0][1];mult*=len(ls)
                os={tuple(i for i in l if W[ys[i][:2]]%2) for l in ls};assert len(os)==1
                od.extend(next(iter(os)));allowed.update(i for l in ls for i in l)
            assert not x;assignments+=mult;odd.add(tuple(od));out.append(allowed);return
        i=min((i for i in range(len(D)) if len(D[i])>1),key=lambda i:len(D[i]))
        for opt in D[i]:
            d=D.copy();d[i]=[opt];dfs(d)
    dfs(D)
    assert (nodes,len(out),len(odd),assignments)==(171,64,64,17592186044416)
    print('assignment rank 185; 64 exact syndrome/odd-assignment patterns; 171 branching nodes',flush=True)
    return out

EXPECTED=[396,428,424,382,340,359,366,332,5213,5042,5122,5055,4549,5102,4955,5021,381,380,389,382,304,377,341,340,5142,5077,5015,5065,4971,5045,5021,4513,1068,1094,1104,1113,2570,1073,1094,2718,333,335,336,323,418,340,349,389,1127,1129,1094,1063,2558,1086,1073,2585,319,336,333,336,410,344,340,405]
if __name__=='__main__':
    solver=str(Path(sys.argv[1]).resolve());workers=int(sys.argv[2]) if len(sys.argv)>2 else 1
    n,rows,keys=matrix();ys,yn,eq=assignment_constraints(n,rows,keys)
    D,target=local_domains(ys,eq);pats=patterns(D,target,ys);ri=[yn[y] for y in keys]
    with tempfile.TemporaryDirectory() as d:
        def run(item):
            i,allowed=item;sub=[r for r,y in zip(rows,ri) if y in allowed];fn=Path(d)/f'{i:02}.txt'
            with fn.open('w') as f:
                print(n,len(sub),file=f)
                for r in sub:print(len(r),*r,file=f)
            res=subprocess.run([solver,str(fn)],capture_output=True,text=True)
            assert res.returncode==20 and res.stdout.split()[:3]==['UNSAT','nodes',str(EXPECTED[i])],(i,res.returncode,res.stdout,res.stderr)
            print('case',i,'rows',len(sub),'UNSAT nodes',EXPECTED[i],flush=True);return EXPECTED[i]
        with ThreadPoolExecutor(max_workers=workers) as pool:total=sum(pool.map(run,enumerate(pats)))
    assert total==115024
    print('PASS: all 64 restricted matrices UNSAT, total',total,'nodes')
