#!/usr/bin/env python3
"""Independent exact finite check of the aligned-core one-sided extension theorem.
Only prime q=3,5 are checked here; the proof is for every prime power.
The direct field division check is independent of the polynomial evaluation
formula. Deterministic field/core selection, no floating-point arithmetic.
"""
from itertools import product, combinations
from collections import Counter, defaultdict
import random

class Field:
    def __init__(self,q):
        self.q=q; self.Q=q**3; Q=self.Q
        self.digits=[(x%q,x//q%q,x//(q*q)) for x in range(Q)]
        self.mod=next((a,b,c) for a,b,c in product(range(q),repeat=3)
                      if all((t**3-a*t*t-b*t-c)%q for t in range(q)))
        self.add=[[self.enc([(u+v)%q for u,v in zip(x,y)]) for y in self.digits] for x in self.digits]
        self.neg=[self.enc([(-u)%q for u in x]) for x in self.digits]
        self.mul=[[self._mul(x,y) for y in self.digits] for x in self.digits]
        self.inv=[0]+[next(y for y in range(1,Q) if self.mul[x][y]==1) for x in range(1,Q)]
        self.frob=[self.pow(x,q) for x in range(Q)]
        self.norm=[self.pow(x,q*q+q+1) for x in range(Q)]
        self.tr=[self.add[x][self.add[self.frob[x]][self.frob[self.frob[x]]]] for x in range(Q)]
        self.rep=[0]+[min(self.mul[k][x] for k in range(1,q)) for x in range(1,Q)]
        self.points=sorted(set(self.rep)-{0})
    def enc(self,x): return sum(t*self.q**i for i,t in enumerate(x))
    def _mul(self,x,y):
        z=[0]*5
        for i in range(3):
            for j in range(3): z[i+j]+=x[i]*y[j]
        for i in (4,3):
            for j,t in enumerate(reversed(self.mod)): z[i-3+j]+=z[i]*t
        return self.enc([t%self.q for t in z[:3]])
    def pow(self,x,n):
        t=1
        while n:
            if n&1:t=self.mul[t][x]
            x=self.mul[x][x];n//=2
        return t
    def sub(self,x,y):return self.add[x][self.neg[y]]
    def div(self,x,y):return self.mul[x][self.inv[y]]
    def rank(self,rows):
        rows=[list(r) for r in rows]; n=len(rows[0]); k=0;q=self.q
        for j in range(n):
            i=next((i for i in range(k,len(rows)) if rows[i][j]),None)
            if i is None:continue
            rows[k],rows[i]=rows[i],rows[k]
            c=pow(rows[k][j],-1,q);rows[k]=[(c*t)%q for t in rows[k]]
            for i in range(k+1,len(rows)):
                c=rows[i][j];rows[i]=[(a-c*b)%q for a,b in zip(rows[i],rows[k])]
            k+=1
            if k==len(rows):break
        return k
    def mm(self,M,v):
        a,b,c,d=M;x,y=v
        return self.add[self.mul[a][x]][self.mul[b][y]],self.add[self.mul[c][x]][self.mul[d][y]]
    def mi(self,M):
        a,b,c,d=M;det=self.sub(self.mul[a][d],self.mul[b][c]);assert det
        return tuple(self.div(x,det) for x in (d,self.neg[b],self.neg[c],a))
    def evalp(self,P,x):
        a,b,c=P
        return self.sub(self.mul[self.sub(self.mul[self.sub(x,a)][x],b)][x],c)
    def kmul(self,P,x,y):
        z=[0]*5
        for i,u in enumerate(x):
            for j,v in enumerate(y):z[i+j]=self.add[z[i+j]][self.mul[u][v]]
        for i in (4,3):
            for j,t in enumerate(reversed(P)):z[i-3+j]=self.add[z[i-3+j]][self.mul[z[i]][t]]
        return tuple(z[:3])
    def kpow(self,P,x,n):
        t=(1,0,0)
        while n:
            if n&1:t=self.kmul(P,t,x)
            x=self.kmul(P,x,x);n//=2
        return t

def check(F,M,P,rank):
    q,Q=F.q,F.Q; add,mul,sub,div=F.add,F.mul,F.sub,F.div; neg=F.neg
    S=[(F.frob[x],x) for x in range(Q)]
    T=[F.mm(M,x) for x in S]; Mi=F.mi(M)
    def quotient(x):
        u,v=F.mm(Mi,x[:2]);return sub(u,F.frob[v])
    def scale(x,k):return tuple(mul[k][v] for v in x)
    a,b,c=P
    shared=Counter(); totals=Counter(); cubic_tests=0; raw_total=0; direct_total=0
    for s0 in F.points:
        u,v=S[s0];r=div(neg[u],v) if v else None
        def ev(x):return add[x[0]][mul[r][x[1]]] if v else x[1]
        ep=[ev(x) for x in S];et=[ev(x) for x in T]
        assert len(set(ep))==q*q
        eps=1 if len(set(et))==q*q else 0;assert len(set(et))==q**(3-eps)
        shared[eps]+=1
        # projective first directions in S/Fs; choose actual preimages
        ds={}
        for i,p in enumerate(ep):
            if p and p==F.rep[p] and p not in ds:ds[p]=S[i]
        assert len(ds)==q+1
        lookup=defaultdict(list)
        for t,z in zip(T,et):lookup[z].append(t)
        sinv=F.kpow(P,(u,v,0),Q**3-2)
        assert F.kmul(P,sinv,(u,v,0))==(1,0,0)
        by_phase=defaultdict(list); observed=defaultdict(set)
        # direct field quotient check, with no division formula in the first step
        for p,x in ds.items():
            for t in T:
                w=F.kmul(P,F.kmul(P,(*x,0),(*t,0)),sinv)
                if not w[2]:continue
                m=F.rep[w[2]]; w=scale(w,div(m,w[2])); key=quotient(w)
                by_phase[m].append((p,key));observed[m].add(key);direct_total+=1
        # each fixed leading phase: literal evaluation at root + quotient formula
        count_phase=Counter();dup_phase=0
        for m in F.points:
            C=neg[mul[m][mul[v][F.evalp(P,r)]]] if v else mul[m][u]
            raw=[]; j=0
            for p,x in ds.items():
                ls=lookup[div(C,p)]
                if ls:j+=1
                for t in ls:
                    q0=mul[x[0]][t[0]];q1=add[mul[x[0]][t[1]]][mul[x[1]][t[0]]];q2=mul[x[1]][t[1]]
                    if v:
                        vv=div(sub(sub(q2,mul[u][m]),mul[mul[v][m]][a]),v)
                        uu=div(sub(sub(q1,mul[u][vv]),mul[mul[v][m]][b]),v)
                    else:
                        assert q2==mul[u][m];uu=div(q0,u);vv=div(q1,u)
                    key=quotient((uu,vv,m));raw.append((p,key));raw_total+=1
            # direct loop over every t included q-1 scalar versions per phase
            assert Counter(by_phase[m])==Counter({x:n*(q-1) for x,n in Counter(raw).items()})
            got=set(k for p,k in raw);assert got==observed[m]
            assert all(v<=2 for v in Counter(k for p,k in raw).values())
            if not eps:
                assert j==q+1 and len(raw)==q+1
                if rank==9:
                    assert len(got)==q+1
                    # Check all quadruples are affinely independent.
                    for pts in combinations(got,min(q+1,4)):
                        assert F.rank([(1,*F.digits[k]) for k in pts])==len(pts);cubic_tests+=1
                else:
                    assert len(got) in (q,q+1)
                    assert F.rank([(1,*F.digits[k]) for k in got])<=3
            else:
                assert 0<=j<=2 and len(raw)==q*j
                assert len(got)==q*j-(rank==8 and j==2)
                # Each active direction gives a complete affine F-line.
                for p in ds:
                    keys={k for z,k in raw if z==p}
                    if keys:
                        assert len(keys)==q and F.rank([(1,*F.digits[k]) for k in keys])==2
            dup_phase+=len(raw)-len(got);count_phase[j]+=1;totals[(eps,len(got))]+=1
        if eps:assert count_phase=={0:q*(q-1)//2,1:q+1,2:q*(q+1)//2}
        assert dup_phase==(q*(q+1)//2 if rank==8 else 0)
    return shared,totals,cubic_tests,raw_total,direct_total

def main():
    all_checks=0
    for q in (3,5):
        F=Field(q); rng=random.Random(20261210+q); Q=F.Q
        selected=[]; counts=Counter()
        seeds=[(0,1,2,0)] if q==3 else [(3,1,4,1),(4,1,4,2),(2,1,2,3),(4,1,3,1),(3,1,1,3),(2,1,1,2)]
        goals={(8,False):1,(8,True):2,(9,True):2} if q==3 else {(8,False):2,(8,True):2,(9,False):2,(9,True):2}
        for M in seeds+[tuple(rng.randrange(Q) for i in range(4)) for _ in range(3000)]:
            a,b,c,d=M
            if not b or not c or F.mul[a][d]==F.mul[b][c]:continue
            rank=8 if F.norm[c]==F.norm[F.neg[b]] else 9
            if rank==8 and F.add[F.add[F.norm[F.div(a,b)]][F.norm[F.div(d,c)]]][F.tr[F.div(F.mul[a][d],F.mul[b][c])]]==1:continue
            # Exact shared-direction count from projective core points.
            def slope(u,v):return F.div(u,v) if v else Q
            ss={slope(F.frob[x],x) for x in F.points}
            tt={slope(*F.mm(M,(F.frob[x],x))) for x in F.points}
            k=len(ss&tt); label=(rank,bool(k))
            if counts[label]>=goals.get(label,0):continue
            P=next(P for P in iter(lambda:tuple(rng.randrange(Q) for _ in range(3)),None)
                   if all(F.evalp(P,x) for x in range(Q)))
            selected.append((rank,M,P,k));counts[label]+=1
            if counts==goals:break
        assert counts==goals,counts
        for rank,M,P,k in selected:
            shared,totals,tests,raw,direct=check(F,M,P,rank)
            assert shared[1]==k and direct==(q-1)*raw
            all_checks+=tests
            print(f'q={q} rank={rank} M={M} P={P} k={k} raw={raw} direct={direct} affine_tests={tests} histogram={dict(sorted(totals.items()))}',flush=True)
    print('PASS',all_checks,'affine-independence tests')

if __name__=='__main__':main()
