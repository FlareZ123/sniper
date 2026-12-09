"""Exact replay of binary-lift fixed-social frontier. Standard library only."""
from itertools import product
from functools import lru_cache
from random import Random
from math import prod

@lru_cache(None)
def downsets(h):
    if h == 0: return (0,1)
    n=1<<(h-1); prev=downsets(h-1)
    return tuple(a|(b<<n) for a in prev for b in prev if b&a==b)

def supp(w): return sum((x!=0)<<i for i,x in enumerate(w))
def word(A,h,label): return tuple(label if A>>i&1 else 0 for i in range(h))
def adjacent(v,w): return v[0]!=w[0] and all(x!=y for x,y in zip(v[1],w[1]))
def cell(side,w,copy=0): return side,tuple(w),copy

def check(F,L,R,S,P,capacity):
    assert len(S)==len(P)==len(set(S))==len(set(P))
    assert not set(S)&set(P)
    assert all(v[2]<capacity(v[0],v[1]) for v in S+P)
    for v in S+P:
        side,w,_=v; A=supp(w)
        assert A not in (R if side else L)
        assert all(A|B!=F for B in (L if side else R))
    assert all(any(adjacent(s,x) for x in S) for s in S)
    assert all(adjacent(s,p)==(i==j) for i,s in enumerate(S) for j,p in enumerate(P))

def pair_construction(h,U,omit=None):
    F=(1<<h)-1; S=[];P=[]
    for A in U:
        B=F^A
        S += [cell(0,word(A,h,1)), cell(1,word(B,h,2))]
        P += [cell(1,word(B,h,1),int(B==0)), cell(0,word(A,h,2),int(A==0))]
    if omit is not None:
        i=2*U.index(omit[0])+omit[1]; S.pop(i);P.pop(i)
    return S,P

@lru_cache(None)
def crosspairs(h):
    D=1<<h; F=D-1; allbits=(1<<D)-1; out=[]
    for L in downsets(h):
        forbidden=sum((L>>A&1)<<(F^A) for A in range(D))
        for R in downsets(h):
            if R&forbidden: continue
            U=allbits^L^sum((R>>A&1)<<(F^A) for A in range(D))
            u=[A for A in range(D) if U>>A&1]
            comp=any(A!=B and A&B==A for A in u for B in u)
            out.append((L,R,L.bit_count()+R.bit_count(),u,comp))
    return tuple(out)

def bits(mask):
    while mask:
        low=mask&-mask;yield low.bit_length()-1;mask^=low

def weighted_sums(w):
    out=[0]*(1<<len(w))
    for a in range(1,len(out)):
        bit=a&-a;out[a]=out[a^bit]+w[bit.bit_length()-1]
    return out

def weight_opt(a,b,lam,mu,k):
    from fractions import Fraction
    r=[Fraction(y,x) for x,y in zip(a+[lam],b+[mu])]
    high=[x for x in r if x<1];low=sorted((x for x in r if x>=1),reverse=True)
    vals=sorted((prod(high[i] for i in range(len(high)) if A>>i&1) for A in range(1<<len(high))),reverse=True)
    p=[0]
    for A in range(1<<len(low)):p.append(p[-1]+prod(low[i] for i in range(len(low)) if A>>i&1))
    M=len(p)-1;q,s=divmod(k,M)
    ans=prod(a)*lam*(sum(vals[:q])*p[-1]+(vals[q]*p[s] if s else 0))
    assert ans.denominator==1
    return int(ans)

