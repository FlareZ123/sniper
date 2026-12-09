"""Mixed cactus Gray paths with reverse tails at noncut vertices.
Requires cactus_gray_agent24.py in the same directory. Labels here are targets;
parallel labelled copies lift by the general run-of-cliques expansion.
"""
from itertools import product
from math import prod
import random
from cactus_gray_agent24 import snake, rows, vertex_rows, merge_dicts


def chain_order(factors):
    """Each factor: (path of subtree states, forward-prefix size, reverse target or None,
    vertex, forward target). A reverse label occurs only in a singleton-vertex factor.
    Return path, length of all-forward prefix, length of final-forward prefix.
    """
    P=[{}];a=1;b=0
    for Q,s,L,v,R in factors:
        n,m=len(P),len(Q)
        assert 1<=s<=m and all(Q[i][v]==R for i in range(s)) and all(Q[i][v]!=R for i in range(s,m))
        if L is None:
            q=snake([(0,n-1),(0,s-1)],(0,0 if n%2 else s-1),first_axis=1 if s>1 else None)
            assert q[-1]==(n-1,s-1)
            if s<m:q+=snake([(0,n-1),(s,m-1)],(n-1,s))
            P=[merge_dicts((P[x],Q[y])) for x,y in q]
            a*=s;b=n*s
        else:
            assert all(len(z)==1 for z in Q) and s==1 and {z[v] for z in Q} in ({R,L},{R,L,0})
            assert R!=L and L!=0 and R!=0
            order=[(x,R) for x in range(n)]
            e=any(z[v]==0 for z in Q)
            if e and b<n:
                for j,x in enumerate(range(n-1,b-1,-1)):
                    end=0 if (n-b-1-j)%2==0 else L
                    start=L if end==0 else 0
                    order.extend(((x,start),(x,end)))
                order.extend((x,0) for x in range(b-1,-1,-1))
            elif e:
                order.extend((x,0) for x in range(n-1,-1,-1))
            elif b<n:
                order.extend((x,L) for x in range(n-1,b-1,-1))
            P=[merge_dicts((P[x],{v:y})) for x,y in order]
            b=n
        assert 1<=a<=b<=len(P)
    return P,a,b


def mixed_code(blocks,reverse_edges,exits,root=None):
    """Each block is an ordered forward directed cycle (length 2 allowed).
    reverse_edges is a set of (u,v) forward edges which also have v->u.
    Reverse tails must be noncut; reverse arcs into cuts are allowed only
    in leaf blocks. Root at a cut if there is one, otherwise at a vertex
    without an outgoing reverse arc. The root need not be an exit.
    """
    V=set().union(*map(set,blocks)) if blocks else set(exits)
    assert V and exits
    inc={v:[] for v in V};suc={};pred={}
    for i,B in enumerate(blocks):
        for j,v in enumerate(B):
            inc[v].append(i);suc[v,i]=B[(j+1)%len(B)];pred[v,i]=B[j-1]
    cuts={v for v in V if len(inc[v])>1};tails={v for u,v in reverse_edges}
    assert not (cuts&tails)
    if root is None:root=min(cuts or (V-tails))
    assert root not in tails and (not cuts or root in cuts)
    for u,v in reverse_edges:
        i=next(i for i in inc[u] if len(blocks[i])>=3 and suc[u,i]==v)
        if u in cuts:assert len(set(blocks[i])&cuts)==1
    def walk_block(i,p):
        B=blocks[i];j=B.index(p);vs=B[j+1:]+B[:j]
        factors=[]
        for v in vs:
            Q,s=walk_vertex(v,i)
            L=pred[v,i] if (pred[v,i],v) in reverse_edges else None
            factors.append((Q,s,L,v,suc[v,i]))
        Q,s,L,v,R=factors[0]
        if L is not None:
            assert L==p and all(all(len(z)==1 for z in Q1) and s1==1 for Q1,s1,L1,v1,R1 in factors)
            rest,_,_=chain_order(factors[1:]);bad=[merge_dicts(({v:L},x)) for x in reversed(rest)]
            good_factors=[([z for z in Q if z[v]!=L],1,None,v,R)]+factors[1:]
            P,a,b=chain_order(good_factors);assert a==1
            assert all(bad[-1][u]==P[0][u] for u in vs[1:])
            return bad+P,len(bad)+a
        P,a,b=chain_order(factors)
        return P,a
    def walk_vertex(v,parent):
        child=[i for i in inc[v] if i!=parent]
        L=pred[v,parent] if parent is not None and (pred[v,parent],v) in reverse_edges else None
        if L is not None:
            assert not child
            return [{v:suc[v,parent]}]+([{v:0}] if v in exits else [])+[{v:L}],1
        factors=[walk_block(i,v) for i in child]
        ps=[x[0] for x in factors];bs=[x[1] for x in factors]
        if parent is None:
            order=rows([len(p) for p in ps],bs,v in exits);s=0
        else:
            order,s=vertex_rows([len(p) for p in ps],bs,v in exits)
        out=[]
        for label,idx in order:
            z=merge_dicts(p[j] for p,j in zip(ps,idx))
            z[v]=0 if label==-2 else suc[v,parent if label==-1 else child[label]]
            out.append(z)
        return out,s
    return walk_vertex(root,None)[0]


