#!/usr/bin/env python3
"""Sharp saturation certificate through 100000: analytic arcs and flexible widths."""
from collections import Counter
from sharp_split67 import split_ok
from sharp_deficit67 import deficit_kind
from sharp_group_deficit67 import group_kind
from tight_word67 import kind as tight_word_kind
from tight_class67 import class_kind
from sharp_pair_rounding67 import widths,fwd_kind,reverse_ok
from sharp_full_rounding67 import full_kind,full_reverse_ok
from sharp_double_block67 import double_kind
from sharp_circulant67 import band1_kind
from sharp_schedule67 import specials,word_for

# Positive cyclic-word arcs for the residual budgets after width repair.
# Indices refer to the unchanged greedy sequence. No failure is an obstruction.
WORDS={
    14679:{82:'word_pair'},15810:{85:'word_pair'},18810:{101:'word_pair'},
    19230:{93:'word_pair'},20430:{99:'word_pair'},20454:{99:'word_pair'},
    24885:{109:'word_pair'},27573:{93:'word_pair'},31770:{25:'word_pair'},
    37050:{94:'word_pair',96:'word_pair'},38940:{98:'word_pair'},39655:{96:'word_pair'},
    43230:{122:'word_pair'},48774:{107:'word_pair'},48790:{151:'word_pair'},
    52710:{163:'word_pair'},52998:{85:'word_pair'},53295:{85:'word_pair'},
    55320:{117:'word_pair'},57486:{289:'word_pair'},61050:{125:'word_pair'},
    62790:{54:'word_reverse',172:'word_pair'},63665:{183:'word_pair'},
    65460:{126:'word_pair'},67509:{129:'word_pair'},67550:{176:'word_pair'},
    67860:{185:'word_pair'},69195:{202:'word_pair'},70356:{320:'word_pair'},
    70980:{193:'word_pair'},72825:{136:'word_pair'},77196:{95:'word_pair'},
    77610:{197:'word_pair'},78105:{138:'word_pair'},80835:{205:'word_pair'},
    85030:{205:'word_pair'},85215:{130:'word_pair',146:'word_pair',147:'word_pair'},
    85410:{216:'word_pair'},85638:{143:'word_pair'},86135:{205:'word_pair'},
    86547:{146:'word_pair'},86595:{149:'word_pair'},88830:{201:'word_pair'},
    93945:{150:'word_pair'},97170:{159:'word_pair'},98595:{216:'word_pair'},
}


def bridge_kind(s,w,t,u):
    q=4*s;m=2*s;d=q-1-t;D=q-1-u
    if w*d>m*m or t*D>m*m:return None
    if reverse_ok(s,w,t,D):return 'reverse',None
    if fwd_kind(s,w,d,D):return 'forward',None
    if double_kind(s,w,d,D):return 'double_block',None
    if band1_kind(s,w,d,D):return 'band1',None
    if full_kind(s,w,d,D):return 'full_forward',None
    if full_reverse_ok(s,w,t,D):return 'full_reverse',None
    sp=specials(s,w,t,u)
    if sp is not None:return sp
    if deficit_kind(s,w,d,D) is not None:return 'deficit',None
    if group_kind(s,w,d,D) is not None:return 'group',None
    if tight_word_kind(s,w,d,D) is not None:return 'tight_word',None
    if class_kind(s,w,d,D) is not None:return 'tight_class',None
    return None


def analytic_plan(s,W,extra=None):
    """Reachable template anchors along a fixed, possibly non-greedy sequence."""
    if extra is None:extra={}
    q=4*s;N=len(W)-1
    one=[w*(q-1-t)<=4*s*s and split_ok(s,w,q-1-t) for w,t in zip(W,W[1:])]
    prev=[None]*(N+1);prev[0]=(-1,'start',None)
    for i in range(N):
        if prev[i] is None:continue
        if one[i] and prev[i+1] is None:prev[i+1]=(i,'split',None)
        if i+2<=N and prev[i+2] is None and not (one[i] and one[i+1]):
            b=(extra[i],None) if i in extra else bridge_kind(s,*W[i:i+3])
            if b is not None:prev[i+2]=(i,*b)
    if prev[N] is None:return None
    steps=[];i=N
    while i:
        a=prev[i];steps.append(a);i=a[0]
    return W,steps[::-1]


