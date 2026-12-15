#!/usr/bin/env python3
"""Exact high-support A181 proof: two-region transfer, tropical + binary decoding."""
from four_envelope55 import *
from collections import Counter
from functools import lru_cache
# Exact 2-adic units: entries (valuation/lower bound, bits or None, precision).
def restrict(u,n):return u&((1<<n)-1)
def binom_mul(u,e,n):return restrict(u^(u<<e),n)
def binom_div(u,e,n):
    while e<n:u=binom_mul(u,e,n);e*=2
    return u

def mul_t(entry,w,S):
    v,u,n=entry;L=sum(w+s for s in S)
    if u is None:return v-L,None,0
    for s in S:u=binom_mul(u,w+s,n)
    return v-L,binom_div(u,A,n),n

def sum_units(es):
    v=min(x[0] for x in es)
    end=min(x[0]+x[2] for x in es)
    if end<=v:return v,None,0
    p=0
    for vv,u,n in es:
        if u is not None and vv<end:p^=u<<(vv-v)
    p=restrict(p,end-v)
    if p==0:return end,None,0
    k=(p&-p).bit_length()-1
    return v+k,p>>k,end-v-k

@lru_cache(maxsize=40000)
def exact_t(w,S):
    r=iprod([BASE[w],*[FACT[w][s] for s in S]])
    return neg(r) if len(S)%2 else r

def tclass(S):return len(S) if len(S)<=6 else 7 if len(S)%2 else 8

def affine_vunits(cv,w,known,unknown):
    es=[[],[],[],[]]
    for i,bits in enumerate(product(range(2),repeat=4)):
        j=2*bits[0]+bits[1+unknown]
        e=cv[i]
        for k,S in known.items():
            if bits[k+1]:e=mul_t(e,w[k],S)
        es[j].append(e)
    return [sum_units(e) for e in es]

def evaluate_vunits(cv,w,sets):
    es=[[],[]]
    for i,bits in enumerate(product(range(2),repeat=4)):
        e=cv[i]
        for k,S in enumerate(sets):
            if bits[k+1]:e=mul_t(e,w[k],S)
        es[bits[0]].append(e)
    return [sum_units(e) for e in es]

def quotient_bits(a,b,n):
    assert b&1
    a=restrict(a,n);b=restrict(b,n);q=0
    while a:
        z=a&-a;k=z.bit_length()-1
        q|=z;a^=restrict(b<<k,n)
    return q

def decode(u,w,L,n):
    assert n>=w+A and u&1
    ss=[]
    while u!=1:
        e=((u^1)&-(u^1)).bit_length()-1;s=e-w
        if s not in ALLOWED[w] or s in ss:return None
        ss.append(s)
        if sum(w+s for s in ss)>L:return None
        u=binom_div(u,e,n)
    if 121 not in ss or sum(w+s for s in ss)!=L:return None
    return tuple(ss)

def unit_formula(cv,w,n):
    for idx,wi in [(9,w[2]),(10,w[1]),(12,w[0])]:
        v,u,p=cv[idx];assert p>=n and binom_mul(u,121+wi,n)==1

def verify_coefficient_formulas(cv,w,case):
    a,b,c=w
    ex=[-4354,-4233+c,-4233+b,-3628,-4233+a,-4354+a+c,-4354+a+b,-3144,-4112,-4233+c,-4233+b,-3144+b+c,-4233+a,-3144+a+c,-3144+a+b,-1934]
    if case==1:ex[3]=-4354+b+c;ex[9]=-3628
    assert [v for v,u,n in cv]==ex
    assert all(ex[i+8]-ex[i]<=1210 for i in range(8))
    unit_formula(cv,w,301)

def real_possible(cs,w,known,unknown,kclasses):
    eff=[add(a,mul(XINT,b)) for a,b in zip(cs[:8],cs[8:])]
    vv=[exact_t(w[j],known[j]) if j in known else None for j in range(3)]
    for k in kclasses:
        vv[unknown]=IK[w[unknown],k]
        if valid_interval(eff,vv):return True
    return False

def check_coincident(w,cv,ks):
    # Monic top-degree contradiction (proof in manuscript).
    assert min(ks)==1
    if sorted(ks)[1]==2:
        short=ks.index(2)
        Emax=max(w[short]+s for s in ALLOWED[w[short]] if s!=121)
        assert Emax<=299 and Emax+1<=301
        return
    assert w==(119,1,1) and sorted(ks)==[1,3,3]
    assert 1269-361>361 and 968-361>361
    unit_formula(cv,w,362)

