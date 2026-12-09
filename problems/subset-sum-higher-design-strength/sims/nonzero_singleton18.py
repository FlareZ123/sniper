"""Maximal-order residue coefficient and clipped-contrast diagnostic."""
from math import comb
from fractions import Fraction as Q
from collections import Counter

def progression(K,H,x,weighted):
    n=(K+H-x)//H
    assert n>=0
    return n*(K+1-x)-H*n*(n-1)//2 if weighted else n

def sums(m,q,H,k,x):
    M=m//q;j=k//2
    a=k//q;b=j//q
    y=pow(2,-1,H)*x%H
    assert x>0 and y>0
    T=sum((-1)**i*comb(2*M,i)*progression(k-q*i,H,x,True) for i in range(a+1))
    R=sum((-1)**i*comb(M,i)*progression(j-q*i,H,y,False) for i in range(b+1))
    return T,R

def run():
    counts=Counter()
    for p,E,s in [(3,2,1),(3,3,1),(3,4,1),(3,5,1),(3,2,2),(3,3,2),(5,2,1),(5,3,1),(7,2,1)]:
        q=p**E;M=p**s;m=q*M;D=2*M-1
        for k in range(q+1,m,2):
            a=k//q;b=k//(2*q);A=comb(2*M-1,a);B=comb(M-1,b)
            assert A>=D*B and (A==D*B)==(a<=2)
            for v in range(1,E+1):
                H=p**v;Q0=q//H;z=(k//H)-Q0*a;r=k%H+1;w=(k//2)%H
                zR=(k//2)//H-Q0*b
                pts=[x for x in range(1,H) if x%p]
                vals={x:sums(m,q,H,k,x) for x in pts}
                for x,(T,R) in vals.items():
                    y=pow(2,-1,H)*x%H
                    assert R==(-1)**b*B*(Q(zR)-Q(Q0*b,M-1)+(y<=w))
                    counts['coefficient_cells']+=1
                for l,x in enumerate(pts[:-1]):
                    y=pts[l+1]
                    C=max(0,min(r,y)-x)
                    assert vals[x][0]-vals[y][0]==Q((-1)**a*A,D)*((y-x)*(D*z-Q0*a)+D*C)
                    counts['slope_cells']+=1
                for eps in [-1,1]:
                    if v>=2:
                        equal=all(len({vals[x][0]+eps*vals[x][1] for x in pts if x%(H//p)==u})==1 for u in range(1,H//p) if u%p)
                        assert not equal
                    else:
                        equal=len({T+eps*R for T,R in vals.values()})==1
                        if equal:
                            assert p==3 and w==1 and a<=2 and abs(D*(z+1)-Q0*a)==1
                            assert all(abs(T)>abs(R) for T,R in vals.values())
                            counts['order3_residuals']+=1
                            for f in range(1,E):
                                P=p**f;Hf=p*P
                                T1,R1=sums(m,q,Hf,k,P);T2,R2=sums(m,q,Hf,k,2*P)
                                assert abs(T1-T2)>=3*B>abs(R1-R2)
                                counts['masked_contrasts']+=1
                    counts['cyclotomic_profiles']+=1
    print(dict(counts))
    assert counts=={'coefficient_cells':108412,'slope_cells':105234,'cyclotomic_profiles':6356,'order3_residuals':5,'masked_contrasts':12}
if __name__=='__main__':run()
