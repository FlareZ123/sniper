#!/usr/bin/env python3
"""Exact replay of sunflower protected lifting and partial four-zero avoidance.
Imports the previously checked three-zero constructive primitives.
"""
from nci_three_zero_agent3 import *
from itertools import permutations, product


def join(F,*xs):
    z=0
    for x in xs:z|=x
    return min(y for y in F if le(z,y))


def common_meet(bags):
    if not bags:return 0
    d=bags[0]
    for z in bags[1:]:d&=z
    assert all(x&y==d for x,y in combinations(bags,2))
    return d


def mass_data(F,bags,prep):
    B,w,stage,A,N,stages=prep;R,K,C,aa,bb=stage;d=common_meet(bags)
    assert R==set().union(*(ideal(F,z) for z in bags))
    A0=int(not d)+sum(v for y,v in A.items() if not y&d)
    N0=sum(v for y,v in N.items() if not y&d)
    m=[];L=[]
    for z in bags:
        Az=int(not d and bool(z))+sum(v for y,v in A.items() if not y&d and y&z)
        Nz=sum(v for y,v in N.items() if not y&d and y&z)
        m.append(Az-Nz);L.append((-(N0-Nz),A0-Az))
        E={x for x in ideal(F,z) if not x&d}
        assert m[-1]==sum(w[x] for x in E)
    assert sum(m)==A0-N0
    return m,L


def admissible_order(order,m,L):
    s=0
    for j in order:
        a,b=L[j]
        if not a<=s<=b:return False
        s+=m[j]
    return True


def orders(F,bags,prep):
    m,L=mass_data(F,bags,prep)
    good=[o for o in permutations(range(len(bags))) if admissible_order(o,m,L)]
    if len(bags)<=3:assert good,(bags,m,L)
    assert all(tuple(reversed(o)) in good for o in good)
    return good


def lift_prepared(F,V,word,prep,stats):
    B,w,stage,A,N,stages=prep;R=stage[0];assert R==V
    S=set()
    for x,e in word:
        assert guarded(S,stage,x,e,w),(F,V,S,x,e,stage,w)
        S=move(S,R,x,e);stats['sunflower_guard_edges']+=1
    assert S==R
    out=word
    for y,st in reversed(stages):out=lift_core(out,y,st,w,stats)
    out=lift_buffers(F,B,out,w)
    assert restrict(out,V)==word
    return out


def slots_word(bags,words,d,slots,delta=None):
    out=[]
    for k,j in enumerate(slots):
        w=delta if j is None else words[j]
        assert w is not None
        out+=w
        if k+1<len(slots):out+=inverse([(x,e) for x,e in w if le(x,d)])
    return out


def top_sunflower(F,bags,words,rng,stats,prep=None,slots=None,delta=None):
    d=common_meet(bags);V=set().union(*(ideal(F,z) for z in bags))
    if prep is None:prep=prepare_top(F,V,rng,stats)
    good=orders(F,bags,prep);assert good
    if slots is None:slots=good[0]
    assert tuple(j for j in slots if j is not None) in good
    if None in slots:assert delta is not None and all(restrict(w,ideal(F,d))==delta for w in words)
    for z,w in zip(bags,words):replay(ideal(F,z),w)
    word=slots_word(bags,words,d,slots,delta);replay(V,word)
    m,L=mass_data(F,bags,prep)
    stats['sunflower_lifts']+=1
    stats['sunflower_mixed']+=int(any(x<0 for x in m) and any(x>0 for x in m))
    stats['sunflower_restricted_orders']+=int(len(good)<len(list(permutations(range(len(bags))))))
    return lift_prepared(F,V,word,prep,stats)


def merge_words(F,domains,words,I):
    V=set().union(*(domains[i]&domains[j] for i,j in combinations(domains,2)))
    assert all(restrict(words[z],domains[z]&V)==restrict(I,domains[z]) for z in domains)
    inds=dict.fromkeys(domains,0);out=[]
    for x,e in I:
        owners=[z for z in domains if x in domains[z]];assert len(owners)>=2
        for z in owners:
            w=words[z];i=inds[z]
            while i<len(w) and w[i][0] not in V:out.append(w[i]);i+=1
            assert i<len(w) and w[i]==(x,e),(z,i,w,(x,e));inds[z]=i+1
        out.append((x,e))
    for z in domains:
        tail=words[z][inds[z]:];assert all(x not in V for x,e in tail);out+=tail
    R=set().union(*domains.values());assert all(restrict(out,domains[z])==words[z] for z in domains)
    replay(R,out);return out


