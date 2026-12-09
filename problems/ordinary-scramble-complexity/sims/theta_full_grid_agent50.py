#!/usr/bin/env python3
"""Bounded full-grid compression for arbitrary positive links of clique theta.

Each branch is a list of supports of successive bipartite links. Capacities
are only used to verify sum_i max_j w_ij < r <= h; links can have any support.
The script tests the new compression against the full grid and direct deletion.
Requires theta_matching_agent50.py in the same directory for reference code.
"""
import argparse
import random
from theta_matching_agent50 import INF, subsets, prod, mincover, solve_implication, brute_oracle, gen as gen_matching


def local(branch,D,R):
    n=len(branch)
    c=[mincover(e,D,R) for e in branch]
    L=[INF]
    for v in c: L.append(min(L[-1],v))
    Q=[INF]*(n+1)
    for i in range(n-1,-1,-1): Q[i]=min(c[i],Q[i+1])
    e=[mincover(branch[i]+branch[i+1],D,R) for i in range(n-1)]
    s=[min(c[i],L[i]+Q[i+1]) for i in range(n)]
    g=[min(e[i],L[i]+Q[i+1],L[i+1]+Q[i+2]) for i in range(n-1)]
    if n==1: assert s==c
    return s,g,L[1:],Q[:-1],c,e,L,Q


def verify_local(branch,D,R,lc):
    s,g,L,Q,*_=lc
    n=len(branch)
    pair=[[mincover(branch[a]+branch[b],D,R) for b in range(n)] for a in range(n)]
    s2=[min(pair[a][b] for a in range(u+1) for b in range(u,n)) for u in range(n)]
    g2=[min(pair[a][b] for a in range(u+1) for b in range(u+1,n)) for u in range(n-1)]
    assert s==s2 and g==g2,(branch,D,s,g,s2,g2)


def reps(branch,locs):
    """Return representatives and original edges witnessing guard costs."""
    n=len(branch)
    if n<=2: return list(range(n)),list(range(n-1))
    # Interior link cover sizes/adjacent-pair cover sizes are independent of D.
    c=locs[0][4];e=locs[0][5]
    def key(i):
        if i==0: return ('first',)
        if i==n-1: return ('last',)
        return tuple(v for lc in locs for v in (lc[6][i],lc[6][i+1],lc[7][i],lc[7][i+1]))
    def compress(a,b):
        if a>b:return [],[]
        m=min(c[a:b+1]);l=next(i for i in range(a,b+1) if c[i]==m);r=max(i for i in range(a,b+1) if c[i]==m)
        x,y=compress(a,l-1);z,w=compress(r+1,b)
        if x: y=y+[l-1]
        if z: w=[r]+w
        if l==r:return x+[l]+z,y+w
        hard=max(range(l,r),key=lambda j:e[j])
        return x+[l,r]+z,y+[hard]+w
    out=[];edges=[];i=0
    while i<n:
        j=i
        while j+1<n and key(j+1)==key(i):j+=1
        v,g=compress(i,j)
        if out:edges.append(i-1)
        out+=v;edges+=g;i=j+1
    assert len(edges)==len(out)-1
    for p,q,g in zip(out,out[1:],edges):
        assert p<=g<q
        for lc in locs:
            assert all(lc[1][x]<=lc[1][g] for x in range(p,q)),(p,q,g,lc[1])
            # Original vertices on either side of the chosen edge map to a
            # representative with no larger stationary cost and same units.
            for i in range(p,q+1):
                k=p if i<=g else q
                assert lc[0][k]<=lc[0][i] and lc[2][k]==lc[2][i] and lc[3][k]==lc[3][i],(p,q,g,i,k,lc)
    return out,edges


