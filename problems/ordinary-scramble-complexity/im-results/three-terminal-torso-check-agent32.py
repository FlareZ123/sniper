#!/usr/bin/env python3
"""Finite checks of three-terminal torso identities and long-cycle lift monotonicity."""
from itertools import combinations
from random import Random


def cost(es,S):
    return sum(w for a,b,w in es if (a in S)!=(b in S))


def local(anchors,vs,es):
    opts={}
    for bits in range(1<<len(anchors)):
        A=frozenset(a for i,a in enumerate(anchors) if bits>>i&1)
        cand=[frozenset(v for i,v in enumerate(vs) if t>>i&1) for t in range(1<<len(vs))]
        vals=[cost(es,A|S) for S in cand];m=min(vals)
        opts[A]=(m,[S for S,z in zip(cand,vals) if z==m])
    u=[opts[frozenset([a])][0] for a in anchors]
    if len(anchors)==2:C={(anchors[0],anchors[1]):2*u[0]}
    elif len(anchors)==3:
        C={(a,b):u[i]+u[j]-u[3-i-j] for i,a in enumerate(anchors)
           for j,b in enumerate(anchors) if i<j}
        assert min(C.values())>=0
        for (a,b),c in C.items():
            if c==0:
                assert all(not S&T for S in opts[frozenset([a])][1]
                           for T in opts[frozenset([b])][1])
    else:C={}
    assert all(2*m==cost([(a,b,c) for (a,b),c in C.items()],A)
               for A,(m,S) in opts.items())
    return opts,C


def random_limbs():
    rng=Random(32);zero=0
    for _ in range(1000):
        n=rng.randint(1,4);vs=list(range(3,3+n));A=[0,1,2]
        es=[(v,rng.choice(vs[:i]),rng.randint(1,3)) for i,v in enumerate(vs) if i]
        for a in A:es.append((a,rng.choice(vs),rng.randint(1,4)))
        for a,b in combinations(A+vs,2):
            if b in vs and rng.random()<.25:es.append((a,b,rng.randint(1,3)))
        opts,C=local(A,vs,es);zero+=0 in C.values()
        minimal=[min(opts[frozenset([a])][1],key=lambda S:(len(S),tuple(sorted(S)))) for a in A]
        assert all(not S&T for S,T in combinations(minimal,2))
    assert zero==456
    print('random 3-terminal cut functions: 1000;',zero,'zero-weight cases')


