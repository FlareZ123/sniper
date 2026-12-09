"""Exact certificate for every surjective three-coloured clique of order <=5.
All tuples use lexicographic unordered-pair order and colours 0,1,2.
"""
from itertools import combinations, permutations, product
from functools import lru_cache


def normalize(w):
    seen={}; a=[]
    for x in w:
        if x not in seen:seen[x]=len(seen)
        a.append(seen[x])
    return tuple(a)


def representatives(n):
    E=list(combinations(range(n),2)); I={e:i for i,e in enumerate(E)}
    maps=[[I[tuple(sorted((p[x],p[y])))] for x,y in E] for p in permutations(range(n))]
    seen=set()
    def rgs(w,k):
        if len(w)==len(E):
            if k==3:yield w
            return
        if len(E)-len(w)<3-k:return
        for x in range(min(3,k+1)):yield from rgs(w+(x,),max(k,x+1))
    for H in rgs((),0):
        if H in seen:continue
        for m in maps:seen.add(normalize(H[i] for i in m))
        yield H


def constant_fails(H,n):
    V=tuple(range(n)); E=list(combinations(V,2)); I={e:i for i,e in enumerate(E)}
    def h(x,y):return H[I[tuple(sorted((x,y)))]]
    twin=[set() for _ in V]
    for x,y in E:
        if all(h(x,z)==h(y,z) for z in V if z not in (x,y)):
            twin[x].add(h(x,y)); twin[y].add(h(x,y))
    cuts=[[] for _ in range(3)]
    for m in product(range(3),repeat=n):
        A,B,S=[tuple(i for i in V if m[i]==j) for j in range(3)]
        if not A or not B or len(S)>2:continue
        cs={h(i,j) for i in A for j in B}
        if len(cs)==1:cuts[next(iter(cs))].append((B,S))
    if any(not L for L in cuts):return []
    bad=[]
    for a,b in permutations(range(3),2):
        if any(all(len(S)==2 and h(*S)!=a for B,S in L) for L in cuts):continue
        found=False
        for root in E:
            if h(*root)!=b:continue
            D=tuple(x for x in V if x not in root)
            for d in range(3):
                if d in twin[root[0]] or d in twin[root[1]]:continue
                def g(x,y):return d if x==y else a if {x,y}==set(root) else h(x,y)
                for c in range(3):
                    def embedding(B,S):
                        for sr in permutations(root,len(S)):
                            if len(S)==2 and h(*S)!=a:continue
                            for bd in product(D,repeat=len(B)):
                                if all(h(x,y)==g(xx,yy) for (x,xx),(y,yy) in combinations(zip(B+S,bd+sr),2)):
                                    return True
                        return False
                    if not any(embedding(B,S) for B,S in cuts[c]):found=True;break
                if found:break
            if found:break
        if not found:bad.append((a,b))
    return bad


def variable_fix(H,n,a,b):
    V=tuple(range(n)); E=list(combinations(V,2)); I={e:i for i,e in enumerate(E)}
    def h(x,y):return H[I[tuple(sorted((x,y)))]]
    cuts=[]
    for mask in product(range(3),repeat=n):
        A,B,S=[tuple(i for i in V if mask[i]==j) for j in range(3)]
        if not A or not B or len(S)>2 or len(S)==2 and h(*S)!=a:continue
        cs=[]
        for v in B:
            C={h(v,w) for w in A}
            if len(C)!=1:break
            cs.append(C.pop())
        else:cuts.append((B,S,cs))
    for R in E:
        if h(*R)!=b:continue
        D=tuple(x for x in V if x not in R)
        for rep in product(range(3),repeat=n-2):
            ds=dict(zip(D,rep))
            def g(x,y):return ds[x] if x==y else a if {x,y}==set(R) else h(x,y)
            def embed(B,S=(),sr=(),cross=None,cs=()):
                f=list(zip(S,sr))
                def rec(i):
                    if i==len(B):return True
                    v=B[i]; domain=V if cross is None else D
                    for w in domain:
                        if cross is not None and cross[w]!=cs[i]:continue
                        if w in R and any(ww==w for _,ww in f):continue
                        if all(h(v,z)==g(w,zz) for z,zz in f):
                            f.append((v,w))
                            if rec(i+1):return True
                            f.pop()
                    return False
                return rec(0)
            if embed(V):continue
            for cr in product(range(3),repeat=n-2):
                cross=dict(zip(D,cr))
                if any(embed(B,S,sr,cross,cs) for B,S,cs in cuts for sr in permutations(R,len(S))):continue
                return R,rep,cr
    return None


