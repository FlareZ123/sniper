"""Exact diagnostics for separated shifted-orbit defects; stdlib only.
This checks literal switching, all mask identities, mixed-sum avoidance,
unique tagged six-hole grouping and the simultaneous inverse on finite witnesses.
The probabilistic uniform sparsity proof is analytic, not inferred from these tests.
"""
from itertools import combinations, product
from collections import Counter
import random


def canonical(n):
    r = (n-1)//2
    return tuple((i-r, (i+r)%n-r, 2*r-i-(i+r)%n) for i in range(n))


def is_matching(es, n):
    r = (n-1)//2
    return (all(sum(e)==0 and all(-r<=v<=r for v in e) for e in es)
            and all(len({e[j] for e in es})==len(es) for j in range(3)))


def hole_sets(J,n):
    r=(n-1)//2; I=set(range(-r,r+1))
    return tuple(I-{e[j] for e in J} for j in range(3))


def chain(B,C,b,K,t):
    es=[B[b]]; ys={b}
    for _ in range(t+1):
        e=C.get(es[-1][1]-K)
        if e is None or e[1] in ys: return None
        es.append(e); ys.add(e[1])
    a,_,c=es[0]; C0=es[1][2]
    x,p,q=es[-1][0],es[-2][1],es[-1][1]
    if q==-a-C0: return None
    fs=tuple((es[i][0],es[i-1][1],es[i+1][2]) for i in range(1,len(es)-1))
    L=(a,c,C0); R=(x,p,q)
    assert sum(L)==-K and sum(R)==K
    hs=(frozenset((a,x)),frozenset((p,q)),frozenset((c,C0)))
    assert not any(sum(e)==0 for e in product(*hs))
    assert len(set(es))==t+2 and len(fs)==t and all(sum(e)==0 for e in fs)
    for i in range(3):
        assert {e[i] for e in es}-{e[i] for e in fs}==hs[i]
    return tuple(es),fs,hs,(a,c,C0,p,q),L+R


def representation(group,mask):
    bits=[(mask>>j)&1 for j in range(3)]
    maj=sum(bits)>=2
    co=[b-1 if maj else b for b in bits]
    assert sum(abs(v) for v in co)<=1
    assert (not any(co))==(mask in (0,7))
    return maj*sum(group)+sum(c*v for c,v in zip(co,group))


def check_masks(labels):
    for mask in range(64):
        raw=sum(v for j,v in enumerate(labels) if (mask>>j)&1)
        assert raw==representation(labels[:3],mask&7)+representation(labels[3:],mask>>3)


def partial_sums(labels):
    return {sum(s) for j in range(1,min(5,len(labels))+1) for s in combinations(labels,j)}


def allowed(labels,old):
    return all(-sum(labels[j] for j in range(6) if (m>>j)&1) not in old for m in range(1,63))


def reverse(J,marks):
    a,c,C0,p,q=marks; b=-a-c; K=b-C0
    jc={e[2]:e for e in J}; rev=[p]; fs=[]
    while rev[-1]!=b:
        f=jc[rev[-1]-K]; fs.append(f)
        assert f[1] not in rev
        rev.append(f[1])
    seq=list(reversed(rev))+[q]
    es=[(a,b,c)]
    for y,z0 in zip(seq[1:],seq):
        z=z0-K; es.append((-y-z,y,z))
    return set(es),set(fs)


def check_grouping(H,ss,W,n):
    J=set(H); old=[]; expected=set()
    if W is not None: J.remove(W); old.extend(W)
    for es,fs,hs,marks,labels in ss:
        assert allowed(labels,partial_sums(old))
        old.extend(labels); J.difference_update(es); J.update(fs)
        expected.add(hs)
    assert is_matching(J,n)
    holes=hole_sets(J,n)
    literal={e for e in product(*holes) if sum(e)==0}
    assert literal==({W} if W is not None else set())
    sextuples={tuple(map(frozenset,ps)) for ps in product(*(list(combinations(h,2)) for h in holes)) if sum(sum(p) for p in ps)==0}
    assert sextuples==expected
    rec_old=set(); rec_new=set()
    for es,fs,hs,marks,labels in ss:
        a,b=reverse(J,marks)
        assert a==set(es) and b==set(fs)
        assert not rec_old&a and not rec_new&b
        rec_old|=a; rec_new|=b
    assert (J-rec_new)|rec_old|({W} if W is not None else set())==set(H)
    return len(sextuples),len(literal)


def run(n,k,odd,rng,limit=250000):
    H=canonical(n); assert is_matching(H,n)
    r=(n-1)//2; B={e[1]:e for e in H}; C={e[2]:e for e in H}
    W=rng.choice(H) if odd else None
    forbidden={W} if odd else set(); labels=list(W) if odd else []
    ss=[]; tests=0; masks=0; rejected=0
    for _ in range(k):
        old=partial_sums(labels)
        for trial in range(limit):
            b=rng.randint(-r,r); K=rng.randint(1,max(1,n//8)); t=rng.randint(1,12)
            s=chain(B,C,b,K,t); tests+=1
            if s is None: continue
            es,fs,hs,marks,lab=s
            check_masks(lab); masks+=64
            if forbidden.intersection(es): continue
            if not allowed(lab,old): rejected+=1; continue
            forbidden.update(es); labels.extend(lab); ss.append(s); break
        else: raise RuntimeError(f'no separated witness n={n}, stage={len(ss)}, odd={odd}')
    cnt,lit=check_grouping(H,ss,W,n)
    print(f'n={n} k={k} odd={odd} trials={tests} mask_checks={masks} mixed_rejections={rejected} sextuples={cnt} literal_triples={lit}',flush=True)
    return tests,masks,rejected,cnt,lit


def count_local(n):
    H=canonical(n); r=(n-1)//2; B={e[1]:e for e in H}; C={e[2]:e for e in H}; total=0
    for K in range(1,n):
        for t in range(1,5):
            hits=Counter()
            for b in B:
                s=chain(B,C,b,K,t)
                if s:
                    total+=1; hits.update(s[0]); check_masks(s[-1])
            assert max(hits.values(),default=0)<=t+2
    return total

if __name__=='__main__':
    rng=random.Random(210410031)
    local=sum(count_local(n) for n in (11,21,41,101))
    print(f'fixed_shift_length_segments={local} masks={64*local} overlap_bound=PASS',flush=True)
    for n,k,odd in [(1001,2,False),(10001,2,True),(100001,3,False),(100001,3,True),(200001,4,False)]:
        run(n,k,odd,rng)
