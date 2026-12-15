#!/usr/bin/env python3
"""Literal constructive diagnostic for the four-internal-port theorem.
Enumerates admissible active sets on small blocks; proof uses a matching gadget.
No external libraries. Every returned set is checked in the original graph.
"""
from itertools import combinations
from random import Random
from collections import Counter

class Block:
    def __init__(self,lengths,matching):
        self.T=[];self.t=[];self.adj=[];self.e=tuple(matching);self.m=len(self.e)
        for i,k in enumerate(lengths):
            c=tuple(range(len(self.t),len(self.t)+k));self.T.append(c)
            self.t += [i]*k;self.adj += [set() for _ in c]
            for a,b in zip(c,c[1:]+c[:1]):self.adj[a].add(b);self.adj[b].add(a)
        self.mate={}
        for a,b in self.e:
            assert a!=b and b not in self.adj[a] and a not in self.mate and b not in self.mate
            self.adj[a].add(b);self.adj[b].add(a);self.mate[a]=b;self.mate[b]=a
        self.I=set(self.mate);self.P=set(range(len(self.t)))-self.I
        self.ports=[set(c)&self.I for c in self.T];self.r=list(map(len,self.ports))
        assert all(r in (0,2,3,4) for r in self.r)
        assert self.bridgeless()
        self.states=[]
        for mask in range(1<<self.m):
            A={v for j,e in enumerate(self.e) if mask>>j&1 for v in e}
            if all(len(A&q) in (0,2) and (r!=4 or len(A&q)==2) for r,q in zip(self.r,self.ports)):
                self.states.append(A)
        assert self.states
    def bridgeless(self):
        for omit in [-1]+list(range(self.m)):
            seen={0}
            while True:
                s=seen|{self.t[b] for i,(a,b) in enumerate(self.e) if i!=omit and self.t[a] in seen}|{self.t[a] for i,(a,b) in enumerate(self.e) if i!=omit and self.t[b] in seen}
                if s==seen:break
                seen=s
            if len(seen)!=len(self.T):return False
        return True
    def valid(self,S):return all(len(self.adj[v]&S)==2 for v in S)
    def weight(self,S):return len(S&self.I)
    def arcs(self,i,a,b):
        c=self.T[i];j=c.index(a);k=c.index(b);n=len(c)
        if (j-k)%n in (1,n-1):return [{a,b}]
        return [{c[(j+d*s)%n] for s in range(((k-j)*d)%n+1)} for d in (1,-1)]
    def describe(self,A):
        zero=set();W={};B=set()
        for i,c in enumerate(self.T):
            q=A&self.ports[i]
            if not q:B.add(i);continue
            a,b=sorted(q);arcs=self.arcs(i,a,b)
            free=[s for s in arcs if not (s&self.I)-A]
            if free:zero|=free[0]
            else:
                assert self.r[i]==4 and len(arcs)==2 and all(len((s&self.I)-A)==1 for s in arcs)
                W[i]={next(iter((s&self.I)-A)):s for s in arcs}
        return zero,W,B
    def walk(self,W,i,v):
        """Follow row choices to a terminal, or around a cycle."""
        out={}
        while i not in out:
            out[i]=v;w=self.mate[v];j=self.t[w]
            if j not in W:return out,w
            i=j;v=next(x for x in W[i] if x!=w)
        return out,None
    def components(self,W):
        seen=set();out=[]
        for i in W:
            if i in seen:continue
            cc={i};stack=[i]
            while stack:
                j=stack.pop()
                for v in W[j]:
                    k=self.t[self.mate[v]]
                    if k in W and k not in cc:cc.add(k);stack.append(k)
            seen|=cc
            ends=[(j,v,self.mate[v]) for j in cc for v in W[j] if self.t[self.mate[v]] not in W]
            assert len(ends) in (0,2)
            out.append((cc,ends))
        return out
    def lift(self,A,p=None,repair=False):
        zero,W,B=self.describe(A);forced=None
        if p is not None:
            assert p not in zero
            if self.t[p] in W:
                i=self.t[p];v=next(v for v,s in W[i].items() if p not in s);forced=(i,v)
        comps=self.components(W);removed=set()
        # Reserve one terminal of each crossing path. A forced row fixes
        # which terminal must remain available. No more than one deletion per path.
        for cc,ends in comps:
            if not ends:continue
            if forced and forced[0] in cc:
                _,terminal=self.walk(W,*forced);assert terminal is not None
                if self.t[terminal] in B:removed.add(self.t[terminal])
            elif all(self.t[e[2]] in B for e in ends):removed.add(self.t[ends[0][2]])
        X=set()
        if repair:
            # Inactive quotient is a forest by maximality of the chosen good state.
            graph={i:[] for i in B}
            for a,b in self.e:
                i,j=self.t[a],self.t[b]
                if i in B and j in B:graph[i].append(j);graph[j].append(i)
            colored={}
            for i in B:
                if i in colored:continue
                colored[i]=0;stack=[i];comp={i}
                while stack:
                    j=stack.pop()
                    for k in graph[j]:
                        if k not in colored:colored[k]=1-colored[j];stack.append(k);comp.add(k)
                        else:assert colored[k]!=colored[j]
                assert sum(len(graph[j]) for j in comp)==2*(len(comp)-1)
            sides=[{i for i in B-removed if colored[i]==s} for s in (0,1)]
            X=max(sides,key=lambda side:sum(self.r[i] for i in side))
            a2=sum(self.r[i]==2 and i not in B for i in range(len(self.T)))
            a3=sum(self.r[i]==3 and i not in B for i in range(len(self.T)))
            b3=sum(self.r[i]==3 for i in B)
            assert 2*a2+a3>=b3 and len(removed)<=len(W)
        S=zero|{v for i in X for v in self.T[i]}
        for cc,ends in comps:
            if forced and forced[0] in cc:
                if ends:
                    _,term=self.walk(W,*forced);assert term is not None and self.t[term] not in X
                    i,v,_=next(e for e in ends if e[2]==term)
                    # Walk from the opposite end toward the forced terminal.
                    j,w,_=next(e for e in ends if e[:2]!=(i,v))
                    choices,_=self.walk(W,j,next(x for x in W[j] if x!=w))
                else:choices,_=self.walk(W,*forced)
                assert choices[forced[0]]==forced[1]
            elif ends:
                i,v,_=next(e for e in ends if self.t[e[2]] not in X)
                j,w,_=next(e for e in ends if e[:2]!=(i,v))
                choices,_=self.walk(W,j,next(x for x in W[j] if x!=w))
            else:
                i=min(cc);choices,_=self.walk(W,i,next(iter(W[i])))
            assert set(choices)==cc
            for i,v in choices.items():S|=W[i][v]
        assert self.valid(S) and (p is None or p not in S)
        return S,len(W),len(removed),len(X)
    def order_ports(self,p):
        i=self.t[p];c=self.T[i];j=c.index(p)
        return [v for v in c[j+1:]+c[:j] if v in self.I]
    def exclude(self,p):
        i=self.t[p];q=self.order_ports(p);assert len(q)==4
        good=[A for A in self.states if A&self.ports[i]!={q[0],q[3]}]
        A=max(good,key=len);S,c,z,x=self.lift(A,p,True)
        assert self.weight(S)>=self.m
        return S,(c,z,x)
    def unrestricted(self,p):
        i=self.t[p];a,b,c,d=self.order_ports(p);M=max(map(len,self.states))
        if M>self.m:
            S,*_=self.lift(max(self.states,key=len));return S,'slack'
        if any(r<4 for r in self.r):
            A=next(A for A in self.states if len(A)==M and any(not(A&q) for q in self.ports))
            S,*_=self.lift(A)
            if self.weight(S)==self.m:
                j=next(j for j,q in enumerate(self.ports) if not(A&q));S|=set(self.T[j])
            return S,'inactive'
        for A in self.states:
            S,k,*_=self.lift(A)
            if k or p in S:return S,'cross-or-port'
        L=next(A for A in self.states if A&self.ports[i]=={a,b});R=next(A for A in self.states if A&self.ports[i]=={c,d})
        loop1=self.mate[a]==b;loop2=self.mate[c]==d
        for A,x,y,otherloop in [(L,a,b,loop2),(R,c,d,loop1)]:
            arcs=self.arcs(i,x,y)
            if len(arcs)==2 and not otherloop:
                S,*_=self.lift(A);S-=set(self.T[i]);S|=next(s for s in arcs if p in s)
                return S,'heavy'
        if loop1 and loop2:
            S=next(s for s in self.arcs(i,b,c) if (s&self.I)=={b,c})|next(s for s in self.arcs(i,d,a) if (s&self.I)=={d,a})
            return S,'two-loops'
        assert not loop1 and not loop2 and b in self.adj[a] and d in self.adj[c]
        # Split target into 12 and 34 and recover the two components.
        new=len(self.T);second={c,d}
        ed=[(new if x in second else self.t[x],new if y in second else self.t[y]) for x,y in self.e]
        reach={i}
        while True:
            z=reach|{y for x,y in ed if x in reach}|{x for x,y in ed if y in reach}
            if z==reach:break
            reach=z
        assert new not in reach
        S=set(self.T[i]);SL,*_=self.lift(L);SR,*_=self.lift(R)
        S|={v for v in SR if self.t[v]!=i and self.t[v] in reach}
        S|={v for v in SL if self.t[v]!=i and self.t[v] not in reach}
        return S,'split'

