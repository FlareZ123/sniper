#!/usr/bin/env python3
"""Prefix-grouped exact CRT tree. No enumeration of irrelevant common tails.
Uses fast_residue.py for the <=2 residual-cycle coefficient kernel.
"""
from fast_residue import *
from itertools import product

@lru_cache(None)
def completions(R,lo,e):
    """# partitions of R with parts >=lo and #even parts congruent e mod2."""
    if R==0:return int(e==0)
    if lo>R:return 0
    return completions(R,lo+1,e)+completions(R-lo,lo,e^(1-lo%2))

def advance(L,C,common,j,states,cap):
    d=L+1;j0=L+2
    ac=((L,F(0),F(1)),(d,F(1,d),F(-C-L,d)))
    @lru_cache(None)
    def H(h,v):return F(sum(c*weight(h+s,j+v-h-s) for s,c in enumerate(common) if c and s<=j+v-h),sig(j)*factorial(j))
    A=sum(c*H(h,v) for h,v,c in terms(ac,j))
    B=[(sig(l)*H(l,1),sig(l)*H(l,0)) for l in range(j0,j+1)]
    nxt=[]
    for prior,R,a,m,mod in states:
        if R<0:continue
        allc=prior+((j,a,F(0)),)
        K=A-sum(x*u+y*v for (_,x,y),(u,v) in zip(allc,B))
        if j>=2*(j0-1):K-=sum(c*H(h,v) for h,v,c in terms(allc,j) if h>=2*j0)
        q=a.denominator;p=a.numerator
        lo,hi=ceil(q*K),floor(q*(K+R))
        if not a:lo=max(lo,0)
        g=gcd(mod,q);lo+=(-p*m-lo)%g
        if hi>=lo and (hi-lo)//g+1>cap:return None
        inv=pow(p,-1,q) if q>1 else 0
        for Bnum in range(lo,hi+1,g):
            b=F(Bnum,q);r=(-Bnum*inv)%q if q>1 else 0
            md=crt(m,mod,r,q)
            if md is None:continue
            mass=b-K
            assert 0<=mass<=R
            nxt.append((prior+((j,a,b),),R-mass,mass/(j+1),*md))
            if len(nxt)>cap:return None
    return nxt

def run_group(L,C,er,maxj,cap):
    assert maxj<3*L
    d=L+1;j0=L+2; a0=F(C+2,d*j0)
    if L%2: m=(C+L+d*(1-er))%(2*d);mod=2*d
    else: m=(C+L)%d;mod=d
    expected=completions(C,2,er)
    if not expected:return [L,C,er,0,0,0,0,0,0,0,[]]
    if L%2==0 and er:return [L,C,er,expected,expected,0,0,0,0,0,[]]
    excluded=0; unresolved=0; groups=0; peak=0; transitions=0; deepest=0; examples=[]
    def visit(k,R,e,prefix,states):
        nonlocal excluded,unresolved,groups,peak,transitions,deepest,examples
        j=L+k
        assert j<=maxj
        for c in range(R//k+1):
            r=R-c*k; ep=e^(c%2 if k%2==0 else 0)
            n=completions(r,k+1,ep)
            if not n:continue
            pre=prefix+(k,)*c
            # At order j=L+k, the coefficient sees common polynomial only through t^k.
            common=poly(pre)[:k+1]
            nxt=advance(L,C,common,j,states,cap);groups+=1;deepest=max(deepest,j)
            if nxt is None:
                unresolved+=n
                if len(examples)<10:examples.append(['cap',j,pre,r,ep,n])
                continue
            peak=max(peak,len(nxt));transitions+=len(nxt)
            if not nxt:excluded+=n
            elif j==maxj:
                unresolved+=n
                if len(examples)<10:examples.append(['survives',j,pre,r,ep,n,len(nxt)])
            else:visit(k+1,r,ep,pre,nxt)
    visit(2,C,er,(),[((),1-j0*a0,a0,m,mod)])
    assert excluded+unresolved==expected,(L,C,er,excluded,unresolved,expected)
    return [L,C,er,expected,0,excluded,unresolved,deepest,peak,transitions,examples,groups]

def group_task(x):
    L,C,er,depth,cap=x;t=time.monotonic();z=run_group(L,C,er,min(L+depth,3*L-1),cap);return z+[round(time.monotonic()-t,4)]

def main():
    p=argparse.ArgumentParser();p.add_argument('--L',type=int,required=True);p.add_argument('--through',type=int);p.add_argument('--depth',type=int,default=80);p.add_argument('--maxstates',type=int,default=1000000);p.add_argument('--workers',type=int,default=1);p.add_argument('--mincommon',type=int,default=0);p.add_argument('--maxcommon',type=int);a=p.parse_args()
    for L in range(a.L,(a.through or a.L)+1):
        # process hardest small common mass first, no arbitrary exclusions
        todo=[(L,C,e,a.depth,a.maxstates) for C in range(a.mincommon,min(L-1,a.maxcommon if a.maxcommon is not None else L-1)+1) for e in (0,1)]
        if a.workers==1:
            for z in map(group_task,todo):print(json.dumps(z),flush=True)
        else:
            with mp.Pool(a.workers) as pool:
                for z in pool.imap_unordered(group_task,todo,chunksize=1):print(json.dumps(z),flush=True)
if __name__=='__main__':main()
