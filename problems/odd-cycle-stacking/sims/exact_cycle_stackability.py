"""Exact max final pile at every root of an undirected cycle (binary input)."""
from itertools import product
from functools import lru_cache
import argparse

def f(s):
    return 2*s-3 if s<=1 else s//2-s%2

def tree_path(a):
    n=len(a);L=[0]*n;R=[0]*n;sub=0
    for j in range(1,n):
        sub+=a[j-1];L[j]=f(a[j-1]+L[j-1]) if sub else 0
    sub=0
    for j in range(n-2,-1,-1):
        sub+=a[j+1];R[j]=f(a[j+1]+R[j+1]) if sub else 0
    return [a[j]+L[j]+R[j] for j in range(n)]

def arm_values(a,adj0):
    s=adj0;pattern=[]
    for i,c in enumerate(a):
        if i:s+=c
        pattern.append(s<=1)
        s=f(s)
    return s,tuple(pattern)

def arm_expr(a,b0,p,pattern):
    # Actual contribution A*floor((p*t+q)/D)+C, p=-2 or +1.
    r=b0%3;A=1;q=b0//3;D=1;C=0
    for i,c in enumerate(a):
        if i:
            C+=(c+r)//3;r=(c+r)%3
        if pattern[i]:
            A*=2;C=2*C-(r!=2)
        else:
            e=(r==1)
            if A>1:A//=2;C=(C-e)//2
            else:q+=D*(C-e);D*=2;C=0
        r=(-r)%3
    return 3*A,p,q,D,3*C+r

def normalized(expr):
    A,p,q,D,C=expr
    if p==1:return A,q,D,C
    assert p==-2
    if D==1:return -2*A,0,1,C+A*q
    q//=2;D//=2
    return -A,D-1-q,D,C

def sum_max(l,h,e1,e2,const=0):
    a,u,P,c=normalized(e1);b,v,Q,d=normalized(e2)
    assert a<0<b
    L=max(P,Q);delta=a*(L//P)+b*(L//Q)
    if delta>0:l=max(l,h-L+1)
    else:h=min(h,l+L-1)
    cand={l,h}
    if P<=Q:
        jump=l+1+(-(l+1+v))%Q
        if jump<=h:cand.add(jump)
    else:
        jump=l+1+(-(l+1+u))%P
        if jump<=h:cand.add(jump-1)
    return max((a*((t+u)//P)+b*((t+v)//Q)+c+d+const,t) for t in cand)

def fixed_case(a,j,y,r,M):
    lo=0 if r+y>0 else 1
    hi=(M-1-r)//3
    if hi<lo:return None
    n=len(a);left=a[:j];right=a[j+1:][::-1]
    L0=a[0]+y-2*r;R0=a[-1]+r-2*y
    @lru_cache(None)
    def pat(t):
        return arm_values(left,L0-6*t)[1]+arm_values(right,R0+3*t)[1]
    pl,ph=pat(lo),pat(hi)
    cuts={lo,hi+1}
    for i,(u,v) in enumerate(zip(pl,ph)):
        if u==v:continue
        l=lo;h=hi
        while h-l>1:
            m=(l+h)//2
            if pat(m)[i]==u:l=m
            else:h=m
        cuts.add(h)
    cuts=sorted(cuts);best=None
    for l,h in zip(cuts,cuts[1:]):
        h-=1;pattern=pat(l)
        e1=arm_expr(left,L0,-2,pattern[:len(left)])
        e2=arm_expr(right,R0,1,pattern[len(left):])
        const=a[j] if 0<j<n-1 else 0
        z,t=sum_max(l,h,e1,e2,const)
        if best is None or z>best[0]:best=z,3*t+r,y
    return best

def best_cycle(c,by_residue=False):
    """Return max positive final pile at each vertex (or -1), and witnesses.
    by_residue=True returns [vertex][residue] maxima and witnesses.
    Witness: path order, seam x (first->last), seam y (last->first).
    """
    n=len(c);assert n>=3 and all(isinstance(x,int) and x>=0 for x in c)
    M=sum(c);ans=[[-1]*3 for _ in c];witness=[[None]*3 for _ in c]
    def record(v,z,w):
        if z>0 and z>ans[v][z%3]:ans[v][z%3]=z;witness[v][z%3]=w
    if M>0:
        for i in range(n):
            idx=list(range(i,n))+list(range(i));a=[c[k] for k in idx]
            for j,z in enumerate(tree_path(a)):record(idx[j],z,(idx,0,0))
            for order in [idx,idx[::-1]]:
                a=[c[k] for k in order]
                for j in range(n):
                    for y,r in product(range(3),repeat=2):
                        if y>M-1:continue
                        zxy=fixed_case(a,j,y,r,M)
                        if zxy is not None:record(order[j],zxy[0],(order,zxy[1],zxy[2]))
    if by_residue:return ans,witness
    return [max(x) for x in ans],[witness[i][ans[i].index(max(ans[i]))] for i in range(n)]

def brute_case(a,j,y,r,M):
    best=None
    for x in range(r,M,3):
        if x+y==0:continue
        d=list(a);d[0]+=y-2*x;d[-1]+=x-2*y
        s=0
        for v in range(j):s=f(d[v]+s)
        t=0
        for v in range(len(d)-1,j,-1):t=f(d[v]+t)
        z=s+t+d[j]
        if best is None or z>best[0]:best=z,x,y
    return best

def gen_comp(total,n):
    if n==1:
        yield(total,);return
    for x in range(total+1):
        for t in gen_comp(total-x,n-1):yield(x,)+t

def literal_solver(n):
    @lru_cache(None)
    def solve(c):
        ans=[[-1]*3 for _ in c]
        if sum(x>0 for x in c)==1:
            i=next(i for i,x in enumerate(c) if x);ans[i][c[i]%3]=c[i]
        for i,x in enumerate(c):
            if x>=2:
                for j in ((i-1)%n,(i+1)%n):
                    d=list(c);d[i]-=2;d[j]+=1
                    g=solve(tuple(d))
                    ans=[[max(a,b) for a,b in zip(u,v)] for u,v in zip(ans,g)]
        return tuple(tuple(x) for x in ans)
    return solve

def test():
    import random
    random.seed(2212)
    for _ in range(10000):
        n=random.randrange(3,30);a=[random.randrange(0,100) for _ in range(n)]
        j=random.randrange(n);y=random.randrange(3);r=random.randrange(3);M=random.randrange(1,1000)
        b=brute_case(a,j,y,r,M);z=fixed_case(a,j,y,r,M)
        assert (b is None)==(z is None) and (b is None or b[0]==z[0]),(a,j,y,r,M,b,z)
    print('PASS 10000 seam optimization comparisons')
    count=0
    for n in range(3,7):
        lit=literal_solver(n)
        for m in range(1,7):
            for c in gen_comp(m,n):
                a=lit(c);b,_=best_cycle(c,True)
                assert tuple(tuple(x) for x in b)==a,(c,a,b)
                count+=1
    print('PASS',count,'literal configurations, all roots and residues')

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--test',action='store_true');ap.add_argument('counts',nargs='*',type=int)
    args=ap.parse_args()
    if args.test:test()
    else:
        scores,witness=best_cycle(args.counts,True)
        print('maxima by root and residue:',scores)
        print('witnesses:',witness)
