"""Exact arithmetic replay of the k=8,9 split reduction. Python 3, stdlib only."""
from collections import Counter

def triples(k):
    h=k//2
    for R in range(1,k+2):
        if 3*R<=2*k:continue
        for m in range((4*k+2)//3+1,(2*k*R-5*h)//(2*k-3*h)+1):
            q=m-R
            for c in range(m+1,(3*m-3)//2+1):
                if c*R>=k*m and h*(c-1)>=k*q:yield m,R,c

def lower(k,m,R,c,x):
    h=k//2;D=h*(c-1)-k*(m-R)
    if x>k or x==R==k:return c
    return max(k,c-D//(x-k+h)) if x>k-h else k

def comps(n,t):
    if t==1:yield (n,);return
    for i in range(n+1):
        for r in comps(n-i,t-1):yield (i,)+r

def tails(q,F,tot,A):
    L=[q]+[max(0,(tot-(j-1)*q+F-j)//(F-j+1)) for j in range(1,F+1)]
    if A and F:L[1]=q
    return L

def grow(k,m,b,s,L):
    while s<m-k and any(s+k+j>=m and L[j]>s-b for j in range(1,len(L))):s+=1
    return s

def closure(k,m,R,c,co):
    h=k//2;q=m-R
    rows=[[1,0,R,R,False]]
    for p,n in enumerate(co):
        n-=int(p==0)
        if n:
            b=max(0,R-k+p,1-p);rows.append([n,p,b,p+b,False])
    while True:
        old=[(r[3],r[4]) for r in rows]
        F=sum(n for n,p,b,s,f in rows if f)
        for r in rows:
            if not r[4] and (r[3]>=m-k or r[3]>m-F-2):r[4]=True;r[3]=m
        F=sum(n for n,p,b,s,f in rows if f)
        if F>=m-2:return True
        total=sum(n*(q-p) for n,p,b,s,f in rows if f)
        L=tails(q,F,total,rows[0][4])
        for r in rows:
            if r[4]:continue
            r[3]=grow(k,m,r[2],r[3],L)
            if r[3]>=m-k:r[4]=True;r[3]=m
        F=sum(n for n,p,b,s,f in rows if f)
        if F>=m-2:return True
        total=sum(n*(q-p) for n,p,b,s,f in rows if f)
        possible=False
        for G in range(F,m-2):
            Lg=tails(q,G,total+(G-F)*max(0,q-h),rows[0][4])
            maxsum=F*R;extra=G-F;gains=[]
            for n,p,b,s,f in rows:
                if f:continue
                cap=min(R,m-G-2,m-k-1)
                while cap>=p+b and grow(k,m,b,max(cap,s),Lg)>=m-k:cap-=1
                if cap<p+b or s>m-G-2:
                    extra-=n;maxsum+=n*R
                else:
                    maxsum+=n*cap;gains.extend([R-cap]*n)
            if 0<=extra<=len(gains):
                maxsum+=sum(sorted(gains,reverse=True)[:extra])
                if maxsum>=k*m:possible=True;break
        if not possible:return True
        if old==[(r[3],r[4]) for r in rows]:return False

def verify(k,key,w):
    m,R,c,x,a=key;h=k//2;q=m-R;b=c-a
    u,v,z,t=w
    assert min(w)>=0
    rhs=u*a*R+v*min(h,k-x)*b-z*b*(R-k)+t*k*a*b
    lhs=0
    for g,N in enumerate([x,R-x,q]):
        if not N:continue
        vals=[]
        for n in range(a+1):
            for s in range(b+1):
                if n+s<k or (g==0 and s) or (g==1 and n==0) or (g==2 and n==a):continue
                vals.append(u*n+v*s*(g==2)+z*(s if g==2 else -s)+t*(b*n+a*s-2*n*s))
        assert vals
        lhs+=N*min(vals)
    assert lhs>rhs,(k,key,w,lhs,rhs)

def check(k,cert):
    h=k//2;seen=set();large=[];nsmall=0;bad=Counter()
    for m,R,c in triples(k):
        q=m-R
        if q>=k:
            for x in range(1,R+1):
                for a in range(lower(k,m,R,c,x),min(c,max(2*x,3*x-7)-1)+1):
                    key=m,R,c,x,a
                    if key in cert:verify(k,key,cert[key]);seen.add(key)
                    else:large.append(key)
        else:
            if all(lower(k,m,R,c,x)>=3*x-5 for x in range(1,R+1)):continue
            for rest in comps(c-1,h+1):
                co=(rest[0]+1,)+rest[1:]
                if any(co[p] for p in range(q+1,h+1)) or sum(i*n for i,n in enumerate(co))<k*q:continue
                if closure(k,m,R,c,co):nsmall+=1;continue
                if k==8 and (m,R)==(16,9):assert (c,co)==(22,(1,0,14,0,7))
                if k==9 and (m,R)==(18,10):assert (c,co)==(25,(1,0,0,24,0))
                bad[m,R,c]+=1
    assert seen==set(cert)
    if k==8:
        assert large==[(17,9,18,9,18),(17,9,19,9,19),(18,9,19,9,19)]
        assert nsmall==46115 and bad=={(15,9,18):1,(15,9,19):5,(15,9,20):14,(15,9,21):30,(16,9,22):1}
    else:
        assert large==[(19,10,22,10,22)]
        assert nsmall==57254 and bad=={(16,10,20):1,(16,10,21):5,(16,10,22):14,(18,10,25):1}
    print(k,'exact certificates',len(seen),'small profiles eliminated',nsmall,'residual',dict(bad),'large',large)

# Each line: m R c x a, then four nonnegative integer multipliers.
CERT8="""15 7 20 5 8 72 6 0 11
15 7 20 5 9 61 0 17 11
15 7 21 5 8 6 0 1 1
15 7 21 5 9 5 2 0 1
16 8 20 5 8 72 6 0 11
16 8 20 5 9 61 17 0 11
16 8 21 5 8 6 1 0 1
16 8 21 5 9 5 2 0 1
16 8 22 5 8 70 18 0 13
16 8 22 5 9 85 0 7 13
17 8 23 5 8 15 0 22 7
17 8 23 5 9 26 0 19 7
17 8 24 5 8 4 0 2 1
17 8 24 5 9 27 0 7 5
18 8 25 5 9 9 13 0 4
17 9 20 5 8 72 6 0 11
17 9 20 5 9 61 17 0 11
17 9 21 5 8 6 1 0 1
17 9 21 5 9 5 2 0 1
17 9 22 5 8 70 18 0 13
17 9 22 5 9 85 0 7 13
17 9 23 5 8 33 0 12 7
17 9 23 5 9 6 0 1 1
17 9 23 6 11 12 2 9 1
17 9 24 5 8 4 0 2 1
17 9 24 5 9 27 7 0 5
17 9 24 6 10 2 4 0 1
17 9 24 6 11 13 0 13 1
18 9 23 5 8 15 0 22 7
18 9 23 5 9 26 0 19 7
18 9 24 5 8 4 0 2 1
18 9 24 5 9 27 7 0 5
18 9 25 5 8 13 0 9 4
18 9 25 5 9 19 0 7 4
19 9 25 5 9 9 0 13 4
19 9 26 5 8 0 0 7 2
19 9 26 5 9 25 0 59 17
19 9 27 5 8 0 0 43 13
19 9 27 5 9 10 0 7 3
20 9 28 5 8 0 0 22 7
20 9 28 5 9 0 0 49 13"""
CERT9="""16 7 22 5 9 8 0 0 1
17 7 24 5 9 7 1 0 1
17 8 22 5 9 8 0 0 1
17 8 23 5 9 98 7 0 13
17 8 24 5 9 7 1 0 1
18 8 24 5 9 7 1 0 1
18 8 25 5 9 32 0 7 5
19 8 26 5 9 23 0 7 4
19 8 27 5 9 86 0 35 17
20 8 28 5 9 5 0 11 3
18 9 22 5 9 8 0 0 1
18 9 23 5 9 98 0 7 13
18 9 24 5 9 7 1 0 1
18 9 25 5 9 8 0 0 1
18 9 25 6 10 27 12 0 5
18 9 25 6 11 98 23 0 15
19 9 24 5 9 7 1 0 1
19 9 25 5 9 32 7 0 5
19 9 26 5 9 23 0 7 4
19 9 27 5 9 86 0 35 17
20 9 26 5 9 23 0 7 4
20 9 27 5 9 86 0 35 17
20 9 28 5 9 13 0 7 3
21 9 28 5 9 5 0 11 3
21 9 29 5 9 68 0 49 19
21 9 30 5 9 14 0 14 5
22 9 31 5 9 0 19 0 5
23 9 33 5 9 0 0 59 17
19 10 22 5 9 8 0 0 1
19 10 23 5 9 98 0 7 13
19 10 24 5 9 7 1 0 1
19 10 25 5 9 8 0 0 1
19 10 25 6 10 27 0 12 5
19 10 25 6 11 98 23 0 15
19 10 26 5 9 8 0 0 1
19 10 26 6 9 13 0 13 4
19 10 26 6 10 19 0 11 4
19 10 26 6 11 15 0 11 1
19 10 27 5 9 126 7 0 17
19 10 27 6 9 42 0 59 17
19 10 27 6 10 69 52 0 17
19 10 27 6 11 16 4 9 1
20 10 24 5 9 7 0 1 1
20 10 25 5 9 32 0 7 5
20 10 26 5 9 23 0 7 4
20 10 27 5 9 86 0 35 17
20 10 28 5 9 61 0 7 9
20 10 28 6 10 10 10 0 3
20 10 28 6 11 43 25 0 9
21 10 26 5 9 23 0 7 4
21 10 27 5 9 86 0 35 17
21 10 28 5 9 13 0 7 3
21 10 29 5 9 68 0 49 19
21 10 30 5 9 14 0 14 5
22 10 28 5 9 5 0 11 3
22 10 29 5 9 68 0 49 19
22 10 30 5 9 14 0 14 5
22 10 31 5 9 2 3 0 1
23 10 31 5 9 0 19 0 5
23 10 32 5 9 0 0 29 8
23 10 33 5 9 0 0 59 17
24 10 33 5 9 0 0 59 17
24 10 34 5 9 0 0 56 17
25 10 35 5 9 0 0 28 9
25 10 36 5 9 0 0 56 19
26 10 37 5 9 0 0 53 19"""

if __name__=='__main__':
    for k,data in [(8,CERT8),(9,CERT9)]:
        cert={}
        for line in data.splitlines():
            row=tuple(map(int,line.split()))
            assert len(row)==9 and row[:5] not in cert
            cert[row[:5]]=row[5:]
        check(k,cert)
