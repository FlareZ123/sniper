"""Exact diagnostics for squarefree divisibility and caps D=6,7,8."""
from collections import defaultdict
from itertools import product
from math import gcd,prod
from random import Random
from check_mixed_cap5 import fac,divs,powers,grid,pair,literal


def ceildiv(a,b):return (a+b-1)//b

def split(w,t):
    z=0
    for i,v in enumerate(w):
        if z<t<z+v:return w[:i]+[t-z,z+v-t]+w[i+1:]
        if t==z+v and i<len(w)-1:return w[:i+1]+[0]+w[i+1:]
        z+=v
    raise AssertionError((w,t))

def base(R,k):
    x=ceildiv(R-1,k)
    return [k]*(x-1)+[R-1-k*(x-1)]

def schedule(R,k,extra,changes):
    x=ceildiv(R-1,k)+extra;S=k*x-(R-1)
    at={}
    for P,s in changes:
        assert (P+s)%k==0
        i=(P+s)//k
        assert 1<=i<x
        at[i]=s
    assert len(at)==len(changes)
    w=[];z=0
    for i in range(1,x+1):
        s=S if i==x else at.get(i,z)
        assert 0<=s-z<=k
        w.append(k-(s-z));z=s
    assert sum(w)==R-1 and w[-1]>0
    return w

def squarefree_divisor(R,k):
    assert R%k==0 and all(b==1 for b in fac(k).values())
    x=R//k
    return base(R,k),bool(k%2 and R%2==0 and x>=8)

