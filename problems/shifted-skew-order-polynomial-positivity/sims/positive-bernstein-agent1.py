from itertools import combinations, product
from math import comb, factorial
from fractions import Fraction

def shapes(m):
    strict=[tuple(i for i in range(m,0,-1) if s>>(i-1)&1) for s in range(1<<m)]
    for lam in strict:
        if len(lam)<2:continue
        l=len(lam)
        for mu in strict:
            r=len(mu)
            if r>l-2:continue
            mu=mu+(0,)*(l-r)
            if any(a<=b for a,b in zip(lam,mu)):continue
            if any(lam[i+1]<mu[i] for i in range(l-1)):continue
            yield lam,mu,r

def continuation(lam,r,k):
    f=len(lam)-r
    return sum(all(u<=lam[r+a+2]-1 for a,u in enumerate(sorted(sub,reverse=True)))
               for j in range(min(f-2,k)+1) for sub in combinations(range(k),j))

def accepted(bits,k,lam,mu,r):
    if r==0 or k<mu[r-1]-1:return False
    successes=failures=0
    for bit in bits:
        if bit:
            successes+=1
            b=lam[r-failures]-1-failures-k
            if successes==b:return True
        else:
            failures+=1
            if failures==r:return False
            if k+failures+successes<mu[r-failures-1]-1:return False
    raise AssertionError('horizon insufficient')

def count_words(H,fn):
    a=[0]*(H+1)
    for w in product((0,1),repeat=H):
        if fn(w):a[sum(w)]+=1
    return a

def pad_add(out,arr,shift,weight=1):
    D=len(out)-1; H=len(arr)-1; pad=D-H-shift
    assert pad>=0
    for i,a in enumerate(arr):
        for j in range(pad+1):out[i+j+shift]+=weight*a*comb(pad,j)

def positive_coeff(lam,mu,r):
    M=lam[r+1]-1
    c=[continuation(lam,r,k) for k in range(M+1)]
    assert c[0]==1 and all(1<=c[k]<=2*c[k-1] for k in range(1,M+1))
    D=lam[1]+1 if r else M+1
    out=[0]*(D+1); direct=[0]*(D+1)
    pad_add(direct,[1],0)
    def H(k):return lam[1]-k if r else 0
    def E(w,k):return accepted(w,k,lam,mu,r)
    F=[]
    for k in range(M+1):
        F.append(count_words(H(k),lambda w:not E(w,k)))
        pad_add(direct,F[k],k,-c[k]);pad_add(direct,F[k],k+1,2*c[k])
    pad_add(out,count_words(H(0),lambda w:E(w,0)),0)
    for k in range(1,M+1):
        pad_add(out,F[k-1],k,2*c[k-1]-c[k])
        def difference(w):
            prev=E(w,k-1); now=E(w,k)
            assert not prev or now
            return now and not prev
        pad_add(out,count_words(H(k-1),difference),k,c[k])
    pad_add(out,F[M],M+1,2*c[M])
    assert out==direct and min(out)>=0 and max(out)>0
    A=lam[0]-r-1
    I=sum(Fraction(v*factorial(r+i)*factorial(A+D-i),factorial(r+A+D+1)) for i,v in enumerate(out))
    assert I>0
    return I,D,out

def independent_linear(lam,mu):
    cells=[(i,j) for i,a in enumerate(lam) for j in range(i+mu[i],i+a)]
    n=len(cells); idx={x:i for i,x in enumerate(cells)}
    pred=[0]*n
    for p,(i,j) in enumerate(cells):
        for d in [(i-1,j),(i,j-1)]:
            if d in idx:pred[p]|=1<<idx[d]
    ideals={0}; frontier={0}
    while frontier:
        nxt=set()
        for s in frontier:
            for i,pre in enumerate(pred):
                bit=1<<i
                if not s&bit and pre&s==pre:nxt.add(s|bit)
        nxt-=ideals; ideals|=nxt;frontier=nxt
    ids=sorted(ideals,key=int.bit_count); prev={0:1}; total=Fraction(0); full=(1<<n)-1
    for k in range(1,n+1):
        cur={t:sum(v for s,v in prev.items() if s!=t and s&t==s) for t in ids if t.bit_count()>=k}
        total+=Fraction((-1)**(k-1)*cur.get(full,0),k)
        prev={t:v for t,v in cur.items() if v}
    return total

if __name__=='__main__':
    tested=direct=0; maxD=0
    for lam,mu,r in shapes(7):
        val,D,coeff=positive_coeff(lam,mu,r);tested+=1;maxD=max(maxD,D)
        if sum(lam)-sum(mu)<=15:
            assert independent_linear(lam,mu)==val,(lam,mu,r,val,independent_linear(lam,mu));direct+=1
    print('positive Bernstein expansions',tested,'direct cell-ideal linear checks',direct,'max degree',maxD)