def repair(s,W,off=4):
    """Positive certificate search only, retaining the optimal number of transitions."""
    m=2*s;q=2*m;N=len(W)-1
    M=[0]*(N+1);M[N]=m
    for i in range(N-1,-1,-1):M[i]=min(q-1,m*m//(q-1-M[i+1]))
    prev=[{} for _ in W];prev[0][0]=(-1,-1,None,'start',None)
    for i in range(N):
        for k in sorted(prev[i]):
            w=W[i]+k
            low=max(W[i+1],q-1-m*m//w);hi=min(W[i+1]+off,M[i+1],w-1)
            for t in range(low,hi+1):
                j=t-W[i+1]
                if j not in prev[i+1] and split_ok(s,w,q-1-t):
                    prev[i+1][j]=(i,k,None,'split',None)
                if i+2>N:continue
                a=max(W[i+2],q-1-m*m//t);b=min(W[i+2]+off,M[i+2],t-1)
                for u in range(a,b+1):
                    l=u-W[i+2]
                    if l in prev[i+2]:continue
                    knd=bridge_kind(s,w,t,u)
                    if knd is not None:prev[i+2][l]=(i,k,j,*knd)
    if 0 not in prev[N]:return None
    V=W.copy();steps=[];i=N;k=0
    while i:
        j,a,b,typ,aux=prev[i][k];V[i]=W[i]+k
        if b is not None:V[i-1]=W[i-1]+b
        steps.append((j,typ,aux));i,k=j,a
    return V,steps[::-1]


def check_plan(s,W,plan,extra=None):
    """Check the positive certificate, not the search's completeness."""
    if extra is None:extra={}
    V,steps=plan;q=4*s
    assert len(V)==len(W) and V[0]==3*s-1 and V[-1]==2*s
    assert all(2*s<=t<w<q and w*(q-1-t)<=4*s*s for w,t in zip(V,V[1:]))
    i=0
    for j,typ,a in steps:
        assert i==j
        if typ=='split':
            assert split_ok(s,V[i],q-1-V[i+1]);i+=1
        elif typ.startswith('word_'):
            assert V==W and extra[i]==typ and word_for(s,i,typ,V) is not None
            i+=2
        else:
            assert bridge_kind(s,*V[i:i+3])==(typ,a);i+=2
    assert i==len(W)-1
    return V,steps


def plan(s):
    if s<=10000:
        from sharp_schedule67 import schedule
        return schedule(s)
    W=widths(s)
    a=analytic_plan(s,W)
    if a is not None:return check_plan(s,W,a)
    b=repair(s,W)
    if b is not None:return check_plan(s,W,b)
    c=analytic_plan(s,W,WORDS.get(s,{}))
    if c is None:raise ValueError(('uncovered budget',s))
    return check_plan(s,W,c,WORDS.get(s,{}))


def coverage(lo=10001,hi=100000):
    counts=Counter();types=Counter();missing=[]
    for s in range(lo,hi+1):
        W=widths(s);a=analytic_plan(s,W)
        if a is not None:kind='greedy'
        else:
            a=repair(s,W);kind='repair'
            if a is None:
                a=analytic_plan(s,W,WORDS.get(s,{}));kind='word'
        if a is None:missing.append(s);continue
        # All positive path certificates checked; no need to rerun negative searches.
        check_plan(s,W,a,WORDS.get(s,{}));counts[kind]+=1
        types.update(t for _,t,_ in a[1])
    print('range',lo,hi,'coverage',dict(counts),'missing',missing,'arc types',dict(types),flush=True)
    assert not missing
    return counts

if __name__=='__main__':
    import sys
    if len(sys.argv)>1 and sys.argv[1]=='chain':
        from sharp_schedule67 import chain
        s=int(sys.argv[2]);chain(s,plan(s))
    else:
        coverage(*map(int,sys.argv[1:]))
