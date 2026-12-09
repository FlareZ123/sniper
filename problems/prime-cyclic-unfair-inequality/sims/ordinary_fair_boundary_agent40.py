from fractions import Fraction as Q
from itertools import product

def project(M):
    a,b=len(M),len(M[0]); total=sum(map(sum,M))
    return [[M[i][j]-sum(M[i])/b-sum(M[k][j] for k in range(a))/a+total/(a*b)
             for j in range(b)] for i in range(a)]

def check(a):
    A=list(range(0,2*a,2)); B=[0,1,2*a,2*a+1]; b=4
    S={x+y:(i,j) for (i,x),(j,y) in product(enumerate(A),enumerate(B))}
    assert len(S)==a*b and set(S)==set(range(a*b))
    p=[Q(6*(i+1)*(a-1-i),a*(a*a-1)) for i in range(a-1)]
    assert sum(p)==1
    M=[[Q(0) for j in B] for i in A]; N=[[Q(0) for j in B] for i in A]
    for i,w in enumerate(p):
        for y in B:
            r,c=S[2*i+1+y]; M[r][c]+=w/b
    for k,t in product([1,a-1],range(2)):
        for x in A:
            r,c=S[x+2*k+t]; N[r][c]+=Q(1,4*a)
    U,V=project(M),project(N)
    u2=sum(x*x for row in U for x in row); v2=sum(x*x for row in V for x in row)
    dot=sum(U[i][j]*V[i][j] for i,j in product(range(a),range(b)))
    assert u2==Q(3,4*a*(a*a-1)) and v2==Q(1,2*a*a) and dot==0
    alpha,beta=Q(a),Q(1)
    E=[[alpha*M[i][j]+beta*N[i][j] for j in range(b)] for i in range(a)]
    ux=[-sum(row)+beta/a for row in E]
    vy=[-sum(E[i][j] for i in range(a))+alpha/b for j in range(b)]
    assert sum(ux)==-alpha and sum(vy)==-beta
    eps=Q(1,10**7); x=[Q(0)]*(2*a+2); y=x.copy()
    for i,k in enumerate(A): x[k]=Q(1,a)+eps*ux[i]
    for i,w in enumerate(p): x[2*i+1]=eps*alpha*w
    for j,k in enumerate(B): y[k]=Q(1,b)+eps*vy[j]
    for k,t in product([1,a-1],range(2)): y[2*k+t]+=eps*beta/4
    assert sum(x)==sum(y)==1 and min(x+y)>=0
    z=[sum(x[i]*y[k-i] for i in range(len(x)) if 0<=k-i<len(y)) for k in range(2*len(x)-1)]
    def F(w): return sum(w)*sum(t**3 for t in w)-sum(t*t for t in w)**2
    limit=a*b*(alpha*alpha*u2+beta*beta*v2)/(alpha*beta)
    assert abs(F(z)/(F(x)*F(y))-limit)<Q(1,10**4)
    return u2,v2,dot

if __name__=='__main__':
    for a in range(2,33): check(a)
    print('PASS: exact projection norms, orthogonality, and rational perturbation error, a=2..32')
