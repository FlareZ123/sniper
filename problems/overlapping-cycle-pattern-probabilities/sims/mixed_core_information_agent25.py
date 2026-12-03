"""Exact rational identities underlying the mixed-core critical-window theorem."""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from math import comb, prod


def rising(x, n):
    return prod((x+j for j in range(n)), start=F(1))


def falling(x, n):
    return prod((x-j for j in range(n)), start=F(1))


@lru_cache(None)
def stirling(n, k):
    if n == 0:
        return int(k == 0)
    if k <= 0 or k > n:
        return 0
    return k*stirling(n-1,k)+stirling(n-1,k-1)


def add(a,b):
    c = dict(a)
    for key,v in b.items():
        c[key] = c.get(key,F(0))+v
    return {k:v for k,v in c.items() if v}


def scale(a,c):
    return {k:c*v for k,v in a.items() if c*v}


def mul(a,b):
    c = {}
    for x,u in a.items():
        for y,v in b.items():
            k = tuple(i+j for i,j in zip(x,y))
            c[k] = c.get(k,F(0))+u*v
    return {k:v for k,v in c.items() if v}


def quad_centered(K,means,den):
    d = len(means)
    zero = (0,)*d
    x = [{zero:-means[a],tuple(int(i==a) for i in range(d)):F(1)} for a in range(d)]
    out = {}
    for a in range(d):
        for b in range(d):
            out = add(out,scale(mul(x[a],x[b]),F(K[a][b])/den))
    return out


def expect(poly,shape,rates,kind):
    total = F(0)
    for alpha,coef in poly.items():
        val = F(0)
        for beta in product(*(range(a+1) for a in alpha)):
            j = sum(beta)
            if kind == 'negative_multinomial':
                ff = rising(shape,j)
            else:
                ff = falling(shape,j)
            val += ff*prod(stirling(a,b)*t**b for a,b,t in zip(alpha,beta,rates))
        total += coef*val
    return total


def matmul(A,B):
    return [[sum(a*b for a,b in zip(row,col)) for col in zip(*B)] for row in A]


def tr_square(A):
    return sum(A[i][j]*A[j][i] for i in range(len(A)) for j in range(len(A)))


def cov_rates(t):
    return [[(t[i] if i==j else 0)+t[i]*t[j] for j in range(len(t))] for i in range(len(t))]


def cov_color(p):
    return [[(p[i] if i==j else 0)-p[i]*p[j] for j in range(len(p))] for i in range(len(p))]


def pairs(t):
    return sum(t[i]*t[j] for i in range(len(t)) for j in range(i+1,len(t)))


def main():
    count = [0,0,0,0]
    rates = [(F(0),F(1,5)),(F(1,10),F(1,4)),(F(1,3),F(2,7)),
             (F(1,7),F(2,7),F(0)),(F(1,8),F(2,9),F(3,10)),
             (F(1,11),F(2,13),F(3,17),F(4,19))]
    for t in rates:
        d=len(t); T=sum(t); V=cov_rates(t)
        K=[[(1/(1+t[i]) if i==j else 0)-1/(1+T) for j in range(d)] for i in range(d)]
        KV=matmul(K,V)
        for i,j in product(range(d),repeat=2):
            assert KV[i][j] == (0 if i==j else -t[j]/(1+t[i]))
            count[0]+=1
        lead=tr_square(KV)/2
        assert lead==sum(t[i]*t[j]/((1+t[i])*(1+t[j])) for i in range(d) for j in range(i+1,d))
        correction=None
        for l in (1,2,3,7,23):
            q=quad_centered(K,[l*x for x in t],2*l)
            assert expect(q,l,t,'negative_multinomial')==0
            var=expect(mul(q,q),l,t,'negative_multinomial')
            if correction is None: correction=var-lead
            assert var==lead+correction/l
            count[0]+=2
        # Mean of projected untruncated leading score: exact cancellation,
        # for every core rate t0 and arbitrary positive total rate S.
        for t0 in (F(0),F(1,9),F(2,5),F(1)):
            S=t0+T; p=(t0/S,)+tuple(x/S for x in t)
            beta=(1-t0)/S; M=cov_color(p)
            z=F(0)
            for i,j in product(range(d),repeat=2):
                if i>=j: continue
                term=M[i+1][j+1]-t[j]*M[i+1][0]-t[i]*M[j+1][0]+t[i]*t[j]*(M[0][0]+beta*(1+beta))
                assert term==S*p[i+1]*p[j+1]
                z-=S*term
                count[1]+=1
            assert z+pairs(t)==0
            count[1]+=1
            J=[[-1 if i==j==0 else (1 if i==j else 0) for j in range(d+1)] for i in range(d+1)]
            A=matmul(J,M)
            lead=tr_square(A)
            explicit=sum(x*x for x in p)-2*sum(x**3 for x in p)+(sum(x*x for x in p[1:])-p[0]**2)**2
            assert lead==explicit
            if d==2:
                a,b=t; g=t0
                assert S*S*lead==2*a*b*(2*a*b+(a+b)*g+g*g)/(a+b+g)**2
            for s in (1,2,3,7,19):
                q=quad_centered(J,[s*x for x in p],s)
                mean=sum(J[i][i]*M[i][i] for i in range(d+1))
                assert expect(q,s,p,'multinomial')==mean
                var=expect(mul(q,q),s,p,'multinomial')-mean*mean
                single=sum(p[i]*(sum(J[j][j]*(F(int(i==j))-p[j])**2 for j in range(d+1))-mean)**2 for i in range(d+1))
                assert var==2*(1-F(1,s))*lead+single/s
                count[2]+=2
    for m in range(2,19):
        for k in range(1,m+1):
            lam=F(k,m)
            for l in range(1,m+1):
                probs=[(j,F(comb(k,j)*comb(m-k,l-j),comb(m,l))) for j in range(max(0,l-m+k),min(k,l)+1)]
                assert sum(p for j,p in probs)==1
                assert sum(p*(j/lam-l) for j,p in probs)==0
                assert sum(p*(j/lam-l)**2/l for j,p in probs)==(1-lam)/lam*F(m-l,m-1)
                count[3]+=3
    print('PASS',sum(count),'exact identities; negative-multinomial',count[0],
          'projection cancellation',count[1],'multinomial information',count[2],
          'hypergeometric centering',count[3])

if __name__=='__main__':
    main()
