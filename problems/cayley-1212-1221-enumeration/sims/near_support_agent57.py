#!/usr/bin/env python3
"""Independent exact support automaton/algebra and bounded-defect projection tests."""
from collections import defaultdict, Counter
from fractions import Fraction
from itertools import product
import argparse
from near_pole_agent57 import intervals, signature_stats, step

# A state is (prefix residue, tuple of feasible (truncated left count, left larger)).
START=(0,((0,0),))
def allowed(l,p,r,L,R):
    return (l+p+r==0 or p>=3 or (p==2 and l+r>0) or (p==1 and l*r>0)
            or (l>=2 and L) or (r>=2 and R))
def transition(state,p,b):
    z,F=state; new=set()
    for x in range((-z-p)%3,b+1,3):
        for R in (0,1):
            if any(allowed(l,p,min(2,x),L,R) for l,L in F):
                new.add((min(2,b-x),1-R))
    return ((z+p+b)%3,tuple(sorted(new))) if new else None

def terminal(state,p):
    z,F=state
    return (z+p)%3==0 and any(allowed(l,p,0,L,0) for l,L in F)

def series_automaton(N=110):
    states=[START]; seen={START}
    for state in states:
        for p,b in product(range(6),range(9)):
            y=transition(state,p,b)
            if y is not None and y not in seen:seen.add(y);states.append(y)
    assert len(states)==12
    # Verify periodic representative reductions with independent direct split enumeration.
    for state in states:
        for p,b in product(range(12),range(15)):
            pp=p if p<3 else 3+(p-3)%3
            bb=b if b<6 else 6+(b-6)%3
            assert transition(state,p,b)==transition(state,pp,bb)
            assert terminal(state,p)==terminal(state,pp)
    index={s:i for i,s in enumerate(states)};T=defaultdict(Counter);E=defaultdict(Counter)
    for i,state in enumerate(states):
        z,_=state
        for p,b in product(range(6),range(9)):
            y=transition(state,p,b)
            if y is None:continue
            exp=1+(z+p+b)//3; tails=int(p>=3)+int(b>=6)
            for k in range(exp,N+1):
                a=0 if tails==0 and k>exp else (k-exp+1 if tails==2 else 1)
                T[i,index[y]][k]+=a
        for p in range(6):
            if terminal(state,p):
                exp=1+(z+p)//3
                for k in range(exp,N+1 if p>=3 else exp+1):E[i][k]+=1
    V=[[0]*(N+1) for _ in states]
    for k in range(N+1):
        for i in range(len(states)):
            V[i][k]=E[i][k]+sum(a*V[j][k-h] for (ii,j),pol in T.items() if ii==i for h,a in pol.items() if h<=k)
    C=V[0];F=[1]+[0]*N
    for k in range(1,N+1):F[k]=sum(C[h]*F[k-h] for h in range(1,k+1))
    # Multiply all equations by (1-u)^2: 12-by-12 polynomial matrix
    # degree <=8, RHS degree <=5. det <=96 and C numerator <=93.
    # F numerator/denom <=96, so cross product degree <=103;
    # exact coefficient identity through 110 proves the rational function.
    num=[1,-4,-3,3,11,0,14,-4];den=[1,-5,-1,5,11,-5,14,-17]
    assert all(sum(den[h]*F[k-h] for h in range(min(k,len(den)-1)+1))==(num[k] if k<len(num) else 0) for k in range(N+1))
    rad=Fraction(1,4);assert sum(abs(a)*rad**j for j,a in enumerate(den) if j>=2)<rad
    ev=lambda x:sum(a*x**j for j,a in enumerate(den))
    assert ev(Fraction(2037,10000))>0>ev(Fraction(2038,10000))
    return F

def recognize(sig):
    """Direct chain parse; no weighted automaton or word enumeration."""
    o,c,g=intervals(sig);r=len(o)
    if not r:return not sig
    if signature_stats(sig)[1]:return False
    priv=[0]*r;over=[0]*(r-1)
    for i,ch in enumerate(sig):
        if ch!='o':continue
        z=g[i]
        if not z:return False
        a=(z&-z).bit_length()-1
        if z==1<<a:priv[a]+=1
        elif z==3<<a and a<r-1:over[a]+=1
        else:return False
    state=START
    for a in range(r):
        overlap=(a<r-1 and o[a+1]<c[a])
        if overlap:
            state=transition(state,priv[a],over[a])
            if state is None:return False
        else:
            if not terminal(state,priv[a]):return False
            state=START
    return True

def word_data(w,k):
    P=[[] for _ in range(k)]
    for i,a in enumerate(w):P[a].append(i)
    f=[p[0] for p in P];l=[p[-1] for p in P]
    roots=sorted((a for a in range(k) if f[a]<l[a] and not any(f[b]<f[a]<l[a]<l[b] for b in range(k))),key=lambda a:f[a])
    s=sum(len(p)==1 for p in P);sig=['o']*len(w)
    for a in roots:sig[f[a]]='+';sig[l[a]]='-'
    return P,f,l,roots,s,''.join(sig)