def merge_two(F,a,b,wa,wb):
    I=restrict(wa,ideal(F,a&b));assert I==restrict(wb,ideal(F,a&b))
    if a==b:assert wa==wb;return wa
    return merge_words(F,{a:ideal(F,a),b:ideal(F,b)},{a:wa,b:wb},I)


def two_with_global_slots(F,bag,edges,order,W,delta,rng,stats):
    inc=[e for e in order if bag in e];assert len(inc)==2
    a,b=(edges[e] for e in inc)
    pos=[k for k,e in enumerate(order) if bag not in e][0]
    return top_two(interval(F,bag),a,b,W[inc[0]],W[inc[1]],rng,stats,1<<pos,True)


def four_equal_triple(F,H,rng,stats):
    H=tuple(sorted(H));E=list(combinations(H,2));p={e:e[0]&e[1] for e in E}
    ds={a&b&c for a,b,c in combinations(H,3)};assert len(ds)==1;d=next(iter(ds))
    delta=all_allowed(interval(F,d))
    W={e:outside_fill(interval(F,p[e]),ideal(F,d),delta) for e in E}
    inc={z:[e for e in E if z in e] for z in H}
    localbags={z:[p[e] for e in inc[z]] for z in H}
    domains={z:ideal(F,z) for z in H};preps={};allowed={}
    for z in H:
        V=set().union(*(ideal(F,x) for x in localbags[z]))
        preps[z]=prepare_top(interval(F,z),V,rng,stats)
        allowed[z]=set(orders(interval(F,z),localbags[z],preps[z]))
    order=next((o for o in permutations(E) if all(tuple(inc[z].index(e) for e in o if z in e) in allowed[z] for z in H)),None)
    assert order is not None,(H,allowed)
    I=[]
    for k,e in enumerate(order):
        I+=W[e]
        if k+1<len(order):I+=inverse(delta)
    shared=set().union(*(ideal(F,p[e]) for e in E));replay(shared,I)
    words={}
    for z in H:
        slots=[inc[z].index(e) if z in e else None for e in order]
        words[z]=top_sunflower(interval(F,z),localbags[z],[W[e] for e in inc[z]],rng,stats,preps[z],slots,delta)
        assert restrict(words[z],shared)==restrict(I,domains[z])
    word=merge_words(F,domains,words,I);stats['four_equal_triple']+=1
    stats['four_strict_overlap']+=int(len(set(p.values()))==6 and all(x!=d for x in p.values()))
    return outside_fill(F,set().union(*domains.values()),word)


def three_max_lower(F,M,l,rng,stats):
    M=tuple(sorted(M));E=list(combinations(M,2));p={e:e[0]&e[1] for e in E};d=M[0]&M[1]&M[2]
    below=[z for z in M if le(l,z)];domains={z:ideal(F,z) for z in M}
    shared=set().union(*(ideal(F,p[e]) for e in E));W={};words={};order=E
    if len(below)>=2:
        if le(l,d):delta=solve(interval(F,d),{l},rng,stats)
        else:
            e=tuple(below);assert len(e)==2
            W[e]=solve(interval(F,p[e]),{l},rng,stats);delta=restrict(W[e],ideal(F,d))
        for e in E:
            if e not in W:W[e]=outside_fill(interval(F,p[e]),ideal(F,d),delta)
        stats['three_max_shared_lower']+=1
    else:
        a=below[0];inc=[e for e in E if a in e];other=next(e for e in E if a not in e)
        x,y=(p[e] for e in inc);F_a=interval(F,a)
        if x&l==y&l==d:
            w_l=solve(interval(F,l),{l},rng,stats);delta=restrict(w_l,ideal(F,d))
            W={e:outside_fill(interval(F,p[e]),ideal(F,d),delta) for e in E}
            bags=[x,y,l];ww=[W[inc[0]],W[inc[1]],w_l]
            V=set().union(*(ideal(F,z) for z in bags));prep=prepare_top(F_a,V,rng,stats)
            o=orders(F_a,bags,prep)[0];order=[(inc+[other])[j] for j in o]
            words[a]=top_sunflower(F_a,bags,ww,rng,stats,prep,o,delta)
            stats['three_max_private_sunflower']+=1
        elif join(F_a,x,y,l)<a:
            z=join(F_a,x,y,l);s=l&x;t=l&y;e=l&d
            epsilon=all_allowed(interval(F,e))
            vs=outside_fill(interval(F,s),ideal(F,e),epsilon)
            vt=outside_fill(interval(F,t),ideal(F,e),epsilon)
            delta=outside_fill(interval(F,d),ideal(F,e),epsilon)
            for edge,bag,meet,word in ((inc[0],x,s,vs),(inc[1],y,t,vt)):
                union=ideal(F,meet)|ideal(F,d)
                W[edge]=outside_fill(interval(F,bag),union,merge_two(F,meet,d,word,delta))
            W[other]=outside_fill(interval(F,p[other]),ideal(F,d),delta)
            order=inc+[other]
            P=ideal(F,x)|ideal(F,y);Pword=W[inc[0]]+inverse(delta)+W[inc[1]]+inverse(delta)+delta
            w_l=top_two(interval(F,l),s,t,vs,vt,rng,stats,4,True)
            J=ideal(F,s)|ideal(F,t);I=restrict(Pword,J);assert I==restrict(w_l,J)
            merged=merge_words(F,{'P':P,'L':ideal(F,l)},{'P':Pword,'L':w_l},I)
            w_z=outside_fill(interval(F,z),P|ideal(F,l),merged)
            words[a]=top_lift(F_a,ideal(F,z),w_z,rng,stats)
            stats['three_max_private_proper_join']+=1
        else:return None
    I=[]
    for k,edge in enumerate(order):
        I+=W[edge]
        if k+1<len(order):I+=inverse(delta)
    replay(shared,I)
    for z in M:
        if z not in words:words[z]=two_with_global_slots(F,z,p,order,W,delta,rng,stats)
        assert restrict(words[z],shared)==restrict(I,domains[z])
    out=merge_words(F,domains,words,I)
    return outside_fill(F,set().union(*domains.values()),out)


