"""Complete finite conductance-spectrum search by degree-class refinement.
Numerical LP is only a certificate proposer; every rejection is checked exactly.
Python 3, scipy/numpy. No graph library needed.
"""
from collections import Counter
from fractions import Fraction
from itertools import product,combinations_with_replacement
from math import comb,lcm
import numpy as np
from scipy.optimize import linprog
import sys,time,ast

def graphical(ds):
    # Only the necessary Erdos-Gallai inequalities are used to reject.
    ss=sorted(ds,reverse=True)
    if sum(ss)%2 or min(ss,default=0)<0:return False
    return all(sum(ss[:k])<=k*(k-1)+sum(min(k,d) for d in ss[k:]) for k in range(1,len(ss)+1))
def profiles(n,L):
    for ds in combinations_with_replacement(range(L+1),n-1):
        ds=ds+(L,)
        if sum(ds)<2*L or not graphical(ds):continue
        yield ds

def initial(ds):return (),(),tuple((d,d,c,0) for d,c in sorted(Counter(ds).items()))
def split(state):
    D,A,C=state;r=len(D)
    j=max(range(len(C)),key=lambda i:(C[i][1],-C[i][2],C[i][0]))
    d,need,c,mask=C[j];C=list(C);C[j]=(d,need,c-1,mask);C=[g for g in C if g[2]]
    capacity=[0]*(len(C)+1)
    for i in range(len(C)-1,-1,-1):capacity[i]=capacity[i+1]+(C[i][2] if C[i][1]>0 else 0)
    def choices(i,left,gr):
        if i==len(C):
            if left==0:
                ds=[rr for _,rr,cc,_ in gr for z in range(cc)]
                if graphical(ds):yield D+(d,),A+(mask,),tuple(sorted(gr))
            return
        dd,rr,cc,mm=C[i]
        maxa=min(cc,left) if rr else 0
        mina=max(0,left-capacity[i+1])
        for a in range(mina,maxa+1):
            if cc-a:gr.append((dd,rr,cc-a,mm))
            if a:gr.append((dd,rr-1,a,mm|(1<<r)))
            yield from choices(i+1,left-a,gr)
            if a:gr.pop()
            if cc-a:gr.pop()
    yield from choices(0,need,[])

