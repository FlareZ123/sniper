from itertools import combinations, product
from collections import Counter, deque
from functools import lru_cache

# A state is a tuple of 3-element frozensets, represented as sorted tuples.
def bit(xs): return sum(1<<x for x in set(xs))
def bits(x):
    while x:
        t=x&-x;yield t;x-=t

def neighbors(state,F):
    for i,j in combinations(range(len(state)),2):
        a,b=state[i],state[j]
        for x in bits(a&~b):
            for y in bits(b&~a):
                na=a^x^y;nb=b^x^y
                if na not in F and nb not in F:
                    ns=list(state);ns[i]=na;ns[j]=nb
                    yield tuple(ns)

def path(X,Y,F,depth):
    if X==Y:return [X]
    L={X:None};R={Y:None};frontL={X};frontR={Y}
    for _ in range(depth):
        if len(frontL)<=len(frontR):
            d,other,front=L,R,frontL;left=True
        else:d,other,front=R,L,frontR;left=False
        new=set()
        for u in front:
            for v in neighbors(u,F):
                if v in d:continue
                d[v]=u;new.add(v)
                if v in other:
                    a=[v];b=[v]
                    while L[a[-1]] is not None:a.append(L[a[-1]])
                    while R[b[-1]] is not None:b.append(R[b[-1]])
                    ans=a[::-1]+b[1:]
                    assert len(ans)-1<=depth and ans[0]==X and ans[-1]==Y
                    assert all(q in set(neighbors(p,F)) for p,q in zip(ans,ans[1:]))
                    return ans
        if left:frontL=new
        else:frontR=new
    return None

def packing(F):return all((a&b).bit_count()<=1 for a,b in combinations(F,2))

def outside_pairs(rej,nextlabel):
    # all fixed pairs made of subset of rejected labels and arbitrary outside-cycle labels;
    # outside labels named in order of first appearance.
    for k in (1,2):
        for t in combinations(sorted(rej),k):
            if k==2:yield set(t),nextlabel
            else:
                for z in range(4,nextlabel+1):
                    yield set(t)|{z},max(nextlabel,z+1)

def profiles(repeats):
    # cycle slots 0,1,2,3; repeated rows are opposite slots.
    # choose canonical row pattern A B A C or A B A B.
    c=4
    A=bit([c,0,2]);At=bit([c,1,3]);
    F0={bit([c,1,2]),bit([c,0,3])}
    K0={A,At,bit([c,2,3]),bit([c,0,1])}
    if repeats==2:
        for d in (4,5):
            B=bit([d,1,3]);Bt=bit([d,0,2]);F=F0|{bit([d,2,3]),bit([d,0,1])};K=K0|{B,Bt,bit([d,0,3]),bit([d,1,2])}
            if packing(F) and not (F&K):yield (A,B),(At,Bt),F,K
        return
    for P,n in outside_pairs({2,3},5):
        for Q,_ in outside_pairs({0,1},n):
            B=bit(P|{1});Bt=bit(P|{0});C=bit(Q|{3});Ct=bit(Q|{2});F=set(F0);K=set(K0)|{B,Bt,C,Ct}
            for x in {2,3}-P:F.add(bit(P|{x}))
            for x in {0,1}-Q:F.add(bit(Q|{x}))
            if packing(F) and not (F&K):yield (A,B,C),(At,Bt,Ct),F,K

def certify(X,Y,F,K,d):
    nodes=Counter();seen=set()
    def go(F):
        F=frozenset(F)
        if F in seen:return
        seen.add(F)
        P=path(X,Y,F,d)
        if P is None:raise AssertionError((X,Y,sorted(F),sorted(K)))
        nodes[len(P)-1]+=1
        for t in sorted({t for state in P for t in state}-K-F):
            if all((t&f).bit_count()<=1 for f in F):go(F|{t})
    go(F);return nodes

if __name__=='__main__':
    for r in (1,2):
        count=0;nodes=Counter()
        for X,Y,F,K in profiles(r):
            count+=1;nodes.update(certify(X,Y,F,K,4))
        print('repeat rows',r,'profiles',count,'nodes',sum(nodes.values()),'length counts',sorted(nodes.items()))

def pairings(xs):
    if not xs:yield ();return
    p,*rest=xs
    for q in rest:
        if (p-q)%8 in (1,7):continue
        for tail in pairings([x for x in rest if x!=q]):yield ((p,q),)+tail

def parity_exception():
    raw=0;valid=0;noeven=[];all_no_even=0
    for P in pairings(list(range(8))):
        # Outside-cycle c cannot contribute the required third same-parity pair.
        choices=[]
        for p,q in P:
            cs=set(range(8))-{p,q,(p-1)%8,(q-1)%8}
            if p%2==q%2:cs={c for c in cs if c%2==p%2}
            choices.append(sorted(cs))
        for C in product(*choices):
            raw+=1;F=set();K=set();reject={}
            for (p,q),c in zip(P,C):
                b=(p-1)%8;d=(q-1)%8
                F|={bit([c,p,b]),bit([c,q,d])}
                K|={bit([c,p,q]),bit([c,b,d]),bit([c,b,q]),bit([c,p,d])}
                reject[p]={q,d,c};reject[q]={p,b,c}
            cuts=[(p,q) for p,q in combinations(range(8),2) if p%2==q%2 and p not in reject[q] and q not in reject[p]]
            if not cuts:all_no_even+=1
            if not packing(F) or F&K:continue
            valid+=1
            if not cuts:noeven.append((P,C,F,K))
    print('all-double k4 parity profiles',raw,'valid',valid,'no even cut',len(noeven),'unfiltered no-even',all_no_even)
    assert raw==1936 and all_no_even==0
    if noeven:
        print('first exception',noeven[0])
    return noeven

if __name__=='__main__':parity_exception()

def pairings_s(xs,s):
    if not xs:yield ();return
    p,*rest=xs
    for q in rest:
        if (p-q)%s in (1,s-1):continue
        for tail in pairings_s([x for x in rest if x!=q],s):yield ((p,q),)+tail

def double_profiles(s):
    for P in pairings_s(list(range(s)),s):
        def go(i,n,C):
            if i==len(P):
                yield tuple(C);return
            p,q=P[i]
            for c in sorted(set(range(n+1))-{p,q,(p-1)%s,(q-1)%s}):
                yield from go(i+1,max(n,c+1),C+[c])
        for C in go(0,s,[]):
            X=[];Y=[];F=set();K=set();reject={}
            for (p,q),c in zip(P,C):
                b=(p-1)%s;d=(q-1)%s
                A=bit([c,p,q]);At=bit([c,b,d]);X.append(A);Y.append(At)
                F|={bit([c,p,b]),bit([c,q,d])}
                K|={A,At,bit([c,b,q]),bit([c,p,d])}
                reject[p]={q,d,c};reject[q]={p,b,c}
            if not packing(F) or F&K:continue
            even=any(p%2==q%2 and p not in reject[q] and q not in reject[p] for p,q in combinations(range(s),2))
            yield tuple(X),tuple(Y),F,K,even,P,C

def small_all_double():
    for s in (4,6,8):
        total=0;bad=0;nodes=Counter()
        for X,Y,F,K,even,P,C in double_profiles(s):
            total+=1
            if even:continue
            bad+=1
            nodes.update(certify(X,Y,F,K,3*(s//2-1)))
        print('all-double s',s,'valid profiles',total,'no even cut',bad,'nodes',sum(nodes.values()),'length counts',sorted(nodes.items()))
if __name__=='__main__':small_all_double()