def three_union_bounded(F,bags,rng,stats,order=None):
    """Win the union of three zero-top ideals with tight signed height.

    If chi is the Euler characteristic of the three-bag nerve, the source
    of every positive move has signed prefix in [min(0,chi-1),max(0,chi-1)].
    For chi=0 the early odd-gap merge is essential.
    """
    M=tuple(sorted(bags));E=list(combinations(M,2));p={e:e[0]&e[1] for e in E};d=M[0]&M[1]&M[2]
    R=set().union(*(ideal(F,x) for x in M));chi=3-sum(bool(x) for x in p.values())+bool(d)
    if d or chi==0:
        delta=all_allowed(interval(F,d));W={e:outside_fill(interval(F,p[e]),ideal(F,d),delta) for e in E}
        order=E if order is None else list(order);I=[]
        for k,e in enumerate(order):
            I+=W[e]
            if k+1<len(order):I+=inverse(delta)
        V=set().union(*(ideal(F,x) for x in p.values()));domains={z:ideal(F,z) for z in M}
        words={z:two_with_global_slots(F,z,p,order,W,delta,rng,stats) for z in M}
        if d:out=merge_words(F,domains,words,I)
        else:
            # Three pair overlaps are nonzero and the triple meet is zero.
            # Each local word has exactly one odd private gap, between its
            # two incident phases. Flush this gap just after its first phase.
            inds=dict.fromkeys(M,0);out=[]
            def flush(z):
                w=words[z];i=inds[z];start=i
                while i<len(w) and w[i][0] not in V:out.append(w[i]);i+=1
                inds[z]=i;return i-start
            for k,e in enumerate(order):
                for x,sign in W[e]:
                    for z in e:
                        assert flush(z)%2==0
                        i=inds[z];assert words[z][i]==(x,sign);inds[z]=i+1
                    out.append((x,sign))
                for z in e:
                    if any(z in f for f in order[k+1:]):assert flush(z)%2==1
            for z in M:assert flush(z)%2==0 and inds[z]==len(words[z])
            assert all(restrict(out,domains[z])==words[z] for z in M)
            stats['early_odd_gap']+=1
    else:
        words={z:solve(interval(F,z),{z},rng,stats) for z in M}
        nz=[e for e in E if p[e]]
        if len(nz)==2:
            a,c=next(e for e in E if not p[e]);b=next(z for z in M if z not in (a,c))
            out=words[a]+inverse(restrict(words[a],ideal(F,a&b)))+words[b]+inverse(restrict(words[b],ideal(F,b&c)))+words[c]
        elif len(nz)==1:
            a,b=nz[0];c=next(z for z in M if z not in (a,b));out=two_word(F,a,b,words[a],words[b])+words[c]
        else:out=sum((words[z] for z in M),[])
    replay(R,out,bags);q=0;lo=min(0,chi-1);hi=max(0,chi-1)
    for x,e in out:
        if e==1:assert lo<=q<=hi,(M,chi,q,e)
        q+=e
        if e==-1:assert lo<=q<=hi,(M,chi,q,e)
    assert q==chi
    stats['bounded_nerve_'+str(chi)]+=1
    return out,chi


