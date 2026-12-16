#!/usr/bin/env python3
"""Agent10 independent certificate for Vesti Conj. 2.3 and all-n extension.
Run python3 vesti_review_agent10.py [--max-odd 19] [--regression].
Only standard-library operations and exact comparisons are used.
"""
from hashlib import sha256
from itertools import product
import argparse

# Pinned Agent44 manuscript d6fb4928f8bfa3c80e703c1dcecb6cba921bdf97.
OPS = ['0102320234',(0,-9),'2015',(0,-22),'6',(0,45),(3,9),
       '347',(46,-56),(91,22),(97,10),'8',(0,-191),(91,55),
       '9',(0,-438),(91,145),(168,46),':',(0,-1068),
       (877,382),(967,200),'47;',(1901,-820),(2282,878),
       '<',(878,-3542),(2519,3800),(2719,4)]

def witness():
    s=''
    for op in OPS:
        if isinstance(op,str): s+=op
        else:
            j,k=op
            assert 0<=j<j+abs(k)<=len(s)
            b=s[j:j+abs(k)]; s+=b if k>0 else b[::-1]
    return s

# Each extension has at most one new palindrome, the longest palindromic
# suffix. The eertree edge identifies its exact spelling, not a hash.
def richness(s):
    lens=[-1,0]; link=[0,0]; edge=[{},{}]; last=1
    def extendable(i,v):
        while i-1-lens[v]<0 or s[i-1-lens[v]]!=s[i]: v=link[v]
        return v
    for i,c in enumerate(s):
        v=extendable(i,last)
        if c in edge[v]: return False,len(lens)-2,i+1
        last=len(lens); edge[v][c]=last
        lens.append(lens[v]+2); edge.append({})
        link.append(1 if lens[-1]==1 else edge[extendable(i,link[v])][c])
    return True,len(lens)-2,None

