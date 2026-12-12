"""Finite certificates for all-c exact tail theorem in five classes mod 84."""
S=(1,3,6,8,9)
def mex(v):
    seen=set(v); n=0
    while n in seen:n+=1
    return n
def game(c,N):
    g=[]
    for i in range(N):g.append(mex(g[i-s] for s in S+(c,) if s<=i))
    return g
def h(c,r):return r*c+95*((r-17)//5 if r>=17 else 0)
DATA=[
(4,1684,1,13,(28,746,(1,5)),(27,758,(1,1,1,1,1,0,1,1,1,1))),
(18,1698,1,20,(28,732,(6,)),(27,758,(0,1,0,1,1,1,1,1))),
(32,1712,0,12,(28,811,(4,)),(28,802,(0,1,0))),
(60,1740,2,47,(25,698,(2,5)),(25,689,(0,1,0,1,1,1,1,1))),
(74,1754,1,3,(28,760,(5,)),(27,782,(1,1,0,1,1,1,1,0,1,1)))]
J=1100
C=1404; ref=game(C,22*C);w=[ref[r*C:(r+1)*C] for r in range(22)]
a,b,m,d,e=zip(*[(w[17+j][:14],w[17+j][250:430],w[17+j][430:442],w[17+j][550:800],w[17+j][800:814]) for j in range(5)])
def L(j,x):return a[j][x%14] if x<250 else b[j][x-250] if x<430 else m[j][(x-430)%12]
def R(j,x):return m[j][(x-430)%12] if x<550 else d[j][x-550] if x<800 else e[j][(x-800)%14]
def G(t,j,y):return L(j,y) if y<450 else R(j,y-84*t)
def cyc_count(w,fac):return sum(all(w[(i+k)%len(w)]==v for k,v in enumerate(fac)) for i in range(len(w)))
for residue,c,aa,bb,nim,win in DATA:
    T=(c-809)//84;H=h(c,22+5*T);P=aa*c+bb
    Rcount=max(nim[0],win[0])+aa+4
    g=game(c,H-c+Rcount*c)
    W=[g[k:k+c] for k in range(H-c,len(g),c)]
    assert W[0]==[G(T,4,y+95) for y in range(c)]
    lo=J-bb-24;hi=J+bb+36
    assert 0<lo<hi<c and J+95>=450 and J+95<550+84*T
    for v in W:assert all(v[y]==v[y+12] for y in range(lo,hi-12)), (residue,W.index(v))
    for proj,(i,x,fac) in [(lambda v:v,nim),(lambda v:int(v!=0),win)]:
        mu=H-c+i*c+x;f=list(map(proj,g))
        assert 0<x and x+bb+12<J and J+bb+24<c
        assert f[mu-1]!=f[mu-1+P]
        assert f[mu:mu+c]==f[mu+P:mu+P+c] and len(f[mu:mu+c])==c
        assert cyc_count(f[mu:mu+P],fac)==1
        for row in W[i:i+aa]:assert cyc_count(list(map(proj,row[J:J+12])),fac)==0
    for k in (1,2):
        cc=c+84*k;TT=T+k;HH=h(cc,22+5*TT);PP=aa*cc+bb
        pred=[z for v in W for z in v[:J]+v[J:J+12]*(7*k)+v[J:]]
        gg=game(cc,HH-cc+len(pred));assert gg[HH-cc:]==pred
        for proj,(i,x,fac) in [(lambda v:v,nim),(lambda v:int(v!=0),win)]:
            mu=HH-cc+i*cc+x;f=list(map(proj,gg));assert f[mu-1]!=f[mu-1+PP]
            assert f[mu:mu+cc]==f[mu+PP:mu+PP+cc];assert cyc_count(f[mu:mu+PP],fac)==1
    print('PASS class',residue,'c0',c,'reference rows',len(W),'P',P,'mu',H-c+nim[0]*c+nim[1],H-c+win[0]*c+win[1])
actual={}
for residue,c0,aa,bb,nim,win in DATA:
    T0=(c0-809)//84
    for c in range(residue,c0,84):
        k=(c-c0)//84;P=aa*c+bb;ell0=(21+5*(T0+k)+nim[0])*c+95*(T0+k+1)+nim[1]
        ell1=(21+5*(T0+k)+win[0])*c+95*(T0+k+1)+win[1]
        N=max(ell0,ell1,0)+5*max(c,P,100)+2000
        g=game(c,N);M=max(c,max(S))
        for name,f,guess in [('nim',g,ell0),('win',[int(v!=0) for v in g],ell1)]:
            def candidate(p):return all(f[n]==f[n+p] for n in range(N-M-p,N-p))
            if candidate(P):
                ps=[q for q in range(1,P+1) if P%q==0 and candidate(q)];p=min(ps)
            else:
                p=next(q for q in range(1,N-M) if candidate(q))
            ell=max((n for n in range(N-p) if f[n]!=f[n+p]),default=-1)+1
            assert ell+M+p<=N
            if ell!=guess or p!=P:actual[c,name]=(ell,p)
expected={(4,'nim'):(0,12),(4,'win'):(0,12),(88,'nim'):(806,101),
(18,'nim'):(19,12),(18,'win'):(10,12),(102,'nim'):(546,122),
(32,'nim'):(107,12),(32,'win'):(24,12),(116,'nim'):(604,12),
(60,'nim'):(409,167),(60,'win'):(52,167),(144,'nim'):(1103,335),
(74,'nim'):(337,77)}
assert actual==expected,(actual,expected)
print('PASS all 100 smaller parameters, both sequences, exact exceptions',actual)
