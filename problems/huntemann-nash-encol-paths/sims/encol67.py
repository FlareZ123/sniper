from itertools import product
import sympy as sp

z, x, y = sp.symbols('z x y')

def formula(k, a=x, b=y):
    M = sp.Matrix(k,k, lambda i,j: z**(j+1) if i+j+2 > k else 0)
    u = sp.Matrix(1,k,lambda i,j: z**(j+1))
    v = sp.ones(k,1)
    I = sp.eye(k)
    q, s = a*b, a+b
    A = I-q*M*M
    D = A.det()
    B = z*(s*D+q*(u*A.adjugate()*(2*I+s*M)*v)[0])
    S = sum(z**i for i in range(k))
    return sp.cancel((D+S*B)/((1-z)*D-z**k*B))

def brute(n,k):
    counts = {}
    for w in product(range(3), repeat=n):
        if any(w[i] and w[i]==w[j] for i in range(n) for j in range(i+1,min(n,i+k+1))):
            continue
        key = (w.count(1),w.count(2))
        counts[key] = counts.get(key,0)+1
    return sum(c*x**a*y**b for (a,b),c in counts.items())

def recurrence(F, N):
    numer,denom=map(lambda p:sp.Poly(p,z),sp.fraction(F))
    c = denom.nth(0)
    numer,denom=sp.Poly(numer.as_expr()/c,z),sp.Poly(denom.as_expr()/c,z)
    assert denom.nth(0)==1
    out=[]
    for n in range(N+1):
        out.append(sp.expand(numer.nth(n)-sum(denom.nth(j)*out[n-j] for j in range(1,min(n,denom.degree())+1))))
    return out

def cooldown(k,N,a,b):
    states={(0,0):1}
    out=[1]
    for _ in range(N):
        nxt={}
        for (r,s),v in states.items():
            p,q=max(r-1,0),max(s-1,0)
            for key,wt in [((p,q),1)]+([((k,q),a)] if r==0 else [])+([((p,k),b)] if s==0 else []):
                nxt[key]=nxt.get(key,0)+v*wt
        states=nxt
        out.append(sum(states.values()))
    return out

if __name__=='__main__':
    for k in range(1,5):
        F=formula(k)
        out=recurrence(F,8)
        assert all(sp.expand(out[n]-brute(n,k))==0 for n in range(9))
        print('bivariate exhaustive PASS k=',k, 'total n=0..8:', [p.subs({x:1,y:1}) for p in out])
        if k<=2: print('F=',F)
    for k in range(1,6):
        for a,b in [(1,1),(2,3),(0,1),(3,0)]:
            out=recurrence(formula(k,a,b),24)
            assert out==cooldown(k,24,a,b)
        print('cooldown PASS k=',k,'n<=24, four weight pairs')
    print('PASS')
