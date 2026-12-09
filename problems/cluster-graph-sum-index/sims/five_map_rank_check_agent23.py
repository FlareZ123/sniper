from itertools import product, combinations_with_replacement
import random
P=3

def rank(M):
    M=[list(a) for a in M]; r=0
    if not M:return 0
    for c in range(len(M[0])):
        k=next((k for k in range(r,len(M)) if M[k][c]%P),None)
        if k is None:continue
        M[r],M[k]=M[k],M[r]
        v=pow(M[r][c]%P,-1,P)
        M[r]=[(v*x)%P for x in M[r]]
        for k in range(r+1,len(M)):
            v=M[k][c]%P
            if v:M[k]=[(x-v*y)%P for x,y in zip(M[k],M[r])]
        r+=1
        if r==len(M):break
    return r

def plus(A,B):return [[(x+y)%P for x,y in zip(a,b)]for a,b in zip(A,B)]
def block(A):
    k=len(A[0]); M=[]
    for i in range(5):
        for j in range(i+1,5):
            for row in plus(A[i],A[j]):
                M.append(sum((row if a in (i,j) else [0]*k for a in range(5)),[]))
    return M

G=[(a[:2],a[2:]) for a in product(range(P),repeat=4) if (a[0]*a[3]-a[1]*a[2])%P]
I=((1,0),(0,1)); z=G.index(I)
R=[[rank(plus(a,b)) for b in G] for a in G]
minsum=100
for J in combinations_with_replacement(range(len(G)),4):
    ids=(z,*J); r=sum(R[i][j] for a,i in enumerate(ids) for j in ids[a+1:]); minsum=min(minsum,r); assert r>=8
print('all normalized unordered GL2(F3) tuples:', len(G), 'minimum sum rank',minsum,flush=True)
random.seed(20261203)
for k in (1,2,3,4,6,8):
    for rep in range(300):
        A=[]
        for j in range(5):
            if j and random.randrange(3)==0:
                src=random.choice(A); M=[[(v if random.randrange(2) else -v)%P for v in row] for row in src]
                if rank(M)==k:A.append(M);continue
            while True:
                M=[[random.randrange(P) for _ in range(k)]for _ in range(k)]
                if rank(M)==k:break
            A.append(M)
        R0=rank(block(A)); assert R0>=4*k
    print('block rank pass',k,flush=True)
