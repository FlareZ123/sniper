"""Exact WOWII 104 extremal census after the all-order structural reduction."""
from itertools import combinations, combinations_with_replacement
from collections import Counter

def mask(xs): return sum(1 << x for x in xs)
def elements(m):
    while m:
        l=m & -m; yield l.bit_length()-1; m^=l

def independent(adj,s): return all(not (adj[x]&s) for x in elements(s))
def radius_at_most(adj,d):
    allv=(1<<len(adj))-1
    for i,a in enumerate(adj):
        seen=(1<<i)|a
        for _ in range(d-1):
            new=seen
            for j in elements(seen): new|=adj[j]
            seen=new
        if seen==allv: return True
    return False

def canon(adj):
    """Exhaustive individualization and equitable refinement canonical form."""
    n=len(adj)
    def refine(parts):
        while True:
            masks=[mask(p) for p in parts]; nxt=[]
            for p in parts:
                groups={}
                for x in p:
                    sig=tuple((adj[x]&a).bit_count() for a in masks)
                    groups.setdefault(sig,[]).append(x)
                nxt.extend(tuple(groups[k]) for k in sorted(groups))
            if len(nxt)==len(parts): return tuple(nxt)
            parts=nxt
    def descend(parts):
        parts=refine(parts)
        if len(parts)==n:
            order=[p[0] for p in parts]
            return tuple(mask(j for j in range(n) if adj[x]>>order[j]&1) for x in order)
        j=min((i for i,p in enumerate(parts) if len(p)>1),key=lambda i:(len(parts[i]),i))
        return min(descend(parts[:j]+((x,),tuple(y for y in parts[j] if y!=x))+parts[j+1:]) for x in parts[j])
    return descend((tuple(range(n)),))

def graph_from_columns(a,cols,tedges):
    adj=[0]*(a+len(cols))
    for j,c in enumerate(cols):
        v=a+j; adj[v]|=c
        for i in elements(c): adj[i]|=1<<v
    for u,v in tedges:
        u+=a;v+=a;adj[u]|=1<<v;adj[v]|=1<<u
    return tuple(adj)

def local_at_most(adj,L):
    return all(not independent(adj,mask(c)) for a in adj for c in combinations(elements(a),L+1))
def alpha_at_most(a,cols,tedges):
    # Largest extension of an independent T-set J by I is J plus
    # all I vertices outside its cross-neighborhood.
    b=len(cols); tadj=[0]*b
    for u,v in tedges: tadj[u]|=1<<v;tadj[v]|=1<<u
    for J in range(1<<b):
        if not independent(tadj,J): continue
        union=0
        for j in elements(J): union|=cols[j]
        if union.bit_count()<J.bit_count(): return False
    return True

def full_invariants(adj):
    n=len(adj)
    alpha=max(s.bit_count() for s in range(1<<n) if independent(adj,s))
    L=max(len(c) for a in adj for k in range(a.bit_count()+1) for c in combinations(elements(a),k) if independent(adj,mask(c)))
    ecc=[]
    for i in range(n):
        seen=1<<i;d=0
        while seen!=(1<<n)-1:
            new=seen
            for j in elements(seen): new|=adj[j]
            if new==seen: return None
            seen=new;d+=1
        ecc.append(d)
    return n,max(x.bit_count() for x in adj),min(ecc),L,alpha

def cycle_edges(parts):
    result=[];j=0
    for k in parts:
        result.extend((j+i,j+(i+1)%k) for i in range(k));j+=k
    return tuple(result)

def enumerate_columns(a,sizes,d,fixed,tedges,L):
    # Fix column 0 WLOG by I relabeling; prune only by necessary conditions.
    opts={s:tuple(mask(c) for c in combinations(range(a),s)) for s in set(sizes)}
    b=len(sizes);cols=[];rem=[d]*a;tadj=[[] for _ in range(b)]
    for i,j in tedges: tadj[i].append(j);tadj[j].append(i)
    def rec(j):
        if j==b:
            assert all(x==0 for x in rem)
            yield tuple(cols);return
        for c in ((fixed,) if j==0 else opts[sizes[j]]):
            if any(not(c&cols[k]) and (sizes[j]==L or sizes[k]==L) for k in tadj[j] if k<j): continue
            for i in elements(c): rem[i]-=1
            if all(0<=r<=b-j-1 for r in rem):
                cols.append(c);yield from rec(j+1);cols.pop()
            for i in elements(c): rem[i]+=1
    yield from rec(0)

def graph6(adj):
    bits=[(adj[j]>>i)&1 for j in range(1,len(adj)) for i in range(j)]
    bits += [0]*((-len(bits))%6)
    return chr(len(adj)+63)+''.join(chr(63+sum(bits[k+t]<<(5-t) for t in range(6))) for k in range(0,len(bits),6))

def census():
    codes={"cubic":set(),"quartic_L2":set(),"quartic_L3":set()}
    raw=Counter();before=Counter();subcounts=Counter()
    opts=[mask(x) for x in combinations(range(6),3)]
    for cols in combinations_with_replacement(opts,6):
        if any(sum(c>>i&1 for c in cols)!=3 for i in range(6)): continue
        before['cubic']+=1;adj=graph_from_columns(6,cols,())
        if not radius_at_most(adj,3): continue
        raw['cubic']+=1;codes['cubic'].add(canon(adj))
    print('cubic',before['cubic'],raw['cubic'],len(codes['cubic']),flush=True)
    for parts in ((8,),(3,5),(4,4)):
        k='quartic_L2';local=set();e=cycle_edges(parts)
        for cols in enumerate_columns(4,[2]*8,4,3,e,2):
            before[k]+=1;adj=graph_from_columns(4,cols,e)
            if not local_at_most(adj,2) or not radius_at_most(adj,2) or not alpha_at_most(4,cols,e): continue
            raw[k]+=1;subcounts[parts]+=1;code=canon(adj);codes[k].add(code);local.add(code)
        print('quartic L2',parts,subcounts[parts],len(local),flush=True)
    k='quartic_L3';e=((0,1),(0,2),(3,4),(5,6))
    for cols in enumerate_columns(5,[2]+[3]*6,4,3,e,3):
        before[k]+=1;adj=graph_from_columns(5,cols,e)
        if not local_at_most(adj,3) or not radius_at_most(adj,2) or not alpha_at_most(5,cols,e): continue
        raw[k]+=1;codes[k].add(canon(adj))
    print('quartic L3',before[k],raw[k],len(codes[k]),flush=True)
    for k,groups in codes.items():
        wanted={'cubic':(12,3,3,3,6),'quartic_L2':(12,4,2,2,4),'quartic_L3':(12,4,2,3,5)}[k]
        for g in groups: assert full_invariants(g)==wanted
        print(k,'before',before[k],'accepted',raw[k],'classes',len(groups),'graph6',','.join(sorted(graph6(g) for g in groups)),flush=True)
    return codes

if __name__=='__main__': census()
