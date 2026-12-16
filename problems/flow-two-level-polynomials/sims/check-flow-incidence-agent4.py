#!/usr/bin/env python3
"""Exact cyclic-support gluing ranks, standard library only.

Canonical masks use lexicographic unordered edges of range(n).
Each matrix column is one unrooted bridgeless support type. Each gluing
row counts ordered pairs of smaller supports with union equal to that type,
plus a common marked root of the specified automorphism roles.
"""
from itertools import combinations, permutations
from collections import defaultdict, Counter
from fractions import Fraction
from math import comb
from functools import lru_cache


class Census:
    def __init__(self,n):
        self.n=n; self.E=list(combinations(range(n),2)); self.idx={e:i for i,e in enumerate(self.E)}
        self.N=1<<len(self.E); self.P=[]; self.perms=list(permutations(range(n)))
        for p in self.perms:
            self.P.append([self.idx[tuple(sorted((p[u],p[v])))] for u,v in self.E])
        self.cs=[0]*self.N; self.sup=[0]*self.N
        for m in range(self.N):
            par=list(range(n)); c=n; sup=0
            def root(x):
                while par[x]!=x:x=par[x]
                return x
            for i,(u,v) in enumerate(self.E):
                if m>>i&1:
                    sup|=(1<<u)|(1<<v);u,v=root(u),root(v)
                    if u!=v:par[u]=v;c-=1
            self.cs[m]=c;self.sup[m]=sup
        self.bridgefree=[all(self.cs[m^(1<<i)]==self.cs[m] for i in range(len(self.E)) if m>>i&1) for m in range(self.N)]
        self.reps=[]; self.can=[-1]*self.N; self.vrole={};self.erole={};self.krole={}
        full=(1<<n)-1
        for m in range(self.N):
            if self.can[m]>=0 or self.sup[m]!=full or not self.bridgefree[m]:continue
            self.reps.append(m)
            ids=[i for i in range(len(self.E)) if m>>i&1]
            cliques=[vs for k in (3,4) if k<=n for vs in combinations(range(n),k)
                     if all(m>>self.idx[e]&1 for e in combinations(vs,2))]
            # Every labeling of a canonical representative; all automorphisms
            # occur, so role labels are the minimum preimage root in its orbit.
            for p,pm in zip(self.perms,self.P):
                r=sum(1<<pm[i] for i in ids); self.can[r]=m
                for v in range(n):
                    key=(r,p[v]); self.vrole[key]=min(v,self.vrole.get(key,n))
                for i in ids:
                    key=(r,pm[i]);self.erole[key]=min(i,self.erole.get(key,len(self.E)))
                for vs in cliques:
                    vmask=sum(1<<v for v in vs)
                    key=(r,sum(1<<p[v] for v in vs))
                    self.krole[key]=min(vmask,self.krole.get(key,1<<n))
        self.reps.sort(key=lambda m:(m.bit_count(),m))

    def poly(self,m):
        e=m.bit_count();out=[0]*((self.n-1)**2+1);a=m
        while True:
            t=a.bit_count();beta=t-self.n+self.cs[a]
            for j in range(beta+1):out[e+j]+=(-1)**(e-t+beta-j)*comb(beta,j)
            if not a:break
            a=(a-1)&m
        return out


def rank(mat):
    a=[[Fraction(x) for x in row] for row in mat if any(row)];r=0
    for j in range(len(a[0])):
        k=next((k for k in range(r,len(a)) if a[k][j]),None)
        if k is None:continue
        a[r],a[k]=a[k],a[r];d=a[r][j];a[r]=[x/d for x in a[r]]
        for k in range(len(a)):
            if k!=r and a[k][j]:
                d=a[k][j];a[k]=[x-d*y for x,y in zip(a[k],a[r])]
        r+=1
    return r,a[:r]

C={n:Census(n) for n in range(3,7)}


@lru_cache(None)
def info(n,m):
    H=C[n];sup=H.sup[m];vs=[v for v in range(n) if sup>>v&1];p=len(vs)
    if p<3 or not H.bridgefree[m]:return None
    loc={v:i for i,v in enumerate(vs)};c=C[p];mask=0;emap={}
    for i,(u,v) in enumerate(H.E):
        if m>>i&1:
            j=c.idx[(loc[u],loc[v])];mask|=1<<j;emap[i]=j
    assert c.can[mask]>=0
    typ=(p,c.can[mask]);vr={v:c.vrole[(mask,loc[v])] for v in vs}
    er={i:c.erole[(mask,j)] for i,j in emap.items()};kr={}
    for k in (3,4):
        for U in combinations(vs,k):
            if all(m>>H.idx[e]&1 for e in combinations(U,2)):
                kr[sum(1<<v for v in U)]=c.krole[(mask,sum(1<<loc[v] for v in U))]
    return typ,sup,vr,er,kr


