"""Independent integer-rounded exponential-age resolvent certificate.
A and B represent a,b in units 1/10**10. G=10**22.
Each state gets a lower and upper bound in units 1/G. The exact
remaining zero-state mass is bounded by the geometric attempt tail.
"""
from fractions import Fraction as F

UNIT=10**10
G=10**22
M=56

def interval(A,B,M=M):
    prev=[(0,0)]
    zl=zh=0
    for u in range(M+1):
        cur=[(0,0)]*(u+3)
        for j in range(u+1,-1,-1):
            den=B+(u+1)*UNIT+A+A*(j>0)
            lo=hi=B*G if u==0 and j==1 else 0
            if u and j:
                c=u*UNIT+A
                lo+=c*prev[j-1][0]
                hi+=c*prev[j-1][1]
            lo+=A*cur[j+1][0]
            hi+=A*cur[j+1][1]
            cur[j]=(lo//den,(hi+den-1)//den)
        zl+=cur[0][0]; zh+=cur[0][1]
        prev=cur
    tailnum=G*A**(M+2)
    tailden=(A+B)**(M+2)
    zh+=(tailnum+tailden-1)//tailden
    return zl,zh

def sign_bounds(A,B):
    zl,zh=interval(A,B)
    return (B-A)*G+A*zl,(B-A)*G+A*zh

def run():
    cases=[(10**10,9038008905,-1),(10**10,9038008906,1),
           (11151294296,10**10,1),(11151294297,10**10,-1),
           (11983100000,10**10,-1)]
    for A,B,sgn in cases:
        l,h=sign_bounds(A,B)
        assert (h<0 if sgn<0 else l>0),(A,B,l,h)
        print(A,B,sgn,l,h)
    print('5 integer-rounded exact signs PASS')

if __name__=='__main__': run()
