"""Finite diagnostics for growing-rank Toeplitz minors (A21).
All signs and determinants exact; saddle variance/log ratios are floats.
No finite test is used to prove an asymptotic cutoff.
"""
import math

def primes(k, odd=False):
    p = []
    x = 2
    while len(p) < k + odd:
        if all(x % a for a in p if a*a <= x):
            p.append(x)
        x += 1
    return p[odd:]

def coefficients(p):
    c = [1]
    for a in p:
        old = len(c)
        c += [0]*a
        for i in range(old-1, -1, -1):
            c[i+a] += c[i]
    return c

def det_bareiss(a):
    a = [row[:] for row in a]
    n = len(a)
    prev, sign = 1, 1
    for k in range(n-1):
        if not a[k][k]:
            j = next((j for j in range(k+1, n) if a[j][k]), None)
            if j is None:
                return 0
            a[j], a[k] = a[k], a[j]
            sign = -sign
        pivot = a[k][k]
        for i in range(k+1, n):
            for j in range(k+1, n):
                v = a[i][j]*pivot - a[i][k]*a[k][j]
                a[i][j], rem = divmod(v, prev)
                assert rem == 0
            a[i][k] = 0
        prev = pivot
    return sign*a[-1][-1]

def saddle_var(p,m):
    m=min(m,sum(p)-m)
    def moment(t):
        q=[math.exp(-t*a) for a in p]
        q=[a/(1+a) for a in q]
        return sum(a*b for a,b in zip(p,q)), sum(a*a*b*(1-b) for a,b in zip(p,q))
    lo,hi=0.,1.
    for _ in range(90):
        mid=(lo+hi)/2
        if moment(mid)[0]>m: lo=mid
        else: hi=mid
    return moment((lo+hi)/2)[1]

def main():
    tested=0
    for odd in (False,True):
        for k in (80,160,320):
            p=primes(k,odd)
            c=coefficients(p)
            T=sum(p)
            for m in sorted(set([T//20,T//4,T//2])):
                V=saddle_var(p,m)
                signs=[]; logs=[]
                for r in range(2,13):
                    D=det_bareiss([[c[m+i-j] for j in range(r)] for i in range(r)])
                    signs.append('+' if D>0 else '-' if D<0 else '0')
                    if D>0:
                        logs.append(round(math.log(D)-r*math.log(c[m])+
                            (r*(r-1)//2)*math.log(V)-sum(math.lgamma(j+1) for j in range(r)),4))
                    else: logs.append(None)
                    tested+=1
                print('odd',odd,'k',k,'m',m,'T',T,'signs',''.join(signs),'log ratios',logs,flush=True)
    print('EXACT SOLID MINORS TESTED',tested)

if __name__=='__main__':
    main()
