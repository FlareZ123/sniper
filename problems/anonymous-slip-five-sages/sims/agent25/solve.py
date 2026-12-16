#!/usr/bin/env python3
"""Exact independent Boolean encoding of the ordered-neighbor model.
The variable order is lexicographic on (left,self,right), -1 absent.
No restricted endpoint variation, label equivariance, or sparse-color premise.
"""
from itertools import permutations, combinations, product
from collections import Counter
import argparse,json,hashlib,time
P=list(permutations(range(5)))
V=sorted({(-1,p[0],p[1]) for p in P}|{(p[3],p[4],-1) for p in P}|{p[i:i+3] for p in P for i in range(3)})
I={v:i for i,v in enumerate(V)}
R=[tuple(I[v] for v in [(-1,p[0],p[1]),p[:3],p[1:4],p[2:],(p[3],p[4],-1)]) for p in P]
E=[(i,j,tuple(sorted(set(r)-set(s))),tuple(sorted(set(s)-set(r)))) for i,r in enumerate(R) for j,s in enumerate(R[:i]) if set(r)&set(s)]
assert (len(V),len(R),len(E))==(100,120,1260)
assert Counter(len(a) for i,j,a,b in E)=={3:240,4:1020}
assert Counter(v for r in R for v in r)=={i:6 for i in range(100)}
H=[(i,j,5-i-j) for i in range(6) for j in range(6-i)]
def check(colors):
    assert len(colors)==100 and set(colors)<=set(range(3))
    h=[tuple(sum(colors[v]==c for v in r) for c in range(3)) for r in R]
    return [(P[i],P[j],h[i]) for i,j,a,b in E if h[i]==h[j]]
class CNF:
    def __init__(self):self.n=300;self.clauses=[];self.eq={}
    @staticmethod
    def x(v,c):return 3*v+c+1
    def new(self):self.n+=1;return self.n
    def add(self,*a):
        a=tuple(dict.fromkeys(a));assert a and all(x and abs(x)<=self.n for x in a)
        if not any(-x in a for x in a):self.clauses.append(a)
    def one(self,a):
        self.add(*a)
        for p,q in combinations(a,2):self.add(-p,-q)
    def same(self,u,v):
        if u>v:u,v=v,u
        assert u!=v
        if (u,v) not in self.eq:
            e=self.new();self.eq[u,v]=e
            for c in range(3):
                x,y=self.x(u,c),self.x(v,c)
                self.add(-x,-y,e);self.add(-e,-x,y);self.add(-e,-y,x)
        return self.eq[u,v]
    def match(self):
        for _,_,a,b in E:
            for q in permutations(b):self.add(*(-self.same(u,v) for u,v in zip(a,q)))
    def hist(self):
        hs=[]
        for r in R:
            hh=[self.new() for h in H];hs.append(hh);self.one(hh)
            for z,h in zip(hh,H):
                for c,k in enumerate(h):
                    for a in combinations(r,k+1):self.add(-z,*(-self.x(v,c) for v in a))
                    for a in combinations(r,6-k):self.add(-z,*(self.x(v,c) for v in a))
        for i,j,_,_ in E:
            for u,v in zip(hs[i],hs[j]):self.add(-u,-v)
    def lex(self,perm,colperm,limit):
        # Sound lex-leader prefix. "prev" is equality of all earlier compared entries.
        prev=None
        for i in range(limit):
            j=perm[i]
            if i==j and colperm==(0,1,2):continue
            eq=self.new()
            for a,b in product(range(3),repeat=2):
                if i==j and a!=b:continue
                x,y=self.x(i,a),self.x(j,b);cb=colperm[b]
                if a>cb:self.add(*([-prev] if prev else []),-x,-y)
                if a==cb:self.add(*([-prev] if prev else []),-x,-y,eq)
                else:self.add(-eq,-x,-y)
            if prev:self.add(-eq,prev)
            prev=eq
    def symmetry(self,mode):
        if mode=='none':return
        self.add(self.x(0,0))
        identity=tuple(range(100));colors=list(permutations(range(3)))
        for c in colors[1:]:self.lex(identity,c,100)
        if mode=='color':return
        if mode=='generators':
            actions=[]
            for k in range(4):
                p=list(range(5));p[k],p[k+1]=p[k+1],p[k];actions.append((p,False))
            actions.append((list(range(5)),True));limit=100
        else:
            actions=[(p,rev) for p in P for rev in (False,True) if p!=tuple(range(5)) or rev]
            limit=int(mode)
        for p,rev in actions:
            def g(v):
                t=tuple(p[a] if a!=-1 else -1 for a in v)
                return t[::-1] if rev else t
            self.lex(tuple(I[g(v)] for v in V),(0,1,2),limit)
    def dump(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.clauses)}\n')
            f.writelines(' '.join(map(str,c))+' 0\n' for c in self.clauses)
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--encoding',choices=['match','hist','both'],default='match')
    p.add_argument('--symmetry',default='generators')
    p.add_argument('--solver',default='glucose4')
    p.add_argument('--budget',type=int,default=3000000)
    p.add_argument('--out',default='sages')
    p.add_argument('--encode-only',action='store_true')
    a=p.parse_args()
    c=CNF()
    for i in range(100):c.one([c.x(i,k) for k in range(3)])
    if a.encoding in ('match','both'):c.match()
    if a.encoding in ('hist','both'):c.hist()
    c.symmetry(a.symmetry);c.dump(a.out+'.cnf')
    digest=hashlib.sha256(open(a.out+'.cnf','rb').read()).hexdigest()
    print('MODEL',len(V),len(P),len(E),c.n,len(c.clauses),a.encoding,a.symmetry,digest,flush=True)
    if a.encode_only:return
    from pysat.solvers import Solver
    with Solver(name=a.solver,bootstrap_with=c.clauses,with_proof=True) as s:
        if a.budget>0:s.conf_budget(a.budget)
        t=time.monotonic();result=s.solve_limited();stats=s.accum_stats()
        print('SOLVER',a.solver,'result',result,'seconds',time.monotonic()-t,'stats',stats,flush=True)
        if result is True:
            m=set(s.get_model())
            colors=[next(k for k in range(3) if c.x(i,k) in m) for i in range(100)]
            assert not check(colors)
            json.dump({'views':V,'colors':colors},open(a.out+'.solution.json','w'))
            print('SAT_LITERAL_CHECK_PASS',colors,flush=True)
        elif result is False:
            proof=s.get_proof()
            assert proof and proof[-1].strip()=='0'
            with open(a.out+'.drup','w') as f:
                for line in proof:f.write(line+'\n')
            print('UNSAT_PROOF_PROPOSED',len(proof),flush=True)
        else:print('UNKNOWN_NO_EXCLUSION',flush=True)
if __name__=='__main__':main()
