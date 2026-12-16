"""Exact local relaxation check for the quadratic charging refinement.
This deliberately admits many configurations that are not realizable by a
UD code: only the one-a residual staircase inequalities used in the proof
are imposed. It enumerates small p, k, x, h, I, J and all feasible source
leading indices for every u, with the minimal possible source trailing run.
Adding any allowed charge cannot decrease the upper bound on row loss, so
checking the union of possible u is stronger than checking subsets. No
claim of an exhaustive theorem for unbounded variables is made.
"""
from itertools import combinations_with_replacement
from collections import Counter
from random import Random


def local(k,x,h,I,J,stats):
    p=len(k)
    if I+J>h: return
    if I<p and x>=k[I]:
        r=x-k[I]
        if r>=p or J<k[r]: return
    b=sum(J+v+k[v]<=h for v in range(p))
    X=sum(0<=x-a<=2*p-2 for a in k)
    Z=sum(0<=h-a<=3*p-3 for a in k)
    options={}
    for u in range(p):
        s=h-u
        if s<0: continue
        for i in range(p-u):
            w=s-k[i]
            if w>=p: continue
            j=k[w] if w>=0 else 0
            if x<i+j+k[i+u]: continue
            inside=s<J+b
            A=I<=i+u
            if A and not inside:
                assert all(0<=x-k[a]<=2*p-2 for a in range(i,i+u+1))
                assert X>=u+1
                stats['outside_A_options']+=1
            if not A and I<=u+b:
                assert i<b
                assert all(0<=h-k[a]<=2*p-2 for a in range(i,b))
                stats['credit_B_options']+=1
            if A and I<b:
                assert all(0<=h-k[a]<=3*p-3 for a in range(I,b))
                stats['overfull_A_options']+=1
            options.setdefault(u,[]).append((i,inside,A))
    if not options: return
    m=len(options)
    ma=sum(opts[0][1] for opts in options.values())
    n=J+b-ma
    assert n>=0
    loss=max(0,m-max(0,I+J-n))
    assert loss<=X+Z, (k,x,h,I,J,b,options,loss,X,Z)
    # The proof groups outside high-index u by an arbitrary feasible source;
    # use the first source, as the per-option assertions above are universal.
    selected=[(u,*opts[0]) for u,opts in options.items()]
    mo=m-ma
    if I>=b:
        leftover=[a for a in selected if not a[2] and a[0]>=I-b]
        assert loss<=len(leftover)
        la=[a for a in leftover if a[3]]
        lb=[a for a in leftover if not a[3]]
        assert len(la)<=X
        if lb:
            imin=min(a[1] for a in lb)
            assert len(lb)<=b-imin<=Z
        stats['nonoverfull_rows']+=1
    elif not any(a[3] for a in selected):
        imin=min(a[1] for a in selected)
        assert loss<=m<=I-imin<=b-imin<=Z
        stats['overfull_noA_rows']+=1
    else:
        la=[a for a in selected if not a[2] and a[3]]
        lb=[a for a in selected if not a[2] and not a[3]]
        imin=min([I]+[a[1] for a in lb])
        assert loss<=mo+b-I
        assert len(la)<=X
        assert len(lb)+b-I<=b-imin<=Z
        stats['overfull_withA_rows']+=1
    stats['charged_rows']+=1
    stats['positive_loss_rows']+=loss>0
    stats['max_loss']=max(stats['max_loss'],loss)


def main():
    stats=Counter()
    for p in range(1,5):
        for k in combinations_with_replacement(range(6),p):
            for x in range(9):
                for h in range(9):
                    for I in range(h+1):
                        for J in range(h-I+1):
                            local(k,x,h,I,J,stats)
    # Larger random staircases, including repeated thresholds and large jumps.
    rng=Random(2914128)
    for _ in range(250000):
        p=rng.randint(1,50)
        k=sorted(rng.randrange(rng.choice((3*p,10*p,100*p))) for _ in range(p))
        x=max(0,rng.choice(k)+rng.randrange(-2*p,3*p))
        h=max(0,rng.choice(k)+rng.randrange(-2*p,3*p))
        I=rng.randrange(min(h+1,2*p+1))
        J=rng.randrange(min(h-I+1,3*p+1))
        local(k,x,h,I,J,stats)
    print(dict(stats))

if __name__=='__main__': main()
