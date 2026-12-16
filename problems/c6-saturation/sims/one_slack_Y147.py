"""Exact necessary-condition check for the s=1 Y-nucleus tree, r=W=0.
Three distinct root B's, each with a clean path of 0,1,2 links. See proof
for the bounded reduction. A local incidence component has either one
uncharged mark, or one double B with both marks charged; other B's single.
"""
from collections import Counter
from itertools import product, combinations


def partitions(n):
    a = [0]*n
    def rec(i, m):
        if i == n:
            yield tuple(a)
        else:
            for x in range(m+2):
                a[i] = x
                yield from rec(i+1, max(m,x))
    yield from rec(1,0)


def add(G,a,b): G[a].add(b); G[b].add(a)

def path(G,a,b,l):
    def dfs(v,d,S):
        if d == 0: return v == b
        if v == b: return False
        return any(dfs(w,d-1,S|{w}) for w in G[v] if w not in S)
    return dfs(a,l,{a})


def cycle6(G):
    for a in range(len(G)):
        def dfs(v,d,S):
            if d == 5: return a in G[v]
            return any(dfs(w,d+1,S|{w}) for w in G[v] if w>a and w not in S)
        if dfs(a,0,{a}): return True
    return False


def bipartite(G):
    c = {}
    for a in range(len(G)):
        if a in c: continue
        c[a]=0; q=[a]
        while q:
            v=q.pop()
            for w in G[v]:
                if w not in c: c[w]=1-c[v]; q.append(w)
                elif c[w]==c[v]: return False
    return True


def make_core(shape):
    arms=[]; b=0
    for l in shape:
        arms.append(list(range(b,b+l+1))); b+=l+1
    x,t,w=[A[0] for A in arms]; h,u,v=b,b+1,b+2
    G=[set() for _ in range(b+3+2*sum(shape))]
    for a,z in [(x,h),(h,u),(h,v),(u,t),(v,w)]: add(G,a,z)
    farB={h:x,u:t,v:w}; z=b+3
    for A in arms:
        for p,q in zip(A,A[1:]):
            add(G,p,z);add(G,z,z+1);add(G,z+1,q)
            farB[z]=p;farB[z+1]=q;z+=2
    return arms,b,G,farB


def port_words(arms,b,G):
    leaves={i for i in range(b) if len(G[i])==1}
    for part in partitions(b):
        if any(len(A)==3 and len({part[i] for i in A})!=1 for A in arms): continue
        groups=[[i for i in range(b) if part[i]==g] for g in range(max(part)+1)]
        opts=[]
        for M in groups:
            o=[(None,{i:0 for i in M})]
            L=[i for i in M if i in leaves]
            # In a charged group every single B has degree >=2 in J.
            for d in (L if len(L)==1 else M if not L else []):
                singles=[i for i in M if i!=d]
                for word in product((0,1),repeat=max(0,len(singles)-1)):
                    o.append((d,dict(zip(singles,(0,)+word))))
            opts.append(o)
        for option in product(*opts):
            P=[None]*b; charged=set()
            for g,(d,vals) in enumerate(option):
                if d is not None: P[d]=frozenset((2*g,2*g+1));charged.update(P[d])
                for i,x in vals.items(): P[i]=frozenset((2*g+x,))
            if any(len(P[i])==len(P[j])==1 and P[i]==P[j]
                   for A in arms for i,j in zip(A,A[1:])): continue
            if any(len(A)==3 and not(P[A[0]]&P[A[2]] and
                    ((P[A[0]]&P[A[1]]) or (P[A[1]]&P[A[2]]))) for A in arms): continue
            yield part,P,charged


def B_far_possible(G,P,far,markv,charged):
    """Relax every exterior length-two route between distinct marks.
    Exterior length-one edges are possible only between uncharged marks;
    reject an absent edge if an actual local simple fivepath forbids it.
    The first mark from B must be direct (no BB or B--B distance two).
    Last mark from C has distance 2,3,4. Test no repeated terminal vertex.
    """
    marks=set(markv.values()); rev={v:k for k,v in markv.items()}
    def terminal(v,l):
        def rec(w,d,S):
            if d==0:
                if w in marks: yield w,S
            elif w not in marks:
                for u in G[w]:
                    if u not in S: yield from rec(u,d-1,S|{u})
        yield from rec(v,l,{v})
    def witness(b,c):
        if c in G[b] or path(G,b,c,5): return True
        for key in P[b]:
            a=markv[key]
            for l in (2,3,4):
                for d,S in terminal(c,l):
                    if b in S: continue
                    rem=4-l
                    if rem==0 and a==d: return True
                    if rem and a not in S:
                        if rem==2: return True
                        if key not in charged and rev[d] not in charged and not path(G,a,d,5): return True
        return False
    return all(witness(b,c) for b in range(len(P)) for c in far)


def run():
    C=Counter(); survivors=[]
    for shape in product(range(3),repeat=3):
        arms,b,core,farB=make_core(shape)
        for part,P,charged in port_words(arms,b,core):
            C['port_patterns']+=1
            keys=sorted(set().union(*P)); mv={a:len(core)+i for i,a in enumerate(keys)}
            G=[set(x) for x in core]+[set() for a in keys]
            for i,Q in enumerate(P):
                for a in Q: add(G,i,mv[a])
            if bipartite(G): C['bipartite']+=1; continue
            if cycle6(G): C['local_C6']+=1; continue
            forced=set();valid=True
            for u,v in combinations(farB,2):
                if v in G[u] or path(G,u,v,5): continue
                A,B=P[farB[u]],P[farB[v]]
                if len(A)!=1 or len(B)!=1 or A==B or A&charged or B&charged:
                    valid=False;break
                a,d=next(iter(A)),next(iter(B));forced.add(tuple(sorted((a,d))))
            if not valid: C['missing_far5']+=1;continue
            # If forced marked edges connect every I group, rank payment holds.
            groups=list(range(max(part)+1))
            def root(i):
                while groups[i]!=i: i=groups[i]
                return i
            for a,d in forced: groups[root(a//2)]=root(d//2)
            if len({root(i) for i in range(len(groups))})<=1:
                C['paid_forced_edges']+=1;continue
            for a,d in forced: add(G,mv[a],mv[d])
            if cycle6(G): C['forced_C6']+=1;continue
            if not B_far_possible(G,P,farB,mv,charged): C['missing_B_far5']+=1;continue
            C['survive']+=1;survivors.append((shape,part,P,forced))
    print(dict(C));print('survivors:',len(survivors))
    assert C==Counter(port_patterns=3471,bipartite=908,local_C6=387,missing_far5=2172,missing_B_far5=4)
    assert not survivors

if __name__=='__main__': run()