def parts(n):
    def rec(f,k):
        if len(f)==n:
            if k>1:yield tuple(tuple(i for i in range(n) if f[i]==j) for j in range(k))
            return
        for x in range(k+1):yield from rec(f+(x,),max(k,x+1))
    yield from rec((),0)


@lru_cache(None)
def decomps(H,n):
    E=list(combinations(range(n),2));h=dict(zip(E,H));h=lambda i,j,h=h:h[tuple(sorted((i,j)))]
    out=[]
    for P in parts(n):
        q=[];good=True
        for A,B in combinations(P,2):
            c=h(A[0],B[0])
            if any(h(x,y)!=c for x in A for y in B):good=False;break
            q.append(c)
        if good:
            sub=tuple(tuple(h(x,y) for x,y in combinations(A,2)) for A in P)
            out.append((P,tuple(q),sub))
    return out


def embeds(Q,k,F,m,root=None):
    E=list(combinations(range(m),2));f=dict(zip(E,F));f=lambda i,j,f=f:f[tuple(sorted((i,j)))]
    for P in permutations(range(m),k):
        if root is not None:
            i,j,x,y=root
            if {P[i],P[j]}!={x,y}:continue
        if all(f(P[i],P[j])==c for (i,j),c in zip(combinations(range(k),2),Q)):return True
    return False


def lex_test(H,n,F,m):
    @lru_cache(None)
    def att(W,k):
        if k<=1:return True
        return any(len(P)<=m and embeds(Q,len(P),F,m) and all(att(s,len(A)) for A,s in zip(P,sub)) for P,Q,sub in decomps(W,k))
    if att(H,n):return False
    HE=list(combinations(range(n),2));FE=list(combinations(range(m),2));
    for (x,y),a in zip(FE,F):
      for b in range(3):
        if a==b:continue
        good=False
        for t,((u,v),c) in enumerate(zip(HE,H)):
            if c!=b:continue
            W=H[:t]+(a,)+H[t+1:]
            for P,Q,sub in decomps(W,n):
                i=next(i for i,A in enumerate(P) if u in A);j=next(i for i,A in enumerate(P) if v in A)
                if i==j:continue
                if len(P)<=m and embeds(Q,len(P),F,m,(i,j,x,y)) and all(att(s,len(A)) for A,s in zip(P,sub)):good=True;break
            if good:break
        if not good:return False
    return True


def main():
    # Explicit finite lex bases; proof of certificate in manuscript.
    lex={'012':'000112','000012':'000112','001112':'110111110212010'}
    core={'0000011220':'011220','0000011221':'011221'}
    totals=[0]*4
    for n in (3,4,5):
        stats=[0]*4
        for H in representatives(n):
            s=''.join(map(str,H));stats[0]+=1
            bad=constant_fails(H,n)
            if not bad:stats[1]+=1;continue
            unresolved=[(a,b) for a,b in bad if variable_fix(H,n,a,b) is None]
            if not unresolved:stats[2]+=1;continue
            if s in lex:
                F=tuple(map(int,lex[s]));m=next(i for i in range(2,7) if i*(i-1)//2==len(F))
                assert lex_test(H,n,F,m),(s,F)
            elif s in core:
                h=dict(zip(combinations(range(n),2),H));F=tuple(map(int,core[s]));
                assert all(h[0,i]==0 for i in range(1,n))
                assert tuple(h[i,j] for i,j in combinations(range(1,n),2))==F
                f=dict(zip(combinations(range(n-1),2),F));
                assert len(set(F))==3 and all(any(f[tuple(sorted((i,j)))]!=0 for j in range(n-1) if i!=j) for i in range(n-1))
                assert not constant_fails(F,n-1),s
            else:raise AssertionError((s,unresolved))
            stats[3]+=1; print('explicit',n,s,'unresolved constant/variable',unresolved,flush=True)
        print('order',n,'total,constant,variable,explicit',stats,flush=True)
        totals=[x+y for x,y in zip(totals,stats)]
    print('TOTAL',totals,'PASS')
if __name__=='__main__':main()
