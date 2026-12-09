import itertools, random, math
from collections import Counter
from fractions import Fraction

def pairs(n):
    return list(itertools.combinations(range(n),2))

def matchings(v):
    if not v:
        yield ()
        return
    a=v[0]
    for j in range(1,len(v)):
        b=v[j]
        for tail in matchings(v[1:j]+v[j+1:]):
            yield ((a,b),)+tail

def matching_masks(n, E):
    idx={e:i for i,e in enumerate(E)}
    return [sum(1<<idx[e] for e in mat if e in idx)
            for mat in matchings(tuple(range(n+n%2)))]

def perm_data(n, E, pi, tournament):
    idx={e:i for i,e in enumerate(E)}
    dest=[]; sign=0
    for i,(u,v) in enumerate(E):
        a,b=pi[u],pi[v]
        dest.append(idx[tuple(sorted((a,b)))])
        if tournament and a>b: sign |= 1<<i
    return dest,sign

def pull(mask,dest):
    return sum(((mask>>j)&1)<<i for i,j in enumerate(dest))

def odd_cycles(pi):
    seen=set()
    for i in range(len(pi)):
        if i in seen: continue
        j=i; k=0
        while j not in seen:
            seen.add(j); k+=1; j=pi[j]
        if k%2==0:return False
    return True

def orbit_cost(mask,dest,sign):
    seen=set(); cost=0
    for i in range(len(dest)):
        if i in seen:continue
        j=i; flip=0; bits=[]
        while j not in seen:
            seen.add(j)
            bits.append(((mask>>j)&1)^flip)
            flip ^= (sign>>j)&1
            j=dest[j]
        if flip: return math.inf
        cost+=min(sum(bits),len(bits)-sum(bits))
    return cost

def check(seed=2904058):
    rng=random.Random(seed)
    mean_count=orbit_count=lip_count=0
    for n in range(3,8):
        E=pairs(n); N=n+n%2
        Ms=matching_masks(n,E)
        noise=Counter(a^b for a in Ms for b in Ms)
        for t in (False,True):
            for _ in range(8):
                pi=list(range(n)); rng.shuffle(pi)
                if t and not odd_cycles(pi):continue
                mask=rng.randrange(1<<len(E))
                dest,sign=perm_data(n,E,pi,t)
                d0=mask^pull(mask,dest)^sign
                actual=Fraction(sum(c*(d0^f^pull(f,dest)).bit_count()
                                    for f,c in noise.items()),len(Ms)**2)
                pred=Fraction(d0.bit_count())
                for i,j in enumerate(dest):
                    if i==j:continue
                    p=Fraction(2,N-1)
                    if len(set(E[i]+E[j]))==4:
                        p-=Fraction(2,(N-1)*(N-3))
                    p2=2*p*(1-p)
                    pred+=(1-2*((d0>>i)&1))*p2
                assert actual==pred,(n,t,actual,pred)
                mean_count+=1
                if n<=5:
                    expected=min(((mask^b).bit_count()
                                  for b in range(1<<len(E))
                                  if b^pull(b,dest)^sign==0),default=math.inf)
                    assert orbit_cost(mask,dest,sign)==expected
                    orbit_count+=1
    for n in range(3,7):
        E=pairs(n)
        for t in (False,True):
            PD=[perm_data(n,E,p,t) for p in itertools.permutations(range(n))
                if p!=tuple(range(n)) and (not t or odd_cycles(p))]
            def asym(mask):
                return min(orbit_cost(mask,d,s) for d,s in PD)
            for _ in range(8):
                mask=rng.randrange(1<<len(E))
                target=next(b for b in range(1<<len(E))
                            if b^pull(b,PD[0][0])^PD[0][1]==0)
                vals=[asym(mask)]
                f=mask^target
                for i in range(len(E)):
                    if f>>i&1:
                        mask^=1<<i
                        vals.append(asym(mask))
                assert vals[-1]==0 and all(abs(a-b)<=1 for a,b in zip(vals,vals[1:]))
                assert set(range(vals[0]+1))<=set(vals)
                lip_count+=1
    print("PASS",mean_count,"exact two-matching expectations,",orbit_count,
          "orbit-vs-literal costs,",lip_count,"exact interpolation paths")
if __name__=="__main__":
    check()
