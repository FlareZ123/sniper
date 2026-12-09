from fractions import Fraction as F

def run():
    n=85; h=(n-1)//2
    assert 8*(F(3,h+1)+F(2,h))<F(n-1,n+1)
    assert F(85,86)*F(4,5)-F(3,5)==F(41,215)>F(1,6)
    assert F(85,86)-F(9,10)==F(19,215)>0
    assert F(128*n*n,n-1)*F(4,5)**(n-1)<F(1,90)
    assert 90*128*85**2<84*3**16
    assert F(225,256)*F(23,24)>F(5,6)
    assert 17*(n-1)**3>=16*n**3
    assert F((n+1)**3,6)*F(100,99)<F(n**3,5)
    assert F(1,15)*(83**2-1)-F(1,2)>F(83**2,16)
    assert F(1,2)-F(25,144)*F(3,4)-F(1,3)==F(7,192)
    cases=0
    for N in range(2,34,2):
        for l in range(1,N):
            for i in range(1,21):
                r=F(i,20); v=[None,None]+[r**(k-1)*min(N-k+1,l) for k in range(2,N+1)];v[1]=v[2]
                assert sum((-1)**(k-1)*k*v[k] for k in range(1,N+1))<=v[2]/3
                cases+=1
    print('cutoff scalar constants and',cases,'exact cap tests PASS')
    cases=0
    for n in (3,5,21,83,85,101):
        for a in (F(101,100),F(6,5),F(3,2),F(19,10),F(199,100)):
            c=[F(1)]
            for j in range(1,n+1): c.append(c[-1]*(j-1-a)/j*(n-j+1)/(n-j+a))
            b=[F(0),F(0)]+[-k*sum(c[j]*c[j+k] for j in range(1,n-k+1)) for k in range(2,n)]
            b[1]=b[2]
            assert all(b[k]>=b[k+1]>0 for k in range(2,n-1))
            assert (b[3] if n>3 else 0)<=F(3,4)*b[2]
            q0=sum((-1)**(k-1)*k*b[k] for k in range(1,n))
            assert q0<=b[2]/3
            for x in (F(1,2),F(3,4),F(1)):
                U=[F(1),2*x]
                for j in range(2,n-1): U.append(2*x*U[-1]-U[-2])
                q=sum(b[k]*U[k-1] for k in range(1,n))
                assert q-q0>=F(7,192)*b[2]
                cases+=1
    print(cases,'exact original right-band tests PASS')
if __name__=='__main__': run()
