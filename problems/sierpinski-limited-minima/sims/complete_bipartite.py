#!/usr/bin/env python3
"""Construct sharp witnesses for all generalized Sierpinski complete bipartite bases."""
from itertools import product
from collections import defaultdict

def formula(a,b,k,n):
    assert 2<=a<=b and n>=1 and k>=1
    m=a+b
    if n==1:
        if k<a:return m-2*k
        if k<b:return b-k+1
        return 2
    if k<a:
        d=b-k;D=k*(b-a);z=m*(m-2*k)+(D+d-1)//d
    elif k<b:
        d=b-k
        if (a,b,k)==(2,3,2):return 11 if n==2 else 53*5**(n-3)
        z=m*(d+1)+max(0,b-a*d)
    elif k==b:
        if a==b==2:return 6*4**(n-2) if n<=3 else 23*4**(n-3)
        z=2*m-2
    else:z=min(a*b,2*m-2)
    return z*m**(n-2)

def edges_ports(t,a,b):
    m=a+b
    for h in range(t):
        for p in product(range(m),repeat=h):
            for i in range(a):
                for j in range(a,m):
                    yield p+(i,)+(j,)*(t-h-1),j,p+(j,)+(i,)*(t-h-1),i

def choose(side,x,c,diag=False):
    S=[i for i in side if i!=x]
    if diag:
        assert c>=1
        return {x,*S[:c-1]}
    assert c<=len(S)
    return set(S[:c])

def witness(a,b,k,n):
    m=a+b;A=list(range(a));B=list(range(a,m))
    if n==1:
        x=max(1,a-k);y=max(1,b-k)
        return {(i,) for i in A[:x]+B[:y]}
    t=n-2;gs=list(product(range(m),repeat=t));blocks={g:[set() for _ in range(m)] for g in gs}
    def mixed_pattern(row,ma=None,mb=None,needed=()):
        ma=A[1] if ma is None else ma;mb=B[1] if mb is None else mb
        pa=next(i for i in A if i!=ma);pb=next(j for j in B if j!=mb)
        for i in A:row[i]={pb} if i==pa else {pb,*choose(A,i,1,i in needed)}
        for j in B:row[j]={pa} if j==pb else {pa,*choose(B,j,1,j in needed)}
    if k<a:
        d=b-k;e=a-k;D=k*(b-a);s=(D+d-1)//d;strict=a-s
        active=[{B[(i*d+r)%b] for r in range(d)} for i in A]
        for g,row in blocks.items():
            for i in A:
                c=e+(i>=strict);row[i]=active[i]|choose(A,i,c,c==a)
            for j in B:
                c=[i for i in A if j in active[i]];q=[i for i in c if i<strict]
                assert len(q)<=e<=len(c)
                q+=[i for i in c if i>=strict][:e-len(q)]
                row[j]=set(q)|choose(B,j,d)
        for g,p,h,q in edges_ports(t,a,b):
            if p>=a:g,p,h,q=h,q,g,p
            if p in blocks[g][p]:
                r=blocks[h][q];r.remove(next(j for j in r if j>=a));r.add(q)
    elif k<b:
        d=b-k
        if (a,b,k)==(2,3,2):
            for g,row in blocks.items():
                if t>=1 and g[-1]<a:
                    p=B[g[-1]];strict=[j for j in B if j!=p]
                    for i,j in zip(A,strict):row[i]=choose(A,i,1)|{j};row[j]=choose(B,j,1)|{i}
                    row[p]=choose(B,p,2)
                else:
                    donor=(t>=1 and g[-1] in B[:2]);p=g[-1]-a if donor else A[0]
                    q=next(i for i in A if i!=p)
                    row[p]=choose(A,p,1,donor)|set(B[:2]);row[q]=choose(A,q,1)|{B[2]}
                    for j in B:row[j]=choose(B,j,1)|{p if j in B[:2] else q}
        else:
            c=min(b,a*d);strict=set(B[:c]);active=[{B[(i*d+r)%b] for r in range(d)} for i in A]
            for g,row in blocks.items():
                for i in A:row[i]=choose(A,i,1)|active[i]
                for j in B:
                    if j in strict:p=next(i for i in A if j in active[i]);v=d
                    else:p=A[0];v=d+1
                    row[j]=choose(B,j,v)|{p}
    elif k==b and a==b==2:
        if t<=1:
            for row in blocks.values():mixed_pattern(row)
        else:
            cycle=[A[0],B[0],A[1],B[1]];succ={x:cycle[(i+1)%4] for i,x in enumerate(cycle)}
            cheap={q+(succ[q[-1]],) for q in product(range(4),repeat=t-1)}
            needs=defaultdict(set)
            for g,p,h,q in edges_ports(t,a,b):
                assert not(g in cheap and h in cheap)
                if g in cheap:needs[g].add(p);needs[h].add(q)
                if h in cheap:needs[h].add(q);needs[g].add(p)
            for g,row in blocks.items():
                req=needs[g]
                if g in cheap:
                    assert len(req)==3
                    for x in range(m):
                        own,other=(A,B) if x<a else (B,A)
                        row[x]=choose(own,x,1)
                        if x not in req:row[x].add(other[0])
                else:
                    AA=set(A)&req;BB=set(B)&req
                    assert len(AA)<=1 and len(BB)<=1
                    mixed_pattern(row,next(iter(AA),A[1]),next(iter(BB),B[1]),req)
    elif k==b or a*b>2*m-2:
        for row in blocks.values():mixed_pattern(row)
    else:
        assignment={(A[0],B[0]):A[0],(A[1],B[0]):B[0],(A[1],B[1]):A[1],(A[0],B[1]):B[1]}
        assignment.update({(i,B[0]):i for i in A[2:]})
        assignment.update({(A[0],j):j for j in B[2:]})
        for i in A:
            for j in B:assignment.setdefault((i,j),i)
        for row in blocks.values():
            for (i,j),q in assignment.items():row[q].add(j if q==i else i)
    return {g+(x,y) for g,row in blocks.items() for x,S in enumerate(row) for y in S}

def valid(a,b,k,n,D):
    m=a+b;selected=set(D);outside=defaultdict(int);dom=set(selected)
    for h in range(n):
        for p in product(range(m),repeat=h):
            for i in range(a):
                for j in range(a,m):
                    u=p+(i,)+(j,)*(n-h-1);v=p+(j,)+(i,)*(n-h-1)
                    if (u in selected)!=(v in selected):
                        if v in selected:u,v=v,u
                        outside[u]+=1;dom.add(v)
    return len(dom)==m**n and max(outside.values(),default=0)<=k

if __name__=='__main__':
    cases=0;verts=0
    for a in range(2,7):
        for b in range(a,7):
            for k in range(1,b+2):
                for n in range(1,5):
                    D=witness(a,b,k,n);v=formula(a,b,k,n)
                    assert len(D)==v and valid(a,b,k,n,D),(a,b,k,n,len(D),v)
                    cases+=1;verts+=(a+b)**n
    for a,b,k in [(2,2,2),(2,3,2),(2,3,1),(3,4,1),(4,5,3),(3,3,3)]:
        for n in range(5,7):
            D=witness(a,b,k,n);v=formula(a,b,k,n)
            assert len(D)==v and valid(a,b,k,n,D),(a,b,k,n,len(D),v)
            cases+=1;verts+=(a+b)**n
    print('PASS constructive witnesses',cases,'cases',verts,'total vertices',flush=True)
