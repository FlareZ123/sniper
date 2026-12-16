"""Finite arithmetic certificate and sample graph/forcing checks (Python 3)."""
from itertools import combinations
R = [5,5,6,7,7,8,8,9,11,13,14,16]
L = [-3,-3,-2,-1,-1,0,2,3,5,7,8,8]
def r(v): return 12*(v//12)+R[v%12]
def l(v): return 12*(v//12)+L[v%12]

def check(s,f,n):
    for j in range(n):
        w=s|((f>>j&1)<<8)
        for v in range(j-8,j+1):
            if r(v)==j and not (w>>(v-j+8)&1):
                assert l(v)>=j-8
                assert (w>>(l(v)-j+8)).bit_count()!=1,(s,f,j,v)
        s=w>>1
    return s

T=[g for g in combinations(range(5,12),3)
   if all(r(a)>=b for a,b in zip((3,)+g,g+(12,)))]
assert [g for g in combinations(range(5,12),2)
        if all(r(a)>=b for a,b in zip((3,)+g,g+(12,)))]==[(7,9)]
F=[4095^(1|8|sum(1<<j for j in g)) for g in T]
S=[192]+[f>>4 for f in F]
for s in S:
    for f in F: assert check(s,f,12)==f>>4
    assert check(s,96,20)==0
print('certificate:',len(T),'triples;',len(S)*len(F),'transitions;',len(S),'terminals')

def endpoints(m):
    rr=[2,4,6,7,9];ll=[0,0,0,1,1]
    for i in range(m):
        b=5+12*i
        rr.extend(b+x for x in (R if i<m-1 else [5,5,6,7,7,8,8,9,9,9]))
        ll.extend(b+x for x in (L if i<m-1 else L[:10]))
    return rr,ll

def forcing(rr,ll,seed):
    blue=set(seed)
    for t,b in enumerate(rr):
        w=set(range(ll[t],b+1))-blue
        if t in blue and len(w)==1: blue.update(w)
    return len(blue)==len(rr)

for m in range(1,201):
    rr,ll=endpoints(m); n=len(rr); assert n==12*m+3
    assert rr==sorted(rr) and ll==sorted(ll)
    assert all(rr[i]>=min(i+2,n-1) for i in range(n))
    assert all((rr[i]-ll[i])%2==0 and 0<=rr[i]-ll[i]<=8 for i in range(n))
    assert all(ll[i]==next(j for j in range(max(0,i-8),i+1) if rr[j]>=i) for i in range(n))
    assert len(set(rr))==9*m+1
    s={0,1,3};c={0,1,4}
    for i in range(m):
        b=5+12*i;s.update([b,b+3]);c.update([b+1,b+4])
        if i<m-1: s.add(b+10);c.update([b+5,b+8,b+11])
    assert len(s)==3*m+2 and len(c)==5*m
    assert all(any(v!=u and ll[u]<=v<=rr[u] for v in s) for u in s)
    assert all(rr[u]>=v for u,v in zip(sorted(c),sorted(c)[1:]))
    assert forcing(rr,ll,s) and forcing(rr,ll,c)
print('sample graph/forcing checks: m=1..200')
