#!/usr/bin/env python3
"""Exact finite certificate for Agent 24's rank-five one-point near-isolate.
No external packages. Also exhausts all 30 power permutations of GF(32).
"""
q=32; d=5
def mul(a,b):
    c=0
    while b:
        if b&1:c^=a
        b>>=1; a<<=1
        if a&q:a^=37
    return c
M=[[mul(a,b) for b in range(q)] for a in range(q)]
I=[0]+[M[a].index(1) for a in range(1,q)]
def power(a,k):
    z=1
    while k:
        if k&1:z=M[z][a]
        a=M[a][a]; k>>=1
    return z
T=[]
for a in range(q):
    z=0;x=a
    for _ in range(d):z^=x;x=M[x][x]
    assert z in (0,1);T.append(z)
def ev(c,x):
    z=0
    for j,v in enumerate(c):
        if x>>j&1:z^=v
    return z
def unpack(x):return [(x>>(5*j))&31 for j in range(5)]
def invmat(x):return len({ev(unpack(x),w) for w in range(32)})==32
def psi(z):return (z<<1)^T[z<<1]
def P(z):x=psi(z);return M[x][x]
def J(a,w):return M[ev(pi,a)][w]>>1
def inputlow(a,w):return w|(J(a,w)<<5)
pi=[1,2,4,14,23]
raw='5176719:16358505:0,1895566:15867526:0,26039449:15867526:0,29919950:15867526:0,28028632:15867526:0,29341364:16358505:0,2900109:16358505:0,3203272:15867526:0,7924865:15867526:0,30866297:16358505:0,33048393:15867526:0,5597815:15867526:0,25702711:15867526:0,6753380:15867526:1,28428724:16358505:0,4799409:16358505:0,27111531:15867526:0,8157301:15867526:0,28214968:16358505:0,4937638:16358505:0,30228396:15867526:0,8260431:16358505:0,4979485:15867526:0,31695233:15867526:0,5657114:15867526:0,5565314:16358505:0,31216089:16358505:0,29722174:16358505:0,2093589:16358505:0,4396633:16358505:0,30840147:16358505:0,25553648:16358505:0'
data=[tuple(map(int,x.split(':'))) for x in raw.split(',')]
F=[];R=[];D=[]
for a,(r,delta,bad) in enumerate(data):
    rc=unpack(r);dc=unpack(delta);R.append(rc);D.append(dc)
    F.append([rc[j]^M[a][P(J(a,1<<j))] for j in range(5)])
    assert invmat(delta)
    assert sum(ev(rc,w)==0 or ev(rc,w)==ev(dc,w) for w in range(1,32))==bad
for a in range(32):
    for b in range(a+1,32):
        t=a^b;w=I[ev(pi,t)]
        assert T[M[I[t]][ev(R[a],w)^ev(R[b],w)]]==1
        assert T[M[I[t]][ev(D[a],w)]]==T[M[I[t]][ev(D[b],w)]]==0
def point(w,z,y,x):return w|(z<<5)|(y<<9)|((x>>1)<<14)
spaces=[];names=[]
for a in range(32):
    for e in range(2):
        names.append((a,e))
        spaces.append({point(w,J(a,w),ev(F[a],w)^M[a][psi(x)]^(ev(D[a],w) if e else 0),psi(x)) for w in range(32) for x in range(16)}-{0})
for e in range(2):
    names.append(('high',e))
    spaces.append({point(0,z,y,psi(z) if e else 0) for z in range(16) for y in range(32)}-{0})
names.append(('graph',0))
spaces.append({point(w,z,0,P(z)) for w in range(32) for z in range(16)}-{0})
assert all(len(s)==511 for s in spaces)
meets={(names[i],names[j]):len(spaces[i]&spaces[j]) for i in range(len(spaces)) for j in range(i+1,len(spaces)) if spaces[i]&spaces[j]}
expected={((a,0),(a,1)):15 for a in range(32)}
expected[(('high',0),('high',1))]=31
expected[((13,0),('graph',0))]=1
assert meets==expected
print('PASS: 67 nine-spaces, 2211 pair intersections checked; exactly 33 paired edges and one additional one-vector intersection')
# All rank-one modifications of the near-isolate, using the determinant lemma.
local=[]
for a in range(32):
    for e in range(2):
        local.append((a,e,[ev(R[a],w)^(ev(D[a],w) if e else 0) for w in range(32)]))
for e in range(2):local.append(('high',e,[P(z)^(psi(z) if e else 0) for z in range(16)]))
def add_eq(bs,x,rhs):
    row=x|(rhs<<9)
    while row&511:
        p=(row&511).bit_length()-1
        if p in bs:row^=bs[p]
        else:bs[p]=row;return True
    return not row
repairs=[]
for v in range(1,512):
    y=v&31;x=psi(v>>5);bs={};ok=True
    for a,e,vals in local:
        u=(x>>1) if a=='high' else y^M[a][x]
        # High values are represented in trace-zero field coordinates, not quotient integers.
        if a=='high':u=x
        if len(set(vals))==len(vals):
            w=vals.index(u)
            inp=(w<<5) if a=='high' else inputlow(a,w)
            if not add_eq(bs,inp,0):ok=False;break
        else:
            assert vals.count(0)==2
            if u in vals:ok=False;break
            w=next(w for w in range(1,32) if vals[w]==0)
            if not add_eq(bs,inputlow(a,w),1):ok=False;break
    if ok:
        repairs.extend((v,f) for f in range(1,512) if all((f&(row&511)).bit_count()%2==row>>9 for row in bs.values()))
assert not repairs
print('PASS: no rank-one perturbation of this graph repairs the one-vector intersection')
# Power-permutation endpoint-difference census.
def kernel(rows,n):
    b={}
    for x in rows:
        while x:
            i=x.bit_length()-1
            if i in b:x^=b[i]
            else:b[i]=x;break
    out=[]
    for j in range(n):
        if j in b:continue
        x=1<<j
        for i in sorted(b):
            if (x&b[i]).bit_count()%2:x^=1<<i
        out.append(x)
    return out
def deltas(p,a):
    rows=[]
    for t in range(1,q):
        w=I[p[a]^p[a^t]];r=0
        for j in range(d):
            if w>>j&1:
                for i in range(d):
                    if T[M[1<<i][I[t]]]:r|=1<<(j*d+i)
        rows.append(r)
    ker=kernel(rows,d*d);good=0;x=0
    for j in range(1,1<<len(ker)):
        x^=ker[(j&-j).bit_length()-1]
        good+=invmat(x)
    return len(ker),good
for e in range(1,q-1):
    p=[0]+[power(a,e) for a in range(1,q)]
    assert len(set(p))==q
    a,b=deltas(p,0),deltas(p,1)
    assert not (a[1] and b[1]),(e,a,b)
    print(e,a,b)
print('PASS: all 30 power permutations excluded at label 0 or 1')
