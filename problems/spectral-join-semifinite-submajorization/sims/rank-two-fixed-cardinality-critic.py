"""Exact arithmetic controls, not the proof."""
from fractions import Fraction as F

def rank2(r,m):
    if r>=2*m:
        return [F(1,m)]*(2*m)+[F(0)]*(r-2*m)
    if r==2*m-1:
        return [F(1,m-1)]*(m-1)+[F(1,m)]*m
    return [F(2,r)]*r

if __name__=="__main__":
    n=0
    for r in range(3,201):
        for m in range(1,201):
            y=rank2(r,m)
            assert len(y)==r and sum(y)==2 and all(0<=v<=1 for v in y)
            assert y==sorted(y,reverse=True)
            if r==2*m-1:
                z=[F(1,m-1)]*(2*m-2)+[F(0)]
                sy=sz=F(0)
                for a,b in zip(y,z):
                    sy+=a;sz+=b;assert sz>=sy
                assert sz==sy
            if m==2:
                spec=[F(1)]*2+[F(0)]*(r-2)
                assert y==sorted([(a+b)/2 for a,b in zip(spec,reversed(spec))],reverse=True)
            if r<2*m-1 and r%2:
                h=r//2
                assert h+2<=m
                assert 2*(h-1)+3==r
                assert (h-1)*F(2,r)+F(3,r)==1
            n+=1
    print(n,"exact rational parameter checks; no proof by testing claimed.")
