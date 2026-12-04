#!/usr/bin/env python3
"""Integer slack and zero-slack-cone exclusion at order 42 (Issue #587)."""
from collections import defaultdict
from itertools import combinations_with_replacement, product
from golden_clique_attach_agent20 import K3, relaxed, exact_atoms, dot

RAYS={12:((2393154,-308223,-959523,237054),2870720,83144730),
      13:((9553878,2375190,-3879603,-906114),14984785,419279640),
      14:((25683411,22079751,-10132893,-9271650),76536925,2109631200)}

def reach(bits,s,B,mask):
    while s<=B:
        bits=(bits|(bits<<s))&mask
        s*=2
    return bits

def slack_test(r):
    w,T,Y0=RAYS[r]
    Y,A=exact_atoms(r)
    assert dot(w,Y)==Y0
    m=42-r; B=m*T-Y0; assert B>0
    D=defaultdict(list); tight=[]
    for c,v in sorted(A):
        s=dot(w,v)+T*c
        assert s>=0
        if s==0:tight.append(v+(c,))
        if 0<s<=B:D[s].append(v+(c,))
    weights=sorted(D,reverse=True)
    mask=(1<<(B+1))-1;bits=1
    for s in reversed(weights):bits=reach(bits,s,B,mask)
    if not (bits>>B)&1:
        print(r,'unreachable slack',B,'weights',len(weights),'atoms',len(A));return
    assert r==13
    suffix=[None]*(len(weights)+1);suffix[-1]=1
    for i in range(len(weights)-1,-1,-1):suffix[i]=reach(suffix[i+1],weights[i],B,mask)
    profiles=[]
    def rec(i,b,c,parts):
        if b==0:profiles.append(parts);return
        if i==len(weights):return
        s=weights[i]
        for k in range(min(c,b//s)+1):
            z=b-k*s
            if (suffix[i+1]>>z)&1:rec(i+1,z,c-k,parts+((s,k),) if k else parts)
    rec(0,B,m,())
    Z=[(-59,-2215,-123,-5852,3),(234,103,589,265,3),(-12,0,-21,13,3),(3,1,8,0,0)]
    assert set(tight)==set(Z[:2])|{tuple(Z[2][j]+i*Z[3][j] for j in range(5)) for i in range(4)}
    L=14984785
    N=[[-2510,-10110,2205,1245],[105869,-194455,-15394,72858],[-3287985,-587165,1306390,227935],[-16464157,12620000,6469657,-4746699]]
    assert all(dot(N[i],Z[j][:4])==L*(i==j) for i in range(4) for j in range(4))
    target=tuple(-i for i in Y)+(m,)
    num=integral=nonneg=good=0
    for sol in profiles:
        choices=[]
        for s,k in sol:
            choices.append(set(tuple(sum(u[j] for u in C) for j in range(5))
                               for C in combinations_with_replacement(D[s],k)))
        for us in product(*choices):
            num+=1
            R=tuple(target[j]-sum(u[j] for u in us) for j in range(5))
            z=[dot(row,R[:4]) for row in N]
            if any(v%L for v in z):continue
            integral+=1;z=[v//L for v in z]
            if any(sum(Z[i][j]*z[i] for i in range(4))!=R[j] for j in range(5)):continue
            if min(z)<0:continue
            nonneg+=1
            if z[3]>3*z[2]:continue
            good+=1
    assert good==0,(r,good)
    print(r,'budget',B,'weights',len(weights),'profiles',len(profiles),'residual checks',num,
          'integral',integral,'nonnegative',nonneg,'feasible',good)

def main():
    for r,L in K3.items():relaxed(r,3,42-r,(10**6,)+L)
    relaxed(42,3,27,(10**6,-707246,-2249992,1706159))
    for r in RAYS:slack_test(r)
    print('PASS order 42')
if __name__=='__main__':main()
