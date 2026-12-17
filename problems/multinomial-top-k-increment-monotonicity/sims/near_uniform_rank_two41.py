#!/usr/bin/env python3
"""Exact scalar and literal-norm replay of the rank-two rate-ratio theorem.
Group permutations of equal-rate labels only; integer masses count all words.
The manuscript proves the unbounded theorem analytically.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F

R = F(47, 30)
THETA = 6 / (R + 6)


def reverse_loss(n, t):
    c = max(F(0), min(F(3, 2) * (1 - F(6, t+1)), F(3*(n-2), 2*n+2)))
    return c/(1+c)


def rect(n, a, t):
    m = t-n+2
    return m*(1-a)**2/((n-1)*a+m*(1-a))


def heavy_fraction(n, t):
    return F(t*(t-1), t*(t-1)+2*(n-t+1))


def check_scalar(n,t):
    if t >= n+1:
        assert rect(n,R/n,t) >= reverse_loss(n,t)
        return 'tail'
    if t==n:
        assert rect(n-1,R/(n-1),t) >= reverse_loss(n,t)
    f = heavy_fraction(n,t)
    f0 = R*(t-5)/(2*THETA*(t-2))
    if f >= f0:
        assert R*F(t-5,2) <= THETA*(t-2)*f
        return 'dense'
    assert n > R*(t-4)
    assert R**2*(t-5)*(t-6) <= 2*THETA*(t-2)*f*(n-R*(t-4))
    return 'sparse'


def norm(state, distinguished):
    # Full multiset of counts plus the distinguished coordinate, literal k=2.
    return sum(sorted((distinguished,)+tuple(x for g in state for x in g),reverse=True)[:2])


def marks(state, groups):
    for g,((w,_),block) in enumerate(zip(groups,state)):
        for c,multiplicity in Counter(block).items():
            b = list(block)
            b[b.index(c)] += 1
            yield g,c,w,multiplicity,state[:g]+(tuple(sorted(b,reverse=True)),)+state[g+1:]


def eligible(state,groups):
    # Independently compare every mark to the literal source norm.
    base=norm(state,2)
    A=B=0
    for _,_,w,m,y in marks(state,groups):
        d=norm(y,1)-base
        assert d in (-1,0,1)
        A+=w*m*(d==1)
        B+=w*m*(d==-1)
    D=norm(state,1)==base-1
    return A,B,D


def orbit_masses(groups,T,silent=0):
    # State is a tuple of descending count blocks, one per equal-rate group.
    # Each source word contributes once. A mark class of multiplicity m
    # has m*weight extensions to the same canonical successor.
    Q=silent+sum(w*m for w,m in groups)
    state={tuple((0,)*m for w,m in groups):1}
    result=[]
    states=transitions=0
    for t in range(T+1):
        nxt=defaultdict(int)
        A=B=D=loss=heavy=all_distinct=one_double=single_mass=0
        for x,mass in state.items():
            alpha,beta,delta=eligible(x,groups)
            A+=mass*alpha
            B+=mass*(beta+silent*delta)
            D+=mass*delta
            if delta:
                h=sum(c>=2 for b in x for c in b)
                if h==0:
                    all_distinct+=mass
                else:
                    assert h==1
                    heavy+=mass
                    if max(c for b in x for c in b)==2:
                        one_double+=mass
                    single_mass+=mass*sum(w*b.count(1) for (w,_),b in zip(groups,x))
            if silent:
                nxt[x]+=mass*silent
            for _,_,w,m,y in marks(x,groups):
                nxt[y]+=mass*w*m
                if alpha:
                    al1,_,_=eligible(y,groups)
                    loss+=mass*w*m*max(0,alpha-al1)
                transitions+=1
            states+=1
        assert sum(state.values())==Q**t
        result.append((A,B,D,loss,heavy,all_distinct,one_double,single_mass))
        state=nxt
    return result,states,transitions


def verify():
    scalar=Counter()
    for t in range(7,251):
        f0=R*(t-5)/(2*THETA*(t-2))
        n0=F(t*(t-1),2)*(1-f0)/f0+t-1
        n_floor=n0.numerator//n0.denominator
        # All near-transition integer dimensions, plus broad sparse/dense grid.
        for n in set(range(max(7,t-30),t+121)) | {max(7,n_floor+d) for d in range(-2,3)} | {1000,10000}:
            scalar[check_scalar(n,t)]+=1
    pairs=states=transitions=0
    for groups,T in [
        (((30,4),(47,3)),13), (((30,3),(47,5)),13),
        (((30,5),(37,3),(47,2)),11), (((30,9),(47,5)),12),
        (((30,12),(47,13)),14), (((30,36),(47,24)),14),
        (((30,100),(47,100)),14),
    ]:
        n=sum(m for _,m in groups); Q=sum(w*m for w,m in groups)
        a=F(max(w for w,_ in groups),Q); b=F(min(w for w,_ in groups),Q)
        assert a/b<=R
        result,s,m=orbit_masses(groups,T)
        states+=s;transitions+=m
        for t in range(T):
            A,B,D,L,H,W0,W2,SM=result[t]; A1,B1,D1,*_=result[t+1]
            assert A1*B>=A*B1 and A1*D>=A*D1
            if t>=7:
                # Verify the explicit loss and hazard lemmas on exact masses.
                assert L<=Q*A*a*F(t-5,2)
                if 1-a*(t-4)>0:
                    assert L*2*(1-a*(t-4)) <= Q*A*a*a*(t-5)*(t-6)
                if t<=n:
                    f=heavy_fraction(n,t)
                    assert 2*(n-t+1)*W2>=t*(t-1)*W0
                    assert H>=f*D
                    assert SM>=Q*b*THETA*(t-2)*H
                    h=b*THETA*(t-2)*f
                    assert D1<=Q*D*(1-h)
                    if t<n:
                        assert B1<=Q*B*(1-h)
                else:
                    h=rect(n,a,t)
                    assert D1<=Q*D*(1-h) and B1<=Q*B*(1-h)
            pairs+=2
        result,s,m=orbit_masses(groups,min(T,10),silent=17)
        states+=s;transitions+=m
        for t in range(len(result)-1):
            A,B,*_=result[t]; A1,B1,*_=result[t+1]
            assert A1*B>=A*B1
            pairs+=1
    print('PASS scalar cases:',dict(scalar))
    print(f'PASS {pairs} literal adjacent comparisons, {states} equal-rate orbit states, {transitions} exact mark classes')


if __name__=='__main__':
    verify()
