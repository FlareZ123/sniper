"""Exact regressions and finite word constructors for A73's homogeneous integer tail."""
from math import comb, factorial
from fractions import Fraction as F
from collections import defaultdict

def add(a,b,scale=1,offset=0):
    for j,v in enumerate(b):
        if j+offset<len(a): a[j+offset]+=scale*v
    return a
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                if y: c[i+j]+=x*y
    return c
def linear(s,k):
    return [comb(k,j)*s**(k-j) for j in range(k+1)]
def periodic(d,m):
    return tuple((([1]*d+[-1])*(m-1))+[1]*d)

def rank_poly(word,limit=None):
    n=len(word); limit=n if limit is None else min(n,limit)
    g=[[1]+[0]*limit]
    for sign in word:
        k=len(g); new=[[0]*(limit+1) for _ in range(k+1)]
        if sign==1:
            pref=[0]*(limit+1)
            for i,a in enumerate(g):
                add(pref,a); add(new[i+1],a,i+1); add(new[i+1],pref,offset=1)
        else:
            pref=[0]*(limit+1)
            for i in range(k-1,-1,-1):
                add(pref,g[i]); add(new[i],g[i],k-i); add(new[i],pref,offset=1)
        g=new
    out=[0]*(limit+1)
    for a in g:add(out,a)
    return out

def mask_count(word,mask):
    g=[1]
    for j,sign in enumerate(word):
        k=len(g); new=[0]*(k+1)
        if mask>>j&1:
            pref=0
            if sign==1:
                for i,v in enumerate(g):pref+=v;new[i+1]=pref
            else:
                for i in range(k-1,-1,-1):pref+=g[i];new[i]=pref
        elif sign==1:
            for i,v in enumerate(g):new[i+1]=(i+1)*v
        else:
            for i,v in enumerate(g):new[i]=(k-i)*v
        g=new
    return sum(g)

def check_masks(word):
    n=len(word); counts=[mask_count(word,s) for s in range(1<<n)]
    b=[0]*(n+1); budget=[0]*(n+1)
    for s,w in enumerate(counts):b[s.bit_count()]+=w
    assert b==rank_poly(word)
    assert sum(b)==factorial(n+1)
    for s in range(1<<n):
        cuts=[-1]+[i for i in range(n) if s>>i&1]+[n]
        for left,right in zip(cuts,cuts[1:]):
            L=right-left-1
            sign=-word[right] if right<n else 1
            for j in range(left+1,right):
                if word[j]==sign:budget[s.bit_count()]+=L*counts[s|(1<<j)]
    for i in range(n):assert budget[i]<=2*n*b[i+1]
    return len(counts)

def endpoint(g,p):
    D=len(g)-1; out=[0]*(D+1)
    for i,v in enumerate(g):
        v*=p**i
        for j in range(i,D+1):out[j]+=(-1)**(j-i)*comb(D-i,j-i)*v
    return out # p^D times endpoint coordinates

def check_reserve(d,m):
    p=d*m; D=(d+1)*m-1
    g=rank_poly(periodic(d,m)); assert len(g)==D+1
    assert g[0]==factorial(p)*factorial(m-1)
    e=endpoint(g,p)
    H=(d-1)*m+1
    quad=[0]*(2*m-1)
    for k in range(m):quad[2*k]=comb(m-1,k)*D**k
    lower=mul([comb(H,j) for j in range(H+1)],quad)
    assert len(lower)==D+1
    assert all(v>=g[0]*l for v,l in zip(e,lower)),(d,m)
    return g

def root_cap(r,k,p):
    lo,hi=1,p+1
    while lo+1<hi:
        b=(lo+hi)//2
        if b**k<=r:lo=b
        else:hi=b
    return lo

def signed_carry(g,p):
    D=len(g)-1
    a=defaultdict(int)
    for b in range(D+1):
        a[b,0]=sum(v*(-1)**(D-i-b)*comb(D-i,b) for i,v in enumerate(g[:D-b+1]))
    for b in range(D,0,-1):
        for c in range(D-b+1):
            q,r=divmod(a[b,c],p)
            a[b,c]=r
            a[b-1,c]+=(p-1)*q
            a[b-1,c+1]+=q
    if any(a[0,c]<0 for c in range(D+1)):return None
    words=[]
    for (b,c),v in a.items():
        if v:
            assert v>0
            words.append((D-b-c,1,b,p,c,v))
    return words

def reconstruct(words,D):
    g=[0]*(D+1)
    for i,a,k,b,l,v in words:
        assert i+k+l==D and v>=0
        add(g,mul(linear(a,k),linear(b,l)),v,i)
    return g

def seek_certificate(g,p):
    D=len(g)-1; rem=g[:]; words=[]
    for i in range(D+1):
        assert not any(rem[:i])
        carried=signed_carry(rem[i:],p)
        if carried is not None:
            result=words+[(j+i,a,k,b,l,v) for j,a,k,b,l,v in carried]
            assert all(0<=a<=p and 0<=b<=p for j,a,k,b,l,v in result)
            assert reconstruct(result,D)==g
            return len(result),i
        r=rem[i]; k=D-i
        if r<0 or k==0:return None
        if not r:continue
        b=root_cap(r,k,p)
        if b==1:
            digit=[(i,1,k,1,0,r)]
        else:
            q,rr=divmod(r,b**k)
            digit=[(i,b,k,1,0,q)] if q else []
            tail_mass=0; masses=[]
            for s in range(k):
                rr,a=divmod(rr,b)
                masses.append(a*b**s)
                if a:digit.append((i,b,s,1,k-s,a))
            assert rr==0 and q>=1
            for l in range(k,0,-1):
                tail_mass+=masses[k-l]
                assert F(tail_mass,r)<=F(1,b**(l-1))
        w=reconstruct(digit,D)
        assert w[i]==r and all(v>=0 for v in w)
        add(rem,w,-1);words.extend(digit)
    return None

if __name__=="__main__":
    masks=0
    for d in (1,2,3):
        for m in range(2,5):
            w=periodic(d,m)
            if len(w)<=10:masks+=check_masks(w)
    # Exact nonvacuous check at the first ratio for a long alternating word.
    n=1201; w=tuple(1 if i%2==0 else -1 for i in range(n))
    g=rank_poly(w,1)
    mu=F(1,2); C=1; K=F(C)/(mu*mu); C1=3*(1+K); L0=5
    eps=1/(2*(1+L0+8*C1/mu**2))
    c0=mu*(mu/4)**2/(16*(C+1))
    gamma2=c0**2/(256*(2+4*C1))
    assert eps*n>=1 and F(g[1],g[0])**2>=gamma2*n
    cases=coords=certs=0; unresolved=[]
    for d in range(1,7):
        for m in range(2,13):
            g=check_reserve(d,m);cases+=1;coords+=len(g)
            if d>=2 and m<=8:
                result=seek_certificate(g,d*m)
                if result is None:unresolved.append((d,m))
                else:certs+=1;print("finite integer certificate",d,m,result)
    print("PASS",cases,"homogeneous reserve profiles;",coords,"coordinates;",masks,"literal record masks; 1 growing-range ratio")
    print("exact finite certificates:",certs,"not closed by this carry:",unresolved)
