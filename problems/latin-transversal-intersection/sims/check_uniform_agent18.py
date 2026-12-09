# Exact certificate, Python 3 standard library only.
# l, (cluster,row anchor,column anchor) gadgets, (cluster,row,partner,local parity) swaps, 3 core column vectors
DATA = {
0:(4,[(1,9,6),(0,11,10),(1,4,4)],[(0,6,8,0)],[
[-2,0,2,-4,6,3,1,5,8,15,10,4,9,12,13,7,11,19,17,14,9,2,0,3,-4,6,8,-2,1,5,10,12,7,11,4,14,15,17,19,13],
[1,5,-2,-4,3,0,4,2,14,7,6,8,9,12,13,15,17,11,19,10,-2,3,0,12,8,6,2,-4,1,5,4,9,11,19,7,15,10,14,17,13],
[-2,5,0,2,13,4,12,1,-4,6,8,3,7,14,19,15,11,9,17,10,1,-2,9,0,-4,2,6,3,13,4,11,5,10,15,7,8,12,14,19,17]]),
1:(3,[(1,0,7),(1,-2,-2),(1,6,8)],[],[
[2,-1,1,-5,-3,3,0,5,6,4,10,7,9,13,15,8,11,-1,4,-5,-3,0,6,11,2,3,1,7,13,10,9,5,15,8],
[-1,2,0,-5,-3,3,1,5,8,4,10,6,9,11,13,15,7,0,4,-5,-3,3,2,9,8,6,1,-1,7,10,15,5,11,13],
[-3,1,-1,2,0,-5,3,6,4,5,7,8,13,10,15,9,11,-1,-3,4,3,0,2,9,1,-5,7,5,13,11,8,6,15,10]]),
2:(3,[(0,4,8),(0,2,5),(1,7,-2)],[],[
[4,-1,1,-2,3,-6,-4,7,10,6,13,0,11,2,15,5,8,9,-2,-4,-6,5,1,4,0,6,2,3,7,8,9,11,-1,10,15,13],
[-2,0,3,4,-1,-6,-4,1,10,5,13,9,8,2,11,6,15,7,0,-4,-6,6,2,7,-2,3,10,4,1,8,5,11,-1,15,13,9],
[-2,-1,1,4,0,-4,2,7,-6,6,5,9,3,13,8,10,15,11,-4,-2,0,-6,5,8,-1,3,9,2,10,1,4,7,15,6,11,13]]),
3:(3,[(0,3,6),(0,1,3),(1,5,-4)],[(1,-4,-2,0)],[
[2,-5,-7,-3,1,-1,0,4,-2,5,11,10,6,3,9,7,8,15,13,-3,2,-1,4,-5,-7,1,6,0,3,5,8,13,-2,7,15,11,9,10],
[3,-5,-7,-3,1,-1,0,4,-2,7,5,8,6,11,2,13,10,15,9,-3,1,-1,4,-5,-7,2,0,5,3,7,10,9,-2,6,8,15,13,11],
[-5,-1,0,-7,-3,4,-2,3,2,5,1,8,9,10,6,15,11,7,13,-1,-3,6,2,-7,1,5,-2,-5,7,3,8,9,0,4,13,10,15,11]])}
A=(0,1,3,2)
B=(2,3,1,0)

