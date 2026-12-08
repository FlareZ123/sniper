from itertools import permutations,combinations
from math import comb
from collections import Counter

def standard(p):
    z={x:i+1 for i,x in enumerate(sorted(p))}; return tuple(z[x] for x in p)
def atoms(p):
    mx=0;s=0; out=[]
    for i,x in enumerate(p,1):
        mx=max(mx,x)
        if mx==i:
            out.append(tuple(x-s for x in p[s:i]));s=i
    return out

def flags(p):
    ap=am=bp=bm=True
    n=len(p)
    for i,j,k in combinations(range(n),3):
        a,b,c=p[i],p[j],p[k]
        if c<a<b:
            ap=False
            if k<n-1: bp=False
        if b<a<c:
            am=False
            if k<n-1: bm=False
    return (2 if ap else 1 if bp else 0,2 if am else 1 if bm else 0)
def cat(n): return comb(2*n,n)//(n+1)
def atomplus(n): return cat(n-1) if n>=1 else 0
def atomminus(n): return 1 if n==1 else cat(n)-cat(n-1) if n>=2 else 0
def both(n): return 1 if n==1 else 2**(n-2) if n>=2 else 0
def bp(n):
    if n==1:return 1
    return sum(k*atomplus(k)*cat(n-1-k) for k in range(1,n))
def bm(n):
    if n==1:return 1
    m=n-1
    return cat(m-1)+(m*atomminus(m) if m>=2 else 0)
def bb(n):
    if n<=2:return 1
    m=n-1;return (m+1)*2**(m-2)
def ab(n):
    if n<=2:return 1
    m=n-1;return (m+2)*2**(m-2)//2

def ba(n):
    if n<=2:return 1
    m=n-1;return (m+4)*2**(m-2)//2

def parser(p,word):
    ats=atoms(p); types=[flags(a) for a in ats];m=len(ats);i=0
    for s in word:
        best=i
        for k in range(i+1,m+1):
            at=ats[i:k];ts=types[i:k]
            if s=='+':valid=all(x[0]==2 for x in ts[:-1]) and ts[-1][0]>0
            else:
                valid=all(len(a)==1 for a in at[:-1]) and ts[-1][1]>0
                if len(at)>=2 and len(at[-1])==1:
                    valid |= all(len(a)==1 for a in at[:-2]) and ts[-2][1]==2
            if valid:best=k
            else:break
        i=best
    return i==m

def literal(p,word):
    if not word:return not p
    for i in range(len(p)+1):
        if i and max(p[:i])!=i:continue
        f=flags(p[:i]);k=0 if word[0]=='+' else 1
        if f[k]>0 and literal(tuple(x-i for x in p[i:]),word[1:]):return True
    return False

for n in range(1,9):
    ctr=Counter();total=0
    for p in permutations(range(1,n+1)):
        a=atoms(p)
        if len(a)==1:ctr[flags(p)]+=1
        if n<=7:
            for w in ['+','-','++','+-','-+','--','+-+','-+-']:
                assert parser(p,w)==literal(p,w),(p,w)
                total+=1
    E=[sum(v for (i,j),v in ctr.items() if i>=k and j>=l) for k,l in [(2,0),(0,2),(2,2),(1,0),(0,1),(1,1),(2,1),(1,2)]]
    F=[f(n) for f in [atomplus,atomminus,both,bp,bm,bb,ab,ba]]
    assert E==F,(n,E,F)
    print(n,dict(sorted(ctr.items())),total)
