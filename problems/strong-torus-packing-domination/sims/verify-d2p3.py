from itertools import combinations
L,P=5,4
W={
(12,27):[128,8,2048,0,0,64,4,1024,0,0,32,2,512,0,0,16,1,256,0,16,1,0,256,16,1,0,0],
(12,26):[136,2048,0,0,64,4,1024,0,64,4,0,1024,64,4,0,0,512,34,0,0,0,272,1,0,0,0],
(16,23):[2048,128,8,32768,0,1024,64,4,16384,0,512,32,2,8192,0,256,16,1,4096,256,16,1,0],
(16,22):[2176,8,32768,0,1024,64,4,16384,1024,64,4,0,8192,512,34,0,0,4096,272,1,0,0],
(16,26):[2184,32768,0,0,1024,68,16384,0,1024,68,0,16384,1024,68,0,0,8192,546,0,0,0,4368,1,0,0,0],
(13,23):[256,16,0,4096,0,128,8,0,2048,0,64,4,0,1024,0,32,2,0,512,32,0,1,0],
(13,22):[272,0,4096,0,0,136,0,2048,0,64,4,0,1024,64,0,2,0,544,0,1,0,0],
(17,17):[4352,16,65536,0,2048,64,4,32768,1024,64,0,2,8192,544,0,1,0],
(17,18):[4096,128,8,65536,2048,0,64,2,16384,1024,32,0,1,4096,256,16,1,0],
(18,18):[8192,256,8,131072,4096,0,128,4,32768,2048,64,2,0,16384,512,16,1,0]}
EQ={(12,12),(12,16),(12,17),(12,21),(12,22),(13,13),(13,16),(13,17),(13,18),(16,16),(16,17),(16,18),(16,21)}
def ceil(x,y):return (x+y-1)//y
def bits(x,m):return [i for i in range(m) if x>>i&1]
def dist(x,y,m):return min((x-y)%m,(y-x)%m)
def verify(m,rows):
    n=len(rows);a,b=ceil(m,5),ceil(n,5)
    assert all(0<=r<1<<m for r in rows)
    S=[(x,y) for y,r in enumerate(rows) for x in bits(r,m)]
    assert len(S)<a*b
    assert all(max(dist(x,u,m),dist(y,v,n))>=P for i,(x,y) in enumerate(S) for u,v in S[i+1:])
    assert all(any(dist(x,u,m)<=2 and dist(y,v,n)<=2 for u,v in S) for x in range(m) for y in range(n))
    return len(S)
def pump(m,rows):
    a=ceil(m,5);old=rows[-4:];u=0
    for r in old:u|=r
    for X in combinations(range(m),a):
        gaps=[(X[(i+1)%a]-X[i])%m for i in range(a)]
        mask=sum(1<<x for x in X)
        if u&~mask==0 and min(gaps)>=4 and max(gaps)<=5:
            return rows+[mask^u]+old
    raise AssertionError('no period-five loop')
def pumped(m,n):return any(m==w and n>=v and (n-v)%5==0 for w,v in W)
if __name__=='__main__':
    for (m,n),rows in W.items():
        assert len(rows)==n
        k=verify(m,rows)
        for i in range(3):
            rows=pump(m,rows);assert verify(m,rows)==k+(i+1)*ceil(m,5)
        print('PUMP',m,n,k)
    residual=[]
    for m in range(11,26):
        a=ceil(m,5)
        if m<=a*4:continue # tight widths 12,16 handled symbolically
        B=ceil(m-4,m-4*a)
        for b in range(a,B):
            for s in range(5):
                n=5*b-s
                if n<m or n<4*b:continue
                K=ceil(max(a*n,b*m),5)
                if K>=a*b or max((a-1)*n,(b-1)*m)>=4*K:continue
                residual.append((m,n))
                assert (m,n) in EQ or pumped(m,n)
    print('Non-tight residual pairs:',sorted(residual))
    for m in (12,16):
        for n in range(m,100):
            a,b=ceil(m,5),ceil(n,5);s=5*b-n
            if n<4*b or min(a*s,b*(5*a-m))<5:continue
            assert (m==12 and s==2) or (m,n) in EQ or pumped(m,n)
    print('All witness, pumping, and finite reduction checks passed.')
