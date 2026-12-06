#!/usr/bin/env python3
"""Prefix-shared integer CRT tree, exact factorial scaling.
If a breadth group hits the cap, recurse in bounded chunks (no dropped states).
Orders j<3L, using singleton/pair kernels.
"""
from fast_residue import *
from grouped_residue import completions
from integer_residue import run_integer


def run_group_integer(L,C,er,maxj,cap):
    assert maxj<3*L
    d=L+1;j0=d+1
    expected=completions(C,2,er)
    if not expected:return [L,C,er,0,0,0,0,0,0,0,0,[]]
    if L%2==0 and er:return [L,C,er,expected,expected,0,0,0,0,0,0,[]]
    D={d-1:1}
    for j in range(d,maxj+2):D[j]=D[j-1]*j
    if L%2:m=(C+L+d*(1-er))%(2*d);mod=2*d
    else:m=(C+L)%d;mod=d
    ac=((L,F(0),F(1)),(d,F(1,d),F(-C-L,d)))
    # Prefix kernel cache. State holds a tuple of (A_i,B_i) pairs and current A_j.
    @lru_cache(maxsize=256)
    def kernel(j,common):
        def H(h,v):return F(sum(c*weight(h+s,j+v-h-s) for s,c in enumerate(common) if c and s<=j+v-h),sig(j)*factorial(j))
        z=sum(c*H(h,v) for h,v,c in terms(ac,j))*D[j]
        assert z.denominator==1
        coeffs=[]
        for h in range(j0,j+1):
            for v in (1,0):
                x=sig(h)*H(h,v)*F(D[j],D[h]);assert x.denominator==1
                coeffs.append(x.numerator)
        pairs=[]
        for h in range(j0,j+1):
            for k in range(j0,h+1):
                if h+k-2>j:break
                scale=F(D[j],D[h]*D[k]*(2 if h==k else 1))*sig(h)*sig(k)
                cs=[scale*H(h+k,v) for v in (2,1,0)];assert all(x.denominator==1 for x in cs)
                pairs.append((2*(h-j0),2*(k-j0),D[h] if h==k else 0,*(x.numerator for x in cs)))
        return z.numerator,tuple(coeffs),tuple(pairs)
    def branch(j,ker,state):
        prior,a,R,m,mod=state;den=D[j];k,cs,pairs=ker
        k-=sum(x*y for x,y in zip(prior,cs))+a*cs[len(prior)]
        for x,y,dh,c2,c1,c0 in pairs:
            ax,bx=prior[x:x+2];ay,by=prior[y:y+2]
            if dh:k-=c2*ax*ax+c1*ax*(2*bx-dh)+c0*bx*(bx-dh)
            else:k-=c2*ax*ay+c1*(ax*by+bx*ay)+c0*bx*by
        lo=k;hi=k+R
        if a==0:lo=max(lo,0)
        am=a*m;ap=a*mod;g=gcd(ap,den);lo+=(-am-lo)%g
        if lo>hi:return
        u=den//g;inv=pow(ap//g,-1,u) if u>1 else 0
        for b in range(lo,hi+1,g):
            t=(-(am+b)//g*inv)%u if u>1 else 0
            a2=b-k
            yield (prior+(a,b),a2,(R-a2)*(j+1),m+mod*t,mod*u)
    deepest=0;peak=0;transitions=0;groups=0;chunks=0;examples=[]
    # Return true if every residual branch is excluded for every completion of this prefix.
    # At ordinary groups (no chunking), accumulate exact distinct tail counts.
    # When chunked, process every chunk independently. If all excluded, all completions
    # excluded; if a chunk survives, conservatively mark the entire group unresolved.
    def visit(k,R,e,prefix,states,stop_on_survivor=False):
        nonlocal deepest,peak,transitions,groups,chunks
        j=L+k;assert j<=maxj
        ex=un=0
        for c in range(R//k+1):
            rr=R-c*k; ep=e^(c%2 if k%2==0 else 0)
            n=completions(rr,k+1,ep)
            if not n:continue
            pre=prefix+(k,)*c;common=poly(pre)[:k+1];ker=kernel(j,common)
            groups+=1;deepest=max(deepest,j)
            nxt=[];bad=False;split=False
            for state in states:
                for st in branch(j,ker,state):
                    transitions+=1
                    if j==maxj:
                        bad=True;break
                    nxt.append(st)
                    if len(nxt)>=cap:
                        peak=max(peak,len(nxt));chunks+=1;split=True
                        _,u=visit(k+1,rr,ep,pre,nxt,True)
                        nxt=[]
                        if u:bad=True;break
                if bad:break
            peak=max(peak,len(nxt))
            if not bad and nxt:
                e2,u2=visit(k+1,rr,ep,pre,nxt,stop_on_survivor or split)
                if split:
                    bad=bool(u2)
                else:
                    ex+=e2;un+=u2
                    if stop_on_survivor and un:return ex,un
                    continue
            if bad:
                un+=n
                if len(examples)<10:examples.append(['survives',j,pre,rr,ep,n])
                if stop_on_survivor:return ex,un
            else:ex+=n
        return ex,un
    ex,un=visit(2,C,er,(),[((),C+2,D[j0]-j0*(C+2),m,mod)])
    assert ex+un==expected,(L,C,er,ex,un,expected)
    return [L,C,er,expected,0,ex,un,deepest,peak,transitions,groups,examples,chunks]


def task(x):
    L,C,e,depth,cap=x;t=time.monotonic();z=run_group_integer(L,C,e,min(L+depth,3*L-1),cap);return z+[round(time.monotonic()-t,4)]

def main():
    p=argparse.ArgumentParser();p.add_argument('--L',type=int,required=True);p.add_argument('--through',type=int);p.add_argument('--depth',type=int,default=200);p.add_argument('--maxstates',type=int,default=100000);p.add_argument('--workers',type=int,default=1);p.add_argument('--mincommon',type=int,default=0);p.add_argument('--maxcommon',type=int);a=p.parse_args()
    for L in range(a.L,(a.through or a.L)+1):
        todo=[(L,C,e,a.depth,a.maxstates) for C in range(a.mincommon,min(L-1,a.maxcommon if a.maxcommon is not None else L-1)+1) for e in (0,1)]
        if a.workers==1:
            for z in map(task,todo):print(json.dumps(z),flush=True)
        else:
            with mp.Pool(a.workers) as pool:
                for z in pool.imap_unordered(task,todo,chunksize=1):print(json.dumps(z),flush=True)
if __name__=='__main__':main()
