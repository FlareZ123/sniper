#!/usr/bin/env python3
"""Independent packed-lane GF(2) Hermite moment certificate for FK Q6.5.
No external libraries. Every lane uses base 32, centered at 8.
"""
from collections import defaultdict, Counter
from functools import lru_cache
import argparse, time

class Lanes:
    def __init__(self,e):
        self.e=e
        self.ones=sum(1<<(5*i) for i in range(e))
        self.zero=8*self.ones
        self.mask=(1<<(5*e))-1
        self.u=[1<<(5*i) for i in range(e)]
    def pack(self,seq):
        assert len(seq)==self.e and all(-8<=x<24 for x in seq)
        return self.zero+sum(x*self.u[i] for i,x in enumerate(seq))
    def unpack(self,v):
        return tuple(((v>>(5*i))&31)-8 for i in range(self.e))
    def rot(self,v,r):
        r=(r%self.e)*5
        return ((v<<r)&self.mask)|(v>>(5*self.e-r)) if r else v
    def pmul(self,A,B):
        counts=Counter(a+b-self.zero for a in A for b in B)
        return {v for v,n in counts.items() if n%2}
    def support(self):
        # Construct the polynomial P directly via x=L, x^q=L+z,
        # x^q^2=L+z+z^q, rather than copying the expanded four-term list.
        Z={self.zero+self.u[0]}; Zq={self.zero+self.u[1]}
        L={self.zero+self.u[i] for i in range(1,self.e-1,2)}
        A=self.zero+self.u[2]-2*self.u[1]
        B=self.zero+self.u[3]-2*self.u[2]
        P=Z ^ self.pmul(self.pmul(L,L^Z),{A}) ^ self.pmul(self.pmul(L^Z,L^Z^Zq),{B})
        assert all(sum(self.unpack(p))==1 and min(self.unpack(p))>=-2 and max(self.unpack(p))<=3 for p in P)
        return P
    def columns(self,mask,trace):
        P=self.support()
        A=self.pmul({self.rot(p,mask[0]) for p in P},{self.rot(p,mask[1]) for p in P})
        if trace: A=self.pmul(A,{self.zero+i for i in self.u})
        assert all(sum(self.unpack(a))==2+trace and min(self.unpack(a))>=-4 and max(self.unpack(a))<=7 for a in A)
        return A
    def box(self,M,total):
        xs=list(zip(*(self.unpack(m) for m in M)))
        lo=[min(x) for x in xs]; hi=[max(x) for x in xs]
        lows=[sum(lo[i:]) for i in range(self.e+1)]
        highs=[sum(hi[i:]) for i in range(self.e+1)]
        def go(i,v,s):
            if i==self.e:
                assert s==0
                yield v
                return
            for a in range(max(lo[i],s-highs[i+1]),min(hi[i],s-lows[i+1])+1):
                yield from go(i+1,v+a*self.u[i],s-a)
        return set(go(0,self.zero,total))
    def transition(self,M):
        parity=defaultdict(list)
        for m in M: parity[m&self.ones].append(m)
        # 0 <= both lanes <= 15, sum <= 30, no cross-lane carry.
        # All lane sums are even, thus the ordinary right shift is exact.
        def step(c): return tuple((c+m)>>1 for m in parity[c&self.ones])
        return step

def xor_into(D,k,v):
    D[k]=D.get(k,0)^v
    if not D[k]: del D[k]

def divide(a,b):
    while a.bit_length()>=b.bit_length(): a^=b<<(a.bit_length()-b.bit_length())
    return a

def parse(seq): return tuple(tuple(map(int,x)) for x in seq.split())
P5=[parse(x) for x in '01 02;01 03;01 12;01 13;01 23;02 01;02 02;02 13;02 23;03 01;03 12;03 23;13 02;13 12'.split(';')]
P7=[parse('02 23')]
P9=[parse('47 46')]
P11=[parse(x) for x in '89 57 49 47;46 59 78 57;46 56 89 78;49 48 78 67;67 45 48 59;45 67 78 69;58 48 69 45;46 89 56 67;79 56 49 89;68 47 79 59;59 45 79 57;56 49 49 68;46 49 57 79;67 48 59 89;45 69 58 68'.split(';')]
P13a=[((10,11),(4,5),(6,8),(6,8),(7,11))]
P13b=[((10,11),(4,5),(6,8),(6,8),(7,10)),((4,5),(6,8),(6,8),(7,11),(10,11))]
POLYS={5:(0x7fbc7a5928c800,0xd2cafa4ab0a53d80000),7:(0xdeb726e1eb6520000,0xa22579e051cb7ea841f3e0000000),9:(0x1cf174c4f5d,0x5d39dde4fd500c1fd),11:(0x39e2e989eba0,0x5d39dde4fd500c1fd00),13:(0x39e2e989eba0,0x5d39dde4fd500c1fd00)}