def project(w,k,d):
    P,f,l,roots,s,sig=word_data(w,k);r=len(roots)
    owner={};assigned={}
    for a in range(k):
        for h in P[a][1:-1]:
            choices=[b for b in range(a) if f[b]<h<l[b]]
            assert choices
            b=max(choices,key=lambda b:l[b]);assert b not in assigned
            assigned[b]=(a,h)
    D=k-s-r-len(assigned);assert D>=0
    bad={i for i in range(1,r-1) if f[roots[i+1]]<l[roots[i-1]]}
    assert len(bad)==signature_stats(sig)[1]
    if s>d//2 or len(bad)+2*D>2*d:return False
    special={roots[i] for j in bad for i in range(max(0,j-1),min(r,j+2))}
    host={a:a for a in roots}
    for a in range(k):
        if f[a]==l[a] or a in assigned or a in host:continue
        h=next(b for b in roots if f[b]<f[a]<l[a]<l[b]);host[a]=h;special.add(h)
    def root(a):
        while a in assigned:a=assigned[a][0]
        return host[a]
    for a,(b,h) in assigned.items():
        R=root(a)
        for pos in (f[a],h,l[a]):assert pos not in owner;owner[pos]=R
    for a in host:
        if a not in roots:
            for pos in (f[a],l[a]):assert pos not in owner;owner[pos]=host[a]
    # Every remaining o is exactly a singleton. Ordinary projections are disjoint
    # in positional order and match the exact good-signature language.
    assert sum(1 for i,c in enumerate(sig) if c=='o' and i not in owner)==s
    stretches=[];run=[]
    for R in roots:
        if R in special:
            if run:stretches.append(run);run=[]
        else:run.append(R)
    if run:stretches.append(run)
    projected=[];kept=set()
    for run in stretches:
        Q=set(run);pos=sorted([f[a] for a in run]+[l[a] for a in run]+[i for i,a in owner.items() if a in Q]);p=''.join(sig[i] for i in pos)
        assert recognize(p),(w,sig,run,p)
        assert (len(p)+len(run))%3==0
        projected.append(p);kept.update(pos)
    assert ''.join(projected)==''.join(sig[i] for i in sorted(kept))
    assert len(special)<=3*len(bad)+D
    # All deleted special-owned o's lie in special spans. Number of maximal
    # endpoint regions intersecting those spans has the proved O_d(1) bound.
    endpoints=sorted([f[a] for a in roots]+[l[a] for a in roots])
    regions=sum(any(f[a]<=i<j<=l[a] for a in special) for i,j in zip(endpoints,endpoints[1:]))
    assert regions<=len(special)*(2*len(bad)+3)
    assert all(f[a]<i<l[a] for i,a in owner.items() if a in special)
    return True

def event_step(words,k,d):
    for w in words:
        if not w:
            for v in [(0,),(0,0)]:
                if project(v,1,d):yield v
            continue
        P,f,l,roots,s,sig=word_data(w,k-1);L=len(w)
        if s<d//2:
            for i in range(L+1):
                v=w[:i]+(k-1,)+w[i:]
                if project(v,k,d):yield v
        masks=[sum(1<<a for a in roots if f[a]<h<=l[a]) for h in range(L+1)]
        D=3*(k-1)-2*s-len(roots)-L
        for i in range(L+1):
            for j in range(i,L+1):
                if masks[i]&masks[j]:continue
                T=sum(1<<a for a in roots if i<=f[a] and l[a]<j)
                elig=[h for h in range(i+1,j) if masks[h] and not masks[h]&~T]
                def extend(start,selected,used):
                    if len(selected)>=T.bit_count()-(d-D):
                        v=[];Q=set(selected)
                        for h in range(L+1):
                            if h==i or h==j or h in Q:v.extend([k-1]*(2 if i==j==h else 1))
                            if h<L:v.append(w[h])
                        v=tuple(v)
                        if project(v,k,d):yield v
                    for t in range(start,len(elig)):
                        h=elig[t]
                        if not masks[h]&used:yield from extend(t+1,selected+[h],used|masks[h])
                yield from extend(0,[],0)

def main():
    p=argparse.ArgumentParser();p.add_argument('--k',type=int,default=5);p.add_argument('--defect',type=int,default=2);a=p.parse_args()
    F=series_automaton();print('12-state exact rational algebra PASS',F[:14],flush=True)
    words=[()];states={('',0):1}
    for k in range(1,a.k+1):
        words=list(event_step(words,k,a.defect));states=step(states,k,a.defect)
        counts=Counter((word_data(w,k)[-1],word_data(w,k)[-2]) for w in words)
        assert counts==states,(k,len(counts),len(states))
        good={sig for (sig,s) in states if s==0 and len(sig)==3*k-signature_stats(sig)[0] and signature_stats(sig)[1]==0}
        assert len(good)==F[k] and all(recognize(sig) for sig in good)
        print('projection PASS',k,'d',a.defect,'words',len(words),'states',len(states),'good',len(good),flush=True)
if __name__=='__main__':main()
