#!/usr/bin/env python3
"""Exact homogeneous limit and eventual affine-periodic ray from normal cells."""
from fractions import Fraction
from math import gcd,lcm,ceil,floor
from itertools import product
from signed_cell_omega34 import SignedCellOmega
from normal_cell_omega34 import NormalCellOmega

class RayCells:
    def __init__(self,C):
        self.C=C;self.M=M=C.M;self.terms=[];D=1
        for key,offsets in M.cells.items():
            F=C.normal[key]
            for off in offsets:
                for z,w,b,I,rows,inv in F.cells:
                    ds=tuple(F.d[j] for j in I);g=tuple(F.gain[j] for j in I)
                    self.terms.append((M.sub(z,off),w,ds,g,rows,inv))
                    for row in inv:
                        for a in row:D=lcm(D,a.denominator)
        self.P=(lcm(*M.tor) if M.tor else 1)*D

    @staticmethod
    def solve(x,rows,inv):return tuple(sum(a*x[j] for a,j in zip(row,rows)) for row in inv)

    def limit(self,x):
        """Homogeneous limit on real/rational free directions; exact for rationals."""
        M=self.M;best=None
        for off,w,ds,g,rows,inv in self.terms:
            a=self.solve(x,rows,inv)
            if any(v<0 for v in a):continue
            if any(sum(v*d[j] for v,d in zip(a,ds))!=x[j] for j in range(M.r)):continue
            val=sum(v*c for v,c in zip(a,g))
            if best is None or val>best:best=val
        assert best is not None
        return best

    def active(self,x,term):
        M=self.M;off,w,ds,g,rows,inv=term;y=M.sub(x,off)
        a=self.solve(y,rows,inv)
        if any(v<0 or v.denominator!=1 for v in a):return False
        z=M.normalize(tuple(sum(int(v)*d[j] for v,d in zip(a,ds)) for j in range(M.dim)))
        return z==y

    def ray(self,x,d):
        """Return T,P,L,c[residue] s.t. omega(x+t*d)=t*L+c[t%P] for t>=T.
        Full group coordinates x,d; an effective common period independent of ray.
        """
        M=self.M;T=0;good=[]
        for term in self.terms:
            off,w,ds,g,rows,inv=term
            y=M.sub(x,off);a=self.solve(d,rows,inv);b=self.solve(y,rows,inv)
            ok=True
            # Free linear consistency; isolated roots cannot recur past T.
            for j in range(M.r):
                slope=sum(v*h[j] for v,h in zip(a,ds))-d[j]
                base=sum(v*h[j] for v,h in zip(b,ds))-y[j]
                if slope:
                    T=max(T,floor(-base/slope)+1);ok=False;break
                if base:ok=False;break
            if not ok:continue
            for u,v in zip(a,b):
                if u<0:T=max(T,floor(v/(-u))+1);ok=False;break
                if u==0 and v<0:ok=False;break
                if u>0:T=max(T,ceil(-v/u))
            if not ok:continue
            good.append((term,sum(v*c for v,c in zip(a,g)),w+sum(v*c for v,c in zip(b,g))))
        L=self.limit(d[:M.r]);P=self.P;out=[];Tfinal=T
        for j in range(P):
            t=T+(j-T)%P
            z=M.normalize(tuple(a+t*b for a,b in zip(x,d)))
            vals=[(u,v) for term,u,v in good if self.active(z,term)]
            assert vals and max(u for u,v in vals)==L,(x,d,j,L,vals)
            c=max(v for u,v in vals if u==L);out.append(c)
            for u,v in vals:
                if u<L:Tfinal=max(Tfinal,ceil((v-c)/(L-u)))
        return Tfinal,P,L,tuple(out)


def main():
    cases=[([(2,),(3,)],(1,),()), ([(4,),(6,),(9,)],(1,),()),
        ([(1,0),(2,1)],(1,1),()), ([(1,-1),(1,0),(1,1)],(1,0),()),
        ([(1,0),(1,1),(1,2),(1,3)],(1,0),()),
        ([(1,0),(1,1)],(1,),(3,)), ([(1,0,0),(0,1,0),(1,1,1)],(1,1),(2,))]
    nr=nq=0
    for atoms,h,tor in cases:
        M=SignedCellOmega(atoms,h,tor);C=NormalCellOmega(M);R=RayCells(C)
        X={M.phi(v) for v in product((-1,0,1),repeat=M.k)};X=sorted(X)
        # Fixed, varied negative and positive rays; bases are all generated group values.
        directions=X[::max(1,len(X)//12)]
        bases=X[::max(1,len(X)//5)]
        for x,d in product(bases,directions):
            T,P,L,c=R.ray(x,d);nr+=1
            for t in (T,T+1,T+P-1,T+P,T+3*P,10**40+T):
                y=M.normalize(tuple(a+t*b for a,b in zip(x,d)))
                assert C.query(y)==t*L+c[t%P],(atoms,x,d,T,P,L,c,t,C.query(y));nq+=1
        print('PASS',atoms,tor,'period',R.P,'terms',len(R.terms),'rays',len(bases)*len(directions),flush=True)
    print('TOTAL',nr,'rays',nq,'exact eventual-value checks')
if __name__=='__main__':main()
