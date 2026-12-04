#!/usr/bin/env python3
"""Exact local contact replay, no third-party dependencies."""
from itertools import product
import sys

class Fq:
    def __init__(self,q):
        self.q=q
        assert q in (2,3,4,5,7,8,9,11)
        self.p=2 if q in (2,4,8) else 3 if q in (3,9) else q
        p=self.p
        def add(a,b):
            if q==p: return (a+b)%p
            if p==2: return a^b
            return (a%3+b%3)%3+3*((a//3+b//3)%3)
        def mul(a,b):
            if q==p: return a*b%p
            if q==9:
                return (a%3*(b%3)-a//3*(b//3))%3+3*((a%3*(b//3)+a//3*(b%3))%3)
            r=0; mod={4:7,8:11}[q]
            while b:
                if b&1:r^=a
                b>>=1; a<<=1
                if a&q:a^=mod
            return r
        self.add=[[add(a,b) for b in range(q)] for a in range(q)]
        self.mul=[[mul(a,b) for b in range(q)] for a in range(q)]
        self.neg=[next(b for b in range(q) if add(a,b)==0) for a in range(q)]
        self.inv=[0]+[next(b for b in range(q) if mul(a,b)==1) for a in range(1,q)]
    def s(self,*a):
        r=0
        for x in a:r=self.add[r][x]
        return r
    def m(self,*a):
        r=1
        for x in a:r=self.mul[r][x]
        return r
    def integer(self,n):return n%self.p
    def dot(self,a,b):return self.s(*(self.mul[x][y] for x,y in zip(a,b)))
    def scale(self,a,v):return tuple(self.mul[a][x] for x in v)
    def plus(self,u,v):return tuple(self.add[x][y] for x,y in zip(u,v))
    def minus(self,u,v):return self.plus(u,self.scale(self.neg[1],v))
    def inverse_matrix(self,cols):
        n=len(cols); A=[list(row)+[int(i==j) for j in range(n)] for i,row in enumerate(zip(*cols))]
        for j in range(n):
            k=next((k for k in range(j,n) if A[k][j]),None)
            if k is None:return None
            A[j],A[k]=A[k],A[j]; A[j]=list(self.scale(self.inv[A[j][j]],A[j]))
            for i in range(n):
                if i!=j and A[i][j]:A[i]=list(self.minus(A[i],self.scale(A[i][j],A[j])))
        return [r[n:] for r in A]
    def coords(self,inv,v):return tuple(self.dot(r,v) for r in inv)
    def chi(self,x):return 0 if not x else 1 if x in {self.mul[t][t] for t in range(1,self.q)} else -1

class Quintic:
    # z^5 = m[0] + ... + m[4] z^4.
    def __init__(self,F,m):
        self.F=F;self.m=tuple(m)
        self.e=[tuple(int(i==j) for i in range(5)) for j in range(5)]
        self.pows=self.e+[self.m]
        for _ in range(3):
            v=self.pows[-1];self.pows.append(F.plus((0,)+v[:4],F.scale(v[4],m)))
    def mul(self,u,v):
        F=self.F;ans=(0,)*5
        for i,a in enumerate(u):
            if a:
                for j,b in enumerate(v):
                    if b:ans=F.plus(ans,F.scale(F.mul[a][b],self.pows[i+j]))
        return ans
    def power(self,u,n):
        r=self.e[0]
        while n:
            if n&1:r=self.mul(r,u)
            n>>=1
            if n:u=self.mul(u,u)
        return r
    def trace(self,u):
        F=self.F;s=(0,)*5
        for _ in range(5):s=F.plus(s,u);u=self.power(u,F.q)
        assert not any(s[1:]);return s[0]
    def minimal(self,z):
        powers=[self.e[0]]
        for _ in range(5):powers.append(self.mul(powers[-1],z))
        inv=self.F.inverse_matrix(powers[:5]);assert inv is not None
        return self.F.coords(inv,powers[5])

def find_field(F):
    q=F.q
    for m in product(range(q),repeat=5):
        if m[0]==0:continue
        f=[F.neg[t] for t in m]+[1]
        def divisible(g):
            r=f[:];d=len(g)-1
            for i in range(5,d-1,-1):
                a=r[i]
                for j in range(d+1):r[i-d+j]=F.add[r[i-d+j]][F.neg[F.mul[a][g[j]]]]
            return not any(r[:d])
        if any(divisible([a,1]) for a in range(q)):continue
        if any(divisible([a,b,1]) for a in range(q) for b in range(q)):continue
        return Quintic(F,m)
    raise AssertionError('no field')

def projective(q,n):
    for i in range(n):
        for suffix in product(range(q),repeat=n-i-1):yield (0,)*i+(1,)+suffix

def contact(K,u,v,k):
    F=K.F;one,z=K.e[:2];inv=F.inverse_matrix([one,z,u,v,k]);assert inv is not None
    z2,zu,zv,uv=(F.coords(inv,K.mul(a,b)) for a,b in [(z,z),(z,u),(z,v),(u,v)])
    w=[0,F.neg[1]];s=[0,0];r=[0,0]
    for d in range(2,7):
        sw=F.s(*(F.mul[s[i]][w[d-i]] for i in range(1,d)))
        sr=F.s(*(F.mul[s[i]][r[d-i]] for i in range(1,d)))
        B=F.plus(F.plus(F.scale(w[d-1],z2),F.scale(r[d-1],zv)),F.plus(F.scale(sw,zu),F.scale(sr,uv)))
        if B[4]:return d
        w.append(F.neg[B[1]]);s.append(F.neg[B[2]]);r.append(F.neg[B[3]])
    raise AssertionError('contact > 6')

def horner(F,coeff,r):
    x=0
    for c in reversed(coeff):x=F.s(F.m(x,r),c)
    return x

def direct_formula(K):
    F=K.F;q=F.q;m=K.m;m2,m3,m4=m[2:];num4=num5=num6=0
    for a in range(q):
        v=F.plus(K.e[3],F.scale(a,K.e[2]))
        assert contact(K,K.e[2],v,K.e[4])==4
        assert contact(K,v,K.e[2],K.e[4])==4
        num4+=2
    if F.p==2:
        for a,b in product(range(q),range(1,q)):
            u=F.plus(F.scale(a,K.e[2]),F.scale(b,K.e[3]));v=F.plus(K.e[2],u)
            c=contact(K,u,v,K.e[4]);num4+=1
            h=F.s(F.m(a,a),a,1,F.m(b,m4),F.m(b,b,F.s(F.m(m4,m4),m3)))==0
            j=F.s(F.m(b,b,m3),F.m(b,b,b,F.s(F.m(m4,m3),m2)),1)==0
            assert (c>=5)==h and (c==6)==(h and j),(q,m,a,b,c,h,j)
            num5+=h;num6+=h and j
    else:
        coeff=[F.neg[x] for x in m]+[1];der=[F.m(F.integer(i),coeff[i]) for i in range(1,6)]
        half=F.inv[2];four=F.integer(4)
        for R,b in product(range(q),range(1,q)):
            k=[0]*5;k[4]=1
            for i in range(3,-1,-1):k[i]=F.s(coeff[i+1],F.m(R,k[i+1]))
            k=tuple(k);u=F.plus(F.scale(half,K.e[2]),F.scale(b,k));v=F.minus(K.e[2],u)
            c=contact(K,u,v,K.e[3]);num4+=1
            h=F.m(four,b,b,horner(F,coeff,R))==F.s(F.m(F.integer(5),R),F.neg[m4])
            j=F.m(four,b,b,horner(F,der,R))==1
            assert (c>=5)==h and (c==6)==(h and j),(q,m,R,b,c,h,j)
            num5+=h;num6+=h and j
    assert num4==q*(q+1)
    return num4,num5,num6

def complete_tangent_small(K):
    F=K.F;q=F.q;counts=[0]*7;lines=list(projective(q,3))
    for normal in lines:
        H=[u for u in lines if F.dot(normal,u)==0];assert len(H)==q+1
        k=(0,0)+next(u for u in lines if F.dot(normal,u)!=0)
        for u in H:
            for v in H:
                if u==v:continue
                counts[contact(K,(0,0)+u,(0,0)+v,k)]+=1
    assert counts[2]==q**3*(q+1),counts
    assert counts[3]==q*q*(q+1),counts
    assert sum(counts[4:])==q*(q+1),counts
    return counts

def main(q):
    F=Fq(q);K=find_field(F);W=list(projective(q,4));tot=[0]*3
    for i,v in enumerate(W):
        Kz=Quintic(F,K.minimal((0,)+v));c=direct_formula(Kz)
        for j in range(3):tot[j]+=c[j]
        if i<min(4,len(W)):
            full=complete_tangent_small(Kz);assert tuple(sum(full[j:]) for j in (4,5,6))==c
    assert tot[0]==len(W)*q*(q+1)
    if F.p==2:
        eps=(-1)**(q.bit_length()-1)
        assert tot[1]==q**4+q*q-1-eps,(q,tot)
        assert tot[2]==q**3-eps*q,(q,tot)
    else:
        five=F.integer(5);assert tot[1]==q**4+q*q-(1+F.chi(five) if five else 0),(q,tot)
        trcount=0
        for v in product(range(q),repeat=5):
            if not any(v[1:]):continue
            v2=K.mul(v,v)
            if K.trace(v2)!=1:continue
            if K.trace(K.power(v2,q**5-2))==1:trcount+=1
        assert trcount==tot[2],(q,trcount,tot)
    print('q=%d W=%d distinct-contact>=4,5,6=%s PASS'%(q,len(W),tot),flush=True)

if __name__=='__main__':
    for q in map(int,sys.argv[1:] or [2,3,4,5,7]):main(q)
