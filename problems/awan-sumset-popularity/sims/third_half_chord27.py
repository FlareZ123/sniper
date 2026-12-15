"""Exact joint half-chord identities and large-level certificate (A27)."""
from fractions import Fraction
from math import comb,gcd,prod
from third_rank_descent27 import factor,valuation,kummer,add,square,bit,rank,matrix
from third_half_chord27_data import D,A,B,FACTORS,CERT,LABELS,ROWS

def data(a,b,swap=False,neg=False):
    x,y=2*a+5,2*b+5
    if swap:x,y=y,x
    if neg:x=-x
    D=comb(a+4,4)+comb(b+4,4);M=12*D+1;L=32*M-25;E=L-25
    S=x*x+y*y;T=x*x-y*y;P=x*y;C=E+5*S
    Q=(Fraction(C*C,P*P),Fraction(L*C*T*S,P**3))
    return D,M,L,E,S,T,P,C,Q

def norms(d1,d2):
    s,t=(d1[4]-10)//8,d1[5]//8;z,k=(d2[4]-10)//8,d2[5]//8
    lam=Fraction(t-k,s+z);nu=Fraction(d1[6]-d2[6],d1[4]+d2[4]-10)
    G=1+lam*lam;H=1-2*nu*nu
    assert G>0 and H>0
    return G,H

def half(d1,d2):
    D,M,L,E,S,T,P,C,Q=d1
    _,_,_,_,S2,T2,P2,C2,Q2=d2
    a,b,c=Fraction(C,P),Fraction(T,P),Fraction(S,P)
    z,k,f=Fraction(C2,P2),Fraction(T2,P2),Fraction(S2,P2)
    den=a*a-z*z;assert den
    rr=[-L*(z*b*c+a*k*f)/den,-L*(a*c*k+z*f*b)/den,-L*(a*b*f+z*k*c)/den]
    A0,B0=64*M,-2*E;diff=add(Q,(Q2[0],-Q2[1]),A0,B0)
    X,Y=diff
    assert all(r*r==X-e for r,e in zip(rr,[0,A0,B0]))
    if prod(rr)!=-Y:rr=[-r for r in rr]
    assert prod(rr)==-Y
    r,s,t=rr;R=((r+s)*(r+t),-(r+s)*(r+t)*(s+t))
    assert add(R,R,A0,B0)==diff
    return R

def joint(D,factors):
    M=12*D+1;L=32*M-25;E=L-25;g=5 if M%5==0 else 1
    fg,fr,fc=factors
    assert all(prod(p**e for p,e in f.items())==v//g**2 for f,v in zip(factors,(M,L,E)))
    G=[p for p in sorted(fg) if p%4==1 and p!=5]
    R=[q for q in sorted(fr) if q%8 in (1,7)]
    C=[p for p,e in sorted(fc.items()) if p!=2 and (p%4==1 or e%2)]
    I=[p for p in G if fg[p]%2 or bit(5,p)==0]
    J=[q for q in R if fr[q]%2 or bit(5,q)==0]
    labels=[2]+I+J;mg=sum(1<<j for j in range(1,1+len(I)));mr=sum(1<<j for j in range(1+len(I),len(labels)))
    full=(1<<len(labels))-1
    def row(p,mask):return sum(bit(q,p)<<j for j,q in enumerate(labels) if (mask>>j)&1)
    base=[row(p,mr) for p in G]+[row(q,mg) for q in R]
    rows=base+[row(p,full) for p in C]
    def projection(rs,sel):return sel.bit_count()-rank(rs)+rank([r&~sel for r in rs])
    return labels,rows,(projection(base,mg),projection(base,mr)),(projection(rows,mg),projection(rows,mr)),I,J,C

def check(d1,d2,R,mat):
    D,M,L,E=d1[:4];A0,B0=64*M,-2*E
    k=kummer(R,A0,B0);G,H=norms(d1,d2)
    assert all(square(a/b) for a,b in zip(k,(G,G*H,H)))
    labels,rows,old,new,I,J,C=mat
    def vp(z,p):return valuation(z.numerator,p)-valuation(z.denominator,p)
    mu=vp(k[0],2)%2;assert mu==(d1[5]-d2[5])//8%2
    bits=[mu]+[vp(k[0],p)%2 for p in I]+[vp(k[2],q)%2 for q in J]
    word=sum(b<<j for j,b in enumerate(bits))
    d0=2**mu*prod(p**bits[i+1] for i,p in enumerate(I))
    db=prod(q**bits[i+1+len(I)] for i,q in enumerate(J))
    assert square(k[0]/d0) and square(k[2]/db)
    assert all((word&r).bit_count()%2==0 for r in rows)

def cert():
    seen={2}
    for p,(w,fs) in sorted(CERT.items()):
        if p==2:continue
        assert all(q in seen and e>0 for q,e in fs.items()) and prod(q**e for q,e in fs.items())==p-1
        assert pow(w,p-1,p)==1 and all(gcd(pow(w,(p-1)//q,p)-1,p)==1 for q in fs)
        seen.add(p)
    assert all(p in seen for f in FACTORS for p in f)
    assert D==comb(A+4,4)+comb(B+4,4) and comb(666458+4,4)<D<comb(666459+4,4)
    labels,rows,old,new,I,J,C=joint(D,FACTORS)
    assert labels==LABELS and rows==ROWS and old==(2,2) and new==(1,1)
    assert all(e==1 for e in FACTORS[0].values())
    assert [v for v in range(1<<len(labels)) if all((v&r).bit_count()%2==0 for r in rows)]==[0,62,960,1022]
    U,_,_=matrix(D,FACTORS);assert U==2
    print('Exact certificate: 41 Lucas nodes, old/new projection dimensions',old,new,'third rank upper',U,'R(D)=2 from squarefree Gaussian norm')

def regression(N=1000):
    bs=[comb(a+4,4) for a in range(N+1)];seen={};collisions=[]
    for a in range(N+1):
        for b in range(a+1):
            D=bs[a]+bs[b]
            if D in seen:collisions.append(((a,b),seen[D]))
            else:seen[D]=(a,b)
    tests=0;degenerate=0;improved=0
    for p1,p2 in collisions:
        d1=data(*p1);D,M,L,E=d1[:4];g=5 if M%5==0 else 1
        mat=joint(D,[factor(v//g**2) for v in (M,L,E)])
        if mat[2]!=mat[3]:improved+=1
        for s in (False,True):
            for n in (False,True):
                d1=data(*p1,s,n)
                for t in (False,True):
                    for m in (False,True):
                        d2=data(*p2,t,m);R=half(d1,d2);check(d1,d2,R,mat);tests+=1
        for aa,bb in (p1,p2):
            d1=data(aa,bb);Q=d1[-1];A0,B0=64*M,-2*E;TA=(Fraction(A0),Fraction(0))
            for sw,ng in ((False,False),(True,False),(False,True),(True,True)):
                d2=data(aa,bb,sw,ng)
                R=TA if sw and ng else add(Q,TA,A0,B0) if sw else Q if ng else None
                Q2=d2[-1];diff=add(Q,(Q2[0],-Q2[1]),A0,B0)
                assert add(R,R,A0,B0)==diff
                check(d1,d2,R,mat);degenerate+=1
    print('Collision regression:',len(collisions),'levels,',tests,'signed distinct half chords,',degenerate,'orientation-degenerate halves;',improved,'strict projection improvements')
if __name__=='__main__':cert();regression()