def check_downsets():
    rng=Random(3112026);pairs=odd=profiles=weights=0
    for h in range(1,5):
        D=1<<h; F=D-1; rows=crosspairs(h)
        for L,R,k,U,comp in rows:
            if U:
                S,P=pair_construction(h,U)
                check(F,list(bits(L)),list(bits(R)),S,P,lambda side,w:2)
                pairs+=1
            if comp:
                A,B=next((A,B) for A in U for B in U if A!=B and A&B==A)
                S,P=pair_construction(h,U,(A,0))
                check(F,list(bits(L)),list(bits(R)),S,P,lambda side,w:2)
                odd+=1
        for z in range(100 if h<=3 else 60):
            a=[rng.randint(1,7) for _ in range(h)]
            b=[rng.randint(1,7) if z%2 else rng.randint(1,x) for x in a]
            lam=rng.randint(1,7);mu=rng.randint(1,lam)
            c=[prod(b[i] if A>>i&1 else a[i] for i in range(h)) for A in range(D)]
            sums=weighted_sums(c);best=[-1]*(D+1);odd_best=[-1]*(D-1)
            for L,R,k,U,comp in rows:
                v=lam*sums[L]+mu*sums[R]
                best[k]=max(best[k],v)
                if comp: odd_best[k]=max(odd_best[k],v)
            assert all(best[k]==weight_opt(a,b,lam,mu,k) for k in range(D+1))
            if any(y>=x for x,y in zip(a,b)):
                assert odd_best==best[:D-1], (h,a,b,lam,mu,odd_best,best)
            else:
                f=[lam*c[A] for A in range(D)];g=[mu*c[F^A] for A in range(D)]
                H=[max(x,y) for x,y in zip(f,g)]; expected=[-1]*(D-1); relaxed=[-1]*(D-1)
                for A in range(D):
                    for B in range(D):
                        if A==B or A&B!=A:continue
                        vals=sorted((H[T] for T in range(D) if T not in (A,B)),reverse=True)
                        pref=[0]
                        for v in vals:pref.append(pref[-1]+v)
                        expected=[max(x,y) for x,y in zip(expected,pref)]
                        vals=H.copy();vals[A]=g[A];vals[B]=f[B]; vals.sort(reverse=True)
                        pref=[0]
                        for v in vals[:D-2]:pref.append(pref[-1]+v)
                        relaxed=[max(x,y) for x,y in zip(relaxed,pref)]
                assert odd_best==expected==relaxed,(h,a,b,lam,mu,odd_best,expected,relaxed)
            weights+=1;profiles+=D-1
        print('h',h,'crossfree pairs',len(rows),'construction totals',pairs,odd,'weight profiles',profiles,flush=True)
    return pairs,odd,weights,profiles

def base8():
    S=[tuple(map(int,s)) for s in ['000','100','010','210','101','211','121','221']]
    P=[tuple(map(int,s)) for s in ['111','011','201','001','220','120','200','110']]
    return [cell(w[-1],w[:-1]) for w in S],[cell(w[-1],w[:-1]) for w in P]

def lift_base(h):
    S,P=base8()
    for _ in range(h-2):
        S=[cell(side,w+(x,),copy) for side,w,copy in S for x in (0,1)]
        P=[cell(side,w+(1-x,),copy) for side,w,copy in P for x in (0,1)]
    return S,P

