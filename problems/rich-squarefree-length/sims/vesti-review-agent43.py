#!/usr/bin/env python3
"""Independent exact Vesti certificate replay. No probabilistic comparisons."""
from hashlib import sha256
from itertools import product

OPS = ['0102320234',(0,-9),'2015',(0,-22),'6',(0,45),(3,9),'347',
       (46,-56),(91,22),(97,10),'8',(0,-191),(91,55),'9',(0,-438),
       (91,145),(168,46),':',(0,-1068),(877,382),(967,200),'47;',
       (1901,-820),(2282,878),'<',(878,-3542),(2519,3800),(2719,4)]

def decode():
    w = ''
    for op in OPS:
        if isinstance(op,str):
            w += op
        else:
            i,k = op
            assert k and 0 <= i <= i+abs(k) <= len(w)
            piece = w[i:i+abs(k)]
            w += piece if k>0 else piece[::-1]
    return w

def rank_layers(w):
    # Class ranks of prefixes of length 2**k (shorter at end).
    if not w: return []
    n = len(w)
    code = {c:i for i,c in enumerate(sorted(set(w)))}
    levels = [[code[c] for c in w]]
    p = 1
    while p<n:
        r = levels[-1]
        keys = [(r[i],r[i+p] if i+p<n else -1) for i in range(n)]
        classes = {k:i for i,k in enumerate(sorted(set(keys)))}
        levels.append([classes[k] for k in keys]); p *= 2
    return levels

def lce(levels,i,j):
    n=len(levels[0]); total=0
    for k in range(len(levels)-1,-1,-1):
        p=1<<k
        if max(i,j)+p<=n and levels[k][i]==levels[k][j]:
            i+=p; j+=p; total+=p
    return total

