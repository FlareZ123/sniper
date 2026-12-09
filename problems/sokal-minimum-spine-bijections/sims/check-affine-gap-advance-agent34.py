"""Exact recurrence + arbitrary-gap advance and deleted-output identity checks."""
from sympy.polys.rings import ring
from sympy import ZZ
from math import comb,factorial
from itertools import combinations
R,A,Z=ring('a,z',ZZ); N=18
row={0:R.one};m=[R.one]
for n in range(N):
    nxt={}
    for i,w in row.items():
        for p in range(i+2):
            for j in range(i+2-p):
                h=i+1-p-j
                q=w*comb(i+1,p)*(factorial(i+2-p)//factorial(j+1))*A**h*Z**p
                nxt[j]=nxt.get(j,R.zero)+q
    row=nxt;m.append(row[0])
def det(M):
    M=[row[:] for row in M];n=len(M);sign=1;prev=R.one
    for k in range(n-1):
        if not M[k][k]:
            for i in range(k+1,n):
                if M[i][k]:M[i],M[k]=M[k],M[i];sign=-sign;break
            else:return R.zero
        p=M[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):M[i][j]=(p*M[i][j]-M[i][k]*M[k][j]).exquo(prev)
            M[i][k]=R.zero
        prev=p
    return sign*M[-1][-1]
def H(I,J):return [[m[i+j] for j in J] for i in I]
def delete(I,J,q):
    return det([[m[i+j]-(m[i-q]*m[q+j] if i>q else R.zero) for j in J]for i in I])
count=cnt2=0
for k in range(1,5):
    L=list(combinations(range(6),k))
    for l,I in enumerate(L):
        for J in L[l:]:
            if (sum(I)*7+sum(J)*11+I[-1]+J[0])%5 and I!=J:continue
            D=det(H(I,J)); adv=R.zero
            for j in range(k):
                JJ=list(J);JJ[j]+=1;adv+=det(H(I,JJ))
            C=R.zero
            for q in range(1,I[-1]):
                if q not in I:
                    B=delete(I,J,q);assert all(v>=0 for v in B.values()),(I,J,q);C+=B;cnt2+=1
            for q in range(J[-1]):
                if q not in J:
                    B=delete(J,I,q);assert all(v>=0 for v in B.values()),(J,I,q);C+=B;cnt2+=1
            n=sum(I)+sum(J);mmax=I[-1]+J[-1]
            assert adv==((n+k)*(A+Z)+(mmax+1)*A)*D+A*A*D.diff(A)-A*C,(I,J)
            assert all(v>=0 for v in ((((2*n+k+mmax+1)*A+(n+k)*Z)*D)-adv).values())
            count+=1
print('arbitrary advance identities and bounds:',count,'deleted-height minors:',cnt2)
