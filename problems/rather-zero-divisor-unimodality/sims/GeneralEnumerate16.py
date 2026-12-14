#!/usr/bin/env python3
"""Enumerate all prime assignments and exact residual LC certificates.
The profile plan comes from GeneralLowHalf16.py. Run one or more w values
with --plan or from a freshly generated local plan; all records are checked.
"""
from collections import Counter
from functools import cache
from math import prod
from bisect import bisect_right
from ast import literal_eval
from itertools import chain
from GeneralLowHalf16 import plan,P,lower,params,coarse,shapes,iroot,prime_sieve,early_analytic,tail,lex_bounds
from EightFactors99 import moments, gate, early, check
from MaximalInterval16 import certify
from HighHalf99 import data
import sys

@cache
def minpartial(e):
    if e[0]>=2:return prod(p**x for p,x in zip(P,e))//4
    return prod(P[2:len(e)])

def maxprime(e,lim):
    ans=0
    for b in set(e):
        rem=list(e);rem.remove(b)
        ans=max(ans,iroot((lim-1)//minpartial(tuple(rem)),b))
    return ans

@cache
def primes_to(n):return tuple(prime_sieve(n)) if n>=2 else ()

def assignments(e,lim,count_only=False):
    pmax=maxprime(e,lim);P1=primes_to(pmax);w=len(e);O=sum(e)
    if len(P1)<w:return
    def go(rem,idx,pre,bound,ps,es):
        # rem is sorted nonincreasingly. Choose exponents and primes together;
        # rearrangement on the next smallest primes is a necessary lower bound.
        if len(rem)==1:
            b=rem[0];j=bisect_right(P1,iroot((bound-1)//pre,b),idx)
            if count_only:
                if j>idx:yield j-idx
            else:
                for q in P1[idx:j]:yield pre*q**b,ps+(q,),es+(b,)
            return
        for b in sorted(set(rem)):
            rest=list(rem);rest.remove(b);rest=tuple(rest)
            for i in range(idx,len(P1)-len(rest)):
                q=P1[i];pp=pre*q**b
                if pp*prod(P1[i+1+j]**x for j,x in enumerate(rest))>=bound:break
                yield from go(rest,i+1,pp,bound,ps+(q,),es+(b,))
    for i,p in enumerate(P1[:len(P1)-w+1]):
        if p**(O-2)>=lim:break
        bound=lim*p*p
        for a in sorted(set(e)):
            rest=list(e);rest.remove(a);rest=tuple(rest);pre=p**a
            if pre*prod(P1[i+1+j]**x for j,x in enumerate(rest))>=bound:continue
            yield from go(rest,i+1,pre,bound,(p,),(a,))

def run(w,plans,count_only=False):
    ct=Counter();seen=set();maxn=maxlit=maxrows=worst=pmax=0;byO=Counter()
    for e,params_ in plans:
        lim,K,C,t,a,r,B,v=params_;pmax=max(pmax,maxprime(e,lim));local=Counter()
        if count_only:
            local['tuples']=sum(assignments(e,lim,True));byO[sum(e)]+=local['tuples'];ct.update(local)
            print(w,e,lim,'tuples',local['tuples'],'pmax',maxprime(e,lim),flush=True);continue
        for n,p,ep in assignments(e,lim):
            assert n<lim*p[0]**2 and tuple(sorted(ep,reverse=True))==e
            # Profile partitions and multiset recursion give uniqueness; a set is
            # retained as an independent audit for the actual finite replay.
            assert n not in seen;seen.add(n);maxn=max(maxn,n)
            local['tuples']+=1;byO[sum(e)]+=1
            N,S1,S2=moments(p,ep);J=early(K,N,S1,S2)
            assert gate(J,N,S1,S2)
            if J==K-1:local['early']+=1;continue
            local['residual']+=1
            fac=tuple(zip(p,ep));pairs,c,D,_=data(n,fac)
            lo=J+1;hi=min(K-1,(D-1)//2)
            bad,count,L=certify(n,fac,D,pairs,c,max(6,lo),hi)
            bad+=list(range(lo,min(hi,5)+1))
            local['intervals']+=count;worst=max(worst,L)
            if bad:
                local['literal']+=1;local['inequalities']+=len(bad);maxlit=max(maxlit,n)
                rows,_=check(n,fac,bad);maxrows=max(maxrows,rows)
            else:local['interval_pass']+=1
        ct.update(local);print(w,e,'K',K,'C',C,'t',t,'a',a,'r',r,'B',B,'lex',v,dict(local),flush=True)
    print('TOTAL',w,dict(ct),'by Omega',sorted(byO.items()),'maxn',maxn,'maxliteral',maxlit,'maxrows',maxrows,'maxLscale',worst,'maxprime bound',pmax,'PASS',flush=True)

if __name__=='__main__':
    args=sys.argv[1:];count_only='--count' in args;args=[a for a in args if a!='--count'];fromplan='--plan' in args;args=[a for a in args if a!='--plan']
    for w in map(int,args):
        if fromplan:
            pp=[]
            for line in open('/tmp/lc16/general-plan.out'):
                if line.startswith(str(w)+' '):
                    _,s=line.split(' ',1);pos=s.index(') ')+1;e=literal_eval(s[:pos]);r=literal_eval(s[pos:].strip());pp.append((e,r))
            # This mode is for estimates during planning; final replay should
            # regenerate plan from scratch, not trust an external file.
            run(w,pp,count_only)
        else:run(w,plan(w),count_only)
