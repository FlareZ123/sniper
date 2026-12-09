"""Exact certificates for TT11--TT17 arc-reversal saturation.
Python 3 standard library only.  No search for the hosts is required.
"""
from functools import lru_cache
from math import gcd,isqrt

R65=(2,3,4,5,6,9,10,13,14,15,18,19,22,25,26,27,28,29,30,31,32,41,42,44,45,48,49,53,54,57,58,64)
W65={
4:(4,7,17,0,22,49,26,6,48,10,32),
2:(2,20,47,24,46,51,8,50,12,0,30),
3:(39,3,52,61,0,18,45,2,44,6,28),
5:(17,21,43,5,20,47,46,35,23,0,49),
6:(7,6,33,55,16,35,38,60,0,64,48),
18:(8,35,12,34,39,61,38,18,1,0,27),
9:(9,8,35,50,12,34,11,38,0,53,14),
10:(7,11,33,10,36,55,39,16,38,0,64),
19:(17,43,20,19,46,23,0,45,22,49,48),
13:(7,33,36,51,13,55,12,39,16,61,0),
22:(22,1,0,27,49,26,6,10,32,54,15),
26:(7,11,33,60,37,17,21,26,36,39,0)}
PALEY={
12:(131,(30,24,79,88,69,104,1,22,124,37,82,0)),
13:(179,(33,92,1,23,174,90,37,62,84,0,172,82,52)),
14:(227,(14,153,118,67,200,180,1,183,187,35,145,148,0,30)),
15:(283,(18,119,274,1,43,254,84,128,107,170,219,72,0,52,135)),
16:(419,(1,2,302,262,322,367,204,109,410,327,143,0,39,402,209,349)),
17:(487,(1,52,26,434,223,330,355,287,68,0,308,338,476,128,129,465,408))}

def bits(s):
    while s:
        a=s&-s;s^=a;yield a.bit_length()-1

def check(q,R,target,root_witnesses,group,normalized):
    R=set(R); group=set(group)
    assert 0 not in R and len(R)==(q-1)//2 and all((d in R) != (q-d in R) for d in range(1,q))
    assert all(gcd(a,q)==1 and {a*d%q for d in R}==R for a in group)
    assert {a*d%q for a in group for d in root_witnesses}==R
    A=[sum(1<<((u+d)%q) for d in R) for u in range(q)]
    nodes=0
    @lru_cache(None)
    def contains(s,k):
        nonlocal nodes;nodes+=1
        if k==0:return True
        if s.bit_count()<k:return False
        return any(contains(s&A[u],k-1) for u in bits(s))
    # Translation makes the first vertex 0. For a Paley host, multiplication
    # by a residue additionally makes the second vertex 1, so only the
    # common out-neighborhood remains. Never use that reduction for q=65.
    if normalized==2:
        assert 1 in R and set(group)==R
        S=A[0]&A[1]
    else:
        assert normalized==1;S=A[0]
    assert not contains(S,target-normalized),(q,target)
    assert contains(S,target-1-normalized),(q,target)
    for d,w in root_witnesses.items():
        assert len(w)==len(set(w))==target and all(0<=v<q for v in w)
        assert 0 in w and d in w and d in R
        assert all((((v-u)%q in R) ^ ({u,v}=={0,d})) for i,u in enumerate(w) for v in w[i+1:]),(q,d,w)
    print(f'TT{target}: q={q}, max transitive={target-1}, {nodes} memo states, {len(root_witnesses)} root representatives PASS',flush=True)

if __name__=='__main__':
    check(65,R65,11,W65,(1,16,61),1)
    for target,(q,w) in PALEY.items():
        assert q%4==3 and all(q%d for d in range(2,isqrt(q)+1))
        R={d*d%q for d in range(1,q)}
        check(q,R,target,{1:w},R,2)
