#!/usr/bin/env python3
"""Independent diagnostic for the zero-cut palette theorem (Python 3.10+)."""
from itertools import permutations, product, combinations
from random import Random

def word(k,R,B):
    def chord(a,off):
        c={}
        for i,j in enumerate(a):
            if i not in c:c[i]=c[j]=off+len(c)//2
        return [c[i] for i in range(2*k)]
    r,b=chord(R,0),chord(B,k)
    return [v for i in range(k) for v in (r[2*i],r[2*i+1],b[2*i],b[2*i+1])]

def matchings(k,rng=None):
    if rng is None:specs=((p,b)for p in permutations(range(1,k))for b in product((0,1),repeat=k-1))
    else:
        p=list(range(1,k));rng.shuffle(p);specs=[(p,[rng.randrange(2)for _ in p])]
    for p,b in specs:
        v=[0]+[2*i+j for i,j in zip(p,b)];a=[-1]*(2*k)
        for x,y in zip(v,v[1:]+v[:1]):a[x^1]=y;a[y]=x^1
        yield a

def components(w,phase):
    par={v:v for v in w}
    def root(v):
        while v!=par[v]:v=par[v]
        return v
    for i in range(phase,len(w),2):par[root(w[i])]=root(w[(i+1)%len(w)])
    return {v:root(v)for v in par}

def rows(w):
    pos={v:[]for v in w}
    for i,v in enumerate(w):pos[v].append(i)
    return {v:set(x for x in set(w[i+1:j]) if w[i+1:j].count(x)==1)for v,(i,j)in pos.items()}

def solve(w,p,q,W):
    # Direct Laplacian solve, no alternating-component test.
    A=rows(w);U=sorted(set(A)-W);T={p,q}
    if any((len(A[v]-W)%2)!=(v in T)for v in W):return None
    col={v:i for i,v in enumerate(U)};E={};z=0
    for v in U:
        N=A[v]-W;r=sum(1<<col[u]for u in N)|((len(N)%2)<<col[v]);b=(len(A[v]&W)%2)^(v in T)
        while r:
            j=r.bit_length()-1
            if j not in E:E[j]=(r,b);break
            x,y=E[j];r^=x;b^=y
        if not r and b:return None
    for j,(r,b) in sorted(E.items()):
        if ((r&z).bit_count()%2)^b:z|=1<<j
    s={v:1 for v in W};s.update({v:2+((z>>col[v])&1)for v in U})
    assert all((sum(s[u]!=s[v] for u in A[v])%2)==(v in T) for v in A)
    return s

def theorem(w,p,q):
    # Enumerates precisely the zero-cut palettes (not all type assignments).
    C=components(w,1);V=set(w);k=len(V)//2;comps=set(C.values());fixed={C[p],C[q]};free=sorted(comps-fixed)
    for bits in product((0,1),repeat=len(free)):
        S={c for c,b in zip(free,bits)if b}
        if C[p]==C[q]: W={v for v in V if C[v]in S}
        else:
            S.add(C[p]);W={v for v in V if (v<k)!=(C[v]in S)}
        assert p not in W and q not in W
        u=[v for v in w if v not in W]
        if all((L:=components(u,f))[p]==L[q] for f in (0,1)):
            yield W

def brute(w,p,q):
    A=rows(w);V=set(w)-{p,q};v=sorted(V)
    for mask in range(1<<len(v)):
        W={x for j,x in enumerate(v)if mask>>j&1}
        if any(len(A[x]&(set(w)-W if x in W else W))%2 for x in A):continue
        if solve(w,p,q,W) is not None:yield W

def cycles_and_spokes(w,p,q,s):
    m=len(w);k=m//4;lab={};reds={};blues={};spokes={};twists={p,q}
    for j,i in enumerate(range(1,m,2)):
        lab[i]=lab[(i+1)%m]=j
    col=0
    for i,v in enumerate(w):
        col^=s[v]
        if i%2:spokes[lab[i]]=col
    assert col==0
    for i in range(0,m,2):
        a,b=lab[i],lab[i+1];g=reds if w[i]<k else blues
        g.setdefault(a,[]).append(b);g.setdefault(b,[]).append(a)
    for v in set(w):
        a,b=[lab[i]for i,x in enumerate(w)if x==v];g=reds if v<k else blues
        if v in twists:
            h=2*k;g.setdefault(h,[]).extend([a,b]);g[a].append(h);g[b].append(h)
        else:g[a].append(b);g[b].append(a)
    order=[]
    for g in (reds,blues):
        h=2*k;cur=h;prev=-1;a=[]
        while cur not in a:
            a.append(cur);nxt=next(x for x in g[cur]if x!=prev);prev,cur=cur,nxt
        assert cur==h and len(a)==2*k+1 and all(len(x)==2 for x in g.values());order.append(a)
    parts=[{2*k}]+[{i for i,c in spokes.items()if c==v}for v in range(4)]
    for a in order:
        for P in parts:
            ix=[i for i,v in enumerate(a)if v in P];assert ix and all((j-i)%2 for i,j in zip(ix,ix[1:]+[ix[0]+len(a)]))
    return order,parts

def main():
    total=0;rng=Random(43)
    for k in range(2,7):
        counts=[0,0];yes=[0,0];tested=0
        pairs=product(matchings(k),repeat=2)if k<=3 else ((next(matchings(k,rng)),next(matchings(k,rng)))for _ in range(60))
        for R,B in pairs:
            w=word(k,R,B);C=components(w,1)
            for p in range(k):
                for q in range(k,2*k):
                    t=int(C[p]!=C[q]);counts[t]+=1
                    W=list(theorem(w,p,q));yes[t]+=bool(W)
                    # Brute enumerate every rare mask on small instances, seeded subsample on larger.
                    if k<=3 or rng.randrange(20)==0:
                        B0=list(brute(w,p,q));assert {frozenset(x)for x in W}=={frozenset(x)for x in B0},(w,p,q,W,B0);tested+=1
                    for x in W:
                        s=solve(w,p,q,x);assert s is not None;cycles_and_spokes(w,p,q,s)
            total+=1
        print('k',k,'same/distinct',counts,'certified',yes,'brute comparisons',tested,flush=True)
    # Strict failure of this restricted condition, but literal witness of positivity.
    w=[0,1,3,4,1,2,4,5,0,2,3,5];p,q=0,4
    assert not list(theorem(w,p,q));s=solve(w,p,q,{p});assert s
    print('strict failure:',w,(p,q),cycles_and_spokes(w,p,q,s))
    print('PASS',total,'diagrams')
if __name__=='__main__':main()
