"""Exact residual-language canonicalization of nested window constraints."""
from itertools import product
from math import perm, comb
from collections import Counter

def deficits(q,j):
    counts=Counter(q)
    d=[]; c=0
    for a in range(1,j+1):
        c+=counts[a]; d.append(a-c)
    return d

def valid(q,j):
    return min(deficits(q,j),default=0)>=0

def canonical(q,j):
    q=list(q)
    for i in reversed(range(len(q))):
        c=q[i]
        if not c: continue
        d=deficits(q[i:],j)
        m=min(d[c-1:])
        q[i]=0 if m>=i+1 else max(a for a in range(c,j+1) if d[a-1]==m)
    return tuple(q)

def residual(q,j):
    out=[]
    for i in range(len(q)):
        d=deficits(q[i:],j)
        b=i+1
        row=[]
        for x in reversed(d):
            b=min(b,x); row.append(b)
        out.append(tuple(reversed(row)))
    return tuple(out)

def allowed(q,a,j):
    return valid(q+(a,),j)

def enumerate_canonical(t,j):
    # Newest to oldest; park at one of the first i+1 vacancies,
    # label by the right endpoint of that vacancy's interval.
    def rec(i,holes,suffix):
        if i<0:
            yield suffix
            return
        yield from rec(i-1,holes,(0,)+suffix)
        for k in range(min(i+1,len(holes))):
            c=holes[k+1]-1 if k+1<len(holes) else j
            yield from rec(i-1,holes[:k]+holes[k+1:],(c,)+suffix)
    yield from rec(t-1,tuple(range(1,j+1)),())

def counts(t,j,n,H,quotient):
    start=(0,)*t
    pop={start:1}; out=[1]
    for _ in range(H):
        nxt=Counter()
        for q,w in pop.items():
            for a in range(j+1):
                if allowed(q,a,j):
                    r=q[1:]+(a,)
                    if quotient:r=canonical(r,j)
                    nxt[r]+=w*(n-j if a==0 else 1)
        pop=nxt; out.append(sum(pop.values()))
    return out

def main():
    checked=transitions=0
    for t in range(1,7):
        for j in range(1,t+1):
            if (j+1)**t>130000:continue
            image=set(); raw=0
            for q in product(range(j+1),repeat=t):
                if not valid(q,j):continue
                raw+=1; r=canonical(q,j); image.add(r)
                assert valid(r,j) and canonical(r,j)==r
                assert residual(q,j)==residual(r,j)
                for a in range(j+1):
                    assert allowed(q,a,j)==allowed(r,a,j)
                    if allowed(q,a,j):
                        # Residual equivalence suffices even without uniqueness.
                        assert residual(q[1:]+(a,),j)==residual(r[1:]+(a,),j)
                        assert canonical(q[1:]+(a,),j)==canonical(r[1:]+(a,),j)
                        transitions+=1
                checked+=1
            enum=list(enumerate_canonical(t,j))
            assert len(enum)==len(set(enum))==len(image)==perm(t+1,j)
            assert set(enum)==image
            raw_formula=1+sum(comb(t,k)*(j-k+1)*(j+1)**(k-1) for k in range(1,j+1))
            assert raw==raw_formula
            if t<=5:
                assert counts(t,j,j+3,2*t+3,False)==counts(t,j,j+3,2*t+3,True)
            print(f"PASS t={t} j={j} raw={raw} canonical={len(image)}",flush=True)
    print(f"PASS exhaustive suffixes={checked} allowed transitions={transitions}")

if __name__=="__main__":main()
