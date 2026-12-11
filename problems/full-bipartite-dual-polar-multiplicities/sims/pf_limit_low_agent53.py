#!/usr/bin/env python3
"""Exact limiting leading-v corner checks for PF3--13, using the limit coefficient recurrence."""
from fractions import Fraction as F

Q={
5:[('2','9/8'),('3','1')],
6:[('2','13/8'),('3','4/3'),('9/2','1')],
7:[('2','17/8'),('3','13/8'),('4','4/3'),('5','9/8'),('25/4','1')],
8:[('2','81/32'),('11/4','63/32'),('7/2','13/8'),('9/2','43/32'),('11/2','37/32'),('13/2','1')],
9:[('2','47/16'),('5/2','77/32'),('3','33/16'),('7/2','29/16'),('4','51/32'),('19/4','45/32'),('11/2','5/4'),('25/4','9/8'),('29/4','1')],
10:[('2','107/32'),('5/2','43/16'),('3','9/4'),('7/2','31/16'),('4','55/32'),('9/2','25/16'),('5','45/32'),('23/4','5/4'),('13/2','37/32'),('29/4','17/16'),('8','1')],
11:[('2','119/32'),('9/4','105/32'),('5/2','93/32'),('11/4','21/8'),('3','77/32'),('13/4','71/32'),('7/2','33/16'),('4','29/16'),('9/2','13/8'),('5','3/2'),('11/2','11/8'),('6','41/32'),('13/2','19/16'),('7','9/8'),('15/2','17/16'),('8','1')],
12:[('2','65/16'),('9/4','113/32'),('5/2','25/8'),('11/4','89/32'),('3','81/32'),('13/4','75/32'),('7/2','69/32'),('15/4','65/32'),('4','61/32'),('17/4','57/32'),('9/2','27/16'),('19/4','13/8'),('5','49/32'),('11/2','45/32'),('6','21/16'),('13/2','39/32'),('7','37/32'),('15/2','35/32'),('8','33/32'),('17/2','1')],
13:[('2','35/8'),('9/4','15/4'),('5/2','105/32'),('11/4','47/16'),('3','85/32'),('13/4','39/16'),('7/2','9/4'),('15/4','67/32'),('4','63/32'),('17/4','59/32'),('9/2','7/4'),('19/4','53/32'),('5','51/32'),('21/4','49/32'),('11/2','47/32'),('23/4','45/32'),('6','43/32'),('25/4','21/16'),('13/2','5/4'),('27/4','39/32'),('7','19/16'),('29/4','37/32'),('15/2','9/8'),('31/4','35/32'),('8','17/16'),('33/4','33/32'),('35/4','1')],
}

def edge(q,A,R):
    q,A=F(q),F(A)
    c,cq,cA=[F(1)],[F(0)],[F(0)]
    h,hq,hA=[F(1)],[F(0)],[F(0)]
    for j in range(1,R+1):
        d=q**j-1; u=A*q; v=(A+1)*q**(3-j)
        z=c[j-2] if j>=2 else F(0)
        zq=cq[j-2] if j>=2 else F(0)
        zA=cA[j-2] if j>=2 else F(0)
        c.append((u*c[-1]+v*z)/d)
        cq.append((A*c[j-1]+u*cq[-1]+(A+1)*(3-j)*q**(2-j)*z+v*zq-j*q**(j-1)*c[j])/d)
        cA.append((q*c[j-1]+u*cA[-1]+q**(3-j)*z+v*zA)/d)
        h.append(sum((-1)**(i-1)*c[i]*h[j-i] for i in range(1,j+1)))
        hq.append(sum((-1)**(i-1)*(cq[i]*h[j-i]+c[i]*hq[j-i]) for i in range(1,j+1)))
        hA.append(sum((-1)**(i-1)*(cA[i]*h[j-i]+c[i]*hA[j-i]) for i in range(1,j+1)))
    return h[-1],hq[-1],hA[-1]

def qsign(q,A,R):
    h,hq,hA=edge(q,A,R)
    return hq+h*sum(F(i)*q**(-i-1)/(1-q**(-i)) for i in range(1,R+1))

def main():
    assert qsign(F(2),F(1),4)>0
    assert edge(4,1,4)[0]<0 and edge(4,1,4)[2]>0
    # polynomial interpolation of h4(2,A), Vandermonde differences
    # convert from binomial to ordinary coefficients by Newton forward differences.
    vals=[edge(2,A,4)[0] for A in range(5)]
    coeff=[F(0)]*5; poly=[F(1)]; fac=1
    for k in range(5):
        for i,v in enumerate(poly):coeff[i]+=v*vals[0]/fac
        vals=[b-a for a,b in zip(vals,vals[1:])]
        nex=[F(0)]*(len(poly)+1)
        for i,v in enumerate(poly):nex[i]-=k*v;nex[i+1]+=v
        poly=nex;fac*=k+1
    assert all(v*s>0 for v,s in zip(coeff,[1,1,-1,-1,1]))
    print('PF4 leading-v signs PASS')
    for R,corners in Q.items():
        corners=[(F(q),F(A)) for q,A in corners]
        for q,A in corners:
            h,hq,hA=edge(q,A,R)
            assert qsign(q,A,R)>0,(R,q,A,'q')
            assert A*hA-R*h>0,(R,q,A,'A')
        for (_,A),(q,_) in zip(corners,corners[1:]):
            assert edge(q,A,R-1)[0]<0,(R,q,A,'exclusion')
        print('PASS',R,len(corners),'q/A corners',len(corners)-1,'exclusions')
if __name__=='__main__':main()
