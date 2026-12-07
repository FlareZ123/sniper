#!/usr/bin/env python3
"""Exact witnesses for the linear-alphabet modular-core reconstruction theorem.
No external dependencies.  Quotas are compressed multiplicities, not expanded slots.
"""
from collections import deque
from math import gcd
from random import Random
from functools import reduce


def cycle(v):
    return list(zip(v, v[1:] + v[:1]))


def path_mod(mod, steps, target):
    """Shortest signed generator path from 0 to target in Z/mod."""
    target %= mod
    pred = {0: None}
    todo = deque([0])
    while todo and target not in pred:
        x = todo.popleft()
        for j, v in enumerate(steps):
            for sign in (-1, 1):
                y = (x + sign*v) % mod
                if y not in pred:
                    pred[y] = (x, j, sign)
                    todo.append(y)
    assert target in pred
    out = []
    while target:
        x, j, sign = pred[target]
        out.append((j, sign))
        target = x
    return out[::-1]


class Core:
    def __init__(self, P, Q, k):
        self.P, self.Q, self.k = P, Q, k
        self.W = W = sum(x for x, _ in P)
        self.T = T = sum(x for x, _ in Q)
        assert W == sum(y for _, y in P) and T == sum(y for _, y in Q)
        self.B = B = max(max(p) for p in P+Q)
        self.u = u = next(j for j, (a,b) in enumerate(P) if a == 1)
        self.v = v = next(j for j, (a,b) in enumerate(P) if b == 1)
        assert u != v
        self.c, self.a = c, a = P[u][1], P[v][0]
        self.delta = delta = a*c-1
        self.zs = zs = [b-c*a for a,b in P]
        self.d0 = d0 = reduce(gcd, zs, 0)
        assert d0 > 0 and delta%d0 == 0 and gcd(c,d0)==1
        self.D = D = reduce(gcd, (b-c*a for a,b in Q), d0)
        self.C = C = max(1, delta//d0,
                         W-1+2*d0+T+((max(a,c)+1)*B+d0-1)//d0)
        self.L0 = L0 = T+W*(2*C+1)
        self.L = L0+2*d0
        self.q0 = q0 = (L0+3*d0+W-1)//W
        self.G = G = q0*W
        assert G >= q0+B
        self.s = s = q0+(k-1)*(G-1)
        self.N = s*W+T
        self.stats = [0]*5

    def correction(self, r, z):
        P, d, c, a, u, v = self.P,self.delta,self.c,self.a,self.u,self.v
        assert 0<=r<self.W and (z-c*r)%self.d0 == 0
        assert abs(z-r)<=2*self.d0+self.T
        other = [j for j in range(len(P)) if j not in (u,v)]
        out = [0]*len(P)
        for idx, sign in path_mod(d, [self.zs[j] for j in other], z-c*r):
            out[other[idx]] += sign
        X = r-sum(out[j]*P[j][0] for j in other)
        Y = z-sum(out[j]*P[j][1] for j in other)
        assert (a*Y-X)%d == (c*X-Y)%d == 0
        out[u],out[v]=(a*Y-X)//d,(c*X-Y)//d
        assert all(abs(q)<=self.C for q in out)
        assert sum(q*p[0] for q,p in zip(out,P))==r
        assert sum(q*p[1] for q,p in zip(out,P))==z
        self.stats[0]+=1
        return out

    def qmass(self, loc):
        A,B=[0]*self.k,[0]*self.k
        for i,(a,b) in zip(loc,self.Q):
            A[i]+=a; B[i]+=b
        return A,B

    def nearby(self, x, loc, reverse=False):
        A,B=self.qmass(loc)
        d,c=self.d0,self.c
        cinv=pow(c,-1,d) if d>1 else 0
        run=0; y=[]
        for i,xi in enumerate(x):
            prev=run
            step=(cinv*(xi-(B[i]-c*A[i]))-xi) if reverse else ((c-1)*xi+B[i]-c*A[i])
            run=(run+step)%d
            yi=xi+run-prev
            assert abs(yi-xi)<d and (xi==0)==(yi==0) and yi>=0
            y.append(yi)
        assert run==0 and sum(y)==sum(x)==self.N
        self.stats[1]+=1
        return y

    def witness(self,x,y,loc):
        """Explicit all-slot assignment for the exact central edge."""
        A,B=self.qmass(loc)
        P,s,W=self.P,self.s,self.W
        X=Y=0; prev=[0]*len(P); quotas=[]; pref=0
        for xi,yi,ai,bi in zip(x,y,A,B):
            assert (xi==0)==(yi==0)
            if xi==0:
                assert ai==bi==0
                quotas.append([0]*len(P)); continue
            assert xi>=self.L0 and xi-ai>=self.W*(2*self.C+1)
            pref+=yi-xi
            assert abs(pref)<=2*self.d0
            X+=xi-ai;Y+=yi-bi
            t,r=divmod(X,W)
            corr=self.correction(r,Y-t*W)
            cur=[t+q for q in corr]
            row=[q-p for p,q in zip(prev,cur)]
            assert all(q>=0 for q in row)
            assert sum(q*p[0] for q,p in zip(row,P))==xi-ai
            assert sum(q*p[1] for q,p in zip(row,P))==yi-bi
            quotas.append(row); prev=cur
        assert X==Y==s*W and prev==[s]*len(P)
        assert all(sum(q[j] for q in quotas)==s for j in range(len(P)))
        self.stats[2]+=1
        return quotas

    def growth(self,x,reverse):
        P=[p[::-1] for p in self.P] if reverse else self.P
        Q=[p[::-1] for p in self.Q] if reverse else self.Q
        u=self.v if reverse else self.u
        big=[i for i,v in enumerate(x) if v>=self.G]
        small=[i for i,v in enumerate(x) if 0<v<self.G]
        assert big
        cap=x[:]; remain=[self.s]*len(P); y=[0]*self.k
        def put(i,j,q):
            a,b=P[j]; cap[i]-=q*a; y[i]+=q*b; remain[j]-=q
            assert cap[i]>=0 and remain[j]>=0
        for i in big:
            for j in range(len(P)): put(i,j,self.q0)
        for i in small: put(i,u,x[i])
        assert remain[u]>=(len(big)-1)*(self.B-1)
        for j,(a,b) in enumerate(P):
            if j==u: continue
            for i in big:
                q=min(remain[j],cap[i]//a)
                put(i,j,q)
            assert remain[j]==0
        for a,b in Q:
            i=next(i for i in big if cap[i]>=a)
            cap[i]-=a; y[i]+=b
        for i in big: put(i,u,cap[i])
        assert not any(remain) and not any(cap)
        assert sum(y)==self.N
        for i in big: assert y[i]>=self.G
        for i in small: assert y[i]>=2*x[i]
        for i,v in enumerate(x): assert (v==0)==(y[i]==0)
        if reverse:
            assert all((a-self.c*b)%self.D==0 for a,b in zip(x,y))
        else:
            assert all((b-self.c*a)%self.D==0 for a,b in zip(x,y))
        self.stats[3]+=1
        return y

    def centralize(self,x,reverse):
        count=0
        while any(0<v<self.G for v in x):
            x=self.growth(x,reverse);reverse=not reverse;count+=1
            assert count<=self.G.bit_length()
        if reverse:
            loc=[next(i for i,v in enumerate(x) if v)]*len(self.Q)
            y=self.nearby(x,loc,True)
            self.witness(y,x,loc)
            x=y
        assert all(v==0 or v>=self.L for v in x)
        return x

    def basic(self,x,p,q,amount,slot=None):
        loc0=[q]*len(self.Q);loc1=loc0[:]
        if slot is not None:
            if amount>0:loc1[slot]=p
            else:loc0[slot]=p
        xx=x[:];xx[p]+=amount;xx[q]-=amount
        assert all(v==0 or v>=self.L0 for v in xx)
        y=self.nearby(x,loc0)
        self.witness(x,y,loc0);self.witness(xx,y,loc1)
        self.stats[4]+=1
        return xx

    def Dmove(self,x,p,q):
        d,c,D=self.d0,self.c,self.D
        assert x[p]>=self.L and x[q]>=self.L
        if D==d:return self.basic(x,p,q,d)
        hs=[(-pow(c,-1,d)*(b-c*a))%d for a,b in self.Q]
        y=x[:];z=0
        for j,sign in path_mod(d,hs,D):
            h=hs[j]*sign
            y=self.basic(y,p,q,h,j); z+=h
            if z<0: y=self.basic(y,p,q,d);z+=d
            elif z>=d: y=self.basic(y,p,q,-d);z-=d
            assert 0<=z<d
        assert z==D and y[p]==x[p]+D and y[q]==x[q]-D
        return y


def sample_profile(rng,k,N,G):
    x=[0]*k
    typ=rng.randrange(4)
    if typ==0:
        for i in range(k-1):x[i]=rng.choice([0,1,2,G-1,G,G+1])
    elif typ==1:
        for i in range(k-1):x[i]=rng.randrange(G+1)
    elif typ==2:
        cuts=[0]+sorted(rng.randrange(N+1) for _ in range(k-1))+[N]
        x=[b-a for a,b in zip(cuts,cuts[1:])];rng.shuffle(x);return x
    else:
        for i in range(k-1):x[i]=rng.choice([0,1,2,3,4,5])
    x[-1]=N-sum(x[:-1]);assert x[-1]>=0;rng.shuffle(x);return x


def run():
    rng=Random(1320261207)
    total=[0]*5; cores=aligned=profiles=0; maxG=0
    for _ in range(220):
        B=rng.randrange(2,11); k=rng.randrange(2,21)
        v=[1]+rng.sample(list(range(2,B+1)),rng.randrange(1,B))
        P=cycle(v); Q=[]
        for _ in range(rng.randrange(6)):
            w=rng.sample(list(range(1,B+1)),rng.randrange(1,B+1))
            Q+=cycle(w)
        C=Core(P,Q,k);cores+=1; maxG=max(maxG,C.G)
        if (C.c-1)%C.D==0:aligned+=1
        for _ in range(6):
            x=sample_profile(rng,k,C.N,C.G)
            left=C.centralize(x[:],False);right=C.centralize(x[:],True)
            assert all((a-b)%C.D==0 for a,b in zip(left,x))
            assert all((C.c*a-b)%C.D==0 for a,b in zip(right,x))
            profiles+=1
            big=[i for i,v in enumerate(left) if v>=C.L]
            if len(big)>=2:
                p,q=rng.sample(big,2)
                if left[q]>=C.L+C.D:
                    C.Dmove(left,p,q)
                elif left[p]>=C.L+C.D:
                    C.Dmove(left,q,p)
            # Independently test nontrivial residue-step paths on balanced profiles.
            if C.N >= 2*(C.L+C.D):
                p,q=rng.sample(range(k),2)
                z=[0]*k; z[p]=C.L+C.D;z[q]=C.N-z[p]
                C.Dmove(z,p,q)
        total=[a+b for a,b in zip(total,C.stats)]
    # Explicit case requiring nonzero residue correction beyond the base modulus.
    for P,Q in [(cycle([1,3]),cycle([2])),(cycle([1,5]),cycle([2])+cycle([3])),
                (cycle([1,2,4]),cycle([3])),(cycle([1,4,2]),cycle([5]))]:
        C=Core(P,Q,5)
        if (C.c-1)%C.D==0:
            x=[C.N-4*(C.L+C.D)]+[C.L+C.D]*4
            C.Dmove(x,0,1)
            total=[a+b for a,b in zip(total,C.stats)]
    print('PASS',dict(cores=cores,aligned=aligned,profiles=profiles,max_G=maxG,
          prefix_corrections=total[0],nearby_rounds=total[1],central_edges=total[2],
          distributed_growth_edges=total[3],even_basic_moves=total[4]))

if __name__=='__main__':run()