def square(w):
    # For every period p, test p-aligned anchors k in an equality run.
    # LCS before k plus LCP at k must be >=p exactly when an equal run
    # of length p spans k. Every length-p interval has a multiple of p.
    if not w: return None,0
    n=len(w); f=rank_layers(w); b=rank_layers(w[::-1]); probes=0
    for p in range(1,n//2+1):
        for k in range(0,n-p,p):
            right=lce(f,k,k+p)
            left=lce(b,n-k,n-k-p)
            probes+=1
            if left+right>=p:
                return (k-left,p),probes
    return None,probes

def pal_count(w):
    # Assign every distinct nonempty palindrome to lexicographically
    # first suffix that starts with it; a previous suffix shares it iff
    # its LCP with this suffix is at least the palindrome length.
    if not w:return 1,0
    n=len(w); r=rank_layers(w)
    sa=sorted(range(n),key=r[-1].__getitem__)
    prev=[0]*n
    for i,j in zip(sa,sa[1:]): prev[j]=lce(r,i,j)
    # Exact LCE against reversed word, not center expansion.
    assert '\0' not in w
    joined=rank_layers(w+'\0'+w[::-1]); total=1; occ=0
    for c in range(n):
        radius=min(c+1,n-c,lce(joined,c,2*n-c))
        for t in range(radius):
            occ+=1; total+=2*t+1>prev[c-t]
    for c in range(1,n):
        radius=min(c,n-c,lce(joined,c,2*n+1-c))
        for t in range(1,radius+1):
            occ+=1; total+=2*t>prev[c-t]
    return total,occ

def source_words(N):
    # Independent literal transcription of arXiv:1603.01058v1 p.6.
    A=lambda i:chr(65+2*i); B=lambda i:chr(66+2*i)
    v={3:'',4:A(0),5:A(5)+A(3)+A(1)+A(3),6:''.join(A(i) for i in [0,6,0,4,0,2,0,4,0])}
    u={3:'',4:A(0),5:B(3)+A(1)+A(3)+A(1),6:A(0)+B(4)+''.join(A(i) for i in [0,2,0,4,0,2,0])}
    w={1:A(1),2:A(0)+A(2)+A(0)}; cuts={}
    for n in range(3,N+1):
        if n>=7:
            s=w[n-6]; t=v[n-4][::-1]
            j=0
            while j<min(len(s),len(t)) and s[j]==t[j]:j+=1
            P=s[:j]; c=(t+A(n-2))[j]; d=(s+B(n-4))[j]; assert c!=d
            V=t+A(n-2)+v[n-2][::-1]+A(n)+v[n-2]+A(n-2)+v[n-4]+A(n-4)+s+B(n-4)+s[::-1]+A(n-4)+t+A(n-2)+v[n-2][::-1]
            U=u[n-2][::-1]+B(n-2)+w[n-4][::-1]+A(n-2)+w[n-4]+B(n-2)+u[n-4][::-1]+B(n-4)+s[::-1]
            assert V.startswith(P+c) and U.endswith(d+P[::-1])
            v[n]=V[j+1:]; u[n]=U[:-(j+1)]; cuts[n]=j
        y=w[n-2]; w[n]=v[n]+A(n)+y+B(n)+y[::-1]+A(n)+y+B(n)+u[n]
        assert len(set(w[n]))==n
    return w,v,u,cuts

def selftest():
    for n in range(8):
        for t in product('ab',repeat=n):
            w=''.join(t)
            sq=any(w[i:i+p]==w[i+p:i+2*p] for p in range(1,n//2+1) for i in range(n-2*p+1))
            ans,_=square(w); assert bool(ans)==sq,(w,ans,sq)
            if ans:
                i,p=ans; assert w[i:i+p]==w[i+p:i+2*p]
            pals={w[i:j] for i in range(n+1) for j in range(i,n+1) if w[i:j]==w[i:j][::-1]}
            assert pal_count(w)[0]==len(pals),(w,pal_count(w),pals)

def extend15(W):
    v13=W[:1698]; u13=W[-1902:]; Y=W[1699:4420]
    v11=Y[:392]; u11=Y[-438:]; s=Y[393:1022]
    assert W==v13+'9'+Y+'<'+Y[::-1]+'9'+Y+'<'+u13
    assert Y==v11+'6'+s+';'+s[::-1]+'6'+s+';'+u11
    t=v11[::-1]; j=0
    while j<min(len(s),len(t)) and s[j]==t[j]: j+=1
    P=s[:j]; c=(t+'9')[j]; d=(s+';')[j]
    assert j==190 and c!=d
    A,B='O','o'
    assert A not in W and B not in W
    V=t+'9'+v13[::-1]+A+v13+'9'+v11+'6'+s+';'+s[::-1]+'6'+t+'9'+v13[::-1]
    U=u13[::-1]+'<'+Y[::-1]+'9'+Y+'<'+u11[::-1]+';'+s[::-1]
    assert V.startswith(P+c) and U.endswith(d+P[::-1])
    v15=V[j+1:]; u15=U[:-(j+1)]
    assert (len(v15),len(u15))==(7344,8224)
    return v15+A+W+B+W[::-1]+A+W+B+u15

if __name__=='__main__':
    selftest(); print('255 binary words brute cross-check passed')
    W=decode(); print('witness',len(W),len(set(W)),sha256(W.encode()).hexdigest())
    assert (len(W),len(set(W)))==(11767,13)
    result=pal_count(W); print('palindromes',result); assert result==(11768,67114)
    result=square(W); print('square',result); assert result==(None,106227)
    w,v,u,cuts=source_words(16)
    for n in range(3,17):
        print(n,cuts.get(n),len(v[n]),len(u[n]),len(w[n]),max(len(w[n]),2*len(w[n-1])+1))
    predicted=lambda n:max(len(w[n]),2*len(w[n-1])+1)
    assert [predicted(n) for n in (13,14,15,16)]==[11765,23531,50865,101731]
    Z=extend15(W)
    print('companion 15',len(Z),len(set(Z)),sha256(Z.encode()).hexdigest())
    assert (len(Z),len(set(Z)))==(50873,15)
    result=pal_count(Z); print('palindromes',result); assert result==(50874,334932)
    result=square(Z); print('square',result); assert result==(None,533731)
    assert all(x>predicted(n) for n,x in [(13,len(W)),(14,2*len(W)+1),(15,len(Z)),(16,2*len(Z)+1)])
    print('PASS: Vesti preprint conjecture fails at n=13,14,15,16')