def submasks(G):
    m=G
    while m:
        yield m
        m=(m-1)&G


def gluerows(n):
    H=C[n];rows=defaultdict(lambda:[0]*len(H.reps))
    for col,G in enumerate(H.reps):
        sub={3:[],4:[],5:[]}
        for m in submasks(G):
            q=info(n,m)
            if q and q[0][0]<=5:sub[q[0][0]].append((m,q))
        for pa,pb in ((3,3),(3,4),(3,5),(4,4),(4,5),(5,5)):
            for a,ia in sub[pa]:
                ta,sa,va,ea,ka=ia
                for b,ib in sub[pb]:
                    if a|b!=G:continue
                    tb,sb,vb,eb,kb=ib
                    if pa==pb==3:
                        rows[('empty',ta,0,tb,0)][col]+=1
                    if pa==3 and pb==4:
                        for v in va.keys()&vb.keys():
                            rows[('vertex',ta,va[v],tb,vb[v])][col]+=1
                    if (pa,pb) in ((3,5),(4,4)):
                        for e in ea.keys()&eb.keys():
                            rows[('edge',ta,ea[e],tb,eb[e])][col]+=1
                    if (pa,pb) in ((4,5),(5,5)):
                        for r in ka.keys()&kb.keys():
                            if r.bit_count()==pa+pb-6:
                                rows[('clique'+str(r.bit_count()),ta,ka[r],tb,kb[r])][col]+=1
    return rows


def multiplicity(typ,role,kind):
    n,m=typ;c=C[n]
    if kind=='empty':return 1
    d={'vertex':c.vrole,'edge':c.erole,'clique3':c.krole,'clique4':c.krole}[kind]
    return sum(k[0]==m and v==role for k,v in d.items())


def ambient_counts(G):
    out=Counter()
    for m in submasks(G):
        q=info(6,m)
        if q:out[q[0]]+=1
    return out


def ambient_audit(rows):
    H=C[6];keys=set().union(*(r.keys() for r in rows.values()));checks=0
    def mask(edges):return sum(1<<H.idx[e] for e in edges)
    examples=[mask(H.E),mask(e for e in H.E if (e[0]<3)!=(e[1]<3)),
              mask(e for e in H.E if e[0]//2!=e[1]//2),
              mask(tuple(sorted((i,(i+1)%6))) for i in range(6))]
    for G in examples:
        counts=ambient_counts(G);m=G.bit_count();v=6;T=counts[(3,C[3].reps[0])]
        K4=counts[(4,(1<<6)-1)];d=2*m//v
        for k in keys:
            kind,ta,ra,tb,rb=k;ma=multiplicity(ta,ra,kind);mb=multiplicity(tb,rb,kind)
            num=ma*mb*counts[ta]*counts[tb]
            den={'empty':1,'vertex':v,'edge':m,'clique3':T,'clique4':K4}[kind]
            rhs=Fraction(num,den) if den else 0
            assert den or num==0
            lhs=0
            for n in range(3,7):
                lhs+=sum(c*counts[(n,g)] for c,g in zip(rows[n].get(k,[0]*len(C[n].reps)),C[n].reps))
            assert lhs==rhs,(G,k,lhs,rhs)
            checks+=1
        C4=counts[(4,0x1e)]
        D4=counts[(4,0x1f)]
        assert C[4].reps==[0x1e,0x1f,0x3f]
        assert counts[(5,0xcf)]==v*comb(3*T//v,2)-2*D4
        assert counts[(5,0xdd)]==Fraction(12*T*C4,m)-4*D4
    return checks


if __name__=='__main__':
    assert [len(C[n].reps) for n in range(3,7)]==[1,3,11,61]
    rows={n:gluerows(n) for n in range(3,7)}
    print('ambient exact product checks:',ambient_audit(rows))
    H=C[6];pr=list(zip(*(H.poly(g) for g in H.reps)))
    assert rank(pr)[0]==16
    stages=[('empty',),('empty','vertex'),('empty','vertex','edge'),
            ('empty','vertex','edge','clique3'),('empty','vertex','edge','clique3','clique4')]
    for kinds,target in zip(stages,[17,21,47,51,51]):
        rr,rref=rank(pr+[row for k,row in rows[6].items() if k[0] in kinds])
        unique=[next(i for i,x in enumerate(row) if x) for row in rref if sum(bool(x) for x in row)==1]
        assert rr==target
        if target==47:assert len(unique)==37
        if target==51:assert len(unique)==41
        print(kinds,'rank',rr,'individual counts',len(unique))
        if target in (47,51):print('determined masks:',[hex(H.reps[i]) for i in unique])
