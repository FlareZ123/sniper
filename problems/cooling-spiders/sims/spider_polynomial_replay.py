"""Exchange, window-mechanics and unrestricted-DP checks of the P algorithm."""
from itertools import combinations_with_replacement
from random import Random
from spider_log_mixed_check import mixed,pure,ordinary_states,terminal_states
from spider_polynomial import feasible,solve,initial,pop_marker,pure_step,complete


def length_exchange():
    rng=Random(20261202); n=0
    for _ in range(50000):
        c=rng.randrange(2);u,v=rng.randint(1,100),rng.randint(1,100)
        X=rng.randint(u+1,300);Y=rng.randint(v+1,300)
        if X<Y: u,v,X,Y=v,u,Y,X
        a,b=rng.randint(1,u),rng.randint(1,v)
        p,q=rng.randint(1,X-u),rng.randint(1,Y-v)
        A=max(mixed(u,v,a,b,c),2*Y-c)+rng.randrange(10)
        B=mixed(X,Y,p,q,c)
        r=min(a,2*(Y-v)+q)
        C=mixed(u,Y,a-r,b+q,c) if r<a else pure(Y,b+q,c)
        D=pure(X,p+r,c)
        assert C<=A and D<=B,(u,v,X,Y,a,b,p,q,c,A,B,r)
        n+=1
    return n


def long_pure_exchange():
    rng=Random(724); n=0; kinds=[0,0]
    for _ in range(50000):
        c=rng.randrange(2);x,y=rng.randint(0,100),rng.randint(0,100)
        u=rng.randint(x+1,160);X=rng.randint(u+1,250);Y=rng.randint(y+1,250)
        B=2*X+2*Y+min(X,Y)-u-y-2*c+rng.randrange(15)
        A=max(B,2*u-x-c)+rng.randrange(25);R=A+c
        if 2*X-x-c<=A:
            assert 2*Y-y-c<=B;kinds[0]+=1
        else:
            Xp=2*X-R
            assert x<Xp<X and 2*Xp+2*Y+min(Xp,Y)-x-y-2*c<=B
            assert 2*X-Xp-c<=A;kinds[1]+=1
        n+=1
    # The random generator often gives A much larger than X. Force a
    # near-maximal major extension to exercise the nontrivial swap branch.
    for c in (0,1):
        for x in range(5):
            for y in range(5):
                for u in range(x+1,10):
                    for X in range(u+1,16):
                        for Y in range(y+1,7):
                            B=2*X+2*Y+min(X,Y)-u-y-2*c
                            for A in range(max(B,2*u-x-c),max(B,2*u-x-c)+3):
                                R=A+c
                                if 2*X-x-c<=A:
                                    assert 2*Y-y-c<=B;kinds[0]+=1
                                else:
                                    Xp=2*X-R
                                    assert x<Xp<X
                                    assert 2*Xp+2*Y+min(Xp,Y)-x-y-2*c<=B
                                    assert 2*X-Xp-c<=A;kinds[1]+=1
                                n+=1
    return n,kinds


def four_marker_trace():
    # Four ordinary markers, two future markers crossed by pure arms of
    # lengths 8,16,17, and a special terminal marker after all four.
    M1=(4,0,0,1,1); M2=(10,2,1,3,3)
    M3=(26,4,3,7,7); M4=(58,8,7,15,15)
    S=(15,16,15,16,16); F=(17,16);c=1
    def succ(M):return (M4,) if M==M3 else ()
    def move(s,L,j,i):
        q,z=s;w=list(z[j]);w[i]+=1
        t=(q,z[:j]+(tuple(w),)+z[j+1:])
        assert t in pure_step({s},L,c,F,S),(s,L,j,i,t)
        return t
    def pop(s,q):
        p=[t for t in pop_marker(s,succ,F,S) if t[0]==q]
        assert len(p)==1,(s,q,p)
        return p[0]
    s=initial((M1,M2,M3),F,S)
    s=move(s,2,1,0)
    s=pop(s,(M2,M3,M4));s=move(s,4,1,0)
    s=move(s,8,2,0)
    s=pop(s,(M3,M4))
    s=move(s,16,2,0);s=move(s,17,3,0)
    s=pop(s,(M4,));s=pop(s,())
    assert complete(s,F,S),s
    for L,x,y,X,Y in (M1,M2,M3,M4):
        assert 2*X+2*Y+min(X,Y)-x-y-2*c<=L
    L,x,y,X,Y=S;assert X==x and 2*Y-y-c-1<=L
    return 1


def oracle(legs):
    M=W=0;states=0
    for c in (0,1):
        dp=ordinary_states(legs,c);td=terminal_states(legs,c,dp)
        M=max(M,max((x+y+1-c for x,y in dp[-1]),default=0))
        W=max(W,max((x+y+1-c for x,y in td[-1]),default=0))
        states+=sum(map(len,dp))+sum(map(len,td))
    return (M,max(M,W)),states


def solve_checks():
    rng=Random(20261202);n=tc=states=0
    fixtures=[legs for m in range(2,5) for legs in combinations_with_replacement(range(1,6),m)]
    fixtures += [tuple(rng.randint(1,8) for _ in range(rng.randint(2,5))) for _ in range(40)]
    for legs in fixtures:
        o,s=oracle(legs);f=solve(legs)
        assert f==o,(legs,f,o);n+=1;states+=s
        if n%40==0:print('multiset checks so far',n,flush=True)
        if legs in [(1,2),(3,4,4),(2,5,5,5),(1,3,5)]:
            for c in (0,1):
                dp=ordinary_states(legs,c);td=terminal_states(legs,c,dp);H=max(legs)
                for x in range(H+c):
                    for y in range(H+c+1):
                        assert feasible(legs,c,(x,y))==((x,y) in dp[-1]),(legs,c,x,y)
                        assert feasible(legs,c,(x,y),True)==((x,y) in td[-1]),(legs,c,x,y,'terminal')
                        tc+=2
    return n,tc,states


if __name__=='__main__':
    print('length exchanges',length_exchange(),flush=True)
    print('long pure exchanges',long_pure_exchange(),flush=True)
    print('four marker terminal trace',four_marker_trace(),flush=True)
    print('solver multisets, target checks, oracle states',solve_checks(),flush=True)