def solve(A,B,branches,h,compressed,verify=False):
    R=A|B
    if len(R)<h:return False,0,0
    if max(len(A),len(B))>=h:return True,0,0
    ds=[D for D in subsets(R) if len(D)<h]
    locs=[[local(br,D,R) for br in branches] for D in ds]
    if verify:
        for D,row in zip(ds,locs):
            for br,lc in zip(branches,row):verify_local(br,D,R,lc)
    lists=[reps(br,[row[i] for row in locs]) if compressed else (list(range(len(br))),list(range(len(br)-1))) for i,br in enumerate(branches)]
    shape=[len(v) for v,_ in lists]
    xs=list(prod([range(n) for n in shape]))
    down=set();pos=set();neg=set()
    for D,row in zip(ds,locs):
        if D>=R:return False,len(xs),sum(shape)
        budget=h-1-len(D)
        for x in xs:
            u=[lists[i][0][x[i]] for i in range(len(x))]
            if D>=A:
                if sum(row[i][3][u[i]] for i in range(len(x)))<=budget:neg.add(x)
            elif D>=B:
                if sum(row[i][2][u[i]] for i in range(len(x)))<=budget:pos.add(x)
            else:
                ss=[row[i][0][u[i]] for i in range(len(x))];tot=sum(ss)
                for i,n in enumerate(shape):
                    if x[i]+1<n and tot-ss[i]+row[i][1][lists[i][1][x[i]]]<=budget:down.add((x,i))
    return solve_implication(shape,down,pos,neg),len(xs),sum(shape)


def gen(rng,widths,lengths,sa,sb):
    counter=0
    def bag(n):
        nonlocal counter
        S=tuple(range(counter,counter+n));counter+=n;return S
    A=bag(sa);B=bag(sb);bags=[A,B];branches=[]
    for d,l in zip(widths,lengths):
        path=[A]
        for _ in range(l-1):
            z=bag(rng.randint(1,d+1));path.append(z);bags.append(z)
        path.append(B);br=[]
        for i in range(l):
            es=[(u,v) for u in path[i] for v in path[i+1]];n=rng.randint(1,min(d,len(es)))
            br.append(tuple(rng.sample(es,n)))
        branches.append(br)
    return frozenset(A),frozenset(B),branches,bags


def plant(rng,widths,lengths):
    # Global distinct ports in both anchors and at every internal bag.
    a=0
    def bag(n):
        nonlocal a
        s=tuple(range(a,a+n));a+=n;return s
    A=bag(sum(widths));B=bag(sum(widths));bags=[A,B];branches=[];off=0
    for d,l in zip(widths,lengths):
        left=A[off:off+d];br=[]
        for i in range(l-1):
            v=bag(2*d);bags.append(v);br.append(tuple(zip(left,v[:d])));left=v[d:]
        br.append(tuple(zip(left,B[off:off+d])));branches.append(br);off+=d
    return frozenset(A),frozenset(B),branches,bags


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=50854);ap.add_argument('--trials',type=int,default=100);args=ap.parse_args()
    rng=random.Random(args.seed);yes=0;brute=0;compressed=0;full=0;reduced=0;long=0
    for k in range(args.trials):
        b=rng.choice([2,2,3]);widths=[rng.choice([1,1,2,2,3]) for _ in range(b)]
        lengths=[rng.randint(2,7) for _ in range(b)]
        if k%4==0:lengths[rng.randrange(b)]=1
        if k%5==0:lengths[rng.randrange(b)]=rng.randint(10,30);long+=1
        h=sum(widths)+rng.choice([1,1,2]);md=max(widths)
        sa=rng.randint(md,min(h-1,md+2));sb=rng.randint(md,min(h-1,md+2))
        if k%10==0:
            # Keep positive instances within practical enumeration limits.
            widths=[1,1,1] if k%20==0 else [1,2]
            lengths=[rng.randint(2,7) for _ in widths];h=sum(widths)+1
            A,B,branches,bags=plant(rng,widths,lengths)
        elif k%10==1:
            A,B,branches,bags=gen_matching(rng,widths,lengths,sa,sb)
        else:
            A,B,branches,bags=gen(rng,widths,lengths,sa,sb)
        p,n,s=solve(A,B,branches,h,True);q,m,t=solve(A,B,branches,h,False,verify=k<15)
        assert p==q,(k,widths,lengths,h,A,B,branches,p,q)
        if sum(map(len,bags))<=20 and h<=5:
            z=brute_oracle(A,B,branches,bags,h);assert z==p,(k,widths,lengths,h,z,p);brute+=1
        yes+=p;compressed+=n<m;full+=m;reduced+=n
    print(dict(seed=args.seed,trials=args.trials,YES=yes,NO=args.trials-yes,brute_deletion=brute,nontrivial_compression=compressed,full_states=full,reduced_states=reduced,long=long))

if __name__=='__main__':main()
