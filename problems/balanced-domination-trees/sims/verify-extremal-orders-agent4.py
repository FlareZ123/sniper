"""Independent exact enumeration of all rooted tree shapes by dynamic programming."""
from itertools import product

def max_weights(N,Delta):
    D={}
    C={(0,0,x,0):0 for x in (-1,0,1)}
    ans=[]
    for n in range(1,N+1):
        for j in range(1,Delta+1):
            for x in (-1,0,1):
                for s in range(-j,j+1):
                    vals=[]
                    for a in range(1,n):
                        for y in (-1,0,1):
                            u=C.get((j-1,n-1-a,x,s-y));v=D.get((a,x,y))
                            if u is not None and v is not None:vals.append(u+v)
                    if vals:C[j,n-1,x,s]=max(vals)
        for p,x in product((-1,0,1),repeat=2):
            vals=[C[j,n-1,x,-p-x] for j in range(Delta) if (j,n-1,x,-p-x) in C]
            if vals:D[n,p,x]=x+max(vals)
        ans.append(max(x+C[j,n-1,x,-x] for x in (-1,0,1) for j in range(Delta+1) if (j,n-1,x,-x) in C))
    return ans

def r4(k):
    return (k-1)//3+(k-1)%3

def feasible(n,k,d):
    if k==0:return True
    if d<=2:return False
    if d==3:return n>=8*k+(k%2) or (k%2==1 and n==8*k-2)
    if d==4:return (n==6 or n>=9) if k==1 else n>=6*k+r4(k)
    return n==4*k+2 or n>=4*k+5

if __name__=='__main__':
    N=64
    for d in (2,3,4,5):
        exact=max_weights(N,d)
        predicted=[2*max(k for k in range(n//2+1) if feasible(n,k,d)) for n in range(1,N+1)]
        assert exact==predicted,[(i+1,a,b) for i,(a,b) in enumerate(zip(exact,predicted)) if a!=b]
        print('degree cap',d,'all n<=',N,'agree')
