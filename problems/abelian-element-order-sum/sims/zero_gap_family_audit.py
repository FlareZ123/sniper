#!/usr/bin/env python3
"""All-largest-part zero-gap ratio audit, bounded only in residual size.

Enumerate residual partitions alpha,beta of r, not full group exponents.
Family U=1/(R-1)=(p^n+B)/Delta, n=r+2L+1, L>=max residual part.
Compatible p-adic prefixes are necessary; exact two-power equations settle
all compatible families, without any upper bound on either L.
"""
from argparse import ArgumentParser
from fractions import Fraction
from time import monotonic


def partitions(n, cap=None):
    if n == 0:
        yield ()
        return
    for k in range(min(n, n if cap is None else cap), 0, -1):
        for rest in partitions(n-k,k):
            yield (k,)+rest


def B_value(p, nu, powers):
    T=0; B=1
    for j in range(1,nu[0]+1):
        g=2+sum(a>=j for a in nu)
        B += powers[T+g]-powers[T+2]
        T += g
    return B


def strip(p,x):
    assert x>0
    if p==2:
        k=(x&-x).bit_length()-1
        return k,x>>k
    k=0
    while x%p==0:
        x//=p; k+=1
    return k,x


def exact_exp(p,x):
    if x<=0:return None
    if p==2:
        return x.bit_length()-1 if x&(x-1)==0 else None
    k,y=strip(p,x)
    return k if y==1 else None


class KeyEncoder:
    def __init__(self,p):
        self.p=p
        if p==2:return
        c=1
        while p**(c+1)<=65536:c+=1
        self.c=c; self.base=p**c
        table=[]
        for x in range(self.base):
            ds=bytearray()
            for _ in range(c):x,y=divmod(x,p);ds.append(y)
            table.append(bytes(ds))
        self.table=table
    def __call__(self,w,n):
        if self.p==2:return format(w,'0%db'%n)[::-1].encode()
        out=[]
        for _ in range((n+self.c-1)//self.c):
            w,y=divmod(w,self.base);out.append(self.table[y])
        return b''.join(out)[:n]


def allowed(n,n0):return n is not None and n>=n0 and (n-n0)%2==0


def solve_pair(p,f1,f2):
    K,k1,r1,d1,b1=f1; K2,k2,r2,d2,b2=f2
    assert K==K2
    n01,n02=len(k1),len(k2)
    C=d1*b2-d2*b1
    if C==0:
        # Units d1,d2 imply equal powers and then same d and B.
        assert (r1,d1,b1)!=(r2,d2,b2), 'duplicate family'
        assert d1!=d2 or b1!=b2
        return []
    v,_=strip(p,abs(C));out=[]
    # n1<n2; the smaller exponent is forced by v_p(C).
    if allowed(v,n01):
        q=d2*p**v-C
        if q%d1==0:
            n2=exact_exp(p,q//d1)
            if allowed(n2,n02) and n2>v:out.append((v,n2))
    # n2<n1.
    if allowed(v,n02):
        q=C+d1*p**v
        if q%d2==0:
            n1=exact_exp(p,q//d2)
            if allowed(n1,n01) and n1>v:out.append((n1,v))
    # n1=n2.
    if d2!=d1 and C%(d2-d1)==0:
        n=exact_exp(p,C//(d2-d1))
        if allowed(n,n01) and allowed(n,n02):out.append((n,n))
    for n1,n2 in out:
        assert Fraction(p**n1+b1,d1)==Fraction(p**n2+b2,d2)
    return out


def decode_B(p,B):
    digits=[]
    while B:B,d=divmod(B,p);digits.append(d)
    assert digits[:2]==[1,0]
    h=[];i=2
    while i<len(digits):
        j=i
        while j<len(digits) and digits[j]==p-1:j+=1
        assert j>i;h.append(j-i)
        if j==len(digits):break
        assert digits[j:j+2]==[0,0]
        i=j+2
    assert all(x>=y for x,y in zip(h,h[1:]))
    return tuple(sum(x>=i for x in h) for i in range(1,h[0]+1))


def audit(p,cap,mode):
    start=monotonic();powers=[p**i for i in range(3*cap+4)]
    encode=KeyEncoder(p);families=[]
    for r in range(2,cap+1):
        rows=[(B_value(p,nu,powers),nu[0],len(nu)) for nu in partitions(r)]
        if mode=='rank3':
            lo=[x for x in rows if x[2]==2];hi=[x for x in rows if x[2]>=3]
            pairs=((a,b) if a[0]>b[0] else (b,a) for a in lo for b in hi)
        else:
            rows.sort();pairs=((a,b) for i,a in enumerate(rows) for b in rows[:i])
        for a,b in pairs:
            A,tA,_=a;B,tB,_=b
            K,d=strip(p,A-B)
            if mode=='rank3':assert K==4
            n0=r+2*max(tA,tB)+1;mod=powers[n0]
            w=B*pow(d,-1,mod)%mod
            families.append((K,encode(w,n0),r,d,B))
    families.sort()
    stack=[];compatible=0;sols=[]
    for f in families:
        K,key,r,d,B=f
        while stack and (stack[-1][0]!=K or not key.startswith(stack[-1][1])):stack.pop()
        for old in stack:
            compatible+=1
            for n1,n2 in solve_pair(p,old,f):
                k1,key1,r1,d1,b1=old
                L1=(n1-r1-1)//2;L2=(n2-r-1)//2
                a1=decode_B(p,b1+p**K*d1);z1=decode_B(p,b1)
                a2=decode_B(p,B+p**K*d);z2=decode_B(p,B)
                collision=((L1,)+a1,(L1,)+z1,(L2,)+a2,(L2,)+z2)
                sols.append(collision);print('COLLISION',p,collision,flush=True)
        stack.append(f)
    print('AUDIT p',p,'cap',cap,'mode',mode,'families',len(families),'compatible',compatible,'solutions',len(sols),'seconds',round(monotonic()-start,2),flush=True)
    return len(families),compatible,sols


if __name__=='__main__':
    ap=ArgumentParser();ap.add_argument('p',type=int);ap.add_argument('cap',type=int)
    ap.add_argument('--mode',choices=('all','rank3'),default='all');args=ap.parse_args()
    audit(args.p,args.cap,args.mode)
