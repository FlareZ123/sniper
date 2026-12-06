from functools import lru_cache

@lru_cache(None)
def gauss(n,k,q):
    if k<0 or k>n: return 0
    if k==0 or k==n: return 1
    return gauss(n-1,k-1,q)+q**k*gauss(n-1,k,q)

def closed(d,q,E):
    F=[1,E-1]
    for t in range(1,d):
        F.append((E-1)*q**t*F[-1]+E*q**(t-1)*(q**t-1)*F[-2])
    return [sum(gauss(d,t,q)*F[t]*gauss(d-t,(i-t)//2,q) for t in range(i%2,min(i,2*d-i)+1,2)) for i in range(2*d+1)]

def recurrence(d,q,E):
    p=[1]; s=[1,E-1,1]
    if d==0: return p
    for n in range(2,d+1):
        a=(E-1)*q**(n-1); b=(q**(n-1)-1)*(1+E*q**(n-2))
        r=[0]*(2*n+1)
        for i,v in enumerate(s):
            r[i]+=v; r[i+1]+=a*v; r[i+2]+=v
        for i,v in enumerate(p): r[i+2]+=b*v
        p,s=s,r
    return s

if __name__=='__main__':
    cases=0
    for q in (2,3,4,5,7,9,16):
        for E in (2,3,4,5,7,9,16,25,81,256):
            for d in range(1,25):
                p=recurrence(d,q,E)
                assert p==closed(d,q,E),(d,q,E)
                assert p==p[::-1]
                assert sum(p)==__import__('math').prod(1+E*q**j for j in range(d))
                assert all(p[i]<p[i+1] for i in range(d)) if d>=2 else p[0]<=p[1]
                cases+=1
    print('PASS',cases,'integer parameter triples, closed formula vs rank recurrence, dimension and strict unimodality')
    for q,E in [(2,2),(4,2),(3,3)]:
        for d in (3,4,10,20):
            p=recurrence(d,q,E); print(q,E,d,'center',float(p[d]/sum(p)))
