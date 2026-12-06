"""Division-free f/h triangles of rational Dyck valley complexes (Agent18).
Run with --check for a deterministic finite regression against literal
predecessor sums and binomial inversion; correctness is by the proof.
"""
from collections import Counter
from math import comb
import argparse


def shifted(p, a=0, b=0):
    return Counter({(i+a,j+b): n for (i,j),n in p.items()})


def allowed(x,y,B,A):
    return ((x,y)==(B,A) or 0<x<B and 0<y<A and A*x<=B*y)


def grid(B,A):
    """Return f and h as Counters keyed by (max facet size, face/restriction size)."""
    if min(A,B)<1:
        raise ValueError('endpoints must be positive')
    if B<A:
        A,B=B,A
    # x=0: origin only. row histories C[y] sum over completed x-columns.
    f=[Counter() for _ in range(A+1)]
    h=[Counter() for _ in range(A+1)]
    s=[Counter() for _ in range(A+1)]
    f[0][(0,0)]=h[0][(0,0)]=1
    cf=[q.copy() for q in f]
    ch=[q.copy() for q in h]
    for x in range(1,B+1):
        nf=[Counter() for _ in range(A+1)]
        nh=[Counter() for _ in range(A+1)]
        ns=[Counter() for _ in range(A+1)]
        # pf = sum old f at y'=0,...,y-1; ph excludes y-1.
        pf,ph=Counter(),Counter()
        for y in range(1,A+1):
            pf.update(f[y-1])
            if y>=2:
                ph.update(h[y-2])
            # subtract the previous column from the horizontal prefix;
            # Counters have nonnegative coefficients here by construction.
            ns[y]=shifted(s[y-1]+pf+(cf[y-1]-f[y-1]),a=1)
            if not allowed(x,y,B,A):
                continue
            nf[y]=shifted(ns[y],b=1)
            off=ph+(ch[y-1]-h[y-1])
            # Only the last edge has no v-mark; previous marks stay intact.
            if (x,y)!=(B,A):
                off=shifted(off,b=1)
            nh[y]=shifted(h[y-1]+off,a=1)
        for y in range(A+1):
            cf[y].update(nf[y]); ch[y].update(nh[y])
        f,h,s=nf,nh,ns
    return shifted(f[A],a=-1,b=-1),shifted(h[A],a=-1)


def direct(B,A):
    if B<A:
        A,B=B,A
    f={(0,0):Counter({(0,0):1})}
    h={(0,0):Counter({(0,0):1})}
    for x in range(1,B+1):
        for y in range(1,A+1):
            if not allowed(x,y,B,A):
                continue
            ff,hh=Counter(),Counter()
            for (p,q),prev in f.items():
                if p<x and q<y:
                    d,e=x-p,y-q
                    ff.update(shifted(prev,min(d,e),1))
                    if min(d,e)==1:
                        hh.update(shifted(h[p,q],1,int(d!=e and (x,y)!=(B,A))))
            f[x,y],h[x,y]=ff,hh
    return shifted(f[B,A],-1,-1),shifted(h[B,A],-1)


def check():
    boxes=[(B,A) for B in range(1,21) for A in range(1,16)]
    boxes.extend([(29,17),(39,21),(32,32),(60,9),(20,38)])
    entries=0
    for B,A in boxes:
        f,h=grid(B,A)
        assert (f,h)==direct(B,A),(B,A)
        for i in range(min(B,A)):
            for j in range(i+1):
                assert f[i,j]==sum(h[i,k]*comb(i-k,j-k) for k in range(j+1)),(B,A,i,j)
        entries+=len(f)+len(h)
    print(f'PASS {len(boxes)} rectangles, {entries} nonzero entries, literal predecessor sums and f/h inversion')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('B',type=int,nargs='?',default=7)
    parser.add_argument('A',type=int,nargs='?',default=5)
    parser.add_argument('--check',action='store_true')
    args=parser.parse_args()
    if args.check:
        check()
    else:
        f,h=grid(args.B,args.A)
        for name,c in [('f',f),('h',h)]:
            print(name)
            for i in range(min(args.A,args.B)):
                print(i,[c[i,j] for j in range(i+1)])
