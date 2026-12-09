"""Exact connected subcubic multigraph partition maxima, m<=8.
No loops. Sorted positive degrees remove only relabelings, not isomorphism duplicates.
"""
from fractions import Fraction

def graphs(degrees):
    n=len(degrees); A=[[0]*n for _ in range(n)]; rem=list(degrees)
    def row(i):
        if i==n:
            if not any(rem): yield A
            return
        d=rem[i]
        if d<0 or d>sum(rem[i+1:]):return
        rem[i]=0
        def col(j,rest):
            if j==n:
                if rest==0:yield from row(i+1)
                return
            if rest>sum(rem[j:]):return
            for a in range(min(rest,rem[j])+1):
                A[i][j]=A[j][i]=a;rem[j]-=a
                yield from col(j+1,rest-a)
                rem[j]+=a
            A[i][j]=A[j][i]=0
        yield from col(i+1,d)
        rem[i]=d
    yield from row(0)

def connected(A):
    seen={0}; stack=[0]
    while stack:
        i=stack.pop()
        for j,a in enumerate(A[i]):
            if a and j not in seen:seen.add(j);stack.append(j)
    return len(seen)==len(A)

def value(A,m):
    n=len(A); e=[0]*(1<<n)
    for mask in range(1,1<<n):
        b=mask&-mask;i=b.bit_length()-1;sub=mask^b
        e[mask]=e[sub]+sum(a for j,a in enumerate(A[i]) if sub>>j&1)
    return Fraction(sum(1<<(m-k) for k in e),1<<(m+n))

def run():
    best=[Fraction(1)]; counts=[]
    for m in range(1,9):
        hi=Fraction(0);count=0
        for n in range(2,m+2):
            for b in range(n+1):
                for c in range(n-b+1):
                    a=n-b-c
                    if a+2*b+3*c!=2*m:continue
                    ds=[3]*c+[2]*b+[1]*a
                    for A in graphs(ds):
                        if not connected(A):continue
                        count+=1
                        hi=max(hi,value(A,m))
        best.append(hi);counts.append(count)
        print(m,count,hi,flush=True)
    assert counts==[1,2,6,18,82,444,2829,20619]
    assert best==[Fraction(x) for x in ('1','7/8','13/16','25/32','85/128','313/512','577/1024','2053/4096','7513/16384')]
    dp=[Fraction(1)]
    for m in range(1,9):
        dp.append(max(best[j]*dp[m-j] for j in range(1,m+1)))
    assert dp[8]==Fraction(8125,16384)<Fraction(1,2)
    assert Fraction(7,8)**2*Fraction(15,16)**39<Fraction(1,16)
    assert Fraction(7,8)**3*Fraction(15,16)**37<Fraction(1,16)
    for z,bound in [(0,8),(1,5),(2,2)]:
        assert Fraction(25,32)**(bound+1)*Fraction(119,256)**z<=Fraction(1,8)
    print("All-component maxima",dp)
if __name__=="__main__":run()