def literal(blocks,rev,exits):
    V=sorted(set().union(*map(set,blocks)) if blocks else exits);opts={v:[] for v in V}
    for B in blocks:
        for i,v in enumerate(B):opts[v].append(B[(i+1)%len(B)])
    for u,v in rev:opts[v].append(u)
    for v in exits:opts[v].append(0)
    def valid(z):
        done={0}
        for v in V:
            seen=set()
            while v not in done:
                if v in seen:return False
                seen.add(v);v=z[v]
            done.update(seen)
        return True
    return [dict(zip(V,x)) for x in product(*(opts[v] for v in V)) if valid(dict(zip(V,x)))],prod(map(len,opts.values()))


def verify(P,T):
    enc=lambda z:tuple(sorted(z.items()))
    assert len(P)==len(T) and len({enc(z) for z in P})==len(P) and {enc(z) for z in P}=={enc(z) for z in T}
    assert all(sum(a[v]!=b[v] for v in a)==1 for a,b in zip(P,P[1:]))


def diag():
    cases=states=raw=0;noexitroot=0
    for n in range(3,8):
        B=list(range(1,n+1));edges=[(i,i+1) for i in range(1,n)]
        for mask in range(1<<len(edges)):
            rev={e for j,e in enumerate(edges) if mask>>j&1}
            for E in range(1,1<<n):
                exits={i+1 for i in range(n) if E>>i&1}
                p=mixed_code([B],rev,exits,root=1);t,r=literal([B],rev,exits);verify(p,t)
                cases+=1;states+=len(p);raw+=r;noexitroot+=1 not in exits
    print('single cycle exhaustive',cases,states,raw,'nonexit root',noexitroot,'PASS',flush=True)
    rng=random.Random(241205);cases=states=raw=nr=nonexitroot=0;maxn=maxrev=0;returns=0
    for z in range(3600):
        blocks=[];nextv=1
        for i in range(rng.randrange(1,9)):
            n=rng.choice([2,2,3,4,5,6]);B=([rng.randrange(1,nextv)] if i else [])+list(range(nextv,nextv+n-(i>0)))
            nextv=max(B)+1;rng.shuffle(B);blocks.append(B)
        V=set(range(1,nextv));cuts={v for v in V if sum(v in B for B in blocks)>1}
        root=rng.choice(sorted(cuts or V));eligible=V-cuts-{root}
        rev={(v,B[(j+1)%len(B)]) for B in blocks if len(B)>=3 for j,v in enumerate(B) if (v not in cuts or len(set(B)&cuts)==1) and B[(j+1)%len(B)] in eligible and rng.random()<0.65}
        exits={v for v in V if rng.random()<0.32} or {rng.choice(sorted(V))}
        deg={v:sum(v in B for B in blocks)+(v in exits)+sum(v==w for u,w in rev) for v in V}
        r=prod(deg.values())
        if r>28000:continue
        p=mixed_code(blocks,rev,exits,root);t,r0=literal(blocks,rev,exits);assert r==r0;verify(p,t)
        cases+=1;states+=len(p);raw+=r;nr+=bool(rev);nonexitroot+=root not in exits;maxn=max(maxn,len(V));maxrev=max(maxrev,len(rev));returns+=any(v in cuts for v,w in rev)
    print('random mixed cactus',cases,states,raw,'nonzero reverse',nr,'nonexit root',nonexitroot,'maxn',maxn,'max reverse',maxrev,'return-to-cut cases',returns,'PASS',flush=True)


if __name__=='__main__':diag()
