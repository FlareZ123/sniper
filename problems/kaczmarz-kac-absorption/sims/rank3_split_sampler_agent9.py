#!/usr/bin/env python3
"""Rank-three first-orthogonal-split sampler with exact rational planar continuation.
Uses one shared probable prime; see the proof for its joint coupling error.
Seeded mode is diagnostic; OS-random mode assumes independent uniform draws.
"""
import argparse
from collections import Counter
from fractions import Fraction
from itertools import combinations
from random import Random, SystemRandom
import json
from functools import lru_cache
from generic_kaczmarz_agent9 import dot, classify, compress, cross, terminal_parts, random_prime

@lru_cache(None)
def label_terminal(h):
    """P_k,d(terminal winning label and |d_T| = e) for all e, exact."""
    states=[(k,d) for k in range(1,h) for d in range(-k,k+1,2)]
    idx={s:i for i,s in enumerate(states)}
    ends=list(range(h%2,h+1,2))
    n=len(states); q=len(ends)
    mat=[[Fraction(0) for _ in range(n+q)] for _ in range(n)]
    for i,(k,d) in enumerate(states):
        mat[i][i]=Fraction(1)
        for dk in (-1,1):
            for dd in (-1,1):
                p=Fraction(k-dd*d,4*k)
                if not p: continue
                z=(k+dk,d+dd)
                if z[0]==0: continue
                if z[0]==h: mat[i][n+ends.index(abs(z[1]))]+=p
                else: mat[i][idx[z]]-=p
    for i in range(n):
        j=next(j for j in range(i,n) if mat[j][i]);mat[i],mat[j]=mat[j],mat[i]
        a=mat[i][i];mat[i]=[x/a for x in mat[i]]
        for j in range(n):
            if i==j: continue
            a=mat[j][i]
            if a:mat[j]=[x-a*y for x,y in zip(mat[j],mat[i])]
    result={}
    for i,(k,d) in enumerate(states): result[k,d]={e:p for e,p in zip(ends,mat[i][n:]) if p}
    for d in range(-h,h+1,2): result[h,d]={abs(d):Fraction(1)}
    assert all(sum(probs.values())==Fraction(k,h) for (k,d),probs in result.items())
    return result