class Cycle:
    def __init__(self,lens,d):
        self.l=len(lens);self.d=d;self.beads=[];self.n=0;self.edges=[];self.limbs=[]
        self.bead={};self.cap=[2*d]*self.l
        for i,m in enumerate(lens):
            U=list(range(self.n,self.n+m));self.n+=m;self.beads.append(U)
            self.bead.update({a:i for a in U})
            self.edges += [(a,b,2*d+1) for a,b in combinations(U,2)]
        self.X=set(range(self.n));self.canonical=dict(self.bead)
    def interface(self,a,b):
        i,j=self.bead[a],self.bead[b]
        if i==j:return None
        if (i+1)%self.l==j:return i
        assert (j+1)%self.l==i
        return j
    def limb(self,A,weights):
        vs=[self.n];es=[(a,self.n,w) for a,w in zip(A,weights)]
        opts,C=local(A,vs,es)
        debit=[0]*self.l
        for (a,b),c in C.items():
            if c and self.bead[a]!=self.bead[b]:debit[self.interface(a,b)]+=c
        if any(x>y for x,y in zip(debit,self.cap)):return False
        self.cap=[y-x for x,y in zip(debit,self.cap)]
        self.edges+=es;self.n+=1;self.limbs.append((A,vs,es,opts,C))
        isol={a:min(opts[frozenset([a])][1],key=lambda S:(len(S),tuple(sorted(S)))) for a in A}
        zero=[(a,b) for (a,b),c in C.items() if not c]
        assigned={}
        if len(A)==2:
            a,b=A
            assigned={v:self.bead[a] if v in isol[a] else self.bead[b] for v in vs}
        else:
            if zero:
                a,b=zero[0];h=next(x for x in A if x not in (a,b))
                assigned={v:self.bead[a] if v in isol[a] else self.bead[b] if v in isol[b] else self.bead[h] for v in vs}
            else:
                groups=[self.bead[a] for a in A]
                maj=next((x for x in groups if groups.count(x)>=2),-1)
                for v in vs:
                    assigned[v]=next((self.bead[a] for a in A if v in isol[a]),maj)
        self.canonical.update(assigned)
        return True
    def finish(self,rng):
        for i,z in enumerate(self.cap):
            assert z%2==0
            if z:self.edges.append((rng.choice(self.beads[i]),rng.choice(self.beads[(i+1)%self.l]),z//2))
    def lifts(self,i,j):
        B=[];t=(i+1)%self.l
        while True:
            B.append(t)
            if t==j:break
            t=(t+1)%self.l
        S=frozenset(a for a in self.X if self.bead[a] in B)
        entries=[(S,{})]
        for li,(A,vs,es,opts,C) in enumerate(self.limbs):
            aa=frozenset(S&set(A));m,sets=opts[aa]
            cross={self.interface(a,b) for (a,b),c in C.items() if c and ((a in aa)!=(b in aa))}
            if (i+1)%self.l!=j and (j+1)%self.l!=i and cross:assert len(cross)==1
            new=[]
            for T,sig in entries:
                for R in sets:
                    sig1=dict(sig)
                    for e in cross:sig1[e]=sig1.get(e,())+((li,tuple(sorted(R))),)
                    new.append((T|R,sig1))
            entries=new
        assert all(cost(self.edges,T)==2*self.d for T,_ in entries)
        return S,entries
    def check(self):
        full=frozenset(range(self.n));l=self.l;rep=set();pair={};mon=force=0
        for i,j in combinations(range(l),2):
            S,E=self.lifts(i,j);pair[i,j]=(S,E)
            rep.update(T if 0 in T else full-T for T,s in E)
            if l>=4:
                B={self.bead[a] for a in S};T=frozenset(v for v in full if self.canonical[v] in B)
                assert T in [T for T,s in E]
                if (i+1)%l!=j and (j+1)%l!=i:
                    for p in range(l):
                        if p in (i,(i+1)%l,j,(j+1)%l):continue
                        W={v for v in full if self.canonical[v]==p}
                        for T,s in E:
                            assert W<=T if p in B else not(W&T)
                            force+=1
            else:
                for B in ({self.bead[a] for a in S},{self.bead[a] for a in self.X-S}):
                    if len(B)==1:
                        T=frozenset(v for v in full if self.canonical[v] in B)
                        assert cost(self.edges,T)==2*self.d
        actual=set()
        for m in range(1,1<<(self.n-1)):
            T=frozenset([0]+[v for v in range(1,self.n) if not(m>>(v-1)&1)])
            if T&self.X and self.X-T and cost(self.edges,T)<=2*self.d:actual.add(T)
        assert actual==rep
        if l>=4:
            for p,q in combinations(range(l),2):
                P=list(range(p,q));Q=list(range(q,l))+list(range(p))
                def entries(e,f):
                    i,j=sorted((e,f));S,E=pair[i,j]
                    if (i+1)%l==j or (j+1)%l==i:return []
                    if any(self.bead[a]==p for a in S):return E
                    result=[]
                    for T,sig in E:
                        ss={}
                        for z,lis in sig.items():
                            ss[z]=tuple((li,tuple(sorted(set(self.limbs[li][1])-set(R)))) for li,R in lis)
                        result.append((full-T,ss))
                    return result
                for A,B in ((P,Q),(list(reversed(Q)),P)):
                    for f in B:
                        for e,e2 in combinations(A,2):
                            for T,s in entries(e,f):
                                for T2,s2 in entries(e2,f):
                                    if s.get(f,())==s2.get(f,()):assert T<=T2;mon+=1
        return len(rep),mon,force


def cycles():
    rng=Random(321);tot=checks=forces=cases=0
    for l in (3,4,5,6):
        for trial in range(10):
            lens=[1+(rng.random()<.3) for _ in range(l)];G=Cycle(lens,2)
            if l==3:
                for _ in range(2):G.limb([rng.choice(U) for U in G.beads],[1,1,1])
            else:
                for i in range(l):
                    if rng.random()<.5 and G.n<12:
                        A=[rng.choice(G.beads[(i+j)%l]) for j in range(3)]
                        G.limb(A,[1,2,1])
            for i,U in enumerate(G.beads):
                W=G.beads[(i+1)%l]
                if G.n<12 and rng.random()<.5:
                    if len(U)>=2:G.limb([U[0],U[1],W[0]],[1,1,1])
                    elif len(W)>=2:G.limb([U[0],W[0],W[1]],[1,1,1])
                    else:G.limb([U[0],W[0]],[1,1])
            G.finish(rng)
            if G.n>12:continue
            a,b,c=G.check();tot+=a;checks+=b;forces+=c;cases+=1
    assert (cases,tot,checks,forces)==(40,589,1988,325)
    print('cycle torsos:',cases,'graphs;',tot,'lifted cuts;',checks,'monotone-lift pairs;',forces,'intact-bead checks')


if __name__=='__main__':
    random_limbs();cycles()
