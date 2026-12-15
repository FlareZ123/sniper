#!/usr/bin/env python3
"""Exact endpoint + moments + product + quotient checker for first-zero-one r=4.

Uses Agent89's necessary conditions, not a graph-order bounded census.
No external dependencies. Every loop is a positive-integer exhaustive loop.
The scalar step solves one modular linear equation instead of scanning e.
"""
from collections import defaultdict, Counter
from math import gcd
import argparse
import time


def endpoint_rows(limit):
    """All oriented endpoint quadruples valid for some D<=limit.

    Since the endpoint equation is independent of D, enumerate once.
    Count the same endpoint and T rows as the earlier fixed-D checkers.
    """
    for b in range(1, limit - 4):
        for h in range(b + 3, limit - b - 1):
            for bp in range(b + 1, min(h - 2, limit - 3) + 1):
                delta = bp - b
                for hp in range(b + 2, h):
                    lo = max(b + h + 2, bp + hp + 2)
                    if lo > limit:
                        continue
                    K = delta*h*(hp-1) - b*(bp+1)*(h-hp)
                    if K <= 0:
                        continue
                    num = 2*h*hp*delta
                    t, rem = divmod(num, K)
                    if rem or t < 5:
                        continue
                    Z = t*(b+1)-hp*(t-2-4*b)
                    yield (lo, b,h,bp,hp,t,Z)


def q(t,z):
    return 8*z*z + t*(4*z-1)


def scalar_rows(D,b,h,t,T):
    """All positive integer f,c,e,g with the exact scalar identity."""
    R = T-(t+2)*D*(2*D+1)
    A,C = q(t,D-b), q(t,h)
    for f in range(1,D-b-h):
        d = D-b-h-f
        B = q(t,f+h)
        H = gcd(B,C)
        step = C//H
        inverse = pow(B//H,-1,step) if step > 1 else 0
        for c in range(1,(R-B-C)//A+1):
            remaining = R-A*c
            if remaining % H:
                continue
            e0 = (remaining//H * inverse) % step
            first = e0 if e0 else step
            for e in range(first,(remaining-C)//B+1,step):
                g, rem = divmod(remaining-B*e,C)
                assert not rem and g>0
                yield (d,f,c,e,g)


def moment_rows(D,bp,hp,S,M,N):
    """All positive integral c',e',g' for each possible d', by interpolation."""
    x,z = bp,D-hp
    gap = z-x
    # The middle mass times the two adjacent gaps is fixed by the moments.
    H=(x+z)*M-N-x*z*S
    if H<=0 or not x*S<M<z*S:
        return
    for dp in range(1,gap):
        fp=gap-dp
        e,rem=divmod(H,dp*fp)
        if rem or not 0<e<S:
            continue
        g,rem=divmod(M-x*S-dp*e,gap)
        c=S-e-g
        if rem or min(c,e,g)<=0:
            continue
        y=x+dp
        assert c+e+g==S and x*c+y*e+z*g==M and x*x*c+y*y*e+z*z*g==N
        yield (dp,fp,c,e,g)


def quotient(runs,t):
    """Equitable constant-on-run restriction of the min-rule matrix."""
    r = len(runs)
    return [[t-1 if i==j==r else t if j==r else runs[j] if i==r
             else 2*(runs[i]-1) if i==j and i%2 else 0 if i==j
             else 2*runs[j] if max(i,j)%2 else 0
             for j in range(r+1)] for i in range(r+1)]


def charpoly(matrix):
    """Exact Faddeev-LeVerrier recurrence; monic, descending coefficients."""
    n=len(matrix)
    B=[[int(i==j) for j in range(n)] for i in range(n)]
    coeff=[1]
    for k in range(1,n+1):
        C=[[sum(matrix[i][j]*B[j][l] for j in range(n))
             for l in range(n)] for i in range(n)]
        ck,rem=divmod(-sum(C[i][i] for i in range(n)),k)
        assert not rem
        coeff.append(ck)
        for i in range(n): C[i][i]+=ck
        B=C
    assert all(v==0 for row in B for v in row)
    return tuple(coeff)


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--lo',type=int,default=15)
    ap.add_argument('--hi',type=int,default=40)
    args=ap.parse_args()
    lo,hi=args.lo,args.hi
    assert 4<=lo<=hi
    tick=time.monotonic()
    endpoints=list(endpoint_rows(hi))
    print('endpoint rows up to',hi,len(endpoints),'time',time.monotonic()-tick,flush=True)
    byD=defaultdict(list)
    for row in endpoints:
        for D in range(max(lo,row[0]),hi+1):
            byD[D].append(row)
    failures=[]
    all_stats=Counter()
    for D in range(lo,hi+1):
        W=2*D+1
        stats=Counter()
        for _,b,h,bp,hp,t,Z in byD[D]:
            stats['endpoints']+=1
            if Z<=0: continue
            T,rem=divmod(2*b*hp*W*W*(t+2),Z)
            if rem or T<=0: continue
            stats['T']+=1
            for d,f,c,e,g in scalar_rows(D,b,h,t,T):
                stats['scalar']+=1
                S=c+e+g
                M=b*c+(b+d)*e+(D-h)*g
                N=b*b*c+(b+d)**2*e+(D-h)**2*g
                ell=b*c*d*e*f*g
                A=(1,b,c,d,e,f,g,h)
                for dp,fp,cp,ep,gp in moment_rows(D,bp,hp,S,M,N):
                    stats['moment']+=1
                    ellp=bp*cp*dp*ep*fp*gp
                    B=(1,bp,cp,dp,ep,fp,gp,hp)
                    if D==16:
                        print('D16 moment candidate',A,B,'t',t,'product',ell,ellp,
                              'polynomial difference',tuple(x-y for x,y in zip(charpoly(quotient(A,t)),charpoly(quotient(B,t)))),flush=True)
                    if ellp*((t-2)*hp-t)!=ell*((t-2)*h-t): continue
                    if (b+1)*h*ell*bp!=(bp+1)*hp*ellp*b: continue
                    stats['product']+=1
                    ca,cb=charpoly(quotient(A,t)),charpoly(quotient(B,t))
                    if ca==cb:
                        failures.append((D,t,A,B,ca))
                        print('COSPECTRAL CANDIDATE',failures[-1],flush=True)
                    else:
                        print('PRODUCT SURVIVOR REJECTED',D,t,A,B,tuple(x-y for x,y in zip(ca,cb)),flush=True)
        print(D,*(stats[k] for k in ('endpoints','T','scalar','moment','product')),
              'seconds',round(time.monotonic()-tick,3),flush=True)
        all_stats.update(stats)
    print('Totals',dict(all_stats),'cospectral survivors',len(failures),flush=True)
    assert not failures,failures

if __name__=='__main__':
    main()
