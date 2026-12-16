#!/usr/bin/env python3
"""Exact small regression for guarded robust gates and selector assembly."""
from itertools import combinations
from pathlib import Path
import runpy
shared=runpy.run_path(str(Path(__file__).with_name('gp-mode-gate-agent18.py')))
Graph,bits,mask,Gate=(shared[k] for k in ('Graph','bits','mask','Gate'))

class Solver:
    def __init__(self,Q):
        self.Q=Q
        self.cs=tuple(Q.cliques())
        self.N=tuple(Q.adj)
    def solve(self,required=(),excluded=()):
        required=tuple(required);excluded=tuple(excluded)
        R=mask(required);F=mask(excluded)
        if R&F or any(self.N[v]&R for v in required):return None
        for v in required:F|=self.N[v]
        def go(R,F):
            while True:
                best=None;nb=1000000000
                for c in self.cs:
                    if c&R:continue
                    A=c&~F;k=A.bit_count()
                    if k==0:return None
                    if k<nb:best,nb=A,k
                    if k==1:break
                if best is None:return R
                if nb>1:break
                v=best.bit_length()-1
                R|=best;F|=self.N[v]
            for v in bits(best):
                ans=go(R|(1<<v),F|self.N[v])
                if ans is not None:return ans
            return None
        return go(R,F)

def np_robust(B,h=3):
    Q=Graph()
    for v in B.names:Q.vertex(('base',v))
    for u in range(len(B.names)):
        for v in bits(B.adj[u]&~((1<<(u+1))-1)):Q.edge(u,v)
    ports=[Q.vertex(('guard',j)) for j in range(h)]
    constraints=[]
    for i,C in enumerate(B.cliques()):
        S=[Q.vertex(('slack',i,j)) for j in range(h)]
        M=[Q.vertex(('mate',i,j)) for j in range(h)]
        Q.clique(list(bits(C))+S)
        constraints.append(mask(list(bits(C))+S))
        for g,s,m in zip(ports,S,M):
            Q.clique([g,s,m]);constraints.append(mask([g,s,m]))
    assert set(constraints)==set(Q.cliques())
    return Q,ports

def twins(Q,ports):
    for r in ports:
        old=list(bits(Q.adj[r]));t=Q.vertex(('twin',r))
        Q.edge(r,t)
        for v in old:Q.edge(v,t)
    return Q,ports

def verify_np(B):
    Q,R=np_robust(B);s=Solver(Q);truth=Solver(B).solve() is not None
    assert (s.solve(R) is not None)==truth
    count=0
    for u,v in combinations(range(len(Q.names)),2):
        if not Q.adj[u]>>v&1:
            assert s.solve([u,v]) is not None
            count+=1
    twins(Q,R);s=Solver(Q)
    for v in range(len(Q.names)):
        assert s.solve([v],[r for r in R if r!=v]) is not None
    return len(Q.names),count,truth

def copy(Q,H,tag):
    V=[Q.vertex((tag,n)) for n in H.names]
    for u in range(len(H.names)):
        for v in bits(H.adj[u]&~((1<<(u+1))-1)):Q.edge(V[u],V[v])
    return V

def assemble(branches):
    Q=Graph();p,q=[Q.vertex(x) for x in ('p','q')]
    sel=[Q.vertex(('selector',i)) for i in range(len(branches))];Q.clique(sel)
    expected=[mask(sel)];groups=[];reqs=[];loc={};logic={}
    for t,gs in enumerate(branches):
        for j,(H,R) in enumerate(gs):
            V=copy(Q,H,(t,j));k=len(groups)
            groups.append((H,R,V));loc.update({v:(k,u) for u,v in enumerate(V)})
            expected.extend(mask(V[u] for u in bits(c)) for c in H.cliques())
            for rr in R:
                r=V[rr];i=len(reqs)
                S=[Q.vertex(('slack',t,j,r,k)) for k in range(3)]
                M=[Q.vertex(('mate',t,j,r,k)) for k in range(3)]
                T=[p,q,sel[t]];reqs.append((t,k,rr,r,S,M,T))
                for j0,v in enumerate(S):logic[v]=(i,j0,0)
                for j0,v in enumerate(M):logic[v]=(i,j0,1)
                Q.clique([r]+S);expected.append(mask([r]+S))
                for g,s,m in zip(T,S,M):
                    Q.clique([g,s,m]);expected.append(mask([g,s,m]))
    assert set(expected)==set(Q.cliques())
    return Q,p,q,sel,groups,reqs,loc,logic,expected

