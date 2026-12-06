# Shared exact quotient incidence and full-primary first-digit projection.
from math import comb
from central_collisions19 import dp, diagonal

def Dmat(r,n):
    d=len(n);F=dp(r,n);I=[x for x,c in enumerate(n) if c]
    assert len(set(F[r]))==1 and sum(F[r])==comb(sum(n),r)
    D=[[0]*len(I) for _ in range(d)]
    for i,x in enumerate(I):
        E=F[0][:]
        for k in range(1,r):E=[F[k][y]-E[(y-x)%d] for y in range(d)]
        for y in range(d):D[y][i]=E[(y-x)%d]
    return I,D

def invmat(A,p):
    n=len(A);B=[[x%p for x in row]+[int(i==j) for j in range(n)] for i,row in enumerate(A)]
    for k in range(n):
        i=next(i for i in range(k,n) if B[i][k]);B[i],B[k]=B[k],B[i];v=pow(B[k][k],-1,p);B[k]=[x*v%p for x in B[k]]
        for i in range(n):
            if i!=k:
                v=B[i][k];B[i]=[(a-v*b)%p for a,b in zip(B[i],B[k])]
    return [row[n:] for row in B]

def project_system(D,h,p,M):
    R,C,piv=diagonal(D,p,M);z=[sum(x*y for x,y in zip(row,h))%M for row in R]
    assert all(v>=1 for v in piv)
    for i,t in enumerate(z):
        v=piv[i] if i<len(piv) else M
        if t%v:return None
    Ci=invmat(C,p)
    return [(Ci[i],(z[i]//v)%p) for i,v in enumerate(piv) if v<M]

def lift_system(r,n,b,p,M):
    # Full primary of order b*M (b=1 for independent coordinate).
    d=len(n);N=comb(sum(n),r);assert N%(d*M)==0;I,D=Dmat(r,n)
    rhs=[]
    for y,row in enumerate(D):
        target=(N//(d*M))*(M*(y%b)+b*M*(M-1)//2)
        num=(target-sum(a*n[x]*(x%b) for a,x in zip(row,I)))%(b*M)
        assert num%b==0
        rhs.append(num//b)
    eq=project_system(D,rhs,p,M)
    if eq is None:return None
    # Return coefficient vectors in literal quotient label order.
    return [([next((a[i] for i,x in enumerate(I) if x==j),0) for j in range(d)],v) for a,v in eq]

def syndrome(eq,p,T):return tuple(sum(a*b for a,b in zip(row,T))%p for row,_ in eq)

def target(eq):return tuple(v for _,v in eq)

if __name__=='__main__':
 for r,n,b,p,M in [(23,[16,15,15],3,3,9),(23,[16,15,15],1,5,25),(23,[10,9,9,9,9],1,3,27),(23,[6]+[5]*8,1,5,25),(23,[4]+[3]*14,3,3,9),(23,[4,2,2,3,2,3,3,4,2,3,3,4,3,4,4],3,3,9)]:
  e=lift_system(r,n,b,p,M);print(r,len(n),b,p,M,'rank',len(e) if e is not None else 'inconsistent', e)