def plane_law(labels):
    """labels: iterable of unordered pairs of counts of the orthogonal types."""
    h=sum(x+y for x,y in labels)
    l=label_terminal(h)
    out={}
    for x,y in labels:
        for e,p in l[x+y,x-y].items():
            part=((h+e)//2,(h-e)//2)
            out[part]=out.get(part,Fraction(0))+p
    assert sum(out.values())==1
    return out

def probable_prime(n, rounds, rng):
    # Any odd composite passes a random strong test with probability <=1/4.
    for p in (2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        if n%p==0: return n==p
    d,s=n-1,0
    while d%2==0:d//=2;s+=1
    for _ in range(rounds):
        a=rng.randrange(1,n)
        x=pow(a,d,n)
        if x==1 or x==n-1:continue
        for _ in range(s-1):
            x=x*x%n
            if x==n-1:break
        else:return False
    return True

def prime_range(bits):
    if bits<16:raise ValueError('bits >=16')
    # P0=2**(bits-ceil(log2(bits))-2). Central-binomial proof in note.
    low=2**(bits-(bits-1).bit_length()-2)
    high=2**bits
    count=high//bits-2-low
    assert count>0
    return low,high,count

def random_big_prime(bits,rounds,rng):
    low,high,count=prime_range(bits)
    attempts=0
    while True:
        p=2*rng.randrange(low//2,high//2)+1
        attempts+=1
        if probable_prime(p,rounds,rng):return p,attempts

def shared_error(r,budget,bits,rounds,trials):
    low,high,count=prime_range(bits)
    error=Fraction(budget,low)+Fraction(budget*(2*r-1).bit_length(),count*(low.bit_length()-1))
    # Per-candidate true-prime probability >=2 count/(high-low),
    # while composite acceptance probability <=4**(-rounds).
    mr=Fraction(high-low,2*count*4**rounds)
    return min(Fraction(1),trials*error+mr),mr,error

def orthogonal_components(m,status):
    pending=set(range(m)); out=[]
    while pending:
        todo=[min(pending)]; pending.remove(todo[0]); comp=[]
        while todo:
            i=todo.pop(); comp.append(i)
            nxt=[j for j in pending if status[min(i,j),max(i,j)]!=1]
            for j in nxt: pending.remove(j)
            todo.extend(nxt)
        out.append(comp)
    return out

def plane_labels(comp,status):
    pending=set(comp);out=[]
    while pending:
        i=min(pending)
        x=[i]+[j for j in pending-{i} if status[min(i,j),max(i,j)]==0]
        y=[j for j in pending-{i} if status[min(i,j),max(i,j)]==1]
        for j in x+y:pending.remove(j)
        out.append((len(x),len(y)))
    return tuple(sorted(tuple(sorted(pair,reverse=True)) for pair in out))

def split_law(m,status):
    comps=orthogonal_components(m,status)
    if len(comps)==1:return None,None
    if len(comps)==3:
        if any(any(status[min(i,j),max(i,j)]!=0 for i,j in combinations(c,2)) for c in comps): return None,None
        p=tuple(sorted(map(len,comps),reverse=True))
        return {p:Fraction(1)}, ('three',p)
    if len(comps)!=2:return None,None
    axes=[c for c in comps if all(status[min(i,j),max(i,j)]==0 for i,j in combinations(c,2))]
    if len(axes)!=1:return None,None
    a=axes[0];b=next(c for c in comps if c is not a)
    labels=plane_labels(b,status)
    if len(labels)<2:return None,None
    law={}
    for p,w in plane_law(labels).items():
        q=tuple(sorted((len(a),*p),reverse=True));law[q]=law.get(q,Fraction(0))+w
    return law,(len(a),labels)

def trial(m,r,budget,rng,p=None):
    pairs=list(combinations(range(m),2))
    cost=r+m+4*len(pairs)
    if cost > budget:
        return None,0,cost,None
    if p is None:p=random_prime(rng)
    a=[[rng.randrange(p) for _ in range(r)] for _ in range(m)]
    if any(not any(x) for x in a):
        return None,0,cost,None
    d=[1]*m
    status={(i,j):classify(a[i],a[j],p) for i,j in pairs}
    compress(m,a,d,status)
    active_steps=0
    def get(i,j):
        return 0 if i==j else status[min(i,j),max(i,j)]
    def set_pair(i,j,v):
        status[min(i,j),max(i,j)]=v
    while True:
        if r==3:
            law,signature=split_law(m,status)
            if law is not None:
                return law,active_steps,cost,signature
        active=[(i,j) for i,j in pairs if status[i,j]==2]
        if not active:
            parts=terminal_parts(m,status)
            if len(parts)!=r:
                return None,active_steps,cost,None
            return {parts:Fraction(1)},active_steps,cost,("terminal",parts)
        i,j=active[rng.randrange(len(active))]
        if rng.randrange(2):
            i,j=j,i
        newd=d[j]+2*d[i]
        mode,k,l='projection',None,None
        if r==3:
            common=[k for k in range(m) if get(i,k)==get(j,k)==1]
            copies=[l for k in common for l in range(m) if get(i,l)==get(k,l)==1]
            if copies:
                mode='copy';l=min(copies,key=lambda l:(d[l],l));newd=d[l]
            elif common:
                k=min(common,key=lambda k:(d[k],k))
                if d[i]+d[k] < newd:
                    mode='cross';newd=d[i]+d[k]
        if mode=='copy':
            # Cached relations determine the new line exactly.
            if cost+1>budget:
                return None,active_steps,cost,None
            cost+=1
            new_status=[(k,get(l,k)) for k in range(m) if k!=j]
            a[j],d[j]=a[l],d[l]
            for k,v in new_status:set_pair(j,k,v)
        else:
            # One nonzero-coordinate witness, two tests per incident pair.
            increment=newd+2*sum(newd+d[k] for k in range(m) if k!=j)
            if cost+increment>budget:
                return None,active_steps,cost,None
            cost+=increment
            x,y=a[i],a[j]
            if mode=='cross':
                z=cross(x,a[k],p)
            else:
                q,c=dot(x,x,p),dot(x,y,p)
                z=[(q*v-c*u)%p for u,v in zip(x,y)]
            if not any(z):
                return None,active_steps,cost,None
            a[j]=z
            d[j]=newd
            for k in range(m):
                if k!=j:
                    set_pair(k,j,classify(a[min(k,j)],a[max(k,j)],p))
        compress(m,a,d,status)
        active_steps+=1

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--m',type=int,default=5)
    ap.add_argument('--rank',type=int,default=3)
    ap.add_argument('--budget',type=int,default=2**48)
    ap.add_argument('--trials',type=int,default=10000)
    ap.add_argument('--bits',type=int,default=512)
    ap.add_argument('--mr-rounds',type=int,default=32)
    ap.add_argument('--seed',type=int,default=None)
    args=ap.parse_args()
    if args.rank != 3 or args.m<3 or args.trials<1 or args.budget<1 or args.mr_rounds<1 or args.bits<16:
        ap.error('require rank=3, m>=3, bits>=16, positive rounds/trials/budget')
    rng=SystemRandom() if args.seed is None else Random(args.seed)
    p,attempts=random_big_prime(args.bits,args.mr_rounds,rng)
    counts=Counter(); steps=Counter(); signatures=Counter(); total_cost=0; complete=0
    for _ in range(args.trials):
        try:
            law,k,c,signature=trial(args.m,args.rank,args.budget,rng,p)
        except (AssertionError, ValueError, ZeroDivisionError, KeyError, IndexError, StopIteration):
            # Impossible for the real path; count malformed modular status as unresolved.
            law,k,c,signature=None,0,0,None
        if law is None: counts['undecided']+=1
        else:
            complete+=1
            signatures[str(signature)]+=1
            for parts,w in law.items():counts[','.join(map(str,parts))]+=w
        steps['undecided' if law is None else 'completed']+=k
        total_cost+=c
    err,mr,per_trial=shared_error(args.rank,args.budget,args.bits,args.mr_rounds,args.trials)
    print(json.dumps({'m':args.m,'rank':args.rank,'budget':args.budget,'trials':args.trials,'seed':args.seed,'rng':'SystemRandom' if args.seed is None else 'Random(seed)','weighted_counts':{k:str(v) for k,v in sorted(counts.items())},'completed':complete,'split_signatures':dict(signatures),'total_active_steps':dict(steps),'total_cost':total_cost,'shared_prime':str(p),'prime_attempts':attempts,'mr_rounds':args.mr_rounds,'bits':args.bits,'mr_error':float(mr),'per_trial_field_error':float(per_trial),'joint_coupling_bound_fraction':str(err),'coupling_bound':float(err)},sort_keys=True))

if __name__=='__main__':
    main()
