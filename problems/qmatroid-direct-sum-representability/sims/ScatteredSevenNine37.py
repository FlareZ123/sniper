#!/usr/bin/env python3
"""Independent F9 arithmetic and exact Frobenius/PGL orbit replay.
F9 = F3[u]/(u^2+1), digit a+3*b = a+b*u.
E = F9[X]/(X^7+X^2+2X+1), low-digit-first base-nine codes.
"""
import time
Q=9; E=Q**7
P=[1,2,1,0,0,0,0,1]
B=[(1,0,0),(1788720,144,83513),(2570810,83513,1226611),(4412341,1226611,2738630),(3287882,117,0),(1734004,101252,0),(3471254,1205011,0),(1598553,0,117),(4254003,0,101252),(1434783,0,1205011)]
ADD=[[((a%3+b%3)%3)+3*((a//3+b//3)%3) for b in range(Q)] for a in range(Q)]
MUL=[[((a%3*(b%3)-a//3*(b//3))%3)+3*((a%3*(b//3)+a//3*(b%3))%3) for b in range(Q)] for a in range(Q)]
NEG=[r.index(0) for r in ADD]; INV=[0]+[r.index(1) for r in MUL[1:]]
POW=[Q**i for i in range(8)]
def digs(a,n=7):
    v=[]
    for _ in range(n):v.append(a%Q);a//=Q
    assert not a
    return v
def code(v):return sum(a*Q**i for i,a in enumerate(v))
def trim(v):
    while v and not v[-1]:v.pop()
    return v
def padd(a,b):
    c=a[:]+[0]*max(0,len(b)-len(a))
    for i,x in enumerate(b):c[i]=ADD[c[i]][x]
    return trim(c)
def pneg(a):return [NEG[x] for x in a]
def pmul(a,b):
    if not a or not b:return []
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            r=MUL[x]
            for j,y in enumerate(b):c[i+j]=ADD[c[i+j]][r[y]]
    return trim(c)
def pdiv(a,b):
    a=trim(a[:]);b=trim(b[:]);assert b
    q=[0]*max(0,len(a)-len(b)+1);iv=INV[b[-1]]
    while len(a)>=len(b):
        c=MUL[a[-1]][iv];j=len(a)-len(b);q[j]=c;r=MUL[NEG[c]]
        for i,x in enumerate(b):a[i+j]=ADD[a[i+j]][r[x]]
        trim(a)
    return trim(q),a
def mul(a,b):
    r=pdiv(pmul(a,b),P)[1]
    return r+[0]*(7-len(r))
def inverse(a):
    r,s=P[:],trim(a[:]);v,w=[],[1]
    assert s
    while s:
        q,t=pdiv(r,s);r,s=s,t;v,w=w,padd(v,pneg(pmul(q,w)))
    assert len(r)==1
    r=pdiv([MUL[INV[r[0]]][x] for x in v],P)[1]
    return r+[0]*(7-len(r))
def ppow(a,n):
    r=[1]+[0]*6
    while n:
        if n&1:r=mul(r,a)
        n//=2
        if n:a=mul(a,a)
    return r
FB=[ppow(digs(Q**i),Q) for i in range(7)]
def frob(a):
    r=[0]*7
    for x,b in zip(a,FB):
        if x:
            t=MUL[x];r=[ADD[v][t[z]] for v,z in zip(r,b)]
    return r
def rank(rows):
    piv={}
    for row in rows:
        for i in range(len(row)):
            a=row[i]
            if not a:continue
            if i not in piv:piv[i]=[MUL[INV[a]][v] for v in row];break
            m=MUL[NEG[a]];row=[ADD[x][m[y]] for x,y in zip(row,piv[i])]
    return len(piv)
def verify():
    for d in range(1,4):
        for a in range(Q**d):assert pdiv(P,digs(a,d)+[1])[1],('reducible',d,a)
    V=[[digs(c) for c in row] for row in B]
    W=[sum(row,[]) for row in V];assert rank(W)==10
    assert rank(W+[sum([frob(c) for c in row],[]) for row in V])==10
    seen=bytearray(E);reps=[];total=0;st=time.monotonic()
    for a in range(Q,E):
        if seen[a]:continue
        reps.append(a);la=digs(a)
        T=[sum([mul(c,la) for c in row],[]) for row in V]
        assert rank(W+T)==20,('rank fail',a)
        l=la[:];n=0
        for f in range(7):
            for c in range(Q+1):
                if c==Q:v=l
                else:
                    v=l[:];v[0]=ADD[v[0]][c];v=inverse(v)
                for s in range(1,Q):
                    row=MUL[s];z=sum(row[v[i]]*POW[i] for i in range(1,7));v0=row[v[0]]
                    for t in range(Q):
                        b=z+ADD[v0][t]
                        assert b>=Q and not seen[b],('overlap',a,b)
                        seen[b]=1;n+=1
            l=frob(l)
        assert l==la and n==7*Q*(Q*Q-1),(a,n)
        total+=n
        if len(reps)%100==0:print('orbits',len(reps),'covered',total,'seconds',round(time.monotonic()-st,2),flush=True)
    assert len(reps)==949 and total==E-Q and sum(seen)==E-Q
    print('PASS irreducibility',sum(Q**d for d in range(1,4)),'rank',len(reps),'covered',total,'Frobenius invariance',flush=True)
    return reps
if __name__=='__main__':verify()
