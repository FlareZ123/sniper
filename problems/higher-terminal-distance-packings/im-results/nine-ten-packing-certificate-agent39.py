#!/usr/bin/env python3
"""Nine/ten-label floor-packing theorem: exact rational certificates.

Read nine-ten-packing-agent39.md for the mathematical reduction.
Run with Python 3 (standard library only). No LP solver, floating-point
arithmetic, packing-number cutoff, or external data file is required.
Each certificate is a sparse nonnegative integer combination of necessary
linear inequalities, checked to contradict nonnegativity of the variables.
"""
import base64
import itertools as it
import zlib
from functools import lru_cache

CASES = [(2,1,1,1,1,1,1,1),(1,)*9]

@lru_cache(None)
def threshold_graphs(V):
    """All labeled graphs obtained by appending an isolate or universal."""
    if len(V)<=1:
        return {frozenset()}
    ans=set()
    for v in V:
        U=tuple(w for w in V if w!=v)
        incident=frozenset(tuple(sorted((v,w))) for w in U)
        for g in threshold_graphs(U):
            ans.add(g)
            ans.add(g|incident)
    return ans

@lru_cache(None)
def matching_number(g):
    if not g:
        return 0
    e=next(iter(g))
    rest=frozenset(f for f in g if not (set(e)&set(f)))
    return max(matching_number(g-{e}),1+matching_number(rest))


def patterns(R,doubled):
    if doubled:
        # Pairwise intersecting edges form a star or a triangle.
        ans={frozenset()}
        for v in R:
            U=[w for w in R if w!=v]
            for k in range(1,len(U)+1):
                for S in it.combinations(U,k):
                    ans.add(frozenset(tuple(sorted((v,w))) for w in S))
        for S in it.combinations(R,3):
            ans.add(frozenset(it.combinations(S,2)))
        return ans
    return {g for g in threshold_graphs(R) if matching_number(g)<=2}


class System:
    def __init__(self,w):
        self.w=w
        self.V=tuple(range(len(w)))
        self.R=self.V[2:]
        self.edges=tuple(it.combinations(self.V,2))
        self.off_edges=tuple(it.combinations(self.R,2))
        self.N=len(self.edges)+1
        self.index={e:i for i,e in enumerate(self.edges)}
        self.zero=(0,)*self.N
        self.J=self.q(0,1)
        self.T=self.basis(self.N-1)
        self.rows=[]
        self.build()

    def basis(self,i):
        return tuple(int(k==i) for k in range(self.N))

    def q(self,i,j):
        return self.zero if i==j else self.basis(self.index[tuple(sorted((i,j)))])

    def add(self,*terms):
        return tuple(sum(t[k] for t in terms) for k in range(self.N))

    @staticmethod
    def mul(c,t):
        return tuple(c*x for x in t)

    def sub(self,a,b):
        return self.add(a,self.mul(-1,b))

    def con(self,a,b=None,c=0):
        # Store 2(a-b)*x <= 2c. Sorting rows below are already doubled.
        if b is None:
            b=self.zero
        self.rows.append((self.mul(2,self.sub(a,b)),2*c))

    def build(self):
        w,V,R,J,T=self.w,self.V,self.R,self.J,self.T
        q,add,mul,sub,con=self.q,self.add,self.mul,self.sub,self.con
        doubled=w[0]==2
        con(T,J)
        for i,j in self.edges:
            con(T,q(i,j))               # q_ij >= 1 on compressed support
            con(q(i,j),J,int(doubled))  # q <= M (doubled), q <= j (diameter)
            if i==0:
                con(q(i,j),J)           # b farthest from a
        for i,j,k in it.combinations(V,3):
            xs=[q(i,j),q(i,k),q(j,k)]
            con(add(*xs),mul(2,J),2)
            for t in range(3):
                con(xs[t],add(*(xs[s] for s in range(3) if s!=t),T))
        labs=tuple(i for i in V for _ in range(w[i]))
        for k,m,delta in [(5,6,1),(6,9,2),(7,12,0),(8,16,0)]:
            for S in sorted(set(it.combinations(labs,k))):
                F=add(*(q(i,j) for i,j in it.combinations(S,2)))
                con(F,sub(mul(m,J),mul(delta,T)),m)
        for i,j in self.edges:
            P=sub(add(*(add(q(i,k),q(j,k)) for k in labs)),q(i,j))
            con(add(mul(8,J),T),P,-8)   # pair-deletion lower bound
        g={i:add(*(mul(w[j],q(i,j)) for j in V)) for i in V}
        for i,j in it.permutations(V,2):
            con(sub(g[j],g[i]),sub(q(i,j),mul(int(w[i]==1),T)))
        Z={v:sub(J,add(q(0,v),q(1,v))) for v in R}
        for v in R:
            con(mul(-1,Z[v]),None,2)    # z_v/d = 2+Z_v >= 0
            con(Z[v],T)                # E_v >= -1
        for v,u in zip(R,R[1:]):
            self.rows.append((sub(sub(q(0,v),q(1,v)),sub(q(0,u),q(1,u))),0))
        if not doubled:
            F=add(*(mul(w[i]*w[j],q(i,j)) for i,j in self.edges))
            con(add(mul(20,J),T),F,-20)
        con(T,None,1)                  # 0 <= t=1/d <= 1
        self.base=len(self.rows)
        # Each off pair has three possible rows. Index 3e is a bad-edge
        # row; indices 3e+1 and 3e+2 are available only for good edges.
        for v,u in self.off_edges:
            zz=add(Z[v],Z[u])
            con(mul(-1,zz),None,2)     # z_v+z_u >= 2d
            con(zz,None,-2)            # z_v+z_u < 2d, relaxed to <=
            con(q(v,u),sub(J,add(q(0,v),q(1,u))),2)