# Exact substring ranks of lengths 2^k. A length-p block is the union of
# its first and last 2^floor(log2 p) blocks. Compare every adjacent pair.
def rank_square(s):
    n=len(s); levels=[list(map(ord,s))]; h=1
    while 2*h<=n:
        prev=levels[-1]; d={}; nxt=[]
        for i in range(n-2*h+1):
            key=prev[i],prev[i+h]; nxt.append(d.setdefault(key,len(d)))
        levels.append(nxt); h*=2
    checks=0
    for p in range(1,n//2+1):
        k=p.bit_length()-1; q=1<<k; rank=levels[k]; tail=p-q
        for i in range(n-2*p+1):
            checks+=1
            if rank[i]==rank[i+p] and rank[i+tail]==rank[i+p+tail]:
                return (i,p),checks
    return None,checks

def z(s):
    n=len(s); a=[0]*n;l=r=0
    for i in range(1,n):
        if i<r:a[i]=min(r-i,a[i-l])
        while i+a[i]<n and s[a[i]]==s[i+a[i]]:a[i]+=1
        if i+a[i]>r:l,r=i,i+a[i]
    return a

# For a square crossing midpoint m, m lies in either its first or second
# half. Compare (m,m+p) or (m-p,m), extending left and right exactly with
# Z-arrays. Any p consecutive equalities certify a square. Recurse on
# both halves for squares that do not cross m. O(N log N) time.
def midpoint_square(s):
    assert '\0' not in s
    def go(t,offset):
        n=len(t)
        if n<2:return None
        if n==2:return (offset,1) if t[0]==t[1] else None
        m=n//2;left=t[:m];right=t[m:];rr=t[::-1]
        a=z(right+'\0'+t); b=z(left[::-1]+'\0'+rr)
        for p in range(1,n//2+1):
            for x,y in ((m,m+p),(m-p,m)):
                if not 0<=x<y<n:continue
                other=y if x==m else x
                R=a[len(right)+1+other]
                L=b[len(left)+1+n-other] if other>0 else 0
                if L+R>=p:
                    start=x-L
                    assert t[start:start+p]==t[start+p:start+2*p]
                    return offset+start,p
        ans=go(left,offset)
        return ans if ans is not None else go(right,offset+m)
    return go(s,0)

def lcp(a,b):
    i=0
    while i<min(len(a),len(b)) and a[i]==b[i]:i+=1
    return a[:i]

def source_recursion(m):
    # Distinct atomic symbols A_i and B_i, not decimal strings.
    A=lambda i:chr(0x100+2*i); B=lambda i:chr(0x101+2*i)
    w={1:A(1),2:A(0)+A(2)+A(0)}
    v={3:'',4:A(0),5:A(5)+A(3)+A(1)+A(3),6:''.join(A(i) for i in [0,6,0,4,0,2,0,4,0])}
    u={3:'',4:A(0),5:B(3)+A(1)+A(3)+A(1),6:A(0)+B(4)+''.join(A(i) for i in [0,2,0,4,0,2,0])}
    p={}
    for n in range(3,m+1):
        Y=w[n-2]
        if n>=7:
            P=lcp(w[n-6],v[n-4][::-1]); k=len(P); p[n]=k
            c=(v[n-4][::-1]+A(n-2))[k]; d=(w[n-6]+B(n-4))[k]
            assert c!=d
            F0=v[n-4][::-1]+A(n-2)+v[n-2][::-1]; assert F0[:k+1]==P+c
            F=F0[k+1:]
            G=w[n-6][::-1]+A(n-4)+v[n-4][::-1]+A(n-2)+v[n-2][::-1]
            v[n]=F+A(n)+G[::-1]+B(n-4)+G
            U0=u[n-2][::-1]+B(n-2)+w[n-4][::-1]+A(n-2)+w[n-4]+B(n-2)+u[n-4][::-1]+B(n-4)+w[n-6][::-1]
            assert U0[-(k+1):]==d+P[::-1]
            u[n]=U0[:-(k+1)]
        w[n]=v[n]+A(n)+Y+B(n)+Y[::-1]+A(n)+Y+B(n)+u[n]
        assert len(set(w[n]))==n
    return w,v,u,p

def decode_chain(s):
    lens={3:7,5:33,7:145,9:629,11:2721,13:11767}
    vn={3:0,5:4,7:20,9:90,11:392,13:1698};w={13:s};AB={};v={};u={}
    for n in range(13,2,-2):
        t=w[n];k=lens.get(n-2,1);a=t[vn[n]];b=t[vn[n]+k+1];Y=t[vn[n]+1:vn[n]+1+k]
        C=a+Y+b+Y[::-1]+a+Y+b
        assert t[vn[n]:vn[n]+len(C)]==C
        AB[n]=(a,b);v[n]=t[:vn[n]];u[n]=t[vn[n]+len(C):];w[n-2]=Y
        assert a!=b and not ({a,b}&set(Y))
        assert set(v[n])<=set(Y)|{a} and set(u[n])<=set(Y)
    for n in range(5,14,2):assert AB[n-2][1] not in v[n]
    return w,AB,v,u

def construct(w,AB,v,u,n,a,b):
    a2,b2=AB[n-2];a4,b4=AB[n-4]
    T,S,R=w[n-2],w[n-4],w[n-6]
    P=lcp(R,v[n-4][::-1]); k=len(P);F0=v[n-4][::-1]+a2+v[n-2][::-1]
    c=F0[k]; d=(R+b4)[k];assert c!=d
    F=F0[k+1:];G=R[::-1]+a4+v[n-4][::-1]+a2+v[n-2][::-1]
    V=F+a+G[::-1]+b4+G
    U0=u[n-2][::-1]+b2+S[::-1]+a2+S+b2+u[n-4][::-1]+b4+R[::-1]
    assert U0[-(k+1):]==d+P[::-1]
    U=U0[:-(k+1)];H=P[::-1]+a4+R+b4+G
    Q=c+P[::-1]+a4+R+b4+R[::-1]+a4+P+c
    assert T[::-1]==U+d+H and V.endswith(c+H) and G.endswith(F)
    assert Q==Q[::-1] and c+H==Q+F
    W=V+a+T+b+T[::-1]+a+T+b+U
    return W,V,U,k,Q,c,d

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max-odd',type=int,default=17);ap.add_argument('--regression',action='store_true');args=ap.parse_args()
    assert args.max_odd>=15 and args.max_odd%2==1
    if args.regression:
        for n in range(1,9):
            for x in product('abc',repeat=n):
                s=''.join(x);got=midpoint_square(s)
                want=any(s[i:i+p]==s[i+p:i+2*p] for p in range(1,n//2+1) for i in range(n-2*p+1))
                assert bool(got)==want,(s,got,want)
        print('exhaustive small-word square check PASS',flush=True)
    s=witness();digest=sha256(s.encode('ascii')).hexdigest()
    assert len(s)==11767 and len(set(s))==13 and digest=='f4d7e094db253fe442f72561f2a15c71cc6cc7854110a2ea0e8408b1d54c9613'
    rich=richness(s);sf=rank_square(s);print('W13',len(s),len(set(s)),digest,'eertree',rich,'ranks',sf,flush=True)
    assert rich==(True,len(s),None) and sf==(None,34615572) and midpoint_square(s) is None
    W,V,U,P=source_recursion(args.max_odd)
    for n in range(3,args.max_odd+1):
        print('source',n,P.get(n,'-'),len(V[n]),len(U[n]),len(W[n]),max(len(W[n]),2*len(W[n-1])+1))
    assert (len(W[12]),len(W[13]),len(W[14]))==(5443,11765,23531)
    pad=lambda t:chr(0x100)+''.join(chr(ord(c)+2)+chr(0x100) for c in t)
    for n in range(2,args.max_odd,2):
        assert W[n]==pad(W[n-1])
        if n>=4:assert V[n]==pad(V[n-1]) and U[n]==pad(U[n-1])
        if n>=8:assert P[n]==2*P[n-1]+1
    print('14-letter palindrome extension',2*len(s)+1,'vs',len(W[14]),flush=True)
    w,AB,v,u=decode_chain(s)
    for n in range(3,14,2):
        assert len(v[n])==len(V[n]) and len(u[n])==len(U[n])+(2 if n==13 else 0)
    for n in [11,13]:
        t,vt,ut,p,q,c,d=construct(w,AB,v,u,n,*AB[n])
        assert vt==v[n] and p==P[n]
        if n==11:assert ut==u[n] and t==w[n]
    for n in range(15,args.max_odd+1,2):
        a,b=chr(0x300+n),chr(0x400+n);AB[n]=(a,b)
        w[n],v[n],u[n],p,q,c,d=construct(w,AB,v,u,n,a,b)
        assert q not in w[n-2]
        if n==15:
            assert (p,c,d,len(q))==(190,'0','3',1643)
            print('base forbidden palindrome Q absent',len(q),p,c,d,flush=True)
        t=w[n];r=richness(t);sq=midpoint_square(t)
        print('extension',n,len(t),len(t)-len(W[n]),'eertree',r,'midpoint square',sq,flush=True)
        assert r==(True,len(t),None) and sq is None and len(set(t))==n
        assert len(t)>max(len(W[n]),2*len(W[n-1])+1)
