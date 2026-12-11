#!/usr/bin/env python3
"""Independent constructive check of the monotone paired-column theorem.
No external libraries. The compressed checks do not materialize the graph;
all integer label checks are exact. Literal checks enumerate every vertex
and edge label, every hub weight, and the common-neighbor counts.
"""
from dataclasses import dataclass
from itertools import combinations
import argparse
import random


def degree(r, k):
    d = max(r, k, 3)
    return d + (3 - d) % 4


@dataclass(frozen=True)
class Params:
    r: int
    t: int
    d: int
    H: int
    E: int
    M: int
    B: int
    C: int
    R: int
    Q0: int
    m0: int
    Qmin: int
    groups: tuple
    reps: tuple


def params(r, t, H):
    k = t - 1
    d = degree(r, k)
    q = d + 1
    E = k * (k - 1) // 2
    M = H + E
    B = k * M
    C = 2 * M + 3 + 2 * q * (H - 1) + B
    R = C + r + 1
    Q0 = R * H * (H - 1)
    m0 = R * d * (H - 1)
    Qmin = Q0 + k * H + H + 1
    groups = (H - (k - 1) * d,) + (d,) * (k - 1)
    reps = tuple(sum(groups[:j]) for j in range(k))
    assert k * d <= H < k * d + 2 * (d - 1)
    assert 2 * R >= d and all(h >= d for h in groups)
    return Params(r,t,d,H,E,M,B,C,R,Q0,m0,Qmin,groups,reps)


def threshold(r,t):
    k = t-1
    d = degree(r,k)
    ps = [params(r,t,H) for H in range(k*d,k*d+2*(d-1))]
    return ps[0].E + 2*(d-1)*max(p.Qmin for p in ps)


def base_set(p,s):
    # The one special translate at a=0 contains all clique representatives.
    k = p.t-1
    if k >= 2 and s == p.reps[1]:
        return p.reps + tuple(range(1,p.d-k+1))
    if s < p.d:
        return tuple(range(p.d))
    return tuple(range(p.d-1)) + (s,)


