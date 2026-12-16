"""Classify exact collision pairs from three_shell107 C++ output.
The classifier's completeness is finite, not an all-order claim.
"""
from collections import Counter
import sys

def decode(z):
    p,q,d=z[:3];h,k=(p-1)//2,(q-1)//2;i=3;at=[]
    while i<len(z):
        u,m=z[i:i+2];ls=tuple(z[i+2:i+2+m]);i+=m+2
        loc,x=(0,u) if u<p else (1,u-p) if u<p+q else (2,u-p-q+1)
        at.append((loc,x,ls))
    return h,k,d,at

def canonical(h,k,d,at):
    reps=[]
    for swap in range(2):
        H,K=(k,h) if swap else (h,k)
        if H>K:continue
        for x in range(2):
            for y in range(2):
                out=[]
                for loc,u,ls in at:
                    if swap:
                        if loc==2:u=d-u
                        else:loc=1-loc
                    if loc==0 and x:u=(-u)%(2*H+1)
                    if loc==1 and y:u=(-u)%(2*K+1)
                    out.append((loc,u,ls))
                reps.append((H,K,d,tuple(sorted(out))))
    return min(reps)

def orientations(G):
    h,k,d,at=G
    for swap in range(2):
        H,K=(k,h) if swap else (h,k)
        for x in range(2):
            for y in range(2):
                out=[]
                for loc,u,ls in at:
                    if swap:
                        if loc==2:u=d-u
                        else:loc=1-loc
                    if loc==0 and x:u=(-u)%(2*H+1)
                    if loc==1 and y:u=(-u)%(2*K+1)
                    out.append((loc,u,ls))
                yield H,K,d,out

def kind(A,B):
    for X,Y in [(A,B),(B,A)]:
        target=canonical(*Y)
        for h,k,d,at in orientations(X):
            # fork transfer
            if len(at)==1 and at[0][0]==1 and len(at[0][2])==5:
                _,u,(s,a,t,b,c)=at[0]
                if k==2*a and u==k and b==c and t+b==h+d+a and t>a:
                    if canonical(h,k,d+s+a,[(1,k,(t-a,b,c)),(2,d+a,(a,))])==target:return 'fork'
            # marked cycle slide
            if len(at)==2 and all(v[0]==1 for v in at):
                p=next((v for v in at if len(v[2])==1),None);y=next((v for v in at if len(v[2])==3),None)
                if p and y:
                    _,j,(a,)=p;_,L,(s,b,c)=y;delta=j-L//2
                    if L==k+k%2 and a==k-L//2 and 1<=delta<a and b==c and s>delta and s+b==h+d+delta:
                        if canonical(h,k,d+delta,[(1,L-j,(a,)),(1,L,(s-delta,b,c))])==target:return 'slide'
            # shifted reflection
            if h<k and all(v[0]==2 and k-h<v[1]<d for v in at):
                D=k-h;L=d+D
                def depths(ls):
                    if len(ls)==1:return ls
                    if len(ls)==3:return (ls[0]+ls[1],ls[0]+ls[2])
                    return (ls[0]+ls[1],ls[0]+ls[2]+ls[3],ls[0]+ls[2]+ls[4])
                if Counter(u+e for _,u,ls in at for e in depths(ls))==Counter(L-u+e for _,u,ls in at for e in depths(ls)):
                    if canonical(h,k,d,[(loc,L-u,ls) for loc,u,ls in at])==target:return 'reflect'
    return 'unknown'

def main(paths):
    cnt=Counter();max_bucket=Counter()
    for p in paths:
        lines=open(p).read().splitlines()
        for i,r in enumerate(lines):
            if not r.startswith('COLLISION'):continue
            A,B=[decode(tuple(map(int,lines[i+j].split()))) for j in (1,2)]
            n=int(r.split('=')[1]);k=kind(A,B);cnt[n,k]+=1;max_bucket[n,canonical(*A)]+=1
            if k=='unknown':print('UNKNOWN',n,A,B,flush=True)
    for n in sorted(set(n for n,k in cnt)):print(n,{k:v for (m,k),v in cnt.items() if m==n},'max fiber',1+max(v for (m,a),v in max_bucket.items() if m==n))
    print('TOTAL',Counter({k:sum(v for (n,j),v in cnt.items() if j==k) for k in set(k for n,k in cnt)}))
if __name__=='__main__':main(sys.argv[1:])
