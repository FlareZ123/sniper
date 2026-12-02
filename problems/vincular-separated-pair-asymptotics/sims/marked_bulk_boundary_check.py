from collections import defaultdict
from fractions import Fraction as Q
from math import factorial as fac

N=24
# T[n][j] counts ordered set partitions of n labels into j nonempty blocks.
T=[[0]*(N+1) for _ in range(N+1)]; T[0][0]=1
for n in range(1,N+1):
    for j in range(1,n+1): T[n][j]=j*(T[n-1][j-1]+T[n-1][j])

def cycles(sign, reflect=False):
    out={(0,0):Q(1)}
    for j in range(2,N+2):
        for i in range(j):
            h=j-1-i
            for b in range(min(i,h)+1):
                c=T[i][b]*(T[h][b]+T[h][b+1]); a=i+1 if sign=='-' else b+1
                if c:
                    if reflect: a=j-a
                    out[j-1,a]=out.get((j-1,a),Q(0))+Q(c,fac(j))
    return out

def mul(A,B):
    C=defaultdict(Q)
    for (d,a),x in A.items():
        for (e,b),y in B.items():
            if d+e<=N: C[d+e,a+b]+=x*y
    return dict(C)

def conv(A,B):
    C=defaultdict(Q)
    for i,x in A.items():
        for j,y in B.items():
            if i+j<=N: C[i+j]+=x*y
    return dict(C)

def powers(A):
    out=[{0:Q(1)}]
    for _ in range(N): out.append(conv(out[-1],A))
    return out

H={m:Q(fac(m)**2,fac(2*m+1)) for m in range(N+1)}
J={m:x for m,x in H.items() if m}
K={m:Q(m+1,2)*x for m,x in H.items()}
G={d:Q(1,fac(d+1)) for d in range(N+1)}
P={0:Q(1),1:Q(1,2),2:Q(1,6)}
HP,JP,GP,PP=map(powers,(H,J,G,P))
support_checks=boundary_checks=0
for sign,reflect in [('-',False),('-',True),('+',False),('+',True)]:
    f=cycles(sign,reflect); A={(0,0):Q(1)}
    for k in range(1,N+1):
        A=mul(A,f)
        for d in range(N+1):
            if d==0: lo=hi=0
            elif sign=='-': lo,hi=1,d
            elif not reflect: lo,hi=1,min(d,d//2+k)
            else: lo,hi=(d+1)//2,d
            assert {a for a in range(d+1) if A.get((d,a),0)}==set(range(lo,hi+1)), (sign,reflect,k,d)
            support_checks+=1
            if sign=='-' or reflect:
                assert A.get((d,hi),0)==GP[k].get(d,0)
                boundary_checks+=1
            elif d<=2*k:
                assert A.get((d,hi),0)==PP[k].get(d,0)
                boundary_checks+=1
            else:
                expected=JP[k].get(d//2,0) if d%2==0 else k*conv(JP[k-1],K).get(d//2,0)
                assert A.get((d,hi),0)==expected
                boundary_checks+=1
            if sign=='+' and reflect:
                expected=HP[k].get(d//2,0) if d%2==0 else k*conv(HP[k-1],K).get(d//2,0)
                assert A.get((d,lo),0)==expected
                boundary_checks+=1
print(f'PASS: {support_checks} support checks; {boundary_checks} exact boundary coefficients; d<= {N}, k<= {N}')