class Assembly:
    def __init__(self,branches):
        self.Q,self.p,self.q,self.sel,self.groups,self.reqs,self.loc,self.logic,self.cs=assemble(branches)
        self.solvers=[Solver(g) for g,r,v in self.groups];self.cache={}
    def local(self,k,R,F):
        key=k,tuple(sorted(R)),tuple(sorted(F))
        if key not in self.cache:self.cache[key]=self.solvers[k].solve(R,F)
        return self.cache[key]
    def extend(self,pair,active=None):
        Q,p,q,sel=self.Q,self.p,self.q,self.sel
        pair=set(pair)
        if p in pair and q in pair and active is None:
            return next((A for t in range(len(sel)) if (A:=self.extend(pair,t)) is not None),None)
        R=[set() for _ in self.groups];F=[set() for _ in self.groups]
        off=set();blocked={};forced={}
        for v in pair:
            if v in self.loc:k,u=self.loc[v];R[k].add(u)
            if v in self.logic:
                i,j,typ=self.logic[v];t,k,rr,r,S,M,T=self.reqs[i]
                off.add(T[j])
                if typ==0:forced[i]=j;F[k].add(rr)
                else:blocked.setdefault(i,set()).add(j)
        for i,(t,k,rr,r,S,M,T) in enumerate(self.reqs):
            if all(g in pair or j in blocked.get(i,set()) for j,g in enumerate(T[:2])):
                if active is None:off.add(sel[t])
        if active is not None:
            s=sel[active]
            for t,k,rr,r,S,M,T in self.reqs:
                if t==active:R[k].add(rr)
        else:
            specified=pair&set(sel)
            if specified:s=next(iter(specified))
            else:s=next(v for v in sel if v not in off)
        assert s not in off
        on=(pair&{p,q})|{s};assert not (on&off)
        A=mask(on)
        for k,(_,_,V) in enumerate(self.groups):
            a=self.local(k,R[k],F[k])
            if a is None:return None
            A|=mask(V[u] for u in bits(a))
        for i,(t,k,rr,r,S,M,T) in enumerate(self.reqs):
            if A>>r&1:assert i not in forced
            else:
                allowed=[j for j in range(3) if T[j] not in on and j not in blocked.get(i,set())]
                if i in forced:
                    j=forced[i];assert j in allowed
                else:
                    if not allowed:return None
                    j=allowed[0]
                A|=1<<S[j]
            for j in range(3):
                if T[j] not in on and not A>>S[j]&1:A|=1<<M[j]
        assert all(A>>v&1 for v in pair)
        assert all((A&c).bit_count()==1 for c in self.cs)
        assert all(not (Q.adj[v]&A) for v in bits(A))
        return A

def mkbase(n,edges):
    G=Graph()
    for i in range(n):G.vertex(i)
    for u,v in edges:G.edge(u,v)
    return G

def synth_gate(truth):
    B=mkbase(2,[(0,1)]) if truth else mkbase(5,[(i,(i+1)%5) for i in range(5)])
    return twins(*np_robust(B))

def verify_assembly(flags,full=True):
    branches=[[synth_gate(a),synth_gate(b)] for a,b in flags]
    asm=Assembly(branches);Q,p,q=asm.Q,asm.p,asm.q
    expected=any(a and b for a,b in flags)
    assert (asm.extend([p,q]) is not None)==expected
    n=len(Q.names);count=0
    if full:
        for u,v in combinations(range(n),2):
            if (u,v)==(p,q) or Q.adj[u]>>v&1:continue
            assert asm.extend([u,v]) is not None,(u,v,Q.names[u],Q.names[v])
            count+=1
    return n,len(asm.cs),count,expected

if __name__=='__main__':
    for n,E in [(1,[]),(2,[(0,1)]),(3,[(0,1),(1,2),(0,2)]),(5,[(i,(i+1)%5) for i in range(5)]),(4,[(0,1),(1,2),(2,3)])]:
        print('NP robust',n,E,verify_np(mkbase(n,E)),flush=True)
    for f in [[(True,False),(False,True),(False,False)],[(True,False),(True,True),(False,True)]]:
        print('assembly',f,verify_assembly(f),flush=True)
    sat_gate=Gate(3,[((i,0),) for i in range(3)],2)
    unsat_gate=Gate(4,[((i,0),) for i in range(3)]+[((3,0),),((3,1),)],2)
    def co(g):return twins(g.g.complement(),[g.index[k,()] for k in range(3)])
    mixed=[[synth_gate(True),co(sat_gate)],[synth_gate(False),co(unsat_gate)],[synth_gate(True),co(unsat_gate)]]
    asm=Assembly(mixed);Q,p,q=asm.Q,asm.p,asm.q
    assert asm.extend([p,q]) is not None
    import random
    rng=random.Random(18);n=len(Q.names);count=0
    for _ in range(4000):
        u,v=sorted(rng.sample(range(n),2))
        if (u,v)==(p,q) or Q.adj[u]>>v&1:continue
        assert asm.extend([u,v]) is not None;count+=1
    print('mixed actual gates',n,len(asm.cs),count,'nonadjacent pairs plus test edge PASS',flush=True)
    print('PASS')
