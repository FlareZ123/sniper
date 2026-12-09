#!/usr/bin/env python3
"""Exact checks for signed types, compressed consolidation, adaptive preparation.

The adaptive checker uses a simple exhaustive compatible-pair repair (not the
anchored inverse implementation); the analytic proof of the inverse budget
uses the earlier repair lemmas. Standard library plus adjacent state helpers.
Small artificial thresholds in the adaptive test exercise the control logic;
these are not the constants used for the analytic simplicity lemma.
"""
from collections import Counter
from itertools import permutations, product, combinations
from math import comb, factorial, prod
import random
from exponential_split_repair_agent13 import State, pair, random_state
from bounded_local_defect_permutations_agent13 import cycles


def split_sum(n1,n2,z):
    for a in range(-2,3):
        b=z-a
        if abs(a)<=n1 and (a-n1)%2==0 and abs(b)<=min(2,n2) and (b-n2)%2==0:
            return a,b
    raise AssertionError((n1,n2,z))


def signed_type_profile(types):
    """Returns a balanced central profile, or None for the unique obstruction."""
    N=Counter(types);u=sum(N[0,1,e] for e in (0,1))
    assert u==sum(N[1,0,e] for e in (0,1))
    a,d=N[0,0,1],N[1,1,1];c=N[0,1,0]+N[1,0,0];f=N[0,1,1]+N[1,0,1]
    assert (a+d+f)%2==0
    if u==0 and a%2:return None
    if a%2 and d%2:
        p,q=1,(1 if f>=2 else -1)
    else:p,q=a%2,d%2
    r,z=q-p,-p-q
    x,y=split_sum(N[0,1,0],N[1,0,0],r)
    v,w=split_sum(N[0,1,1],N[1,0,1],z)
    S={(0,0,0):N[0,0,0]%2,(1,1,0):N[1,1,0]%2,(0,0,1):p,(1,1,1):q,
       (0,1,0):x,(1,0,0):-y,(0,1,1):v,(1,0,1):w}
    for k in S:
        assert abs(S[k])<=min(2,N[k]) and (S[k]-N[k])%2==0
    assert all(sum(S[s,t,e]*((s==j)-(-1)**e*(t==j)) for s,t,e in S)==0 for j in (0,1))
    counts={k:(N[k]+S[k])//2 for k in S}
    count=prod(comb(N[k],counts[k]) for k in S)
    assert count*2**8*prod(N[k]+1 for k in S)>=2**len(types)
    assert all(abs(sum(S[k] for k in S if k[0]==j))<=8 for j in (0,1))
    return counts,count


def signed_type_checks():
    profiles=perms=0
    for m in range(5):
        for n in range(5):
            if m+n>7:continue
            for u in range(min(m,n)+1):
                st=[(0,0)]*(m-u)+[(0,1)]*u+[(1,0)]*u+[(1,1)]*(n-u)
                # Epsilon counts within each (s,t) type suffice by conjugation.
                sizes=(m-u,u,u,n-u)
                for odd_counts in product(*(range(v+1) for v in sizes)):
                    if sum(odd_counts)%2:continue
                    types=[]
                    for (s,t),v,k in zip(((0,0),(0,1),(1,0),(1,1)),sizes,odd_counts):
                        types.extend([(s,t,1)]*k+[(s,t,0)]*(v-k))
                    eps=[e for s,t,e in types]
                    targets=[[i for i,(s,t,e) in enumerate(types) if t==j] for j in (0,1)]
                    prof=signed_type_profile(types)
                    P=factorial(m)*factorial(n);even=paircount=moment=0
                    for pa,pb in product(permutations(targets[0]),permutations(targets[1])):
                        cs=cycles(pa+pb);k=len(cs);moment+=4**k;perms+=1
                        if all(sum(eps[i] for i in cy)%2==0 for cy in cs):
                            even+=1;paircount+=2**k
                    assert moment<=P*comb(m+3,3)*comb(n+3,3)
                    # Count all respected colorings separately, then match cells.
                    ctot=0
                    for x in product((1,-1),repeat=m+n):
                        if any(sum(x[i]*((s==j)-(-1)**e*(t==j)) for i,(s,t,e) in enumerate(types)) for j in (0,1)):continue
                        a=sum(x[i]==1 for i in range(m));b=sum(x[i]==1 for i in range(m,m+n))
                        ctot+=factorial(a)*factorial(m-a)*factorial(b)*factorial(n-b)
                    assert ctot==paircount
                    if prof is None:assert even==0
                    else:
                        counts,num=prof;a=sum(v for (s,t,e),v in counts.items() if s==0);b=sum(v for (s,t,e),v in counts.items() if s==1)
                        selected=num*factorial(a)*factorial(m-a)*factorial(b)*factorial(n-b)
                        assert selected*2**8*(m+n+1)**8>=P
                        assert even>0 and even*moment>=selected**2
                    profiles+=1
    return profiles,perms


def consolidation_column_checks():
    profiles=transitions=0
    for n in range(1,7):
        ps=list(permutations(range(n)));CS={p:cycles(p) for p in ps};den=factorial(n-1)
        for mask in range(1<<n):
            inc=Counter()
            for p in ps:
                odd=[c for c in CS[p] if sum((mask>>i)&1 for i in c)%2]
                if len(odd)<=1:inc[p]+=den;transitions+=1;continue
                S=sorted(i for c in odd for i in c);d=den//factorial(len(S)-1)
                for tail in permutations(S[1:]):
                    cyc=[S[0]]+list(tail);out=list(p)
                    for i,j in zip(cyc,cyc[1:]+cyc[:1]):out[i]=j
                    inc[tuple(out)]+=d;transitions+=1
            assert sum(inc.values())==len(ps)*den
            assert max(inc.values())<=(n+1)*den
            assert all(sum(sum((mask>>i)&1 for i in c)%2 for c in CS[p])<=1 for p in inc)
            profiles+=1
    return profiles,transitions


def cut_paths(st,v):
    start=sorted(e for e in st.s if e[0]==v);idx={e:i for i,e in enumerate(start)}
    paths=[];used=set();p=[];mark=[];eps=[]
    for e in start:
        path=[e];f=e
        while f[1]!=v:
            f=st.s[f];path.append(f)
        assert not used.intersection(path);used.update(path);paths.append(path)
        p.append(idx[st.s[f]]);mark.append(any(st.mark(a) for a in path));eps.append(len(path)%2)
        if not mark[-1]:assert eps[-1]==0
    assert len(set(p))==len(p)
    I=[i for i,m in enumerate(mark) if m];idx={i:j for j,i in enumerate(I)}
    rho=[];chains=[]
    for i in I:
        j=p[i];chain=[]
        while not mark[j]:chain.append(j);j=p[j]
        rho.append(idx[j]);chains.append(chain)
    rest=[c for c in cycles(p) if not any(mark[i] for i in c)]
    return paths,p,I,rho,chains,rest,[eps[i] for i in I]


def odd_visits(st):
    return Counter(v for t in st.trails() if len(t)%2 for v in {e[0] for e in t})


def consolidate(st,v,rng,counts):
    paths,p,I,rho,chains,rest,eps=cut_paths(st,v)
    cs=cycles(rho);odd=[c for c in cs if sum(eps[i] for i in c)%2]
    assert len(odd)==odd_visits(st)[v]
    counts['consolidations']+=1
    if len(odd)<=1:return st
    S=sorted(i for c in odd for i in c);rng.shuffle(S);r2=rho.copy()
    for i,j in zip(S,S[1:]+S[:1]):r2[i]=j
    p2=p.copy()
    for i,j in enumerate(r2):p2[(chains[i][-1] if chains[i] else I[i])]=I[j]
    out=st.copy()
    for i,j in enumerate(p2):out.s[paths[i][-1]]=paths[j][0]
    out.validate();assert out.signature()==st.signature() and out.r==st.r
    P2,p3,I2,r3,chains2,rest2,eps2=cut_paths(out,v)
    assert (P2,p3,I2,r3,chains2,rest2,eps2)==(paths,p2,I,r2,chains,rest,eps)
    assert odd_visits(out)[v]==len(odd)%2
    assert all(c<=odd_visits(st)[x] for x,c in odd_visits(out).items())
    # Old even trails and odd trails avoiding v persist as exact arc sets.
    old=[frozenset(t) for t in st.trails()];new=[frozenset(t) for t in out.trails()]
    merged=frozenset(e for t in st.trails() if len(t)%2 and v in {a for a,b in t} for e in t)
    unchanged=[t for t in old if len(t)%2==0 or v not in {a for a,b in t}]
    assert set(new)==set(unchanged+[merged])
    counts['nontrivial_consolidations']+=1
    counts['compressed_unmarked_paths']+=sum(map(len,chains))
    return out


def defect_degree(st):
    m=st.single_pairs();d=Counter()
    for a,b in st.defects():
        x=1 if (a,b) in m else 2;d[a]+=x;d[b]+=x
    return d


def repair(st,T,U):
    # Ordinary existence-only compatible splice; no anchored inverse claim.
    for T,U in ((T,U),(U,T)):
        uv={a for a,b in U};F=next(f for f in U if st.mark(f))
        for e in T:
            if not st.mark(e):continue
            for x in e:
                if x in uv:
                    out=st.copy();out.contact(e,F,x);return out,'contact'
    for T,U in ((T,U),(U,T)):
        uv={a for a,b in U};F=next(f for f in U if st.mark(f))
        for e in T:
            if not st.mark(e):continue
            for x in e:
                for c in st.s:
                    if x not in c:continue
                    y=c[1] if c[0]==x else c[0]
                    if y not in uv:continue
                    assert c not in U;out=st.copy()
                    if c in T:out.contact(c,F,y);return out,'own-cross'
                    if (e[1]==x)!=(c[1]==x):c=out.reverse(c)
                    out.splice(out.anchor(e,x),out.anchor(c,x));out.contact(c,F,y)
                    return out,'third-cross'
    for T,U in ((T,U),(U,T)):
        for E in T:
            if not st.mark(E):continue
            for f0 in U:
                for rev in (False,True):
                    out=st.copy();f=out.reverse(f0) if rev else f0
                    a,b=E;c,d=f
                    assert len({a,b,c,d})==4
                    beta=out.bit(a,d)
                    assert beta is not None and out.bit(c,b) is not None
                    if beta==out.bit(c,b):out.pure_switch(E,f,beta);return out,'pure'
    raise AssertionError('no pair repair')


def active(e,st,H,flag):return st.mark(e) and not set(e)&H and st.A[e[0]]!=flag


def routing(st,H,flag):
    m=Counter();odd=Counter();mixed=False;frozen=[];per_side=[[],[]]
    for t in st.trails():
        ac=[e for e in t if active(e,st,H,flag)];S={st.A[e[0]] for e in ac}
        m.update(st.A[e[0]] for e in ac)
        if len(S)>1:mixed=True
        if len(t)%2:
            if not S:frozen.append(t)
            elif len(S)==1:
                s=next(iter(S));odd[s]+=1;per_side[s].append(t)
    return m,frozen,mixed,odd,per_side


def sparse_state(rng,trial):
    st=random_state(rng,trial)
    if st is None:return None
    if trial%4==0:return st
    r={e for e in st.r if not st.mark(e)};occupied=st.single_pairs()
    for e in combinations(range(len(st.A)),2):
        if e in occupied or not st.mark(e):continue
        bit=st.A[e[0]]
        if rng.random()<rng.choice([0.0,0.02,0.1]):bit=1-bit
        if bit:r.add(e)
    out=State(st.s,r,st.A);out.validate();return out


def adaptive(st,rng,q,L,counts):
    H={v for v,d in defect_degree(st).items() if d>q/2};h0=len(H);flag=None;add=rf=rp=0
    for v in sorted(H):st=consolidate(st,v,rng,counts)
    assert all(odd_visits(st)[v]<=1 for v in H)
    assert len(routing(st,H,flag)[1])<=h0
    while True:
        m,F,mix,odd,P=routing(st,H,flag)
        if flag is None and min(m[0],m[1])<L:
            flag=min((0,1),key=lambda j:(m[j],j));counts['side_freezes']+=1
            assert len(routing(st,H,flag)[1])<=len(F)+L
            m,F,mix,odd,P=routing(st,H,flag)
        if F:
            T=F[0];U=next(t for t in st.trails() if len(t)%2 and t!=T);rf+=1;kind='frozen'
        elif flag is None and not mix and odd[0]%2 and odd[1]%2:
            T,U=P[0][0],P[1][0];rp+=1;kind='routing'
        else:break
        old=st;st,k=repair(st,T,U);st.validate()
        assert st.signature()==old.signature() and st.odd()==old.odd()-2
        d0,d1=defect_degree(old),defect_degree(st)
        assert all(abs(d1[v]-d0[v])<=1 for v in set(d0)|set(d1))
        assert sum(max(0,d1[v]-d0[v]) for v in d1)<=4
        assert all(c<=odd_visits(old)[v] for v,c in odd_visits(st).items())
        m2,F2,mix2,odd2,_=routing(st,H,flag)
        if kind=='frozen':assert len(F2)<len(F)
        else:assert not F2 and (mix2 or not (odd2[0]%2 and odd2[1]%2))
        counts[kind+'_repairs']+=1;counts['repair_'+k]+=1
        for v in sorted(v for v,d in d1.items() if d>q and v not in H):
            before=len(routing(st,H,flag)[1]);st=consolidate(st,v,rng,counts);H.add(v);add+=1
            assert len(routing(st,H,flag)[1])<=before+1
            counts['high_additions']+=1
        assert all(odd_visits(st)[v]<=1 for v in H)
        assert all(d<=q for v,d in defect_degree(st).items() if v not in H)
        assert rf<=h0+add+L and rp<=add+1 and add*q<=8*(rf+rp)
    m,F,mix,odd,_=routing(st,H,flag);assert not F
    if flag is not None and max(m.values(),default=0)<L:
        assert st.odd()<L;counts['small_terminal']+=1
    else:
        assert mix or not(odd[0]%2 and odd[1]%2)
        counts['socket_terminal']+=1
    return st


def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--trials',type=int,default=2000);p.add_argument('--seed',type=int,default=1320261205);a=p.parse_args();rng=random.Random(a.seed)
    print('signed two-type profiles, permutations:',signed_type_checks(),flush=True)
    print('consolidation parity profiles, exact weighted transitions:',consolidation_column_checks(),flush=True)
    C=Counter();states=0
    for t in range(a.trials):
        st=sparse_state(rng,t)
        if st is None:continue
        states+=1
        adaptive(st,rng,rng.randrange(2,9),rng.randrange(1,7),C)
    print('adaptive states:',states,dict(sorted(C.items())),flush=True)
    print('PASS',a.seed)
if __name__=='__main__':main()
