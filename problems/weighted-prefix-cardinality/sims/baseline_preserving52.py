from fractions import Fraction as F
from itertools import product
from math import comb
import random


def sp(C):
    seen=set(); U={v[len(u):] for u in C for v in C if u!=v and v.startswith(u)}
    while U-seen:
        if '' in U:return False
        seen |= U
        U={v[len(u):] for u in C for v in U if v.startswith(u)} | {v[len(u):] for u in U for v in C if v.startswith(u)}
    return '' not in U


def select(nodes, fixed, w, pure_only=False):
    # Nodes are distinct binary strings at common depth; coin units 2^(k-2).
    val=lambda u:F(2)**(2-u.count('b'))
    nodes=set(nodes); fixed=set(fixed); assert fixed<=nodes
    assert all(1<=x.count('b')<=2 for x in fixed)
    assert sum(map(val,fixed))<=w<=sum(map(val,nodes))
    axis=next((x for x in nodes if 'b' not in x),None)
    selected=set(); goal=w
    if axis is not None:
        nodes.remove(axis)
        if w>=4:
            selected.add(axis);goal-=4
        else:
            assert sum(map(val,nodes))>=goal
    kept=set(fixed)
    while sum(map(val,kept))>goal:
        kept.remove(min(kept))
    r=goal-sum(map(val,kept)); rest=nodes-kept
    hi={x for x in rest if x.count('b')==1}
    lo=rest-hi
    if hi and r%2 and sum(map(val,lo))<1:
        z=next(x for x in sorted(kept) if x.count('b')==2)
        kept.remove(z);lo.add(z);r+=1
    selected|=kept
    for x in sorted(hi):
        if r>=2:selected.add(x);r-=2
    for x in sorted(lo,key=lambda u:(u.count('b'),u)):
        if val(x)<=r:selected.add(x);r-=val(x)
    assert r==0
    assert len(fixed-selected)<=5
    assert sum(map(val,selected))==w
    residual=(nodes|({axis} if axis is not None else set()))-selected
    if axis in residual and not pure_only:
        assert any(x.count('b')==1 for x in residual)
    return selected,residual


def abstract_tests():
    count=0;k=5
    pools={b:[''.join(x) for x in product('ab',repeat=k-1) if x.count('b')==b] for b in range(k)}
    # Two-child expansion of actual previous residual, with axis invariant.
    for counts in product(range(2),range(3),range(3),range(2),range(2)):
        if counts[0] and not counts[1]:continue
        roots={u for b,n in enumerate(counts) for u in pools[b][:n]}
        if not roots:continue
        nodes={u+a for u in roots for a in 'ab'}
        M=sum(F(2)**(2-u.count('b')) for u in nodes)
        one=sorted(u for u in nodes if u.count('b')==1)
        two=sorted(u for u in nodes if u.count('b')==2)
        for a,b in product(range(len(one)+1),range(len(two)+1)):
            fixed=set(one[:a]+two[:b])
            for w in range(2*a+b,int(M)+1):
                select(nodes,fixed,w);count+=1
    return count


def hist(C):
    K=max(map(len,C));d=[0]*(K+1);v=[0]*(K+1)
    for u in C:(d if u.count('b')==1 else v)[u.count('a')]+=1
    H=0;f=[]
    for s in range(K+1):
        H+=1-d[s];f.append(H-v[s])
    e=next(i for i,x in enumerate(f) if x)
    assert f[e]>0
    return d,v,e,f


def reflected(C):
    d,v,e,f=hist(C);H=J=0;targets={};stocks=[]
    for s in range(len(d)):
        a=min(d[s],H+1);H+=1-a
        b=min(v[s],J+H);J+=H-b
        targets[s+1,1]=a;targets[s+2,2]=b;stocks.append(J)
    baseline=set();free={''};K=max(map(len,C))
    for k in range(1,K+1):
        free={u+a for u in free for a in 'ab' if u.count('b')+int(a=='b')<=2}
        for rank in [1,2]:
            xs=sorted(u for u in free if u.count('b')==rank)[:targets.get((k,rank),0)]
            assert len(xs)==targets.get((k,rank),0)
            baseline.update(xs);free.difference_update(xs)
    return baseline,e,stocks


def literal_test(C):
    baseline,e,stocks=reflected(C);free={''};out=set();skips=set();K=max(map(len,C))
    for k in range(1,K+1):
        nodes={u+a for u in free for a in 'ab'}
        wanted={u for u in C if len(u)==k}
        fixed=nodes&baseline
        if k<=e:
            selected=fixed;free=nodes-selected
            assert sum(2**u.count('a') for u in wanted)==sum(2**u.count('a') for u in selected)
        elif k==1:
            assert not wanted;selected=set();free=nodes
        else:
            w=sum(F(2)**(2-u.count('b')) for u in wanted)
            selected,free=select(nodes,fixed,w,pure_only=(len(free)==1 and 'b' not in next(iter(free))))
            skips|=fixed-selected
        for u in selected:
            if u.count('b')>=3:
                ancestors=[v for v in baseline if u.startswith(v)]
                assert not ancestors or ancestors[0] in skips
        out|=selected
    assert all(not v.startswith(u) for u,v in zip(sorted(out),sorted(out)[1:]))
    for k in range(1,K+1):
        assert sum(2**u.count('a') for u in out if len(u)==k)==sum(2**u.count('a') for u in C if len(u)==k)
    return len(skips),len(out),e


def capacities():
    L=128;c=F(1,2**30);kappa=F(1,16*(L+2));p=F(2,3)
    assert p**L<=c/(64*(L+2))
    A=6*2**(L+3)/(kappa*c);B=6*2**(L+9)/(kappa*c);M=2**64
    for t in range(1,5):
        v=(7*t+3)//4+1024;s=L+2+v
        assert F(3,2)**v/(v+1)>=2*A*2**t*(s+2)**2
    v=1024
    assert F(3**7,2**11)*F(v+1,v+8)*F(L+v+4,L+v+11)**2>=1
    assert B*(F(4,M**5)+F(2,M**6))<=F(1,16**7)
    assert 3**7>=2**11
    assert comb(37,5)>=64*81*84 and comb(27,8)>=512*61*64
    return 8


def main():
    print('abstract baseline-preserving payments:',abstract_tests())
    print('exact capacity and exponent checks:',capacities())
    rng=random.Random(5205873)
    U=[''.join(x) for k in range(1,10) for x in product('ab',repeat=k) if x.count('b') in (1,2)]
    valid=0;max_skip=0;max_e=0
    for _ in range(1200):
        C=set(rng.sample(U,rng.randrange(1,12)))
        if rng.randrange(3)==0:C.add('bb')
        if not sp(C):continue
        skip,_,e=literal_test(C);valid+=1;max_skip=max(max_skip,skip);max_e=max(max_e,e)
    # Near-complete canonical fixture and noncanonical orientation controls.
    for e in range(2,9):
        C={'bb','ba'}|{'a'*j+'b' for j in range(1,e)}
        C|={'ab'+'a'*(e*j) for j in range(1,3)}|{'ab'+'ba'+'a'*(e*j) for j in range(1,3)}
        assert sp(C);skip,_,_=literal_test(C);valid+=1;max_skip=max(max_skip,skip)
    print('literal UD exact replays:',valid,'max skipped leaves:',max_skip,'max random deficit:',max_e)

if __name__=='__main__':main()