def gadgets(n,t):
    m=n//2;h=(m-t)//4
    l,ab,pairs,ts=DATA[t]
    assert h>=l+1
    table={}
    special=[]
    def put(r,f):
        r%=n
        assert r not in table
        table[r]=f
    def pair(r,s,p):
        put(r,lambda c,p=p:2 if c%2==p else 0)
        put(s,lambda c,p=p:-2 if c%2==p else 0)
    for g,a,b in ab:
        a=(g*m+a)%n;b=(g*m+b)%n
        if t%2==0:
            put(a,lambda c,b=b:1 if (c-b)%n in (1,2,3,4) else 4 if (c-b)%n%4==1 else 0)
            put(a+1,lambda c,b=b:3 if (c-b)%n==1 else -1 if (c-b)%n in (2,3,4) else 0)
            put(a+4,lambda c,b=b:-4 if (c-b)%n%4==1 else 0)
            special.append(((a+1)%n,(b+1)%n))
        else:
            put(a,lambda c,b=b:1 if (c-b)%n in (3,4) else 4 if (c-b)%n>=5 and (c-b)%n%4==1 else 0)
            put(a+1,lambda c,b=b:3 if (c-b)%n==2 else -1 if (c-b)%n in (3,4,5) else 0)
            put(a+4,lambda c,b=b:-3 if (c-b)%n in (2,5) else -4 if (c-b)%n>=9 and (c-b)%n%4==1 else 0)
            special.append(((a+1)%n,(b+2)%n))
    for g,a,b,p in pairs:pair(g*m+a,g*m+b,(g*m+p)%2)
    for g in (0,1):
        for i in range(l,h-1):pair(g*m+4*i,g*m+4*i+2,g*m%2)
    def D(r,c):return table[r](c) if r in table else 0
    return D,special

def witnesses(n,t):
    m=n//2;h=(m-t)//4;l,ab,pairs,ts=DATA[t]
    rows=range(-4-t,4*l);w=len(rows)
    C=set([-4-t,-2-t]+list(range(-t,4*l))+[4*l+1,4*l+3])
    out=[]
    for j,T in enumerate(ts):
        assert len(T)==2*w
        x={}
        for g in (0,1):
            assert set(T[g*w:(g+1)*w])==C
            for r,c in zip(rows,T[g*w:(g+1)*w]):
                x[(g*m+r)%n]=(g*m+c)%n
            for i in range(l,h-1):
                y=A if (g+j)%2==0 else B
                for r,z in enumerate(y):
                    x[g*m+4*i+r]=(g*m+4*i+z+4*(z%2))%n
        assert set(x)==set(range(n));out.append(x)
    return out

def check(n,full=False):
    assert n%2==0;t=n//2%4;m=n//2
    D,special=gadgets(n,t);S=set(range(n));T=witnesses(n,t)
    l,ab,pairs,ts=DATA[t]
    rows=range(-4-t,4*l);w=len(rows)
    target=set(range(-6-2*t,8*l+2))
    # Stronger integer core certificates, not merely modulo n.
    for j,vec in enumerate(ts):
        values=[]
        for g in (0,1):
            for r,c in zip(rows,vec[g*w:(g+1)*w]):
                values.append(r+c+D((g*m+r)%n,(g*m+c)%n))
        assert set(values)==target and len(values)==len(target)
    assert len(set(special))==3
    for j,x in enumerate(T):
        assert set(x.values())==S
        assert {(r+c+D(r,c))%n for r,c in x.items()}==S
        assert sum(D(r,c) for r,c in x.items())==m
        assert [x[r]==c for r,c in special]==[i!=j for i in range(3)]
    assert all(len({x[r] for x in T})>=2 for r in S)
    if full:
        L=[[(r+c+D(r,c))%n for c in range(n)] for r in range(n)]
        assert all(set(row)==S for row in L)
        assert all({L[r][c] for r in S}==S for c in S)
        lo=sum(min(D(r,c) for c in S) for r in S)
        hi=sum(max(D(r,c) for c in S) for r in S)
        assert (lo,hi)==(-m+3-t%2,m+3+t%2)
        for r,c in special:assert D(r,c)==3 and all(D(r,k)<=0 for k in S-{c})

if __name__=='__main__':
    count=0
    for t,(l,*_) in DATA.items():
        C=[-4-t,-2-t]+list(range(-t,4*l))+[4*l+1,4*l+3]
        diffs=[c-b for g,a,b in DATA[t][1] for c in C]
        nmin=8*(l+1)+2*t
        assert min(diffs)+nmin>=9 and max(diffs)<nmin
        for h in range(l+1,30):
            check(8*h+2*t,True);count+=1
        for h in (1250,1251,2500,10000):check(8*h+2*t);count+=1
    print('PASS:',count,'orders (full Latin checks on small orders; exact witness and integer core checks on all)')
