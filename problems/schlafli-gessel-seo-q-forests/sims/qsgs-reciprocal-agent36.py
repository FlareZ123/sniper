from fractions import Fraction as F
from itertools import product

def moments(q,x,y,a,b,N):
    p=[F(1)]
    s=[F(0)]
    for i in range(1,N+1): s.append(s[-1]+q**(i-1))
    for n in range(1,N+1):
        v=x
        for i in range(1,n): v*=q**i*x+y+s[i]*a+q**i*s[n-i]*b
        p.append(v)
    return p

def psd(M):
    M=[list(r) for r in M]
    for k in range(len(M)):
        v=M[k][k]
        if v<0:return False
        if v==0:
            if any(M[k][j] for j in range(k+1,len(M))):return False
            continue
        for i in range(k+1,len(M)):
            for j in range(k+1,len(M)):
                M[i][j]-=M[i][k]*M[k][j]/v
    return True

count=0
for q,x,y,a,b in product([F(1,2),F(2,3),F(3,4)],map(F,[0,1,2]),map(F,[0,1]),map(F,[0,1,3]),map(F,[0,1,2])):
    raw=moments(q,x,y,a,b,12); p=1/q
    norm=[v/q**(n*(n-1)//2) for n,v in enumerate(raw)]
    if x+y:
        r=moments(p,x+y,F(0),b/q,a/q+(p-1)*y,12)
        assert norm==[F(1)]+[x/(x+y)*r[n]/p**(n*(n-1)//2) for n in range(1,13)]
    else:assert norm==[F(1)]+[F(0)]*12
    for s in [0,1]:assert psd([[norm[s+i+j] for j in range(5)] for i in range(5)])
    if x==0 or (b==0 and x<=a/(1-q)):
        for s in [0,1]:assert psd([[raw[s+i+j] for j in range(5)] for i in range(5)])
    count+=1
print('Exact reciprocal identities and normalized PSD:',count,'parameter tuples; order 5, shifts 0 and 1')
count=0;worst=0
for q,x,y,a,b in product([F(1,3),F(1,2),F(2,3),F(3,4),F(9,10)],[F(1),F(3)],[F(0),F(1)],[F(0),F(2)],[F(1,10),F(3)]):
    raw=moments(q,x,y,a,b,75)
    hits=[n for n in range(2,75) if raw[n-1]*raw[n+1]<raw[n]**2]
    if not hits:
        def single(n):
            A=y+a/(1-q); B=b/(1-q); C=x-a/(1-q)+B
            out=x
            for i in range(1,n):out*=A+C*q**i-B*q**n
            return out
        n=200
        assert single(n-1)*single(n+1)<single(n)**2, (q,x,y,a,b)
        hits=[n]
    count+=1;worst=max(worst,hits[0])
print('Eventual raw curvature failure:',count,'tuples; latest tested witness',worst)
