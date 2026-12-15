"""Literal rewrite checks for Agent47's binary keyword path and growth formulas."""
from collections import Counter
from itertools import product
from math import comb

def diff(x):
    return "".join(str(int(a != b)) for a,b in zip(x,x[1:]))

def fromdiff(b):
    ans = [0]
    for v in b:
        ans.append(ans[-1] ^ int(v))
    return "".join(map(str,ans))

def comp(x):
    return x.translate(str.maketrans("01","10"))

def period(b):
    return next(p for p in range(1,len(b)+1) if b[p:] == b[:-p])

def literal_neighbors(x,a):
    l=len(a); ac=comp(a)
    return {i:x[:i]+comp(x[i:i+l])+x[i+l:] for i in range(len(x)-l+1)
            if x[i:i+l] in (a,ac)}

def check_path(a,s,pad):
    b=diff(a); m=len(b); p=period(b); t=s-1
    assert s>=2 and (pad==0 or p>=2)
    N=m+(t-1)*p
    y=[int(b[i%p]) for i in range(N)]
    for k in range(t-1):
        y[m+k*p]^=1
    y += [1-int(b[-1])]*pad
    x=fromdiff("".join(map(str,y)))
    path=[x]
    for j in range(t):
        nxt=literal_neighbors(x,a)
        assert j*p in nxt, (a,s,pad,j,x,nxt)
        x=nxt[j*p];path.append(x)
    assert len(set(path))==s
    for j,x in enumerate(path):
        want={}
        if j: want[(j-1)*p]=path[j-1]
        if j<t: want[j*p]=path[j+1]
        assert literal_neighbors(x,a)==want, (a,s,pad,j,x,want,literal_neighbors(x,a))
    return len(path)

def all_graphs(a,n):
    l=len(a)
    mask=(1<<l)-1
    key=int(a[::-1],2)
    inv=mask^key
    seen=bytearray(1<<n)
    for x in range(1<<n):
        if seen[x]:continue
        queue=[x];seen[x]=1;colors=set()
        for v in queue:
            for i in range(n-l+1):
                if ((v>>i)&mask) in (key,inv):
                    colors.add(i)
                    w=v^(mask<<i)
                    if not seen[w]:
                        seen[w]=1;queue.append(w)
        yield queue,sorted(colors)

def fib(k):
    x,y=0,1
    for _ in range(k):
        x,y=y,x+y
    return x

def max_unbordered(m,n):
    dp=[1]*(n+1)
    for j in range(1,n+1):
        dp[j]=dp[j-1]
        for t in range(1,(j-1)//m+1):
            dp[j]=max(dp[j],fib(t+2)*dp[j-m*t-1])
    return dp[n]

def conv(a,b,k):
    return [sum(a[i]*b[j-i] for i in range(j+1)) for j in range(k+1)]

def gf_count(L,n,ell):
    if n<ell or (n-ell)%L:return 0
    k=(n-ell)//L
    u=[0]+[comb(L*j-2,j-1)//j for j in range(1,k+1)]
    for j in range(1,k+1): assert u[j]*j==comb(L*j-2,j-1)
    R=[1]+[0]*k
    B=[1]+[0]*k
    for j in range(1,k+1):
        R[j]=2*sum(u[i]*R[j-i] for i in range(1,j+1))
        B[j]=sum(u[i]*B[j-i] for i in range(1,j+1))
    v=R
    for _ in range(ell):v=conv(v,B,k)
    return v[k]

def reduced(w,L):
    stack=[]
    for c in w:
        if stack and stack[-1][0]==c:
            a,r=stack.pop()
            if r+1<L:stack.append((a,r+1))
        else:stack.append((c,1))
    return tuple(stack)

def word(v,n):
    return format(v,"0"+str(n)+"b")[::-1]

def verify():
    states=0;paths=0
    for m in range(1,10):
        for bits in product("01",repeat=m):
            a=fromdiff("".join(bits))
            for s in range(2,18):
                states+=check_path(a,s,0);paths+=1
                if period(diff(a))>=2:
                    states+=check_path(a,s,m+2);paths+=1
    for a in ("00000","10000","01000","010101","0010010","0111011"):
        states+=check_path(a,100,0);paths+=1
        if period(diff(a))>=2:
            states+=check_path(a,100,23);paths+=1
    print("path cases",paths,"literal vertices",states,flush=True)
    total=0;boards=0;ub=0;const=0
    for m in range(1,7):
        for bits in product("01",repeat=m):
            b="".join(bits)
            p=period(b);a=fromdiff(b)
            if p!=1 and p!=m:continue
            for n in range(m+1,13):
                maxsize=1
                sizes=Counter()
                for C,S in all_graphs(a,n):
                    total+=len(C);sizes[len(C)]+=1
                    maxsize=max(maxsize,len(C))
                    if p==m and m>=2:
                        assert all(j-i>=m for i,j in zip(S,S[1:])),(a,n,S)
                    if p==1:
                        assert len(C)==1 or len(C)>=n-m+1
                        # Convert to constant keyword by alternate original-bit XOR.
                        ws=[word(v,n) for v in C]
                        if b[0]=="1":
                            ws=["".join(str(int(c)^(j%2)) for j,c in enumerate(w)) for w in ws]
                        norms={reduced(w,m+1) for w in ws}
                        assert len(norms)==1
                        ell=sum(r for _,r in norms.pop())
                        assert len(C)==gf_count(m+1,n,ell),(a,n,ell,len(C))
                boards+=1
                if p==m and m>=2:
                    assert maxsize==max_unbordered(m,n),(a,n,maxsize,max_unbordered(m,n))
                    ub+=1
                if p==1:
                    expect=max(gf_count(m+1,n,n-(m+1)*k) for k in range(n//(m+1)+1))
                    assert maxsize==expect,(a,n,maxsize,expect)
                    const+=1
    print("literal full-graph cases",boards,"vertices",total,"unbordered max",ub,"constant max",const,flush=True)
    print("ALL PASS",flush=True)

if __name__=="__main__":
    verify()
