from itertools import product
from math import gcd

def moments(w):
    s=[0]
    for b in w: s.append(s[-1]+b)
    return tuple((sum(s[i+k]-s[i] for i in range(len(s)-k)), sum((s[i+k]-s[i])**2 for i in range(len(s)-k))) for k in range(1,len(s)))

def predicted(w,p):
    n=len(w)+1;q=n//p
    f=[0]+[w[i-1]-w[n-i-1] for i in range(1,n)]
    g=[f[r] if r else 0 for r in range(p)]
    return any(g) and any(f[j*p] for j in range(1,q)) and all(f[i]==g[i%p] for i in range(1,n) if i%p)

def check(n,p=None):
    groups={}; bad=set(); N=1<<(n-1); orbits=0
    for bits in product((0,1), repeat=n-1):
        if bits>bits[::-1]:continue
        orbits+=1
        sig=moments(bits)
        if sig in groups:
            bad.add(bits);bad.add(groups[sig])
        else:groups[sig]=bits
    if p and n==p*p:
        assert all(predicted(w,p)==(w in bad) for w in groups.values()), (n,'first representative')
        assert all(predicted(w,p) for w in bad)
    else:assert not bad,(n,len(bad))
    print(n, 'words',N,'reversal orbits',orbits, 'bad orbits',len(bad))
for n in (3,4,5,6,7,8,9,10,14):check(n,3 if n==9 else None)

def conv(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):out[i+j]+=x*y
    return out

def prefix(a):
    out=[];v=0
    for x in a:v+=x;out.append(v)
    return out

def check_f(p):
    n=p*p;d=(n-1)//2;cnt=0;valid=0;weighted=0
    for vals in product((-1,0,1),repeat=d):
        f=[0]+list(vals)+[-x for x in vals[::-1]]
        sums=[sum(f[r::p]) for r in range(p)]
        if any(s%p for s in sums):continue
        g=[sums[i%p]//p for i in range(n)];h=[x-y for x,y in zip(f,g)]
        if not any(g) or not any(h) or any(x*y for x,y in zip(g,h)):continue
        cnt+=1;G=prefix(g);H=prefix(h)
        eq=conv([1]*n,[x*y for x,y in zip(G,H)])==conv(G,H)
        pred=all(h[i]==0 for i in range(n) if i%p)
        assert eq==pred,(p,f)
        if eq:valid+=1;weighted+=2**vals.count(0)
    m=(p-1)//2
    expected=((2**p+2)**m-2**(p*m))*(4**m-2**m)
    assert weighted==expected,(weighted,expected)
    print('prime square',n,'ternary vectors',3**d,'spectral candidates',cnt,'moment collisions',valid,'binary words',weighted)
for p in (3,5):check_f(p)