def matrices(state):
    D,A,C=state;r=len(D);n=r+sum(g[2] for g in C);m=n*(n-1)//2-(sum(D)+sum(d*c for d,_,c,_ in C))//2
    degs=[g[0] for g in C];rem=[g[1] for g in C];counts=[g[2] for g in C];q=len(C)
    pairs=[(i,j) for i in range(q) for j in range(i,q) if (i!=j or counts[i]>=2) and min(rem[i],rem[j])>0]
    caps=[min(counts[i]*counts[j] if i!=j else comb(counts[i],2),counts[i]*rem[i]//(2 if i==j else 1),counts[j]*rem[j]//(2 if i==j else 1)) for i,j in pairs]
    degsum=[a*b for a,b in zip(rem,counts)]
    de=lcm(1,*(counts[i]*counts[j] if i!=j else counts[i]*(counts[i]-1) for i,j in pairs),*counts)
    factors=[de//(counts[i]*counts[j] if i!=j else counts[i]*(counts[i]-1)) for i,j in pairs]
    sqfac=[de//c for c in counts]
    roots=[(s.bit_count(),sum(n-1-D[i] for i in range(r) if s>>i&1),sum((A[i]&s).bit_count() for i in range(r) if s>>i&1),tuple((g[3]&s).bit_count() for g in C)) for s in range(1<<r)]
    rows=[];bs=[]
    # Every cut is represented by (a root subset, counts in the other cells).
    for t in product(*(range(a+1) for a in counts)):
        size=sum(t);vol=sum(x*(n-1-d) for x,d in zip(t,degs))
        b=0
        for z,v,e,nb in roots:
            vv=v+vol
            if 0<vv<=m:
                b=max(b,comb(size+z,2)-(2*vv-1)//9-e-sum(x*y for x,y in zip(t,nb)))
        if b<=0:continue
        if 2*b>sum(x*d for x,d in zip(t,rem)):return None
        if sum(d*x*x*f for d,x,f in zip(rem,t,sqfac))<2*b*de:return None
        coef=[(t[i]*t[j] if i!=j else t[i]*(t[i]-1))*f for (i,j),f in zip(pairs,factors)]
        if sum(a*z for a,z in zip(coef,caps))<b*de:return None
        rows.append(coef);bs.append(b)
    return pairs,caps,degsum,de,rows,bs

def check(state):
    a=matrices(state)
    if a is None:return 'easy'
    pairs,caps,degsum,de,rows,bs=a
    if not rows:return 'survive'
    if not pairs:return 'survive'
    eq=np.array([[int(i==k)+int(j==k) for i,j in pairs] for k in range(len(degsum))],dtype=float)
    ar=np.array(rows,dtype=float)/de
    # Maximize uniform slack. The floating-point optimum is NOT trusted.
    res=linprog(np.r_[np.zeros(len(pairs)),-1],A_ub=np.c_[-ar,np.ones(len(rows))],b_ub=-np.array(bs),A_eq=np.c_[eq,np.zeros(len(degsum))],b_eq=degsum,bounds=[(0,c) for c in caps]+[(None,None)],method='highs')
    if res.status!=0:return 'error'
    if res.x[-1]>=-1e-8:return 'survive'
    for scale in [10**6,10**9,10**12]:
        lam=[max(0,round(-x*scale)) for x in res.ineqlin.marginals]
        y=[round(-x*scale) for x in res.eqlin.marginals]
        W=[0]*len(pairs);lower=0
        for l,coef,b in zip(lam,rows,bs):
            if l:
                lower+=l*b*de
                W=[w+l*c for w,c in zip(W,coef)]
        upper=de*sum(d*v for d,v in zip(degsum,y))+sum(max(0,w-de*(y[i]+y[j]))*cap for w,(i,j),cap in zip(W,pairs,caps))
        if lower>upper:return 'certified'
    return 'uncertified'

def score(state):
    D,A,C=state;assert not C;n=len(D);m=n*(n-1)//2-sum(D)//2
    best=Fraction(1)
    for s in range(1,1<<(n-1)):
        v=sum(n-1-D[i] for i in range(n) if s>>i&1)
        e=comb(s.bit_count(),2)-sum((A[i]&s).bit_count() for i in range(n) if s>>i&1)
        den=min(v,2*m-v)
        if den==0:return Fraction(0)
        best=min(best,Fraction(v-2*e,den))
        if best<=Fraction(5,9):return best
    return best

def search(ds,maxdepth=100):
    count=Counter();high=set();front=[]
    def go(st):
        D,A,C=st;r=len(D);count['nodes']+=1
        if not C:
            h=score(st);count['leaf']+=1
            if h>Fraction(5,9):high.add((h,A));count['high']+=1
            return
        ans=check(st);count[ans]+=1
        if ans in ('easy','certified'):return
        if r>=maxdepth:front.append(st);return
        for ch in split(st):go(ch)
    go(initial(ds));return count,high,front

def run_shard(n,L,begin,end,maxdepth=100):
    count=Counter();vals=set();profiles_high=0;fr=0;t0=time.time();tot=0
    for i,ds in enumerate(profiles(n,L)):
        if i<begin:continue
        if i>=end:break
        c,h,f=search(ds,maxdepth);count.update(c);fr+=len(f);tot+=1
        if h:
            profiles_high+=1;vals.update(v for v,a in h)
            print('HIGH',i,ds,sorted(h),flush=True)
        if f:print('FRONT',i,ds,len(f),flush=True)
        if tot%1000==0:print('progress',i,dict(count),time.time()-t0,file=sys.stderr,flush=True)
    print('FINAL',n,L,begin,end,tot,dict(count),'profiles_high',profiles_high,'ratios',sorted(vals),'front',fr,'seconds',time.time()-t0,flush=True)
if __name__=='__main__':
    L=int(sys.argv[1]);n=int(sys.argv[2]);begin=int(sys.argv[3]) if len(sys.argv)>3 else 0;end=int(sys.argv[4]) if len(sys.argv)>4 else 10**9;depth=int(sys.argv[5]) if len(sys.argv)>5 else 100
    run_shard(n,L,begin,end,depth)
