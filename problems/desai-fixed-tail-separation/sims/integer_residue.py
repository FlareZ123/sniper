#!/usr/bin/env python3
"""Exact singleton/pair CRT search (orders j<3L) with factorial-scaled integer states.
No bound on mass. DFS avoids materializing large breadth frontiers.
"""
from fast_residue import *
import sys

def run_integer(L,rho,maxj=None,verbose=False):
    C=sum(rho); er=sum(x%2==0 for x in rho)%2
    if L%2==0 and er:return 'parity-excluded',0,[],0
    d=L+1;j0=d+1
    maxj=min(maxj or 3*L-1,3*L-1)
    common=poly(rho)
    D={d-1:1}
    for j in range(d,maxj+2): D[j]=D[j-1]*j
    ac=((L,F(0),F(1)),(d,F(1,d),F(-C-L,d)))
    const={};ka={};kb={};pairs={}
    for j in range(j0,maxj+1):
        def H(h,v):return F(sum(c*weight(h+s,j+v-h-s) for s,c in enumerate(common) if c and s<=j+v-h),sig(j)*factorial(j))
        A=sum(c*H(h,v) for h,v,c in terms(ac,j))*D[j]
        assert A.denominator==1
        const[j]=A.numerator
        ka[j]=[];kb[j]=[]
        for h in range(j0,j+1):
            a=sig(h)*H(h,1)*F(D[j],D[h]);b=sig(h)*H(h,0)*F(D[j],D[h]);assert a.denominator==b.denominator==1
            ka[j].append(a.numerator);kb[j].append(b.numerator)
        pairs[j]=[]
        for h in range(j0,j+1):
            for k in range(j0,h+1):
                if h+k-2>j:break
                scale=F(D[j],D[h]*D[k]*(2 if h==k else 1))*sig(h)*sig(k)
                cs=[scale*H(h+k,v) for v in (2,1,0)]
                assert all(x.denominator==1 for x in cs),(j,h,k,cs)
                pairs[j].append((h-j0,k-j0,D[h] if h==k else 0,*(x.numerator for x in cs)))
    if L%2:m=(C+L+d*(1-er))%(2*d);mod=2*d
    else:m=(C+L)%d;mod=d
    counts=[0]*(maxj-j0+2);Avals=[0]*len(counts); Bvals=[0]*len(counts);Avals[0]=C+2
    peak=0;nodes=0; first_survivor=None
    def visit(j,R,m,mod):
        nonlocal peak,nodes,first_survivor
        i=j-j0; a=Avals[i];den=D[j];k=const[j]
        for h in range(i):k-=ka[j][h]*Avals[h]+kb[j][h]*Bvals[h]
        k-=ka[j][i]*a
        for x,y,dh,c2,c1,c0 in pairs[j]:
            ax,ay=Avals[x],Avals[y];bx,by=Bvals[x],Bvals[y]
            if dh:k-=c2*ax*ax+c1*ax*(2*bx-dh)+c0*bx*(bx-dh)
            else:k-=c2*ax*ay+c1*(ax*by+bx*ay)+c0*bx*by
        lo=k;hi=k+R
        if a==0:lo=max(lo,0)
        am=a*m; ap=a*mod;g=gcd(ap,den);lo+=(-am-lo)%g
        if lo>hi:return False
        u=den//g;inv=pow(ap//g,-1,u) if u>1 else 0
        for b in range(lo,hi+1,g):
            counts[i]+=1;nodes+=1
            if verbose and nodes%1000000==0:print('nodes',nodes,'j',j,'counts',counts,flush=True,file=sys.stderr)
            if j==maxj:
                first_survivor=(j,Avals[:i+1],Bvals[:i]+[b],R,m,mod)
                return True
            Bvals[i]=b;Avals[i+1]=b-k
            t=(-(am+b)//g*inv)%u if u>1 else 0
            if visit(j+1,(R-(b-k))*(j+1),m+mod*t,mod*u):return True
        return False
    ans=visit(j0,D[j0]-j0*(C+2),m,mod)
    return 'survives' if ans else 'excluded',maxj,counts,nodes,first_survivor

def main():
    p=argparse.ArgumentParser();p.add_argument('--L',type=int,required=True);p.add_argument('--rho',type=int,nargs='*',default=[]);p.add_argument('--maxj',type=int);p.add_argument('--verbose',action='store_true');a=p.parse_args()
    t=time.monotonic();z=run_integer(a.L,tuple(a.rho),a.maxj,a.verbose);print(json.dumps([a.L,a.rho,z,time.monotonic()-t]),flush=True)
if __name__=='__main__':main()
