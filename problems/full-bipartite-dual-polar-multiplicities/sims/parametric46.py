"""Exact diagnostics for A46 parametric finite-rank probability laws.
Standard library; no numerical approximations or proof-by-census claims.
"""
from fractions import Fraction as F
from random import Random
from functools import lru_cache


def poly(q, E, D, signcount=False):
    p, h = [1], []
    for d in range(1, D + 1):
        x = q**(d-1)
        a, b = (E-1)*x, (x-1)*(1+E*q**(d-2)) if d > 1 else 0
        r = [0]*((1 if signcount else 2)*d+1)
        for i, t in enumerate(p):
            if signcount:
                r[i] += a*t; r[i+1] += 2*t
            else:
                r[i] += t; r[i+1] += a*t; r[i+2] += t
        for i, t in enumerate(h):
            r[i+(0 if signcount else 2)] += b*t
        p, h = r, p
    return p


def law(xs, E, signcount=False):
    """Independent backward choice recursion; xs[0] must equal 1."""
    @lru_cache(None)
    def go(d):
        if d <= 0:
            return {0: F(1)}
        x = xs[d-1]; den = 1+E*x
        out = {}
        choices = [(d-1, 0, (E-1)*x/den)]
        if signcount:
            choices += [(d-1, 1, 2/den)]
        else:
            choices += [(d-1, -1, 1/den), (d-1, 1, 1/den)]
        if d > 1:
            choices += [(d-2, 0, (x-1)/den)]
        for n, step, p in choices:
            for k, v in go(n).items():
                out[k+step] = out.get(k+step, 0) + p*v
        assert sum(out.values()) == 1
        return out
    return go(len(xs))


def cdf(p, k, shift=False):
    if shift:
        return sum(v*(F(int(abs(i+1)<=k)+int(abs(i-1)<=k),2)) for i,v in p.items())
    return sum(v for i,v in p.items() if abs(i)<=k)


def half_cdf(p, signcount=False):
    den = sum(p)
    if signcount:
        return [F(sum(p[:k+1]),den) for k in range(len(p))]
    d = len(p)//2
    return [F(sum(p[d-k:d+k+1]),den) for k in range(d+1)]


def gauss(q, n, k):
    if k < 0 or k > n: return 0
    v = F(1)
    for i in range(1,k+1):
        v *= (q**(n-k+i)-1)/(q**i-1)
    return v


def latent(q, a, D):
    Q=1/q; P=[F(1)]; K=[F(1)]; C=[F(1)]
    for t in range(1,D+1):
        P.append(P[-1]*(1-Q**t)); K.append(K[-1]*(1+a*Q**(t-1)))
        C.append(((1-a)*C[-1]+(a*C[-2] if t>1 else 0))/(1-Q**t))
    A=[a**u*Q**(u*(u-1)//2)/P[u] for u in range(D+1)]
    # joint (slack, diameter, signed spectral index) via A11 string counts
    out={}; mass={}
    for j in range(D+1):
        for k in range(-j,j+1,2):
            u=(j+k)//2;v=j-u
            w=P[D]*C[D-j]*A[u]*A[v]/K[D]
            mass[k]=mass.get(k,0)+w
            h0=(j-abs(k))//2
            for h in range(h0+1):
                d=j-2*h
                out[j,d,k]=w*(gauss(q,j,h)-gauss(q,j,h-1))/gauss(q,j,h0)
    assert sum(out.values()) == 1 and sum(mass.values()) == 1
    p=poly(q,1/a,D); den=sum(p)
    assert all(mass[k]==p[k+D]/den for k in mass)
    return out


def marginal(p, key, filt=lambda _: True):
    out={}
    for x,w in p.items():
        if filt(x): out[key(x)]=out.get(key(x),0)+w
    return out


def mlr(p,r):
    """r is larger than p in strict monotone-likelihood-ratio order."""
    assert p.keys()==r.keys()
    ks=sorted(p)
    for i,j in zip(ks,ks[1:]): assert p[i]*r[j] > r[i]*p[j], (i,j,p,r)


def main():
    rng=Random(46); general=0; adjacent=0; literal=0; comparisons=0; latent_count=0; parity=0
    for _ in range(300):
        D=rng.randrange(2,12); E=F(rng.randrange(4,17),2)
        xs=[F(1)]+[F(rng.randrange(1,30),1) for i in range(D-1)]
        ys=xs[:]; ys[rng.randrange(1,D)]+=F(rng.randrange(1,10),3)
        for signcount in (False,True):
            p=law(xs,E,signcount); r=law(ys,E,signcount)
            assert all(cdf(p,k)<=cdf(r,k) for k in range(D+1));general+=1
        p=law(xs,E); h=law(xs[:-1],E)
        assert all(cdf(p,k)>=cdf(h,k,True) and cdf(h,k)>=cdf(p,k,True) for k in range(D+1));adjacent+=1
    for q in range(2,8):
        for E in range(2,7):
            for D in range(1,9):
                for sc in (False,True):
                    p=poly(q,E,D,sc); den=sum(p); r=law([F(q**i) for i in range(D)],F(E),sc)
                    assert all(r[k]==F(v,den) for k,v in enumerate(p,0 if sc else -D));literal+=1
    for sc in (False,True):
        for param in ('q','E'):
            for q in list(range(2,20))+[30,50,100,1000]:
                for E in list(range(2,15))+[20,50]:
                    for D in range(1,21):
                        p=half_cdf(poly(q,E,D,sc),sc)
                        r=half_cdf(poly(q+(param=='q'),E+(param=='E'),D,sc),sc)
                        assert all(x<=y for x,y in zip(p,r));comparisons+=1
    for q in [F(2),F(5,2),F(3),F(7),F(30)]:
        for D in range(1,10):
            for a,b in [(F(1,5),F(1,3)),(F(1,3),F(9,20)),(F(9,20),F(1,2))]:
                p,r=latent(q,a,D),latent(q,b,D);latent_count+=2
                mlr(marginal(p,lambda x:x[0]),marginal(r,lambda x:x[0]));parity+=1
                for eps in (0,1):
                    for key in [lambda x:abs(x[2]),lambda x:x[1]]:
                        f=lambda x:x[0]%2==eps
                        mlr(marginal(p,key,f),marginal(r,key,f));parity+=1
                for k in range(-D,D+1):
                    f=lambda x:x[2]==k
                    for key in [lambda x:x[0],lambda x:x[1]]:
                        mlr(marginal(p,key,f),marginal(r,key,f));parity+=1
    assert F(8,21)<F(131,341) and F(26,63)<F(141,341)
    for E, tail, mean in [(F(2),F(8,21),F(26,63)),(F(21,10),F(131,341),F(141,341))]:
        p=poly(F(10),E,2);den=sum(p)
        assert (den-p[2])/den==tail and sum(abs(k-2)*v for k,v in enumerate(p))/den==mean
    print('PASS',dict(general=general,adjacent=adjacent,literal=literal,integer_comparisons=comparisons,latent=latent_count,strict_mlr=parity))

if __name__=='__main__':main()