def run(lo=1,hi=119):
    st=time.time();counts=Counter();res=[]
    for a in range(lo,hi+1):
      for b in range(1,121-a):
        c=121-a-b;w=(a,b,c)
        for case in range(2):
          if case==0 and b>c or case==1 and a>b:continue
          cv=coeff((121,*w),case);verify_coefficient_formulas(cv,w,case)
          cs=real_coeff((121,*w),case);kk=list(boxes(case,w,cs,'high'));counts['weights',case]+=1
          if not kk:continue
          counts['boxes',case]+=len(kk)
          if case==0:
            for k in kk:check_coincident(w,cv,k);counts['coincident_closed']+=1
            continue
          kinds=defaultdict(set)
          for k in kk:
            ka,kb,kc=k
            if ka==kb==1:kinds['both'].add(kc)
            elif ka==1 and kb==2:kinds['a'].add(kc)
            elif kb==1 and ka==2:kinds['b'].add(kc)
            elif kc==1 and min(ka,kb)==2:
                if ka==kb==2:kinds['pair'].add(1)
                else:counts['pair_count_prune']+=1
            elif min(ka,kb)==1 and kc==2:counts['singleton_trop_prune']+=1
            else:raise AssertionError((w,k))
          for kind,classes in kinds.items():
            if kind=='pair':
                for s in ALLOWED[a]:
                    if s==121:continue
                    t=a+s-b
                    if t not in ALLOWED[b] or t==121:continue
                    S=[tuple(sorted((121,s))),tuple(sorted((121,t))),(121,)]
                    if not valid_interval([add(x,mul(XINT,y)) for x,y in zip(cs[:8],cs[8:])],[exact_t(w[j],S[j]) for j in range(3)]):continue
                    counts['pair_real_survivor']+=1
                    f0,f1=evaluate_vunits(cv,w,S)
                    if f1[1] is not None and f1[0]-f0[0]<1511:counts['pair_valuation_closed']+=1;continue
                    res.append(('pair',w,S,f0[0],f1[0],f0[1] is not None,f1[1] is not None))
                continue
            known={0:(121,),1:(121,)}
            if kind=='both':iterator=[None]
            else:long=1 if kind=='a' else 0;iterator=[s for s in ALLOWED[w[long]] if s!=121]
            for s in iterator:
                known={0:(121,),1:(121,)}
                if kind!='both':known[long]=tuple(sorted((121,s)))
                L=484 if kind=='both' else 726+w[long]+s
                p=L-c
                cl={k for k in classes if PK[c,k][0]<=p<=PK[c,k][1]}
                if not cl:counts['mass_class_prune']+=1;continue
                if not real_possible(cs,w,known,2,cl):counts['known_real_prune']+=1;continue
                counts['decode_candidates']+=1
                A0,B0,A1,B1=affine_vunits(cv,w,known,2)
                assert A1[1] is not None and B1[1] is not None and B1[0]-A1[0]==L,(w,kind,s,L,A1[:1],B1[:1])
                need=c+A
                gap=min(A0[0],B0[0]-L)+1511-A1[0]
                if min(gap,A1[2],B1[2])<need:
                    res.append(('precision',w,kind,s,L,gap,A1[2],B1[2]));continue
                u=quotient_bits(binom_mul(A1[1],A,need),B1[1],need)
                S=decode(u,c,L,need)
                if S is None:counts['decode_closed']+=1;continue
                if tclass(S) not in cl:counts['decoded_class_prune']+=1;continue
                sets=[known[0],known[1],S]
                if not valid_interval([add(x,mul(XINT,y)) for x,y in zip(cs[:8],cs[8:])],[exact_t(w[j],sets[j]) for j in range(3)]):counts['decoded_real_prune']+=1;continue
                f0,f1=evaluate_vunits(cv,w,sets)
                if f1[1] is not None and f1[0]-f0[0]<1511:counts['decoded_valuation_prune']+=1;continue
                res.append(('decoded',w,sets,f0[0],f1[0],f0[1] is not None,f1[1] is not None))
      if a%10==0:print('a',a,'seconds',round(time.time()-st,1),'counts',dict(counts),'res',len(res),flush=True)
    print('FINAL',dict(counts),'res',len(res),'seconds',round(time.time()-st,1),flush=True)
    print('SAMPLE',res[:20],flush=True)
    assert not res
    if (lo,hi)==(1,119):
        assert counts['weights',0]==counts['weights',1]==3600
        assert counts['boxes',0]==10094 and counts['boxes',1]==11033
        assert counts['decode_candidates']==counts['decode_closed']==749
        assert counts['pair_real_survivor']==counts['pair_valuation_closed']==2
if __name__=='__main__':run(*(list(map(int,sys.argv[1:])) or [1,119]))
