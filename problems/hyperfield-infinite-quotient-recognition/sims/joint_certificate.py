"""Exact joint-witness exclusions for 23 order-seven hyperfields.
Run with Python 3 (standard library only), alongside construct_small.py
and hyper_exact_csp.py. See im-results/joint-witness-exclusions-agent107.md.
A search budget exhaustion is NOT a certificate and triggers assertion failure.
"""
from itertools import product
from functools import lru_cache
from collections import defaultdict
from construct_small import census, canon, witnesses7
from hyper_exact_csp import bits, adds

class System:
    def __init__(self, mons, C=1, maxsupport=None):
        self.mons=tuple(mons)
        self.mi={m:i for i,m in enumerate(mons)}
        self.z=(0,)*len(mons)
        self.P=[self.z]+[t for t in product(range(-C,C+1),repeat=len(mons))
            if any(t) and next(v for v in reversed(t) if v)>0
            and (maxsupport is None or sum(v!=0 for v in t)<=maxsupport)]
        self.idx=I={p:i for i,p in enumerate(self.P)}
        self.N=len(self.P)
        assert len(I)==self.N
        def plus(a,b): return tuple(x+y for x,y in zip(a,b))
        def times(a,b):
            R=defaultdict(int)
            for i,x in enumerate(a):
                if not x:continue
                for j,y in enumerate(b):
                    if y:R[tuple(u+v for u,v in zip(mons[i],mons[j]))]+=x*y
            if any(v and k not in self.mi for k,v in R.items()):return None
            return tuple(R[k] for k in mons)
        A=set();M=set()
        for i,a in enumerate(self.P):
            for j in range(i,self.N):
                b=self.P[j]
                q=plus(a,b)
                if q in I:A.add((i,j,I[q]))
                q=times(a,b)
                if q in I:M.add((i,j,I[q]))
        self.cons=[(0,*x) for x in sorted(A)]+[(1,*x) for x in sorted(M)]
        self.links=[[] for _ in self.P]
        for l,(_,i,j,k) in enumerate(self.cons):
            for v in set([i,j,k]):self.links[v].append(l)
        self.p0=I[self.z]
        self.p1=I[self.poly({(0,)*len(mons[0]):1})]
    def poly(self,d):return tuple(d.get(k,0) for k in self.mons)
    def mono(self,m):return self.idx[self.poly({m:1})]
    def plusone(self,m):return self.idx[self.poly({(0,)*len(m):1,m:1})]

class Solver:
    def __init__(self,S,r):
        self.S=S
        tables=[]
        for T in [[(a,b,c) for a,b in product(range(7),repeat=2) for c in adds(r,a,b)],
                  [(a,b,6 if 6 in (a,b) else (a+b)%6) for a,b in product(range(7),repeat=2)]]:
            arr=[[[0]*7 for _ in range(7)] for _ in range(3)]
            for a,b,c in T:
                arr[0][b][c]|=1<<a
                arr[1][a][c]|=1<<b
                arr[2][a][b]|=1<<c
            tables.append(arr)
        @lru_cache(None)
        def union(t,i,a,b):
            u=0;T=tables[t][i]
            for x in bits[a]:
                for y in bits[b]:u|=T[x][y]
            return u
        self.union=union
    def solve(self,fixed,limit=100000):
        S=self.S;D=[127]*S.N;D[S.p0]=64;D[S.p1]=1;cnt=0
        for i,v in fixed.items():D[i]&=1<<v
        if not all(D):return False,0
        u=self.union
        def dfs(D,init):
            nonlocal cnt
            cnt+=1
            if cnt>limit:return 'unknown'
            Q=list(init);pending=set(Q)
            while Q:
                l=Q.pop();pending.remove(l)
                t,i,j,k=S.cons[l];x,y,z=D[i],D[j],D[k]
                for a,m in ((i,u(t,0,y,z)),(j,u(t,1,x,z)),(k,u(t,2,x,y))):
                    old=D[a];new=old&m
                    if not new:return False
                    if new!=old:
                        D[a]=new
                        for l1 in S.links[a]:
                            if l1 not in pending:Q.append(l1);pending.add(l1)
            if all(m&(m-1)==0 for m in D):return True
            i=min((i for i,m in enumerate(D) if m&(m-1)),
                  key=lambda i:(D[i].bit_count(),-len(S.links[i])))
            for v in bits[D[i]]:
                E=D.copy();E[i]=1<<v
                s=dfs(E,S.links[i])
                if s:return s
            return False
        return dfs(D,range(len(S.cons))),cnt