def exceptional_b(t,qmax):
    return max(2,(t+1)//2,3 if t==4 and qmax==3 else 0,4 if t==6 and qmax==3 else 0)

def exceptional_heavy(q,lam,t):
    h=len(q);D=1<<h;F=D-1;q=sorted(q,reverse=True);b=exceptional_b(t,q[0]);L=list(range(D-b));R=[]
    if b==D:
        S,P=lift_base(h)
        if t==2*D-1:S=S[1:];P=P[1:]
        elif t==6 and D==4:S=S[:6];P=P[:6]
        assert len(S)==t
        return L,R,S,P,q
    if b==2:
        def v(side,x,twin=0):return cell(side,(x,)+((2 if twin else 1,)+(1,)*(h-2) if side==0 else (0,)*(h-1)))
        if t==2:S=[v(0,0),v(1,1)];P=[v(1,2),v(0,2)]
        elif t==3:S=[v(0,0),v(0,1),v(1,2)];P=[v(1,1),v(1,0),v(0,0,1)]
        else:S=[v(0,0),v(0,1),v(1,2),v(1,3)];P=[v(1,1),v(1,0),v(0,3),v(0,2)]
    elif b==3:
        if t==4:S,P=pair_construction(h,[F^1,F^2])
        else:
            def v(side,xy):return cell(side,xy+((1,)*(h-2) if side==0 else (0,)*(h-2)))
            rc=[(0,0),(1,0),(0,1)]
            if t==5:
                lc=[(1,2),(2,1)]; rw=[(2,0),(0,2)];lw=[(1,1),(0,1),(1,0)]
            else:
                assert q[0]>=4 and t==6
                lc=[(3,2),(2,2),(1,0)];rw=[(2,0),(3,0),(0,2)];lw=[(1,1),(0,1),(2,0)]
            S=[v(0,x) for x in lc]+[v(1,x) for x in rc]
            P=[v(1,x) for x in rw]+[v(0,x) for x in lw]
    else:
        S,P=base8()
        if t==6: S=S[:6];P=P[:6]
        elif t==2*b-1:S=S[1:];P=P[1:]
        S=[cell(side,w+((1,)*(h-2) if side==0 else (0,)*(h-2))) for side,w,_ in S]
        P=[cell(side,w+((2,)*(h-2) if side==0 else (0,)*(h-2))) for side,w,_ in P]
        if b>4:
            s,p=pair_construction(h,[F^A for A in range(4,b)]);S+=s;P+=p
    assert len(S)==t
    return L,R,S,P,q

def check_exceptional_construct():
    rng=Random(312);total=0
    for h in range(2,7):
        cases=[[3]*h,[4]+[3]*(h-1)]+[[rng.randint(3,6) for _ in range(h)] for _ in range(10)]
        for q in cases:
            for lam in (1,2):
                for t in range(2,2*(1<<h)+1):
                    L,R,S,P,qs=exceptional_heavy(q,lam,t)
                    assert all(all(0<=x<n for x,n in zip(v[1],qs)) for v in S+P)
                    check((1<<h)-1,L,R,S,P,lambda side,w:1 if side else lam)
                    total+=1
        print('exceptional h',h,'constructive count',total,flush=True)
    return total

def formula(parts,lam,mu):
    h=len(parts);D=1<<h;a=[max(x) for x in parts];b=[sum(x)-max(x) for x in parts]
    out={0:weight_opt(a,b,lam,mu,D)}
    exceptional=mu==1 and all(all(x==1 for x in p) for p in parts)
    if not exceptional:
        c=[prod(b[i] if A>>i&1 else a[i] for i in range(h)) for A in range(D)];F=D-1
        H=[max(lam*c[A],mu*c[F^A]) for A in range(D)]
        for t in range(2,2*D+1):
            k=D-(t+1)//2
            if t%2==0 or any(y>=x for x,y in zip(a,b)):
                out[t]=t+weight_opt(a,b,lam,mu,k)
            else:
                val=max(sum(sorted((H[T] for T in range(D) if T not in (A,B)),reverse=True)[:k]) for A in range(D) for B in range(D) if A!=B and A&B==A)
                out[t]=t+val
        return out
    q=sorted(map(len,parts),reverse=True);qmax=q[0]
    if h==1:
        out[2]=3 if lam>=2 else 2
        if lam>=2 or qmax>=4:out[3]=3
        if qmax>=4:out[4]=4
        return out
    T=[0]
    for A in range(D):T.append(T[-1]+prod(q[i]-1 for i in range(h) if A>>i&1))
    for t in range(2,2*D+1):
        k=D-(t+1)//2;bb=exceptional_b(t,qmax)
        m=lam*T[D-bb]
        if bb>(t+1)//2:
            lo=0 if lam>=2 else 1
            m=max([m]+[lam*T[j]+T[k-j] for j in range(lo,k)])
        out[t]=t+m
    return out

@lru_cache(None)
def word_graph(q):
    w=list(product(*(range(x) for x in q)));vs=[(side,x) for side in (0,1) for x in w];N=len(vs)
    adj=[sum((side!=t and all(a!=b for a,b in zip(x,y)))<<j for j,(t,y) in enumerate(vs)) for side,x in vs]
    return vs,adj

def brute(parts,lam,mu):
    vs,adj=word_graph(tuple(map(len,parts)));N=len(vs);mask=(1<<N)-1
    cap=[(mu if side else lam)*prod(parts[i][x] for i,x in enumerate(w)) for side,w in vs]
    dup=sum((c>=2)<<i for i,c in enumerate(cap));out={}
    for X in range(1<<N):
        social=0;lonely_weight=0
        for i in bits(X):
            if adj[i]&X:social|=1<<i
            else:lonely_weight+=cap[i]
        if not social:
            out[0]=max(out.get(0,-1),lonely_weight);continue
        covered=0
        for j in bits((mask^X)|dup):
            Y=adj[j]&X
            if Y and not Y&(Y-1):covered|=Y
        if social&covered==social:
            t=social.bit_count();out[t]=max(out.get(t,-1),lonely_weight+t)
    return out

def check_brute():
    cases=[]
    for p in ([1,1,1],[1,1,1,1],[2,1,1],[5,1,1],[4,2,1],[2,2,1]):
        for lam,mu in ((1,1),(2,1),(3,2)):
            cases.append(([p],lam,mu))
    for p,q in (([1,1,1],[1,1,1]),([2,1,1],[1,1,1]),([5,1,1],[4,1,1]),([4,1,1],[2,1,1]),([3,1,1],[1,1,1]),([2,2,1],[5,1,1]),([1,1,1],[1,1,1,1])):
        for lam,mu in ((1,1),(2,1),(2,2)):
            cases.append(([p,q],lam,mu))
    count=0
    for parts,lam,mu in cases:
        if 2*prod(map(len,parts))>20:continue
        a=formula(parts,lam,mu);b=brute(parts,lam,mu)
        assert a==b,(parts,lam,mu,a,b)
        count+=1
        print('exact word census',parts,lam,mu,a,flush=True)
    return count

if __name__=='__main__':
    print('downsets',check_downsets(),flush=True)
    print('exceptional construction',check_exceptional_construct(),flush=True)
    print('brute',check_brute(),flush=True)
