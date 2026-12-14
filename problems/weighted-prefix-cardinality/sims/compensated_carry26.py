#!/usr/bin/env python3
"""Exact finite witnesses and diagnostics for compensated-carry-agent26.md."""
from collections import Counter
from fractions import Fraction
from itertools import combinations

C = '''b baaa baab aaaab aabab babaa babab babba aabaab abaaab ababab babbba babbbb aaaabab aababab ababaab babbaab aababaab abaaabab babaaaab bababaaa babbaaaa babbaaab babbbaab bbaaaaab bbaabaaa babababab babbaabab babbbaaaa babbbaaab babbbbaab babbaabaab babbbaabab babbbbaaab'''.split()
R = '''ab aaa aab aaab abaa abab abba abaab abbba abbbb aaaaab aaabab aabaaa abbaab abaaaab ababaaa abbaaaa abbaaab abbbaab baaaaab baabaaa abababab abbaabab abbbaaaa abbbaaab abbbbaab abbaabaab abbbaabab abbbbaaab'''.split()
K = max(map(len, C))
D = [[1]] + [[sum(len(w)==k and w.count('b')==j for w in C) for j in range(k+1)] for k in range(1,K+1)]
W = [sum(x*2**(k-j) for j,x in enumerate(D[k])) for k in range(1,K+1)]
X = [[],[0,1],[0,0,0],[0,0,0,0],[0,1,1,0,0],[0,2,1,0,0,0],[0,1,0,1,1,1,0],[0,1,0,0,1,0,0,0],[0,1,1,1,1,1,0,0,0],[0,0,0,1,0,1,1,0,0,0],[0,0,0,0,1,0,0,0,0,0,0]]

def diff(u,v):
    return v[len(u):] if v.startswith(u) else None

def cert_ud():
    c=set(C);r=set(R)
    assert len(c)==len(C)==34 and '' not in c|r
    assert c.isdisjoint(r)
    assert all(diff(u,v) in r for u in c for v in c if u!=v and diff(u,v) is not None)
    assert all(diff(u,v) in r for s in r for w in c for u,v in [(s,w),(w,s)] if diff(u,v) is not None)

def sp(words):
    c=set(words)
    r={v[len(u):] for u in c for v in c if u!=v and v.startswith(u)}
    seen=set()
    while r-seen:
        assert '' not in r
        seen |= r
        r={v[len(u):] for s in r for w in c for u,v in [(s,w),(w,s)] if v.startswith(u)}
    return seen

def grow(h):
    return [a+b for a,b in zip(h+[0],[0]+h)]

def refinement(d, reserve=False):
    h=[1]; trace=[]
    for k in range(1,len(d)):
        h=grow(h); a=h[:]; demand=d[k][:]; x=[0]*(k+1); unpaid=[]
        for j in range(k+1):
            x[j]=min(demand[j],h[j]-(reserve and j==0))
            r=demand[j]-x[j]; h[j]-=x[j]; unpaid.append(r)
            if j<k:demand[j+1]+=2*r
        trace.append((a,x,unpaid,h[:]))
        if unpaid[-1]:return False,trace
    return True,trace

def check_profile(x):
    h=[1]
    for k in range(1,K+1):
        h=grow(h)
        assert len(x[k])==k+1
        assert sum(v*2**(k-j) for j,v in enumerate(x[k]))==W[k-1]
        assert all(0<=v<=a for a,v in zip(h,x[k]))
        h=[a-v for a,v in zip(h,x[k])]
        assert h[0]==1
    return sum(map(sum,x))

def least_coarsening(s,t):
    assert len(s)==len(t)
    w=[2**i for i in reversed(range(len(s)))]
    a=b=h=0;z=[]
    for u,v,weight in zip(s,t,w):
        a+=u*weight;b+=v*weight
        q=max(a,b);assert (q-h)%weight==0 and q>=h
        z.append((q-h)//weight);h=q
    assert a==b
    return z

def prefix_free(words):
    return all(not(u.startswith(v) or v.startswith(u)) for u,v in combinations(words,2))

def weight_profile(words):
    w=Counter()
    for s in words:w[len(s)]+=2**s.count('a')
    return w

def shor_check():
    pairs=[(i,j) for i,J in [(0,[0,1,7,13,14]),(3,[0,2,4,6]),(8,[0,2,4,6]),(11,[0,1,2])] for j in J]
    P='''b ab aaab aaaaab aaaaaaab aaaaaabb aaaabaab aaaaaaaab aaaaaaaaab aaaaaaaaaab aaaaaaaaaaab aaaaaaaaaaaab aaaaaabaaaaab aaaabaaaaaaab aaaaaaaaaaaaab aaaaaabaaaaaab aaaabaaaaaaaab aaaaaaaaaaaaaab aaaaaabaaaaaaab aaaabaaaaaaaaab'''.split()
    assert len(P)==20 and all(w.endswith('b') for w in P)
    for M in [1,2,3,4,6,12]:
        B={'a'*(M*i+d)+'b'+'a'*(M*j) for i,j in pairs for d in range(M)}
        Q={''.join('a'*M if c=='a' else 'b'+'a'*(M-1) for c in p[:-1])+'a'*d+'b' for p in P for d in range(M)}
        assert len(B)==16*M and len(Q)==20*M and max(map(len,B))==max(map(len,Q))==15*M
        sp(B);assert prefix_free(Q) and all('b' in p for p in Q)
        assert weight_profile(B)==weight_profile(Q)
    assert Fraction(9**16,2**30*5**9)<1
    assert Fraction(2**25,3**16)<1
    assert Fraction(512,2500)<Fraction(1,2)
    print('Shor amplification M=1,2,3,4,6,12 and exact long-tail constants PASS')

def main():
    cert_ud(); assert K==10 and all('b' in w for w in C)
    assert sum(Fraction(1,2**len(w)) for w in C)==Fraction(961,1024)
    ok,tr=refinement(D); assert not ok and len(tr)==10
    assert tr[7][2][3]==1 and tr[9][2][-1]==4
    for w in C:
        d=[r[:] for r in D];d[len(w)][w.count('b')]-=1
        assert refinement(d)[0]
    e=[r[:] for r in D];e[8][3]-=2;e[8][2]+=1
    ok,t=refinement(e,True);assert ok
    assert [row[1] for row in t]==e[1:] and check_profile([[]]+[row[1] for row in t])==33
    assert W==[1,0,0,12,40,46,72,248,88,64]
    assert sum(w.bit_count() for w in W)==20
    assert check_profile(X)==21 and W[4]&2**5
    h=[least_coarsening(d,x) for d,x in zip(D[1:],X[1:])]
    assert len(C)-sum(map(sum,h))==13 and check_profile(X)-sum(map(sum,h))==0
    print('UD closure',len(R),'words',len(C),'max depth',K)
    print('no-merging fails at depth 10; unmatched unit coins',tr[-1][2][-1])
    print('deletion-minimal; one merge gives 33 short leaves and literal marker')
    print('weighted profile',W,'joint optimum',check_profile(X)+1)
    shor_check()

if __name__=='__main__':main()