def plan(R,k):
    F=fac(R);w=base(R,k)
    if R%k==0 and all(b==1 for b in fac(k).values()):return squarefree_divisor(R,k)
    if k==4 and R%4==0:return split(w,R-2),False
    if len(F)>1:return w,False
    p,b=next(iter(F.items()))
    if k==4 and p==3 and b%2==0:return split(w,R//3-1),False
    if k==5 and p==2 and b>=2:
        if b==2:return [2,1],False
        if b%4==1:return schedule(R,k,0,[(3*R//4,1)]),False
        if b%4==0:return schedule(R,k,1,[(R//4,1),(R//2,2)]),False
        if b%4==2:return schedule(R,k,1,[(R//2-1,4)]),False
        return schedule(R,k,1,[(R//4,3),(R//2,6)]),False
    if k==5 and p==3:
        if b%4==0:return split(w,R//3-1),False
        if b%4==3:return schedule(R,k,0,[(2*R//3,2)]),False
    if k==6 and p==2 and b>=2:
        if b==2:return [2,1],False
        if b%2==0:return schedule(R,k,1,[(R//4,2),(R//2,4)]),False
        return schedule(R,k,1,[(R//4,4),(R//2,8)]),False
    if k==6 and p==5 and b%2==0:return split(w,R//5-1),False
    return w,False

def epsilon(R,k):
    F=fac(R)
    if k==4:return int(R%4==0 or len(F)==1 and 3 in F and F[3]%2==0)
    if len(F)>1:return 0
    p,b=next(iter(F.items()))
    if k==5:return int(p==2 and b>=2 and b%4!=1 or p==3 and b%4==0)
    if k==6:return int(p==2 and b>=2 or p==5 and b%2==0)
    raise AssertionError(k)

def hist(R,k,w,branch,Ds):
    if branch:
        return {d:grid(R,k,d)-int((k+1)%d==0)-int((2*k)%d==0)+int(k%d==0) for d in Ds}
    pp=[];z=0
    for v in w[:-1]:z+=v;pp.append(z)
    return {d:sum(pair(v,d) for v in pp) for d in Ds}

def literal_general(R,k,w,branch):
    if branch:return literal(R,k,(len(w),'branch',(),len(w)-1))
    # Iterative graph traversal avoids Python recursion limits.
    x=len(w); adj=[[] for _ in w];sign=[-1]*x
    def new(vs):
        u=len(adj);adj.append([]);sign.append(1)
        for v in vs:adj[u].append(v);adj[v].append(u)
    for i in range(x-1):new([i,i+1])
    for i,v in enumerate(w):
        for _ in range(v+2-len(adj[i])):new([i])
    assert len(adj)==R+2*x and sum(sign)==R and max(map(len,adj))<=k+2
    parent=[-2]*len(adj);parent[0]=-1;order=[0]
    for v in order:
        for u in adj[v]:
            if u!=parent[v]:parent[u]=v;order.append(u)
    z=sign[:]
    for u in reversed(order[1:]):z[parent[u]]+=z[u]
    assert z[0]==R
    return z[1:]

def random_pop(F,rng):
    ex={}
    for p,b in F.items():
        n=2*b+rng.randrange(2);part=[]
        while n:
            j=rng.randrange(1,n+1);part.append(j);n-=j
        prev=1
        for i in range(1,b+1):
            t=p**sum(min(i,j) for j in part);ex[p**i]=t-prev;prev=t
    return ex

def decode(F,m,ex):
    # Recover known maxima from the total; then descend by exponent,
    # resolving maxima before the at-most-one nonmaximum unknown in a bin.
    pop=lambda d:prod(ex[p**i] for p,i in fac(d).items())
    digits=defaultdict(int)
    for d,e in m.items():digits[e]+=pop(d)
    total=1+sum(digits.values());known={}
    tors={}
    for p,b in F.items():
        v=total;t=1
        while v%p==0:v//=p;t*=p
        tors[p]=t
    Q=powers(F)
    for e in sorted({m[q] for q in Q},reverse=True):
        group=[q for q in Q if m[q]==e]
        for q in group:
            p,i=next(iter(fac(q).items()))
            if i==F[p] and all(p**j in known for j in range(1,i)):
                known[q]=tors[p]-1-sum(known[p**j] for j in range(1,i))
        # If several initial high prime powers coincide and their divisor
        # sets agree, factor the full high bin (or subtract a known order-2).
        unknown=[q for q in group if q not in known]
        if len(unknown)>1:
            # This path is used only for the squarefree divisor high bin.
            prod_unknown=prod(unknown)
            assert all(len(fac(q))==1 and next(iter(fac(q).values()))==1 for q in unknown)
            assert all(m[d]==e for d in divs(fac(prod_unknown)) if d>1)
            high_ds=[d for d in m if m[d]==e]
            # The high bin is a full divisor set plus possibly order 2.
            maxd=max(high_ds)
            assert maxd%prod_unknown==0
            assert all(maxd%d==0 or d==2 and d in known for d in high_ds)
            t=digits[e]+1-sum(known[d] for d in high_ds if maxd%d!=0)
            for q in unknown:
                u=t;v=1
                while u%q==0:u//=q;v*=q
                known[q]=v-1
            unknown=[]
        if unknown:
            q,=unknown;coef=const=0
            for d,ee in m.items():
                if ee!=e:continue
                pp=[p**i for p,i in fac(d).items()]
                if q in pp:coef+=prod(known[r] for r in pp if r!=q)
                else:const+=prod(known[r] for r in pp)
            assert coef>0 and (digits[e]-const)%coef==0
            known[q]=(digits[e]-const)//coef
    assert known==ex

def balanced_halves(R,k,w):
    p,b=next(iter(fac(R).items()))
    if k==5 and p==2 and b%4==3:
        return schedule(R,k,0,[(R//4,3)]),schedule(R,k,0,[(R//2,1)]),0
    if k==6 and p==2 and b>=3 and b%2:
        return base(R,k),schedule(R,k,0,[(R//2,2)]),0
    return w,base(R,k),epsilon(R,k)

def main():
    rng=Random(17051207);small=literal_n=decoders=large=balanced=0
    # Every mixed R<5000 for all three caps. Also pure powers here.
    for R in range(2,5000):
        F=fac(R);Ds=[d for d in divs(F) if d>1]
        for k in [4,5,6]:
            w,branch=plan(R,k)
            assert len(w)==ceildiv(R-1,k)+epsilon(R,k)
            assert sum(w)==R-1 and all(0<=v<=k for v in w)
            m=hist(R,k,w,branch,Ds);small+=1
            if R<250:
                vals=literal_general(R,k,w,branch)
                assert m=={d:sum(v%d==0 for v in vals) for d in Ds};literal_n+=1
            decode(F,m,random_pop(F,rng));decoders+=1
            if len(F)==1:
                p,b=next(iter(F.items()));a,c,eps=balanced_halves(R,k,w)
                assert len(a)+len(c)==2*ceildiv(R-1,k)+eps
                mm={d:hist(R,k,a,False,[d])[d]+hist(R,k,c,False,[d])[d]+1 for d in Ds}
                assert all(mm[p**i]>mm[p**(i+1)] for i in range(1,b));balanced+=1
    # More pure-power marker schedules, beyond the small R loop.
    for k in [4,5,6]:
        for p,B in [(2,16),(3,10),(5,7),(7,5)]:
            for b in range(1,B+1):
                R=p**b;F={p:b};Ds=powers(F);w,branch=plan(R,k)
                assert len(w)==ceildiv(R-1,k)+epsilon(R,k) and sum(w)==R-1
                m=hist(R,k,w,branch,Ds)
                assert all(m[p**i]>m[p**(i+1)] for i in range(1,b));large+=1
    # Arbitrary squarefree k|R, including odd k with 2 coprime and branching.
    for _ in range(200):
        k=prod(rng.sample([2,3,5,7,11,13],rng.randint(1,3)))
        x=rng.randint(1,80);R=k*x;F=fac(R);Ds=[d for d in divs(F) if d>1]
        w,branch=squarefree_divisor(R,k);m=hist(R,k,w,branch,Ds)
        assert len(w)==x
        decode(F,m,random_pop(F,rng));decoders+=1
    print('PASS',small,'small cap/order pairs;',literal_n,'literal trees;',decoders,'decoders;',large,'large prime-power schedules;',balanced,'balanced marker pairs')

if __name__=='__main__':main()
