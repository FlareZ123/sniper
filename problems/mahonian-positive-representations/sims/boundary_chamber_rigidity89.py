"""Exact universal boundary-chamber rigidity. Python 3, numpy, sympy, C++17.
Run from any directory. Requires local_cut_rigidity89.py in the same directory.
"""
from local_cut_rigidity89 import *
from sympy.polys.matrices import DomainMatrix
from functools import reduce
from math import gcd, factorial
from collections import Counter
from pathlib import Path
import subprocess, tempfile

SIGS=list(it.permutations(range(4)))
N=69
FIXED=[(1,(1,2,3,0)),(2,(0,1,2,3)),(3,(3,0,1,2)),(2,(3,1,2,0))]


def selector_count():
    adj={(typ(*w[:3]),typ(*w[1:])) for w in SIGS}
    pairs=[(l,r) for l in range(64) for r in range(64)
           if not any((l>>i&1) and (r>>j&1) for i,j in adj)]
    assert len(pairs)==225
    return len(pairs)


def matching(edges,target):
    mt={}
    def aug(i,seen):
        for j in edges[i]:
            if j in seen:continue
            seen.add(j)
            if j not in mt or aug(mt[j],seen):mt[j]=i;return True
        return False
    if not all(aug(i,set()) for i in sorted(range(24),key=lambda j:len(edges[j]))):return None
    assert set(mt)==set(target)
    ans=[-1]*24
    for j,i in mt.items():ans[i]=j
    return ans


class Chambers:
    def __init__(self,nmax):
        AA=[];MM=[]
        for n in range(4,nmax+1):
            words=list(it.permutations(range(n)));loc={w:i for i,w in enumerate(words)}
            a,m,*_=arr(n);a=a[:,PIV]
            q=[w for w in words if w[0]<w[1]<w[-2]<w[-1]]
            assert len(q)==factorial(n)//24
            ix=[]
            for L in (1,2,3):
                for sig in SIGS:
                    j=(0,1,n-2,n-1);idx=tuple(j[i] for i in sig[:L])+tuple(range(2,n-2))+tuple(j[i] for i in sig[L:])
                    ix.append([loc[tuple(w[i] for i in idx)] for w in q])
            AA.append(a[ix]);MM.append(m[ix])
        self.At=np.concatenate(AA,axis=1);self.Mt=np.concatenate(MM,axis=1)
        self.A=self.At[24:48];self.M=self.Mt[24:48]