class Construction:
    def __init__(self,r,t,mu):
        k=t-1; d=degree(r,k); E=k*(k-1)//2; mod=2*(d-1)
        H=k*d+(1+E-mu-k*d)%mod
        p=self.p=params(r,t,H)
        assert (mu+H-1-E)%mod == 0
        self.Q=Q=(mu+H-1-E)//mod
        assert Q>=p.Qmin
        self.q=q=d+1
        self.N=N=p.M+2*q*Q
        self.S=S=2*p.M+2*q*Q+1
        self.W=q*S//2
        self.clique=list(combinations(p.reps,2))
        assert len(self.clique)==E
        self.offset=list(range(1,H+1))
        for j,(u,v) in enumerate(self.clique,H+1):
            self.offset[u]+=j; self.offset[v]+=j
        assert max(self.offset)<=p.B
        self.extra=[(j+1)*h for j,h in enumerate(p.groups[:-1])]
        self.extra.append(Q-p.Q0-sum(self.extra))
        assert self.extra[-1]>=k*p.groups[-1]
        self.group=[]; self.m=[]; self.goal=[]; self.large=[]; self.units=[]
        self.targets=[]
        for j,(h,b) in enumerate(zip(p.groups,self.extra)):
            fl,rem=divmod(d*b,h)
            top=p.m0+fl+bool(rem)
            target=p.B+S*top
            self.targets.append(target)
            for i in range(h):
                u=len(self.group)
                m=p.m0+fl+(i<rem)
                need=target-self.offset[u]-S*m
                large=m<top
                if large:
                    need-=2*q*(Q-u)-2
                assert 0<=need<=p.C
                assert need+1<=p.R
                self.group.append(j); self.m.append(m); self.goal.append(target)
                self.large.append(large); self.units.append(need)
        assert len(self.group)==H
        assert self.W<self.targets[0]
        assert all(a<b for a,b in zip(self.targets,self.targets[1:]))
        assert E+2*(d-1)*Q-H+1==mu

    def neighbors(self,b):
        p=self.p
        if b<p.Q0:
            v,a=divmod(b,p.H)
            s=v//p.R+1
            return tuple((a+x)%p.H for x in base_set(p,s))
        b-=p.Q0
        for h,Qj,start in zip(p.groups,self.extra,p.reps):
            if b<Qj:
                return tuple(start+(p.d*b+i)%h for i in range(p.d))
            b-=Qj
        raise AssertionError('bad block index')

    def mode(self,b):
        p=self.p
        if b<p.R*p.H: # s=1
            i,u=divmod(b,p.H)
            if i==0 and self.large[u]:
                return 2
            if 1<=i<=self.units[u]:
                return 1
        return 0

    def label(self,b,c,pos):
        i=self.q*b+pos
        lo=self.p.M+1+i
        return self.S-lo if bool(i%4 in (1,2))!=bool(c) else lo

    def column(self,b,c):
        mode=self.mode(b)
        pos=([1,0,2] if mode==2 else [1,2,0])+list(range(3,self.q))
        if c==0 and mode:
            pos[0],pos[1]=pos[1],pos[0]
        return [self.label(b,c,i) for i in pos]

    def compressed(self):
        p=self.p
        counts=[0]*p.H
        for s in range(1,p.H):
            A=base_set(p,s)
            assert len(A)==len(set(A))==p.d and 0 in A and s in A
            for a in range(p.H):
                for z in A: counts[(a+z)%p.H]+=1
        assert all(x*p.R==p.m0 for x in counts)
        assert all(self.group[u]!=self.group[v] for u,v in self.clique)
        s=p.reps[1] if len(p.reps)>1 else 1
        assert set(p.reps)<=set(self.neighbors((s-1)*p.R*p.H))
        # Count extra incidences independently by periods and the remaining slots.
        for j,(h,Qj,start) in enumerate(zip(p.groups,self.extra,p.reps)):
            f,rem=divmod(p.d*Qj,h)
            x=[f]*h
            for i in range(rem): x[i]+=1
            assert all(p.m0+x[i]==self.m[start+i] for i in range(h))
            assert all(self.group[start+i]==j for i in range(h))
        # Exact effects for all designated slots (including cases of zero units).
        for u in range(p.H):
            if self.large[u]:
                assert self.mode(u)==2 and self.neighbors(u)[0]==u
                a,b=self.column(u,0),self.column(u,1)
                assert sum(a)==sum(b)==self.W
                assert a[1]+b[1]==self.S+2*self.q*(self.Q-u)-2
                assert all(a[i]+b[i]==self.S for i in range(2,self.q))
            if self.units[u]:
                for i in {1,self.units[u]}:
                    b=i*p.H+u
                    assert self.mode(b)==1 and self.neighbors(b)[0]==u
                    a,c=self.column(b,0),self.column(b,1)
                    assert sum(a)==sum(c)==self.W
                    assert a[1]+c[1]==self.S+1
                    assert all(a[j]+c[j]==self.S for j in range(2,self.q))
            big=(2*self.q*(self.Q-u)-2) if self.large[u] else 0
            assert self.offset[u]+self.S*self.m[u]+big+self.units[u]==self.goal[u]
        return sum(self.large)

    def literal(self):
        p=self.p
        seen=bytearray(self.N+1)
        seen[1:p.M+1]=b'\1'*p.M
        weights=self.offset.copy()
        counts=[0]*p.H
        pairs=[[0]*p.H for _ in range(p.H)]
        for b in range(self.Q):
            nb=self.neighbors(b)
            assert len(nb)==len(set(nb))==p.d
            assert all(0<=u<p.H for u in nb)
            for u in nb: counts[u]+=1
            for u,v in combinations(nb,2):
                pairs[u][v]+=2; pairs[v][u]+=2
            for c in (0,1):
                col=self.column(b,c)
                assert sum(col)==self.W
                for z in col:
                    assert 1<=z<=self.N and not seen[z]
                    seen[z]=1
                for u,z in zip(nb,col[1:]): weights[u]+=z
        assert seen.count(1)==self.N
        assert weights==self.goal and counts==self.m
        assert all(pairs[u][v]>=p.d for u,v in combinations(range(p.H),2))
        assert all(weights[u]!=weights[v] for u,v in self.clique)
        assert len(set(weights+[self.W]))==p.t
        return self.N


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--seed',type=int,default=6420261211)
    ap.add_argument('--skip-literal',action='store_true')
    args=ap.parse_args()
    rng=random.Random(args.seed)
    cases=large_count=0; literal_cases=literal_labels=0
    for r,t in [(3,2),(3,3),(3,4),(4,2),(5,3),(7,5),(8,2),(11,6),(15,12)]:
        d=degree(r,t-1); m=2*(d-1); lower=threshold(r,t)
        for residue in range(m):
            for delta in [0,rng.randrange(1,10**5)*m]:
                c=Construction(r,t,lower+residue+delta)
                large_count+=c.compressed(); cases+=1
            if not args.skip_literal and (r,t) in [(3,2),(3,3),(3,4)]:
                c=Construction(r,t,lower+residue)
                literal_labels+=c.literal(); literal_cases+=1
    assert large_count>0
    print(f'PASS {cases} compressed constructions; {large_count} large adjustments; '
          f'{literal_cases} literal constructions, {literal_labels} exact labels; seed={args.seed}')

if __name__=='__main__': main()
