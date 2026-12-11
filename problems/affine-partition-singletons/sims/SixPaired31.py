# Independent terminal arithmetic: six even equations determine six of nine
# pair-sum residues, five odd equations determine five of eight split residues.
from itertools import product
P=17
vs=[(6,1,13,3,1,15),(6,1,13,6,3,0),(6,1,13,10,0,14),
    (6,3,15,10,7,6),(6,3,15,12,11,1),(6,3,15,16,2,8)]
def solve(M,b):
    n=len(M);A=[[x%P for x in row]+[y%P] for row,y in zip(M,b)]
    for i in range(n):
        a=next(j for j in range(i,n) if A[j][i]);A[a],A[i]=A[i],A[a]
        v=pow(A[i][i],-1,P);A[i]=[x*v%P for x in A[i]]
        for j in range(n):
            if j!=i:
                v=A[j][i];A[j]=[(x-v*y)%P for x,y in zip(A[j],A[i])]
    return [r[-1] for r in A]
M=[[pow(x*x,j,P) for x in range(9)] for j in range(6)]
E=[r[:6] for r in M]
D=[solve(E,[-M[j][i] for j in range(6)]) for i in range(6,9)]
T=[[pow(x,2*j+1,P) for x in range(1,9)] for j in range(5)]
O=[[2*x%P for x in row] for row in T];O5=[r[:5] for r in O]
rows=[]
for m in vs:
    base=solve(E,m);ss=[];checks=0
    for a,b,c in product(range(24),repeat=3):
        if a+b+c>23:continue
        q=[(x+a*y+b*z+c*w)%P for x,y,z,w in zip(base,*D)]
        if q[0]>12:continue
        for flag in range(6):
            s=q+[a,b,c]
            if flag:s[flag]+=17
            if sum(s)!=23:continue
            ss.append(s);rows.append(s)
            rhs=[sum(x*y for x,y in zip(r,s[1:]))%P for r in T]
            for u,v,w in product(*(range(max(0,x-12),min(12,x)+1) for x in s[6:])):
                p=solve(O5,[(r-o[5]*u-o[6]*v-o[7]*w)%P for r,o in zip(rhs,O)])+[u,v,w]
                checks+=1
                assert not all(0<=x<=12 and 0<=z-x<=12 for x,z in zip(p,s[1:])),(m,s,p)
    print(m,'even possibilities',len(ss),'split triples',checks)
assert len(rows)==51
with open('paired.txt','w') as f:
    for s in rows:print(*s,file=f)