def trace_data(F,V,prep):
    B,w,stage,A,N,stages=prep;G=Counter()
    for y,v in A.items():G[frozenset(ideal(F,y)&V)]+=v
    for y,v in N.items():G[frozenset(ideal(F,y)&V)]-=v
    nonprincipal={T:v for T,v in G.items() if v and T and not all(le(x,max(T)) for x in T)}
    return G,nonprincipal


def top_three_trace(F,bags,rng,stats,heuristic=False):
    V=set().union(*(ideal(F,z) for z in bags));prep=prepare_top(F,V,rng,stats)
    B,w,stage,A,N,stages=prep;G,bad=trace_data(F,V,prep)
    if bad and not heuristic:return None
    word,chi=three_union_bounded(F,bags,rng,stats)
    if not bad:
        assert G[frozenset()]==chi-1
    else:
        S=set()
        for x,e in word:
            if not guarded(S,stage,x,e,w):return None
            S=move(S,V,x,e)
        stats['three_trace_heuristic']+=1
    stats['three_trace_lifts']+=1;stats['three_trace_no_outside']+=int(not B)
    return lift_prepared(F,V,word,prep,stats)


def solve4(F,H,rng,stats):
    H=set(H);lo,_=mu(F);assert len(H)<=4 and all(x and lo[x]==0 for x in H)
    if len(H)<=3:return solve(F,H,rng,stats)
    M=maxima(H);U=max(F)
    if len(M)==4:
        if len({a&b&c for a,b,c in combinations(M,3)})!=1:return None
        return four_equal_triple(F,M,rng,stats)
    if len(M)==3:return three_max_lower(F,M,next(iter(H-set(M))),rng,stats)
    if len(M)==2:
        a,b=M;wa=solve(interval(F,a),H&ideal(F,a),rng,stats);wb=solve(interval(F,b),H&ideal(F,b),rng,stats)
        stats['two_max']+=1
        return outside_fill(F,ideal(F,a)|ideal(F,b),two_word(F,a,b,wa,wb))
    z=M[0]
    if z!=U:
        word=solve4(interval(F,z),H,rng,stats)
        return None if word is None else outside_fill(F,ideal(F,z),word)
    M=maxima(H-{U})
    if len(M)==1:
        a=M[0];stats['one_max_principal']+=1
        return top_lift(F,ideal(F,a),solve(interval(F,a),H-{U},rng,stats),rng,stats)
    if len(M)==2:
        a,b=M;wa=solve(interval(F,a),(H-{U})&ideal(F,a),rng,stats);wb=solve(interval(F,b),(H-{U})&ideal(F,b),rng,stats)
        stats['one_max_two_ideal']+=1
        return top_two(F,a,b,wa,wb,rng,stats)
    for a,b in combinations(M,2):
        t=join(F,a,b)
        if t!=U:
            c=next(x for x in M if x not in (a,b));wt=solve(interval(F,t),(H-{U})&ideal(F,t),rng,stats);wc=solve(interval(F,c),{c},rng,stats)
            stats['one_max_proper_pair_join']+=1
            return top_two(F,t,c,wt,wc,rng,stats)
    if len({a&b for a,b in combinations(M,2)})!=1:return top_three_trace(F,M,rng,stats)
    stats['one_max_sunflower']+=1
    return top_sunflower(F,M,[solve(interval(F,x),{x},rng,stats) for x in M],rng,stats)


