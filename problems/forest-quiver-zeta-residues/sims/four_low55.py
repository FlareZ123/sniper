#!/usr/bin/env python3
"""Exact low-support (maximum prefix {60}) A181 transfer closure."""
from four_high55 import *
from itertools import combinations

def low_coeff(w):
    cv=coeff((121,*w),0);co=[sum_units([cv[i],mul_t(cv[i+8],121,(60,))]) for i in range(8)]
    a,b,c=w
    assert [v for v,u,n in co]==[-4354,-4414+c,-4414+b,-3628,-4414+a,-4354+a+c,-4354+a+b,-3144]
    return co

def low_affine(cv,w,known,unknown):
    es=[[],[]]
    for i,bits in enumerate(product(range(2),repeat=3)):
        e=cv[i]
        for k,S in known.items():
            if bits[k]:e=mul_t(e,w[k],S)
        es[bits[unknown]].append(e)
    return [sum_units(e) for e in es]

def low_real_possible(eff,w,known,unknown,kclasses):
    vv=[exact_t(w[j],known[j]) if j in known else None for j in range(3)]
    for k in kclasses:
        vv[unknown]=IK[w[unknown],k]
        if valid_interval(eff,vv):return True
    return False

def close_affine(cv,eff,w,known,unknown,classes,fixedL,counts,res):
    if fixedL is not None:
        classes={k for k in classes if PK[w[unknown],k][0]<=fixedL-w[unknown]<=PK[w[unknown],k][1]}
        if not classes:counts['mass_class_prune']+=1;return
    if not low_real_possible(eff,w,known,unknown,classes):counts['known_real_prune']+=1;return
    counts['affine_candidates']+=1
    Av,Bv=low_affine(cv,w,known,unknown)
    if Av[1] is None or Bv[1] is None:
        if fixedL is not None:
            if (Av[1] is not None and Av[0]<Bv[0]-fixedL) or (Bv[1] is not None and Bv[0]-fixedL<Av[0]):
                counts['truncated_val_prune']+=1;return
        else:
            lmin=min(PK[w[unknown],k][0]+w[unknown] for k in classes)
            lmax=max(PK[w[unknown],k][1]+w[unknown] for k in classes)
            if (Av[1] is not None and Av[0]<Bv[0]-lmax) or (Bv[1] is not None and Bv[0]-lmin<Av[0]):
                counts['truncated_val_prune']+=1;return
        res.append(('zero_precision',w,known,unknown,sorted(classes),fixedL,Av[0],Bv[0],Av[1] is None,Bv[1] is None));return
    L=Bv[0]-Av[0]
    if fixedL is not None and L!=fixedL:counts['fixed_mass_prune']+=1;return
    classes={k for k in classes if PK[w[unknown],k][0]<=L-w[unknown]<=PK[w[unknown],k][1]}
    if not classes:counts['decoded_mass_class_prune']+=1;return
    need=w[unknown]+A
    if min(Av[2],Bv[2])<need:
        res.append(('precision',w,known,unknown,sorted(classes),L,Av[2],Bv[2]));return
    u=quotient_bits(binom_mul(Av[1],A,need),Bv[1],need)
    S=decode(u,w[unknown],L,need)
    if S is None:counts['decode_prune']+=1;return
    if tclass(S) not in classes:counts['decoded_class_prune']+=1;return
    sets=[S if k==unknown else known[k] for k in range(3)]
    if not valid_interval(eff,[exact_t(w[j],sets[j]) for j in range(3)]):counts['decoded_real_prune']+=1;return
    es=[]
    for i,bits in enumerate(product(range(2),repeat=3)):
        e=cv[i]
        for j,S in enumerate(sets):
            if bits[j]:e=mul_t(e,w[j],S)
        es.append(e)
    V=sum_units(es)
    if V[1] is not None:counts['decoded_val_prune']+=1;return
    res.append(('decoded',w,sets,V[0]))

def run(lo=1,hi=119):
    st=time.time();counts=Counter();res=[]
    for a in range(lo,hi+1):
      for b in range(1,121-a):
        c=121-a-b
        if b>c:continue
        w=(a,b,c);counts['weights']+=1
        cv=low_coeff(w);cs=real_coeff((121,*w),0);kk=list(boxes(0,w,cs,'low'));counts['boxes']+=len(kk)
        if not kk:continue
        eff=[add(x,mul(LOWX,y)) for x,y in zip(cs[:8],cs[8:])]
        kinds=defaultdict(set)
        for ka,kb,kc in kk:
            # At all retained boxes min(p_b,p_c) < min(605+a+p_a,1089).
            assert min(PK[b,kb][1],PK[c,kc][1])<min(605+a+PK[a,ka][0],1089),(w,ka,kb,kc)
            if max(PK[b,kb][0],PK[c,kc][0])>min(PK[b,kb][1],PK[c,kc][1]):counts['trop_prune']+=1;continue
            if kb==kc==1:kinds['singles'].add(ka)
            elif kb==kc==2:kinds['pair2'].add(ka)
            elif ka==1 and kb==3:kinds['b3'].add(kc)
            else:raise AssertionError((w,ka,kb,kc))
        for kind,classes in kinds.items():
            if kind=='singles':
                close_affine(cv,eff,w,{1:(121,),2:(121,)},0,classes,None,counts,res)
            elif kind=='pair2':
                for s in ALLOWED[b]:
                    if s==121:continue
                    t=b+s-c
                    if t not in ALLOWED[c] or t==121:continue
                    close_affine(cv,eff,w,{1:tuple(sorted((121,s))),2:tuple(sorted((121,t)))},0,classes,None,counts,res)
            else:
                for s,t in combinations([s for s in ALLOWED[b] if s!=121],2):
                    p=121+2*b+s+t
                    close_affine(cv,eff,w,{0:(121,),1:tuple(sorted((121,s,t)))},2,classes,p+c,counts,res)
      if a%10==0:print('a',a,'seconds',round(time.time()-st,1),dict(counts),'res',len(res),flush=True)
    print('FINAL',dict(counts),'res',len(res),'seconds',round(time.time()-st,1),flush=True)
    print('SAMPLE',res[:20],flush=True)
    assert not res
    if (lo,hi)==(1,119):
        assert counts['weights']==3600 and counts['boxes']==3954
        assert counts['trop_prune']==3795 and counts['affine_candidates']==37550
        assert counts['decode_prune']==37485 and counts['decoded_mass_class_prune']==65
if __name__=='__main__':run(*(list(map(int,sys.argv[1:])) or [1,119]))
