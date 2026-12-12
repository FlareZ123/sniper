"""Independent exact mex reconstruction; moving seams test."""
from itertools import product
S=(1,3,6,8,9)
def mex(v):
    seen=set(v); n=0
    while n in seen: n+=1
    return n
def game(c,N):
    g=[]
    for i in range(N):
        g.append(mex(g[i-s] for s in S+(c,) if s<=i))
    return g
C=1404; g=game(C,22*C); w=[g[r*C:(r+1)*C] for r in range(22)]
a,b,m,d,e=zip(*[(w[17+j][:14],w[17+j][250:430],w[17+j][430:442],w[17+j][550:800],w[17+j][800:814]) for j in range(5)])
cuts=(0,84,84,126,210,196,252,266,308,378,378,434,434,490,546,560,616)
def L(j,x):return a[j][x%14] if x<250 else b[j][x-250] if x<430 else m[j][(x-430)%12]
def R(j,x):return m[j][(x-430)%12] if x<550 else d[j][x-550] if x<800 else e[j][(x-800)%14]
def E(r,x):
    if r==17:return L(0,x) if x<450 else R(0,x)
    q=cuts[r];return w[r][x] if x<q else w[r][q+(x-q)%14]
def G(t,j,y):return L(j,y) if y<450 else R(j,y-84*t)
for F,shift in ((L,95),(R,179)):
    for j in range(5):
        delta=shift if j==0 else 0
        for x in range(-14,1014):
            assert F(j,x-delta)==mex([F((j-1)%5,x)]+[F(j,x-delta-s) for s in S])
for j,x in product(range(5),range(14)):
    assert a[j][x]==e[(j-1)%5][(x+(1 if j==0 else 4)-800)%14]
for r,x in product(range(18),range(1014)):
    if r==0:assert E(r,x)==mex(E(r,x-s) for s in S if s<=x)
    else:assert E(r,x)==mex([E(r-1,x)]+[E(r,x-s) if s<=x else E(r-1,C+x-s) for s in S])
assert m[0][0]==0 and m[0][2]==2
print('PASS independent exact reference identities: 10280 front + 70 wrap + 18252 startup.')
def h(c,r):return r*c+95*((r-17)//5 if r>=17 else 0)
def model(r,y):
    return E(r,y) if r<17 else G((r-17)//5,(r-17)%5,y)
for c in [1012,1404,1572,1670,2006,2804,4218]:
    assert c%14==4,(c,c%14)
    T=(c-809)//84; rmax=21+5*T
    pred=[model(r,y) for r in range(rmax+1) for y in range(h(c,r+1)-h(c,r))]
    actual=game(c,len(pred))
    assert pred==actual,(c,next(i for i,(v,w) in enumerate(zip(pred,actual)) if v!=w))
    if T>=9:
        K=21+5*(T-9);D=84*T+96; n=h(c,17+5*T)+430
        assert all(actual[n+i]!=actual[n+i+14] for i in range(0,D+1,12))
        for r in range(K):
            ar=h(c,r)+(800 if r<17 else 800+84*((r-17)//5)); cr=h(c,r+1)-15
            assert cr-ar>=11
            for u in range(h(c,r),min(h(c,r+1),K*c)):
                if u<=ar:v=ar+(u-ar)%12
                elif u<=cr:v=u
                else:
                    ar2=h(c,r+1)+(800 if r+1<17 else 800+84*((r+1-17)//5)); v=ar2+(u-ar2)%12
                assert 0<=v-u<=D and (v-u)%12==0 and actual[v]==actual[v+14]
        print('PASS c=%d T=%d K=%d all rows and every early start'% (c,T,K))
    else:print('PASS c=%d T=%d all moving-seam rows'% (c,T))
