#!/usr/bin/env python3
"""Construct common-full-row paths and test the k=4 dichotomy."""
from itertools import combinations
import random
from split_kernel_agent34 import Flow, check_hypotheses, split_adjacency, indices

def common_full_path(rows,m,k,A=None):
    assert k>=2 and k%2==0
    check_hypotheses(rows,m,k); h=k//2
    if A is None:A=max(rows,key=int.bit_count)
    assert A in rows and A.bit_count()==max(r.bit_count() for r in rows)
    full=[j for j,r in enumerate(rows) if (r&~A).bit_count()==h]
    if not full:return None
    B=rows[full[0]]&A
    if any((rows[j]&A)!=B for j in full):return None
    if any(not any((r&~A)&(rows[j]&~A)==0 for j in full) for r in rows if (r&~A).bit_count()<h):return None
    if len(full)<2*B.bit_count()+1:return None
    J=list(indices(((1<<m)-1)^B))
    assert all((r&~B).bit_count()<=h for r in rows)
    c=len(rows);s=m+c;t=s+1;f=Flow(t+1)
    for i in J:f.add(s,i,2)
    records=[]
    for j,r in enumerate(rows):
        f.add(m+j,t,1)
        for i in J:
            if r>>i&1:records.append((i,m+j,f.add(i,m+j,1)))
    assert f.maxflow(s,t)==2*len(J)
    nbrs={i:[] for i in J};used=set()
    for i,j,e in records:
        if e[1]==0:nbrs[i].append(j);used.add(j)
    parts=[[x[0],i,x[1]] for i,x in nbrs.items()]
    parts.extend([m+j] for j in range(c) if m+j not in used)
    ports={m+j for j in full}
    for b in indices(B):
        eligible=[j for j,p in enumerate(parts) if p[0] in ports or p[-1] in ports]
        assert len(eligible)>=2
        i,j=eligible[:2];p,q=parts[i],parts[j]
        if p[-1] not in ports:p=p[::-1]
        if q[0] not in ports:q=q[::-1]
        assert p[-1] in ports and q[0] in ports
        ports.remove(p[-1]);ports.remove(q[0])
        parts=[r for l,r in enumerate(parts) if l not in (i,j)]+[p+[b]+q]
    ans=[v for p in parts for v in p];adj=split_adjacency(rows,m)
    assert sorted(ans)==list(range(m+c))
    assert all(adj[v]>>w&1 for v,w in zip(ans,ans[1:]))
    return ans

def pair_family_class(P):
    P=set(P)
    if not P:return ('cover',0)
    seen={next(iter(P))};pending=list(seen)
    while pending:
        x=pending.pop()
        for y in P-seen:
            if not x&y:seen.add(y);pending.append(y)
    if seen==P and len(P)>1:return ('connected',None)
    for x in P:
        if all(x&y for y in P):return ('cover',x)
    S=0
    for x in P:S|=x
    assert S.bit_count()<=4
    return ('support',S)

def check_k4_core(rows,m):
    check_hypotheses(rows,m,4);c=len(rows)
    assert all(rows) and 2*c<3*m
    A=max(rows,key=int.bit_count);R=A.bit_count();q=m-R
    P=[r&~A for r in rows if (r&~A).bit_count()==2]
    typ,S=pair_family_class(P)
    if typ=='cover':
        r=(A|S).bit_count();assert 4*(m-r)<=c-1
        assert m<=10
    elif typ=='support':
        d=S.bit_count();assert c>=4*q-2*d+1
        assert m<=10
    else:
        B=next(r&A for r in rows if (r&~A).bit_count()==2)
        assert all(r&A==B for r in rows if (r&~A).bit_count()==2)
        if len(P)>=2*B.bit_count()+1:return common_full_path(rows,m,4,A)
        assert 4*q<=c-1+len(P)
        assert m<=9
    return None

def selftest():
    n=0;counts={}
    for q in range(2,7):
        edges=[(1<<a)|(1<<b) for a,b in combinations(range(q),2)]
        for mask in range(1<<len(edges)):
            fam=[edges[j] for j in indices(mask)]
            typ,S=pair_family_class(fam);counts[typ]=counts.get(typ,0)+1
            if typ=='cover':assert all(x&S for x in fam) and S.bit_count()<=2
            elif typ=='support':assert all(x&~S==0 for x in fam) and S.bit_count()<=4
            n+=1
    rng=random.Random(344199);p=0;dense=0
    for k in (2,4,6,8):
        h=k//2
        for R in range(h,k+2):
            for q in range(2*h,2*h+4):
                A=(1<<R)-1;B=(1<<(R-h))-1;m=R+q
                P=[sum(1<<i for i in T) for T in combinations(range(R,m),h)]
                rows=[A]*k+[B|x for x in P for _ in range(max(1,k//max(1,len(P)*h//q)+1))]
                for rep in range(12):
                    rr=rows[:]
                    for _ in range(12):
                        r=rng.randrange(1<<m)
                        if r.bit_count()<=R and all((r^x).bit_count()<=k for x in rr):rr.append(r)
                    rng.shuffle(rr)
                    assert common_full_path(rr,m,k,A) is not None
                    p+=1
                    if k==4 and all(rr) and 2*len(rr)<3*m:
                        check_k4_core(rr,m);dense+=1
    for _ in range(5000):
        m=rng.randrange(4,12);c=rng.randrange(5,18)
        A=(1<<rng.randrange(2,min(m,5)+1))-1
        choices=[r for r in range(1,1<<m) if r.bit_count()<=A.bit_count() and (r^A).bit_count()<=4]
        rr=[A]
        for _ in range(c-1):
            choices=[r for r in choices if (r^rr[-1]).bit_count()<=4]
            rr.append(rng.choice(choices))
        if min(sum(r>>i&1 for r in rr) for i in range(m))>=4 and 2*c<3*m:
            check_k4_core(rr,m);dense+=1
    print('PASS pair-families',n,counts,'constructed paths',p,'dense k4 cores',dense)

if __name__=='__main__':selftest()
