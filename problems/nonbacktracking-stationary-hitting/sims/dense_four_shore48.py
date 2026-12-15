"""Exact unit four-shore Green and gluing-margin certificate (Agent48)."""
from fractions import Fraction as F

def main():
    n=9
    E=[(i,j) for i in range(n) for j in range(i+1,n)
       if (i,j) not in [(0,1),(2,3)]]
    K=[[F(0)]*n for _ in range(n)]
    for i,j in E:
        K[i][i]+=1;K[j][j]+=1;K[i][j]-=1;K[j][i]-=1
    for i in range(4):K[i][i]+=1
    U=[[F(0)]*n for _ in range(n)]
    for i in range(n):
        for j in range(n):
            if i<4 and j<4:
                U[i][j]=F(27,80) if i==j else F(17,80) if i//2==j//2 else F(9,40)
            elif i<4 or j<4:U[i][j]=F(1,4)
            else:U[i][j]=F(7 if i==j else 5,18)
    assert all(sum(K[i][t]*U[t][j] for t in range(n))==int(i==j)
               for i in range(n) for j in range(n))
    assert min(U[i][j] for i,j in E)==F(9,40)
    S=[[U[i][j]-F(1,4) for j in range(4)] for i in range(4)]
    for v,l in [([1,1,1,1],F(0)),([1,-1,0,0],F(1,8)),
                ([0,0,1,-1],F(1,8)),([1,1,-1,-1],F(1,10))]:
        assert [sum(S[i][j]*v[j] for j in range(4)) for i in range(4)]==[l*x for x in v]
    J=sum((U[i][i]-U[i][j])**2+(U[j][j]-U[i][j])**2 for i,j in E)
    J+=sum(U[i][i]**2 for i in range(4))
    assert J==F(2719,2025)
    a=F(1,8); b=F(1); p=a*b/(1-a*b); q=F(3,4)*p
    assert a+b<=F(4,3) and (a+b)/8+F(1,32)<=2-a-b
    ca=F(9,20)-a*p/2; cb=F(1,32)-b*p/2
    assert ca>0>cb
    coef=-F(1,2)+(1-a)*ca+cb
    assert coef<0
    saving=F(1,4)+coef*3*p-4*(2-a-b)*q*q
    A=F(1674427,8769900); M=-F(4172173,26309700); R=F(21711973,26309700)
    h4=A-2*M
    assert 2*h4-R==A
    spare=9*A+2*M-J
    need=2*h4-R-spare
    assert spare>0 and saving==F(4507,31360)
    assert need==F(3136099,23678730)
    assert saving-need==F(837197147,74256497280)>0
    print("J0(A+)",J,"spare",spare)
    print("saving",saving,"required",need,"strict margin",saving-need)
    print("PASS exact Green inverse, spectrum, unit transport and dual slack")
if __name__=="__main__":main()