# Each entry is (negative-one label, canonical addition row, required witness pairs).
C11=[
(3,(7,19,39,127,57,41),((0,1),(0,2))),
(3,(11,39,55,127,61,51),((0,3),(2,1))),
(3,(15,19,39,127,57,41),((0,3),(2,1))),
(3,(23,27,37,127,25,45),((0,1),(0,2))),
(3,(27,11,39,127,57,37),((0,3),(2,1))),
(3,(31,27,39,127,57,45),((0,3),(2,1))),
(3,(39,19,45,127,27,41),((0,1),(0,2))),
(3,(39,19,47,127,59,41),((0,1),(0,2))),
(3,(43,39,63,127,63,51),((0,3),(2,1))),
(3,(47,19,47,127,59,41),((0,3),(2,1))),
(3,(63,27,47,127,59,45),((0,3),(2,1)))]
C5=[
(3,(19,47,55,127,61,55),((1,2),(2,1))),
(3,(23,27,39,127,57,45),((0,1),(0,2))),
(3,(19,11,39,127,57,37),((0,1),(2,1))),
(3,(43,39,61,127,31,51),((0,1),(0,5))),
(3,(55,27,47,127,59,45),((0,1),(2,1)))]
C3=[
(0,(127,27,61,63,31,45),((1,3),(1,4),(2,4))),
(3,(21,27,7,127,49,45),((0,2),(0,4),(2,1))),
(3,(47,19,45,127,27,41),((0,1),(0,3),(0,5)))]
C4=[
(3,(15,55,53,127,29,59),((0,1),(0,2),(0,3))),
(3,(27,47,53,127,29,55),((0,3),(0,4),(1,2))),
(3,(31,27,37,127,25,45),((0,1),(0,2),(0,3))),
(3,(31,63,53,127,29,63),((0,2),(0,3),(0,4)))]
GROUPS=[(2,1,None,C11),(2,2,None,C5),(3,1,3,C3),(3,1,4,C4)]
BAD={(0,(127,47,39,27,57,55)),(3,(1,3,7,127,49,33)),
     (3,(5,55,21,127,21,59)),(3,(35,39,61,127,31,51)),
     (3,(35,39,63,127,63,51))}
def fixed_pairs(S,n,T):
    vs=[tuple(int(i==j) for i in range(n)) for j in range(n)]
    return {k:c for x,(a,b) in zip(vs,T) for k,c in ((S.mono(x),a),(S.plusone(x),b))}
def main():
    full={(e,r) for e in [0,3] for r in census(6,e) if r[e]==127}
    good={canon(T) for T in witnesses7()}
    proved=set(BAD)
    assert len(full)==64 and len(good)==27 and not (proved & good) and proved<=full
    for n,C,support,rows in GROUPS:
        S=System(list(product((0,1),repeat=n)),C,support)
        print('system',n,C,support,S.N,len(S.cons),flush=True)
        for e,r,T in rows:
            assert (e,r) in full-good-proved
            assert len(T)==n and all(r[b]>>c&1 for b,c in T)
            a,k=Solver(S,r).solve(fixed_pairs(S,n,T))
            print(e,r,T,a,k,flush=True)
            assert a is False, 'not a proved contradiction'
            proved.add((e,r))
    assert len(proved)==28
    rem=sorted(full-good-proved)
    assert len(rem)==9
    print('27 constructions; 28 excluded; remaining nine:')
    for e,r in rem:print(e,r)
if __name__=='__main__':main()