# Binary encoding: certificate count, then for each certificate its support
# size and sorted (row-index delta, positive multiplier) pairs. Unsigned
# variable-length integers, zlib compression, base64 for text storage.
PROOFS = [
    """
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
/wdCeWsQ
""",
]


def decode(blob):
    data=zlib.decompress(base64.b64decode(''.join(blob.split()),validate=True))
    pos=0
    def number():
        nonlocal pos
        x=shift=0
        while True:
            if pos>=len(data):
                raise ValueError('truncated certificate')
            c=data[pos];pos+=1
            x|=(c&127)<<shift
            if c<128:
                return x
            shift+=7
    ans=[]
    for _ in range(number()):
        k=number();last=0;C=[]
        for _ in range(k):
            last+=number();C.append((last,number()))
        ans.append(C)
    if pos!=len(data):
        raise ValueError('trailing certificate data')
    return ans


def verify(w,blob,expected_base,expected_patterns):
    P=System(w)
    if P.base!=expected_base:
        raise ValueError('base row mismatch')
    certs=decode(blob)
    cover=[];max_terms=max_multiplier=0
    for k,C in enumerate(certs):
        tot=[0]*P.N;rhs=0;B=G=0;used=set()
        for i,y in C:
            if not 0<=i<len(P.rows) or y<=0 or i in used:
                raise ValueError(f'bad multiplier in certificate {k}')
            used.add(i)
            a,b=P.rows[i]
            for j,v in enumerate(a):
                tot[j]+=y*v
            rhs+=y*b
            if i>=P.base:
                e,t=divmod(i-P.base,3)
                if t==0:B|=1<<e
                else:G|=1<<e
            max_multiplier=max(max_multiplier,y)
        if min(tot)<0 or rhs>=0 or B&G:
            raise ValueError(f'invalid contradiction {k}: {tot}, {rhs}, {B&G}')
        cover.append((B,G))
        max_terms=max(max_terms,len(used))
    ps=patterns(P.R,w[0]==2)
    if len(ps)!=expected_patterns:
        raise ValueError('pattern enumeration mismatch')
    for g in ps:
        mask=sum(1<<e for e,v in enumerate(P.off_edges) if v in g)
        if not any((mask&B)==B and not (mask&G) for B,G in cover):
            raise ValueError(f'uncovered pattern {sorted(g)}')
    print(f'{w}: {len(ps)} patterns covered by {len(certs)} exact certificates; '
          f'maximum support {max_terms}, maximum multiplier {max_multiplier}.')


if __name__=='__main__':
    verify(CASES[0],PROOFS[0],581,192)
    verify(CASES[1],PROOFS[1],802,8863)
    print('Nine-label frontier closed; ten labels follow by averaging.')
