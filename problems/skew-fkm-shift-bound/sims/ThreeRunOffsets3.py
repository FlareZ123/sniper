from fractions import Fraction as F
from math import comb, factorial, prod

def polynomial_part(r,s):
    n,p=r+s,r*s
    q3=F(1,n+3)
    q2=-F(6*n+p+12,(n+2)*(n+3))
    q1=F(11*n*n+5*n*p+33*n+p*p+7*p+22,(n+1)*(n+2)*(n+3))
    q0=-F(6*n**3+6*n*n*p+18*n*n+4*n*p*p+12*n*p+12*n+p**3+5*p*p+4*p,n*(n+1)*(n+2)*(n+3))
    # coefficients by ascending degree
    add=lambda a,b: tuple(x+y for x,y in zip(a,b))
    def mul(a,b):
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b): c[i+j]+=x*y
        return tuple(c)
    pol=(F(0),F(1,3),F(1,2),F(1,6))
    f=lambda a,b,c: mul(mul((a,1),(b,1)),(c,1))
    pol=add(pol,tuple(-F(v,(r+1)*(r+2)*(r+3)) for v in f(-1,r,r+1)))
    pol=add(pol,tuple(-F(v,2*(s+3)) for v in f(-1,s,s+1)))
    pol=add(pol,tuple(F(s-1,s+2)*v for v in (*mul((-1,1),(s,1)),0)))
    pol=add(pol,tuple(-F((s-1)*(s-2),2*(s+1))*v for v in (-1,1,0,0)))
    pol=add(pol,tuple(F(v,(s+2)*(r+1)) for v in f(-1,-1,s)))
    pol=add(pol,tuple(F(1-s,(s+1)*(r+1))*v for v in (1,-2,1,0)))
    pol=add(pol,tuple(-F(v,(s+1)*(r+2)) for v in f(-1,-1,r)))
    pol=add(pol,tuple(F(r,(s+1)*(r+1))*v for v in (1,-2,1,0)))
    pol=add(pol,tuple(x/((s+1)*(s+2)) for x in (q0,q1,q2,q3)))
    return pol

def pc(r,s):
    n=r+s; C=(n+1)*(n+2)*(n+3)*comb(n,s)
    coeff=tuple(v*C for v in polynomial_part(r,s)); assert all(x.denominator==1 for x in coeff)
    return tuple(map(int,coeff))

def poly_word(a):
    b=[1]
    for i in a:
        c=[0]*(len(b)+1)
        for j,v in enumerate(b): c[j]+=i*v; c[j+1]+=v
        b=c
    return tuple(b)

def quotient(a,k):
    b=poly_word(a); q=[0]*(len(b)-1); q[-1]=b[-1]
    for j in range(len(b)-2,0,-1): q[j-1]=b[j]-k*q[j]
    return b[0]-k*q[0],tuple(q)

def radix(num,base,d):
    # num = q*base**d + sum of digits
    q,z=divmod(num,base**d)
    if q: yield (base,)*d,q
    for k in range(d-1,-1,-1):
        a,z=divmod(z,base**k)
        if a: yield (base,)*k+(a,)+(1,)*(d-k-1),1

def mixed_radix(num,bases):
    p=prod(bases); q,z=divmod(num,p)
    if q: yield tuple(bases),q
    for k in range(len(bases)-1,-1,-1):
        p//=bases[k]; a,z=divmod(z,p)
        if a:yield tuple(bases[:k])+(a,)+(1,)*(len(bases)-k-1),1

# Exact small witnesses; a missing-pole None denotes a full-arm cubic word.
PATCHES = {
 (3,3): [(None,(0,0,3),1),(None,(0,1,3),286),(None,(1,1,3),3),(0,(1,1,1,3),2),(0,(1,2,2,3),1),(0,(2,3,3,3),3),(1,(0,0,3,3),180),(2,(0,0,0,3),47),(2,(0,0,3,3),172),(2,(0,1,1,3),2),(2,(0,3,3,3),13),(2,(1,1,1,3),1),(2,(1,3,3,3),101)],
 (3,4): [(None,(0,1,1),2),(None,(0,1,3),3),(0,(2,2,2,3),1),(0,(2,3,3,3),4),(1,(0,0,3,3),188),(1,(3,3,3,3),43),(2,(0,0,0,3),381),(2,(0,0,1,1),2),(2,(0,0,3,3),205),(2,(0,1,3,3),1453),(2,(1,1,1,1),34)],
 (4,3): [(0,(2,2,3,3),1),(0,(2,3,3,3),6),(1,(0,0,2,3),1),(1,(0,0,3,3),362),(1,(2,2,2,3),3),(1,(3,3,3,3),44),(2,(0,0,3,3),711),(2,(0,1,1,1),25),(2,(0,1,1,3),504),(2,(0,1,3,3),2),(2,(0,3,3,3),405)],
 (4,4): [(None,(0,0,1),1),(None,(0,2,2),1),(None,(1,2,2),1),(None,(2,3,3),1),(0,(1,1,1,1),442),(0,(1,1,1,2),1),(0,(1,1,2,3),3),(0,(1,2,3,3),1),(1,(0,0,0,0),1),(1,(0,0,3,3),1076),(1,(0,2,2,2),1),(1,(2,3,3,3),2),(2,(0,0,3,3),1027),(2,(0,1,1,3),1850),(2,(0,1,3,3),1851),(2,(3,3,3,3),210),(3,(0,0,0,0),5),(3,(0,0,0,2),2),(3,(0,0,1,2),1),(3,(2,2,2,2),3)]
}