def random_block(rng):
    while True:
        n=rng.randint(1,6);lengths=[rng.randint(3,9) for _ in range(n)]
        r=[rng.choice([x for x in (2,3,4) if x<=k]) for k in lengths]
        if sum(r)%2:continue
        ports=[];start=0
        for k,q in zip(lengths,r):ports+=rng.sample(range(start,start+k),q);start+=k
        rng.shuffle(ports);edges=list(zip(ports[::2],ports[1::2]))
        try:B=Block(lengths,edges)
        except AssertionError:continue
        return B

def main():
    rng=Random(7121526);stats=Counter();special=[
        Block((7,),((0,2),(3,5))),
        Block((5,5,5),((0,5),(1,6),(2,10),(3,11),(7,9),(12,14))),
        Block((6,8),((0,12),(11,1),(9,7),(5,3))),
        Block((6,7,6,7,7),((3,6),(7,13),(16,23),(20,29),(31,1),(27,32))) ]
    def check(B):
        stats['blocks']+=1;stats['states']+=len(B.states)
        for p in B.P:
            if B.r[B.t[p]]!=4:continue
            S,(c,z,x)=B.exclude(p);U,kind=B.unrestricted(p)
            assert B.valid(S) and p not in S and B.weight(S)>=B.m
            assert B.valid(U) and B.weight(U)+(p in U)>=B.m+1
            stats['unsafe ports']+=1;stats['crossing rows']+=c;stats['deleted inactive tiles']+=z;stats['added inactive tiles']+=x;stats['U '+kind]+=1
    for B in special:check(B)
    for _ in range(1800):check(random_block(rng))
    assert stats['U split'] and stats['U two-loops'] and stats['U heavy']
    print('PASS',dict(stats))
if __name__=='__main__':main()