def canon(rows):
    if len(rows)==0:return ()
    if isinstance(rows,np.ndarray):rows=rows.tolist()
    M=DomainMatrix.from_list(rows,sp.ZZ).to_sparse()
    R,d,pivots=M.rref_den()
    if pivots and pivots[-1]==N-1:return None
    ans=[]
    for r in R.to_list()[:len(pivots)]:
        r=list(map(int,r));g=reduce(gcd,r);p=next(x for x in r if x)
        if p<0:g=-g
        ans.append(tuple(x//g for x in r))
    return tuple(ans)


def merge(a,b):return canon(a+b)

def piv(r):return next(i for i,v in enumerate(r) if v)


def reduce_row(r,state):
    a=list(r)
    for s in state:
        i=piv(s);v=a[i]
        if v:
            u=s[i];g=gcd(u,v);u//=g;v//=g
            a=[u*x-v*y for x,y in zip(a,s)]
            gg=reduce(gcd,a)
            if gg>1:a=[x//gg for x in a]
    return not any(a)


def contained(state,relation):
    return len(state)>=len(relation) and all(reduce_row(r,state) for r in relation)


def sigforms():
    def vec(offset,terms,c):
        a=[0]*N
        for i,k in terms.items():
            if i in PIV:a[offset+PIV.index(i)]+=k
        a[-1]=c;return tuple(a)
    l0={33:1,31:-1,34:-1,32:1};l1={35:1,33:-1,32:-1,30:1}
    r0={46:1,47:-1,42:-1,43:1};r1={44:1,46:-1,43:-1,45:1}
    return [(vec(o,l0,-1),vec(o,l1,0)) if z==0 else (vec(o,r0,0),vec(o,r1,-1))
            for o,z in ((0,0),(0,1),(34,0),(34,1))]


def types():
    forms=sigforms();out=[]
    for L in (1,2,3):
        for uf,vf,ug,vg in it.product(range(4),repeat=4):
            labs=(uf,vf,ug,vg)
            if 3 in labs and (2 not in labs or labs.index(3)<labs.index(2)):continue
            src=(ug,0,1,vg);dst=(uf,1,1,vf) if L==1 else (uf,0,1,vf) if L==2 else (uf,0,0,vf)
            if sorted(src)!=sorted(dst):continue
            perms=[t for t in SIGS if tuple(src[i] for i in t)==dst]
            eq=[]
            for i,l in enumerate(labs):
                if l<2:
                    v=(-1,0) if l==0 else (0,-1)
                    for f,c in zip(forms[i],v):eq.append(f[:-1]+(f[-1]-c,))
                else:
                    j=labs.index(l)
                    if j!=i:
                        for f,g in zip(forms[i],forms[j]):eq.append(tuple(a-b for a,b in zip(f,g)))
            st=canon(tuple(eq));assert st is not None and perms
            out.append((L,labs,tuple(perms),st))
    assert len(out)==33
    return out


class Search:
    def __init__(self):
        self.C=Chambers(6);self.relations=[]
        for L,t in FIXED:
            R=()
            for i in range(24):R=merge(R,self.local(L,i,t));assert R is not None
            self.relations.append(R)
        assert list(map(len,self.relations))==[47,34,47,52]
        self.nodes=0;self.leaves=[];self.prunes=Counter()
    @lru_cache(None)
    def local(self,L,i,t):
        tau=SIGS.index(tuple(SIGS[i][j] for j in t));out=(L-1)*24+tau
        row=np.column_stack([self.C.At[out],-self.C.A[i],self.C.Mt[out]-self.C.M[i]])
        return canon(row)
    def covered(self,state):return any(contained(state,R) for R in self.relations)
    def run_type(self,L,labs,perms,initial):
        if len(perms)==1:
            assert (L,perms[0]) in FIXED
            return
        local={(i,t):self.local(L,i,t) for i in range(24) for t in perms};memo=set()
        def visit(state,remaining):
            self.nodes+=1
            if self.covered(state):self.prunes['fixed']+=1;return
            key=(state,remaining)
            if key in memo:self.prunes['memo']+=1;return
            memo.add(key)
            if remaining==0:
                self.leaves.append((L,labs,perms,state));return
            best=None
            for i in range(24):
                if not remaining>>i&1:continue
                st=set()
                for t in perms:
                    R=local[i,t]
                    if R is None:continue
                    m=merge(state,R)
                    if m is not None:st.add(m)
                if not st:self.prunes['inconsistent']+=1;return
                score=(len(st),-max(map(len,st)),i)
                if best is None or score<best[0]:best=(score,i,st)
                if len(st)==1 and len(next(iter(st)))>len(state):break
            _,i,st=best
            for s in st:visit(s,remaining^(1<<i))
        visit(initial,(1<<24)-1)
    def matched(self):
        ans=[]
        for L,labs,perms,st in self.leaves:
            edges=[]
            for i in range(24):
                targets=[]
                for t in perms:
                    R=self.local(L,i,t)
                    if R is not None and contained(st,R):targets.append((L-1)*24+SIGS.index(tuple(SIGS[i][k] for k in t)))
                edges.append(targets)
            if matching(edges,set(range((L-1)*24,L*24))) is not None:ans.append((L,st))
        return ans


def coordinates(st):
    p=[piv(r) for r in st];free=[i for i in range(68) if i not in p];d=len(free)
    Z=sp.zeros(68,d);a=sp.zeros(68,1)
    for i,k in enumerate(free):Z[k,i]=1
    for k,r in zip(p,st):
        a[k]=-sp.Rational(r[-1],r[k])
        for i,v in enumerate(free):Z[k,i]=-sp.Rational(r[v],r[k])
    assert sp.Matrix(st)*Z.col_join(sp.zeros(1,d))==sp.zeros(len(st),d)
    assert sp.Matrix(st)*a.col_join(sp.ones(1,1))==sp.zeros(len(st),1)
    A=sp.Matrix(np.vstack([arr(n)[0][:,PIV] for n in (4,5)]).tolist())
    m=sp.Matrix(np.concatenate([arr(n)[1] for n in (4,5)]).tolist())
    B=A*Z[:34,:];c=A*a[:34,:]+m
    rr=list(B.T.rref()[1]);assert len(rr)==d
    I=B[rr,:].inv();Z=Z*I;a=a-Z*c[rr,:]
    return Z,a,rr,B*I,c-B*I*c[rr,:]


def hist_check(S,leaves):
    # Finite literal score coordinates uniquely parametrize every matched affine state.
    cases=[];params=[];counts=[]
    for j,(L,st) in enumerate(leaves):
        Z,a,rr,B,c=coordinates(st);d=Z.cols;params.append((Z,a));counts.append(d)
        cases.append(' '.join(map(str,(j,d,sum(i<24 for i in rr)))))
        for i in range(144):
            row=list(B[i,:])+[c[i]];den=sp.ilcm(*[z.q for z in row]);r=[int(z*den) for z in row]
            assert max(map(abs,r))<10**8
            cases.append(' '.join(map(str,[den,*r])))
    assert Counter(counts)=={7:4,9:2,11:4}
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'hist');src=Path(__file__).with_name('boundary_chamber_hist89.cpp')
        subprocess.run(['g++','-O3','-std=c++17',str(src),'-o',exe],check=True)
        out=subprocess.run([exe],input=str(len(leaves))+'\n'+'\n'.join(cases)+'\n',text=True,capture_output=True,check=True).stdout
    print(out,end='',flush=True);surv=[]
    for line in out.splitlines():
        if not line.startswith('solution '):continue
        _,j,*score=line.split();j=int(j);Z,a=params[j];xy=Z*sp.Matrix(list(map(int,score)))+a
        L=leaves[j][0];assert xy[:34,:]==sp.zeros(34,1)
        assert all(z.q==1 for z in xy)
        R=S.relations[0 if L==1 else 2]
        assert sp.Matrix(R)*xy.col_join(sp.ones(1,1))==sp.zeros(len(R),1)
        surv.append(L)
    assert sorted(surv)==[1,3]
    return len(surv)


def fixed_all_order(S):
    # Independent check that the four rank relations found through S6 also imply S7/S8.
    C=Chambers(8)
    for (L,t),R in zip(FIXED,S.relations):
        for i in range(24):
            tau=SIGS.index(tuple(SIGS[i][j] for j in t));out=(L-1)*24+tau
            rows=np.column_stack([C.At[out],-C.A[i],C.Mt[out]-C.M[i]])
            rr=canon(intarray(exact_rowbasis(rows)))
            assert rr is not None and contained(R,rr)
        print('fixed full',L,t,len(R),flush=True)


def main():
    print('selectors',selector_count(),flush=True)
    S=Search()
    for i,typ0 in enumerate(types()):
        start=S.nodes;before=len(S.leaves);S.run_type(*typ0)
        print('type',i,'nodes',S.nodes-start,'leaves',len(S.leaves)-before,flush=True)
    print('total',S.nodes,len(S.leaves),S.prunes,flush=True)
    assert (S.nodes,len(S.leaves))==(3051,78)
    leaves=S.matched();assert len(leaves)==10
    print('matched',len(leaves),flush=True)
    assert hist_check(S,leaves)==2
    fixed_all_order(S)
    print('PASS universal chamber rigidity: both exceptional survivors are known fixed rotations',flush=True)


if __name__=='__main__':main()