def star_lattice(k,edges,common=False):
    E=list(edges);bits={e:1<<j for j,e in enumerate(E)};priv=[1<<(len(E)+i) for i in range(k)]
    rows=[*bits.values(),*priv];bags=[]
    for i in range(k):
        b=priv[i]
        for e in E:
            if i in e:b|=bits[e];rows.append(priv[i]|bits[e])
        rows.append(b);bags.append(b)
    F=close(len(E)+k,rows)
    if common:
        bit=1<<(len(E)+k);F=tuple(sorted((*F,*(x|bit for x in F))));bags=[x|bit for x in bags]
    return F,bags


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--seed',type=int,default=354205);parser.add_argument('--random',type=int,default=100);args=parser.parse_args();rng=Random(args.seed);stats=Counter();counts=Counter()
    E=list(combinations(range(4),2));stars=[[e for e in E if i in e] for i in range(4)]
    patterns={tuple(sorted(s,key=o.index)[1] for s in stars) for o in permutations(E)}
    assert patterns==set(product(*stars));print('K4 patterns',len(patterns),flush=True)
    def run(F,H):
        word=solve4(F,H,rng,stats);counts['cases']+=1
        if word is None:counts['outside_theorem']+=1;return
        replay(set(F)-{0},word,H);counts['wins']+=1;counts['moves']+=len(word)
        counts['max_order']=max(counts['max_order'],len(F));counts['max_word']=max(counts['max_word'],len(word))
    def test(F,limit=None):
        lo,_=mu(F);Z=[x for x in F if x and lo[x]==0];trials=list(combinations(Z,4))
        if limit is not None and len(trials)>limit:trials=rng.sample(trials,limit)
        for H in trials:run(F,H)
    for g in range(1,5):
        U=(1<<g)-1
        for bits in range(1<<(U-1)):
            F=(0,)+tuple(x for x in range(1,U) if bits>>(x-1)&1)+(U,)
            if any((x&y) not in F for x in F for y in F):continue
            counts['families']+=1;test(F)
    print('exhaustive',dict(counts),dict(stats),flush=True)
    for _ in range(args.random):
        g=rng.randrange(4,9);U=(1<<g)-1;F=close(g,rng.sample(range(1,U),rng.randrange(4,min(20,U))))
        if len(F)>50:continue
        test(F,25);lo,_=mu(F)
        if lo[U]==0:
            P=[x for x in F if x not in (0,U)]
            triples=[b for b in combinations(P,3) if len({x&y for x,y in combinations(b,2)})==1]
            for bags in rng.sample(triples,min(3,len(triples))):
                words=[all_allowed(interval(F,b)) for b in bags]
                word=top_sunflower(F,bags,words,rng,stats);replay(set(F)-{0},word,{U});counts['general_sunflower']+=1
    E=list(combinations(range(4),2))
    for bits in range(1<<len(E)):
        edges=[e for j,e in enumerate(E) if bits>>j&1]
        if any(not any(i in e for e in edges) for i in range(4)):continue
        # degree-one bags need a genuinely additional private tag; handled
        # below by retaining only zero-Mobius top bags.
        for common in (False,True):
            F,bags=star_lattice(4,edges,common);lo,_=mu(F)
            if all(lo[b]==0 for b in bags):run(F,bags)
    F=close(6,[1,3,4,12,16,48,1|4,4|16]);run(F,(3,12,48,63))
    F=tuple(sorted((*F,*(x|64 for x in F))));run(F,(67,76,112,127))
    # All four signed-height nerve values; exterior resources disjoint from
    # the protected union except in the separately randomized tests.
    F,bags=star_lattice(3,list(combinations(range(3),2)),False);U=max(F)
    F=tuple(sorted((set(F)-{U})|{U+1,2*U+1}))
    out=top_three_trace(F,bags,rng,stats);replay(set(F)-{0},out,set(bags)|{max(F)});counts['structured_trace']+=1
    for chi in (2,3):
        if chi==2:base=[1,3,5,8,24];bags=[3,5,24];g=5
        else:base=[1,3,4,12,16,48];bags=[3,12,48];g=6
        atoms=[1<<(g+j) for j in range(4)];edges=[x|y for x,y in combinations(atoms,2)][:chi+3]
        F=close(g+4,base+atoms+edges);out=top_three_trace(F,bags,rng,stats)
        replay(set(F)-{0},out,set(bags)|{max(F)});counts['structured_trace']+=1
    # Exact three-job arithmetic certificate, including genuinely restricted
    # phase schedules. No lattice hypothesis is used in this finite check.
    for A0 in range(5):
        for N0 in range(5):
            jobs=list(product(range(A0+1),range(N0+1)))
            for J in product(jobs,repeat=3):
                m=[a-b for a,b in J]
                if sum(m)!=A0-N0:continue
                L=[(b-N0,A0-a) for a,b in J]
                good=[o for o in permutations(range(3)) if admissible_order(o,m,L)]
                assert good and all(tuple(reversed(o)) in good for o in good)
                counts['integer_schedules']+=1
                counts['restricted_integer_schedules']+=int(len(good)<6)
    print('PASS',dict(counts),dict(stats),flush=True)

if __name__=='__main__':main()
