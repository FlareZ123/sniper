#!/usr/bin/env python3
"""Exact rational diagnostics for the UD flower potential and unary-chain bound."""
from fractions import Fraction as Q
from itertools import product, combinations
import random
P=Q(2,3); B=1-P

def mu(w): return P**w.count('a')*B**w.count('b')

def ud(C):
    start={v[len(u):] for u in C for v in C if u!=v and v.startswith(u)}
    seen=set(start); todo=list(start)
    while todo:
        x=todo.pop()
        for w in C:
            if w.startswith(x): y=w[len(x):]
            elif x.startswith(w): y=x[len(w):]
            else: continue
            if not y: return False
            if y not in seen: seen.add(y); todo.append(y)
    return True

def solve(A,b):
    """Dense exact elimination; small diagnostic automata only."""
    N=len(b)
    M=[list(map(Q,row))+[Q(v)] for row,v in zip(A,b)]
    for i in range(N):
        j=next(j for j in range(i,N) if M[j][i]); M[i],M[j]=M[j],M[i]
        v=M[i][i]; M[i]=[x/v for x in M[i]]
        for j in range(N):
            if j!=i and M[j][i]:
                v=M[j][i]; M[j]=[x-v*y for x,y in zip(M[j],M[i])]
    return [row[-1] for row in M]

class Flower:
    def __init__(self,C):
        self.C=tuple(C); self.F=sum(map(mu,C),Q(0)); self.delta=1-self.F
        assert self.delta>0 and all('b' in w for w in C)
        self.K=max(map(len,C)); self.n=len(C)
        edges=[{'a':[], 'b':[]}]; self.f=[Q(1)]
        for w in C:
            x=0
            for i,a in enumerate(w):
                if i+1==len(w): y=0
                else:
                    y=len(edges); edges.append({'a':[],'b':[]}); self.f.append(mu(w[i+1:]))
                edges[x][a].append(y); x=y
        self.edges=edges
        self.cache={}
    def step(self,S,a):
        key=(S,a)
        if key in self.cache:return self.cache[key]
        T=0
        for i,E in enumerate(self.edges):
            if S>>i&1:
                for j in E[a]:
                    assert not T>>j&1, ('ambiguous path',self.C,S,a,j)
                    T|=1<<j
        self.cache[key]=T; return T
    def V(self,S): return sum((f for i,f in enumerate(self.f) if S>>i&1),Q(0))
    def ray(self,S):
        states=[S]
        while states[-1]:
            states.append(self.step(states[-1],'a'))
            assert len(states)<=2*self.K+1
        return states
    def occupation(self):
        # seen: a root strictly before this input position, in the same trailing a-run.
        start=(1,False); states=[start]; index={start:0}; out=[]
        for S,seen in states:
            targets=[]
            for a in 'ab':
                T=self.step(S,a)
                if not T:targets.append(None); continue
                z=(T,(seen or bool(S&1)) if a=='a' else False)
                if z not in index:index[z]=len(states); states.append(z)
                targets.append(index[z])
            out.append(targets)
        N=len(states); A=[[Q(i==j) for j in range(N)] for i in range(N)]
        for i,targets in enumerate(out):
            for j,p in zip(targets,(P,B)):
                if j is not None:A[j][i]-=p
        d=solve(A,[self.delta]+[0]*(N-1)); assert min(d)>=0
        assert sum(v for (S,_),v in zip(states,d) if S&1)==1
        return states,d
    def audit(self):
        states,d=self.occupation(); av=Q(0); energy=Q(0); corrected=Q(0)
        chain_mass=Q(0); term_mass=Q(0); Z=Q(0); H=Q(0); meanL=Q(0); short_mass=Q(0)
        chain_full_energy=Q(0); Rmax=0; Lmax=0
        for (S,seen),wt in zip(states,d):
            V=self.V(S); r=int(bool(S&1)); va=self.V(self.step(S,'a')); vb=self.V(self.step(S,'b'))
            assert P*va+B*vb==V-self.delta*r
            e=P*(va-V)**2+B*(vb-V)**2
            h=P/B*(va-V+self.delta*r)**2
            assert e==h+self.delta**2*r
            energy+=wt*e; corrected+=wt*h
            if not r:continue
            av+=wt*V
            if seen:continue
            ray=self.ray(S); L=len(ray)-1; roots=[i for i,T in enumerate(ray) if T&1]; rstar=roots[-1]
            vterm=self.V(ray[rstar]); cm=wt*sum(P**i for i in roots)
            chain_mass+=cm;term_mass+=wt*P**rstar
            Z+=wt*P**L; H+=wt*P**L*(vterm-self.delta)**2/(1-P**(L-rstar))
            E=sum(P**(i+1)/B*(self.V(ray[i+1])-self.V(T)+self.delta*int(bool(T&1)))**2 for i,T in enumerate(ray[:-1]))
            chain_full_energy+=wt*E
            meanL+=cm*L
            if L<=self.K:short_mass+=cm
            Rmax=max(Rmax,rstar); Lmax=max(Lmax,L)
        assert energy==self.delta*(2*av-1)
        assert corrected==self.delta*(2*av-1-self.delta)
        assert chain_mass==1 and H<=chain_full_energy<=corrected
        assert self.F**2*Z<=H
        assert self.F**2*B*short_mass*P**self.K<=H
        M=sum(mu(w)*(len(w)-1) for w in self.C)
        assert av<=1+M
        I=max(len(w)-len(w.lstrip('a')) for w in self.C)
        assert Lmax<=max(self.K,Rmax+I+1)
        return dict(n=self.n,K=self.K,delta=self.delta,av=av,M=M,term=term_mass,short=short_mass,meanL=meanL,Rmax=Rmax,Lmax=Lmax,states=len(states),H=H,bound=H/(2*av-1-self.delta),Z=Z)

def pair(C):
    f=Flower(C).audit(); r=Flower([w[::-1] for w in C]).audit()
    assert f['av']+r['av']<=2+f['M']
    assert f['H']+r['H']<=f['delta']*(2+2*f['M']-2*f['delta'])
    return f,r

def main():
    U=[''.join(w) for k in range(2,5) for w in product('ab',repeat=k) if 'a' in w and 'b' in w]
    cnt=0; max_states=0
    for n in range(1,4):
        for C in combinations(U,n):
            if not ud(C):continue
            a,b=pair(C);cnt+=1; max_states=max(max_states,a['states'],b['states'])
    print('exhaustive mixed UD, lengths <=4, size <=3:',cnt,'max subset states',max_states,flush=True)
    rng=random.Random(20261210); cnt2=0
    for _ in range(180):
        C=set()
        for _ in range(rng.randint(2,7)):
            w=''.join(rng.choices('ab',k=rng.randint(2,9)))
            if 'a' in w and 'b' in w and ud(C|{w}): C.add(w)
        if C:
            a,b=pair(sorted(C)); cnt2+=1;max_states=max(max_states,a['states'],b['states'])
    print('seeded codes:',cnt2,'max states',max_states,flush=True)
    for m,t in [(3,4),(5,5),(8,4)]:
        C=['a'*i+'b'+'a'*(m*j) for i in range(m) for j in range(t)]
        assert ud(C)
        f,r=pair(C)
        assert f['delta']==P**(m*t)
        print('Cartesian',m,t,'K',f['K'],'terminal',float(f['term']),float(r['term']),'meanL',float(f['meanL']),float(r['meanL']),'bound/delta',float(f['bound']/f['delta']),float(r['bound']/r['delta']),flush=True)
    print('PASS',cnt+cnt2, 'pairs plus Cartesian stress tests')
if __name__=='__main__':main()
