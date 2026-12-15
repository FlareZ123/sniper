"""Direct unnormalised monomial-division finite exceptional audit (A106)."""
from functools import lru_cache
from itertools import product
from math import comb
from collections import defaultdict

def linear(M,b,p):
    n=len(M[0]);r=0;A=[[x%p for x in row]+[y%p] for row,y in zip(M,b)];pivs=[]
    for i in range(n):
        q=next((k for k in range(r,len(A)) if A[k][i]),None)
        if q is None:continue
        A[q],A[r]=A[r],A[q];iv=pow(A[r][i],-1,p);A[r]=[x*iv%p for x in A[r]]
        for k in range(len(A)):
            if k!=r and A[k][i]:
                c=A[k][i];A[k]=[(x-c*y)%p for x,y in zip(A[k],A[r])]
        pivs.append(i);r+=1
    if any(not any(row[:n]) and row[n] for row in A):return
    free=[j for j in range(n) if j not in pivs]
    for vals in product(range(p),repeat=len(free)):
        x=[0]*n
        for i,v in zip(free,vals):x[i]=v
        for j,i in enumerate(pivs):x[i]=(A[j][n]-sum(A[j][k]*x[k] for k in free))%p
        yield x

def residue_rows(p,a,b,j,cs):
    """Expand (X-Y) f(X+Y) literally, reduce each power by monic long division.
    No normalized W or T formulas are used."""
    @lru_cache(None)
    def reduce_power(x,which):
        deg=(a,b)[which];C=cs[which]
        if x<deg:return ((x,1),)
        out=defaultdict(int)
        for k,v in enumerate(C[1:deg+1],1):
            if v:
                for y,c in reduce_power(x-k,which):out[y]=(out[y]+v*c)%p
        return tuple((y,c) for y,c in out.items() if c)
    targets=[(a-1-s,b-j+s) for s in range(max(0,j-b),j)]
    out=dict.fromkeys(targets,0)
    for h,v in enumerate(cs[2][:j+1]):
        if not v:continue
        r=a+b-2-h
        for k in range(r+2):
            C=(comb(r,k-1) if k>=1 else 0)-(comb(r,k) if k<=r else 0)
            if C%p==0:continue
            for i,cx in reduce_power(k,0):
                for y,cy in reduce_power(r+1-k,1):
                    if (i,y) in out:out[i,y]=(out[i,y]+v*C*cx*cy)%p
    return list(out.values())

def solve_pair(p,a,b,v):
    cs=[[0]*(a+1),[0]*(a+1),[0]*(a+1)];cs[1][1]=v;cs[2][0]=1
    counts=[0]*(a+1);solutions=[]
    def rec(j):
        if j>a:
            def roots(d,C):
                return frozenset(x for x in range(p) if (pow(x,d,p)-sum(C[k]*pow(x,d-k,p) for k in range(1,d+1)))%p==0)
            A,B=roots(a,cs[0]),roots(b,cs[1])
            if len(A)==a and len(B)==b and len({(x+y)%p for x in A for y in B if x!=y})==a+b-2:solutions.append((A,B))
            return
        unknown=[2] if j==1 else ([0,1,2] if j<=b else [0,2])
        for k in unknown:cs[k][j]=0
        base=residue_rows(p,a,b,j,cs);mat=[[] for _ in base]
        for k in unknown:
            cs[k][j]=1;row=residue_rows(p,a,b,j,cs);cs[k][j]=0
            for M,x,y in zip(mat,row,base):M.append((x-y)%p)
        for sol in linear(mat,[-x for x in base],p):
            counts[j]+=1
            for k,x in zip(unknown,sol):cs[k][j]=x
            assert not any(residue_rows(p,a,b,j,cs))
            rec(j+1)
        for k in unknown:cs[k][j]=0
    rec(1)
    return set(solutions),counts

if __name__=='__main__':
    for p,a,b in [(13,7,3),(29,9,3),(53,11,3),(13,7,4),(29,14,4),(31,10,4),(31,26,4)]:
        for v in (0,1):
            sols,counts=solve_pair(p,a,b,v)
            if v:
                t=pow(b*(a-b),-1,p);A=frozenset((2*i-a+1)*t%p for i in range(a));B=frozenset((2*i-a+1)*t%p for i in range(a-b,a));want={(A,B)}
            elif (p,a,b)==(13,7,4):
                A={0,4,7,8,10,11,12};B={0,7,8,11};want={(frozenset(x*d%p for x in A),frozenset(x*d%p for x in B)) for d in range(1,p)}
            else:want=set()
            assert sols==want,(p,a,b,v,sols,want)
            print('PASS',p,a,b,v,'coefficient-prefix counts',counts[1:],'genuine pairs',len(sols),flush=True)