class ForwardCert:
    def __init__(self,e,prefixes,trace,prune):
        self.e=e; self.trace=trace
        L=Lanes(e)
        assert all(len(j)==2 and len(set(j))==2 and all(0<=x<e-1 for x in j) for seq in prefixes for j in seq)
        M=L.columns((0,1),trace); bulk=L.transition(M)
        C=L.box(M,2+trace)
        sizes=[len(C)]
        for _ in range(prune):
            C={d for c in C for d in bulk(c)}; sizes.append(len(C))
        V=sorted(C)
        self.V=V
        self.idx={c:i for i,c in enumerate(V)}
        initial={L.rot(c,1):1<<i for i,c in enumerate(V)}
        D={}
        for prefix in prefixes:
            F=initial
            for mask in prefix:
                step=L.transition(L.columns(mask,trace))
                G={}
                for c,t in F.items():
                    for d in step(c): xor_into(G,d,t)
                F=G
            for c,t in F.items(): xor_into(D,c,t)
        self.prefix_count=len(D)
        # Propagate prefix labels FORWARD, unlike the author's backward vector.
        self.step=lru_cache(None)(bulk)
        self.D=D
        self.bulk=bulk
        print('constructed',e,trace,'box and prunes',sizes,'prefix',len(D),flush=True)
    def next(self,F):
        G={}
        for c,t in F.items():
            for d in self.step(c): xor_into(G,d,t)
        return G
    def advance(self,n):
        for _ in range(n): self.D=self.next(self.D)
    def val(self,D=None):
        if D is None: D=self.D
        return sum((D.get(c,0)>>i)&1 for i,c in enumerate(self.V))&1
    def sequence_and_annihilator(self,p,n):
        """One forward pass produces initial moments AND polynomial residual."""
        F=self.D; R={}; seq=[]
        for j in range(max(n,p.bit_length())):
            if j<n: seq.append(self.val(F))
            if (p>>j)&1:
                for c,t in F.items(): xor_into(R,c,t)
            if j+1<max(n,p.bit_length()): F=self.next(F)
        print('forward residual',self.e,self.trace,len(R),'cached',self.step.cache_info(),flush=True)
        return seq,R

def recurrence_check(e,prefixes,k,prune,target,period=None):
    A=ForwardCert(e,prefixes,0,prune); B=ForwardCert(e,prefixes,1,prune)
    t=k-len(prefixes[0]); A.advance(t); B.advance(t)
    print('boundary',e,k,A.val(),B.val(),flush=True)
    if target is not None: assert (A.val()^B.val())==target
    if period is None: return
    p0,p1=POLYS[e]; d=p1.bit_length()-1
    a,R0=A.sequence_and_annihilator(p0,d)
    b,R1=B.sequence_and_annihilator(p1,d)
    assert not R0 and not R1, 'forward vector annihilator failed'
    assert divide(p1,p0)==0
    v=[x^y for x,y in zip(a,b)]
    if e==11:
        Q=0x8f0f2efde61b7bb9a
        assert divide(sum(1<<(11*i) for i in range(Q.bit_length()) if Q>>i&1),p1)==0 and divide(Q,3)==0
        terms=[i for i in range(d) if p1>>i&1]
        while len(v)<=11*(Q.bit_length()-2):
            n=len(v)-d; v.append(sum(v[n+i] for i in terms)&1)
        assert all(v[11*i]==1 for i in range(Q.bit_length()-1))
    else:
        pperiod=(1<<len(period))|1
        assert divide(p1,pperiod)==0
        assert all(x==period[i%len(period)] for i,x in enumerate(v))
    print('PASS independent FORWARD recurrence',e,k,'degree',d,flush=True)
    return True

def main():
    p=argparse.ArgumentParser();p.add_argument('e',type=int);p.add_argument('--boundary-only',action='store_true');p.add_argument('--tail-only',action='store_true');args=p.parse_args(); e=args.e
    start=time.monotonic()
    if e==5: recurrence_check(e,P5,7,0,1,[1])
    if e==7: recurrence_check(e,P7,7,0,1,[1])
    if e==9:
        if not args.tail_only: recurrence_check(e,P9,9,2,1)
        if not args.boundary_only: recurrence_check(e,P9,18,6,1,[1,0,1])
    if e==11:
        if not args.tail_only: recurrence_check(e,P11,11,2,1)
        if not args.boundary_only: recurrence_check(e,P11,22,6,1,[1])
    if e==13:
        if not args.tail_only: recurrence_check(e,P13a,13,3,1)
        if not args.boundary_only: recurrence_check(e,P13b,26,5,1,[1])
    print('seconds',time.monotonic()-start)
if __name__=='__main__': main()