def certify(r,s,K,words,pairs,expected=None):
    p=[0]*4; residues=[0]*min(r,s)
    for k,a,count in words:
        assert 0<=k<min(r,s) and len(a)==4 and count>0 and all(0<=i<=K for i in a)
        v,q=quotient(a,k); residues[k]+=v*count
        for j,c in enumerate(q):p[j]+=count*c
    for a,count in pairs:
        assert len(a)==3 and count>0 and all(0<=i<=K for i in a)
        for j,c in enumerate(poly_word(a)):p[j]+=count*c
    assert tuple(p)==(pc(r,s) if expected is None else expected),(r,s,p)
    assert residues==[(r+1)*(r+2)*r*s*comb(r-1,k)*comb(s-1,k) for k in range(min(r,s))],(r,s,residues)

def construct(r,s,K=None,details=False,mixed=True):
    if K is None: K=max(r,s,4)-1
    p=list(pc(r,s)); original=tuple(p); words=[]; base=(r+1)*(r+2)*r*s
    if (r,s) in PATCHES and K==3 and mixed:
        words=[(k,a,m) for k,a,m in PATCHES[r,s] if k is not None]
        pairs=[(a,m) for k,a,m in PATCHES[r,s] if k is None]
        certify(r,s,K,words,pairs,original)
        return (True,words,pairs,original,None) if details else True
    for k in range(min(r,s)):
        H=base*comb(r-1,k)*comb(s-1,k)
        if mixed and 0<k<K-k:
            stuff=((tuple(k+sign*i for sign,i in zip((-1,-1,1,1),a)),count) for a,count in mixed_radix(H,[k,k,K-k,K-k]))
        else:
            stuff=((tuple(k-i for i in a) if k else a,count) for a,count in radix(H,K if k==0 else k,4))
        for a,count in stuff:
            v,q=quotient(a,k); words.append((k,a,count))
            for j in range(4): p[j]-=count*q[j]
    after=tuple(p)
    pairs=[]
    for j in range(4):
        if p[j]<0:
            if details: return (False,j,after,tuple(p))
            return False
        for a,count in radix(p[j],K,3-j):
            a=(0,)*j+a; pairs.append((a,count))
            for l,x in enumerate(poly_word(a)): p[l]-=count*x
    assert p==[0]*4
    certify(r,s,K,words,pairs,original)
    if details:return True,words,pairs,original,after
    return True

def literal(r,s,t):
    f=lambda j,v: comb(v+j-1,j) if v else 0
    return sum((v-u+1)*(f(r,t)-f(r,t-v))*(f(s,t)-f(s,t-u)) for u in range(1,t+1) for v in range(u,t+1))

def ev(a,t):return sum(x*t**j for j,x in enumerate(a))

def test(r,s):
    co=pc(r,s); N=r+s+3
    for t in range(1,N+2):
        q=F(ev(co,t))+sum(F((r+1)*(r+2)*r*s*comb(r-1,k)*comb(s-1,k),t+k) for k in range(min(r,s)))
        a=prod(t+i for i in range(r))*prod(t+i for i in range(s))
        assert q*a==factorial(N)*literal(r,s,t),(r,s,t,q*a,factorial(N)*literal(r,s,t))

if __name__=='__main__':
    import sys
    first,last=map(int,sys.argv[1:]) if len(sys.argv)==3 else (1,255)
    literal_checks=0
    if first==1:
        for r in range(1,11):
            for s in range(1,11):
                test(r,s); literal_checks+=r+s+4
    checks=0
    for r in range(first,last+1):
        for s in range(1,256):
            assert construct(r,s),(r,s)
            checks+=1
        if r%16==0:print('finite rows complete',r,flush=True)
    tails=[(256,1),(1,256),(256,2),(2,256),(256,3),(3,256),(256,256),(256,128),(128,256),(512,1),(1,512),(512,2),(2,512),(1000,3),(3,1000),(1000,1000)]
    if last==255:
        for r,s in tails:assert construct(r,s,mixed=False),(r,s)
    print('PASS rows',first,last,';',checks,'finite pairs;',literal_checks,'independent literal evaluations;',len(tails) if last==255 else 0,'unmixed tail diagnostics')
