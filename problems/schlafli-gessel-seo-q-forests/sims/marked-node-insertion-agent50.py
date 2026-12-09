from fractions import Fraction as F
from math import prod

def dd(u,nodes,q):
    z=[prod(x-q**i for i in range(u)) for x in nodes]
    for k in range(1,len(nodes)):
        z=[F(z[i+1]-z[i],nodes[i+k]-nodes[i]) for i in range(len(z)-1)]
    return z[0]

def qint(k,q):return (q**k-1)//(q-1)
def weight(t,q):return q**(t*(t-1))*prod(q**(2*i)-1 for i in range(1,t+1))
def main():
    count=0
    for q in (2,3,4,5):
        for n in range(1,10):
            E=[q**(2*i) for i in range(n+1)]
            c=q**(n-1)*qint(n,q)
            a=[F((q-1)*q**(n+j-1)*prod(qint(2*i-1,q) for i in range(1,j+2))*prod(qint(2*i-1,q) for i in range(1,n-j+1)),prod(qint(2*i,q) for i in range(1,j+1))*prod(qint(2*i,q) for i in range(1,n-j))) for j in range(n)]
            for j in range(n):
                o=q**(2*j+1)
                bary=F(-q**(n-1)*prod(o-e for e in E),(q-1)*o*prod(o-q**(2*k+1) for k in range(n) if k!=j))
                assert a[j]==bary
                assert (a[j]*weight(n-1,q)).denominator==1
            for u in range(2*n+3):
                H=dd(u,E,q)
                R=F(q)**(2*n-u-1)*qint(u,q)*H
                assert R==c*H+sum(a[j]*dd(u,E+[q**(2*j+1)],q) for j in range(n))
                count+=1
    print('Exact marked-insertion identities:',count)
if __name__=='__main__':main()
