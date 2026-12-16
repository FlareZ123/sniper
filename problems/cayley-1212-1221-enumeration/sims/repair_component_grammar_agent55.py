"""Finite repair-component grammar, fixed saturated 1221 endpoint strata.

Run: python repair_component_grammar_agent55.py 3 12
Second argument is N=k-1. Integer EGF arithmetic.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
import math,sys

@lru_cache(None)
def shapes(e):
    if e==0:return (('0',),)
    ans=[]
    for child in shapes(e-1):ans.extend([('L',child),('R',child)])
    if e>=2:
        for child in shapes(e-2):ans.append(('X',child))
        for a in range(e-1):
            for left,right in product(shapes(a),shapes(e-2-a)):
                ans.append(('B',left,right))
    return tuple(ans)

def flatshape(shape):
    kinds=[];kids=[];parents=[]
    def go(sh,par):
        i=len(kinds);kinds.append(sh[0]);kids.append([]);parents.append(par)
        for child in sh[1:]:kids[i].append(go(child,i))
        return i
    go(shape,-1)
    return kinds,kids,parents

def insert(word,index,tok):return word[:index]+(tok,)+word[index:]

def count_kernel(shape):
    kinds,kids,parents=flatshape(shape);n=len(kinds)
    nonx=sum((kind!='X')<<i for i,kind in enumerate(kinds))
    ancestors=[];descendants=[]
    for i in range(n):
        a=set();p=parents[i]
        while p>=0:a.add(p);p=parents[p]
        ancestors.append(a)
    for i in range(n):descendants.append([j for j in range(i,n) if j==i or i in ancestors[j]])
    def valid(w,v):
        ids=descendants[v];pos={x:i for i,x in enumerate(w)}
        f={i:pos[5*i] for i in ids};m={i:pos[5*i+1] for i in ids};l={i:pos[5*i+2] for i in ids}
        p={i:-1 for i in ids}
        for a in ids:
            for b in ids:
                if a>=b:continue
                if f[b]<f[a]<l[a]<l[b]:return False
                if f[a]<f[b]<l[b]<l[a]:
                    if a not in ancestors[b]:return False
                    p[b]=max(p[b],a)
        for a in ids:
            for b in ids:
                if a>=b:continue
                if f[a]<f[b]<l[a]<l[b] or f[b]<f[a]<l[b]<l[a]:
                    if a not in ancestors[b]:return False
                    if f[b]<m[a]<l[b] or (a>p[b] and f[a]<m[b]<l[a]):return False
        return True
    @lru_cache(None)
    def gen(v,mask):
        kind=kinds[v];F,M,L,B,E=tuple(5*v+i for i in range(5));forest=(B,E) if mask>>v&1 else ()
        ch=kids[v]
        if kind=='0':parts=[(forest,(),())]
        elif kind=='L':parts=((u+forest,u,()) for u in gen(ch[0],mask))
        elif kind=='R':parts=((forest+u,(),u) for u in gen(ch[0],mask))
        elif kind=='X':parts=((u,u,u) for u in gen(ch[0],mask))
        else:parts=((u+forest+w,u,w) for u in gen(ch[0],mask) for w in gen(ch[1],mask))
        ans=[]
        for w,left,right in parts:
            fi=range(1,len(left)) if left else (0,)
            li=range(len(w)-len(right)+1,len(w)) if right else (len(w),)
            for f,l in product(fi,li):
                if f>l:continue
                q=w[:f]+(F,)+w[f:l]+(L,)+w[l:]
                for m in range(f+1,l+2):
                    q2=insert(q,m,M)
                    if valid(q2,v):ans.append(q2)
        return tuple(ans)
    out=Counter()
    for mask in range(1<<n):
        if mask&~nonx:continue
        for w in gen(0,mask):
            pos={x:i for i,x in enumerate(w)};powers=[]
            for i in range(n):
                if mask>>i&1:
                    b,e=pos[5*i+3],pos[5*i+4]
                    assert pos[5*i]<b<e<pos[5*i+2]
                    powers.append(sum(b<pos[5*j+t]<e for j in range(n) for t in (0,1,2)))
                else:powers.append(-1)
            out[tuple(powers)]+=1
    return out

def canonical(sh,p,i=0):
    own=p[i];i+=1;kids=[]
    for child in sh[1:]:
        ch,i=canonical(child,p,i);kids.append(ch)
    return (own,tuple(sorted(kids))),i

def kernels(c):
    K=[Counter() for _ in range(c+1)]
    for e in range(1,c+1):
        for sh in shapes(e):
            for p,v in count_kernel(sh).items():
                K[e][canonical(sh,p)[0]]+=v
    return K

def series(K,N,c):
    choose=[[math.comb(n,i) for i in range(n+1)] for n in range(N+1)]
    Y=[[0]*(N+1) for _ in range(c+1)];W=[[0]*(N+1) for _ in range(c+1)]
    Y[0][0]=1
    for d in range(c+1):
        P=[0]*(N+1)
        for e in range(1,d+1):
            b=d-e
            def prod(A,B):
                C=[[0]*(N+1) for _ in range(b+1)]
                for j in range(b+1):
                    for i in range(j+1):
                        aa,bb=A[i],B[j-i]
                        for n in range(N+1):
                            C[j][n]+=sum(choose[n][l]*aa[l]*bb[n-l] for l in range(n+1) if aa[l] and bb[n-l])
                return C
            @lru_cache(None)
            def forest(p):
                if p<0:
                    return [[int(j==n==0) for n in range(N+1)] for j in range(b+1)]
                return [[0]+[math.comb(3*n+p-2,p)*Y[j][n] for n in range(1,N+1)] for j in range(b+1)]
            @lru_cache(None)
            def node(tree):
                p,ch=tree;v=forest(p)
                for child in ch:v=prod(v,node(child))
                return [[0]+a[:-1] for a in v]
            for tree,m in K[e].items():
                a=node(tree)[b]
                for n in range(1,N+1):P[n]+=m*a[n]
        for n in range(1,N+1):
            W[d][n]=(3*n-2)*Y[d][n-1]+P[n]
            Y[d][n]=sum(choose[n][i]*W[j][i]*Y[d-j][n-i] for i in range(1,n+1) for j in range(d+1))
    return Y

if __name__=='__main__':
    c=int(sys.argv[1]) if len(sys.argv)>1 else 3
    N=int(sys.argv[2]) if len(sys.argv)>2 else 12
    K=kernels(c);print('merged',list(map(len,K)),flush=True)
    Y=series(K,N,c)
    for n in range(N+1):print(n+1,*[y[n] for y in Y])
    assert Y[0]==[math.factorial(n)*math.comb(3*n,n)//(2*n+1) for n in range(N+1)]
    if N>=8 and c>=3:assert [y[8] for y in Y[:4]]==[1744364160,8898794496,22343532768,34871523336]
