"""Exact reduced-skeleton and literal DFA diagnostics for 1^a 2^h 1^b."""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations, product
from math import comb


def Q(k):
    return (0,0,1,3)[k] if k <= 3 else 3*k-7


def degree(k,a,b,h):
    return (a+b)*(k-1) if h==1 else (a+b+1)*(k-1)+(h-2)*Q(k)


def primmax(k,a,b,h):
    return 2*(a+b-1)*(k-1)+1 if h==1 else (2*(a+b)-1)*(k-1)+1+(2*h-3)*Q(k)


def reduce_word(w,k,a,b,h):
    """Return skeleton and gap fillers; None iff a forbidden pair occurs."""
    s=a+b; positions=[[i for i,x in enumerate(w) if x==y] for y in range(k)]
    spans={y:(ps[a-1],ps[-b]) for y,ps in enumerate(positions[:-1]) if len(ps)>=s}
    for y,(l,r) in spans.items():
        if any(sum(l<i<r for i in positions[z])>=h for z in range(y+1,k)):
            return None
    marked=set()
    for y,ps in enumerate(positions[:-1]):
        marked.update(ps if y not in spans else ps[:a]+ps[-b:])
    keep=[i for i,y in enumerate(w) if i in marked or any(x<y and l<i<r for x,(l,r) in spans.items())]
    fillers=[]; counts=[]
    for l,r in zip([-1]+keep,keep+[len(w)]):
        f=min((x for x,(u,v) in spans.items() if u<=l and r<=v),default=k-1)
        assert all(w[i]==f for i in range(l+1,r))
        fillers.append(f); counts.append(r-l-1)
    return tuple(w[i] for i in keep),tuple(fillers),tuple(counts)


def fill_primitive(v,fs):
    ans=[]
    for i,f in enumerate(fs):
        l=v[i-1] if i else -1; r=v[i] if i<len(v) else -1
        if l==r==f: return None
        if f!=l and f!=r: ans.append(f)
        if i<len(v): ans.append(r)
    return tuple(ans)


def literal(k,a,b,h,N):
    """Greedy product automaton, no span reduction; exact length counts."""
    patterns=[(x,)*a+(y,)*h+(x,)*b for x,y in combinations(range(k),2)]
    L=a+b+h; root=(0,)*len(patterns)
    @lru_cache(None)
    def trans(st,y):
        u=tuple(t+(p[t]==y) for t,p in zip(st,patterns))
        return None if any(t==L for t in u) else u
    d=Counter({root:1}); out=[]
    for n in range(N+1):
        out.append(sum(d.values())); dd=Counter()
        for st,c in d.items():
            for y in range(k):
                u=trans(st,y)
                if u is not None: dd[u]+=c
        d=dd
    @lru_cache(None)
    def longest(st,last):
        best,count=0,1
        for y in range(k):
            if y==last: continue
            u=trans(st,y)
            if u is None: continue
            m,c=longest(u,y); m+=1
            if m>best: best,count=m,c
            elif m==best: count+=c
        return best,count
    return out,longest(root,-1)


def skeleton(k,a,b,h):
    """Finite status/budget DP; count every reduced path and longest inflation."""
    s=a+b; pairs=list(combinations(range(k),2)); ix={p:i for i,p in enumerate(pairs)}
    out=Counter(); best=-1; count=0
    for mask in range(1<<(k-1)):
        long=tuple((mask>>x)&1 for x in range(k-1))
        root=(0,)*(k-1); zero=(0,)*len(pairs)
        # value: all skeleton count, longest primitive prefix length, count at that length
        d={(root,zero,-1):(1,0,1)}
        for length in range(degree(k,a,b,h)+1):
            dd={}
            for (st,caps,last),(num,pmax,pnum) in d.items():
                A=[x for x in range(k-1) if long[x] and st[x]==a]
                f=min(A,default=k-1)
                if all(not long[x] or st[x]==s for x in range(k-1)):
                    out[length]+=num
                    if pnum:
                        val=pmax+(last!=f)
                        if val>best:best,count=val,pnum
                        elif val==best:count+=pnum
                for y in range(k):
                    small=[x for x in A if x<y]; cc=list(caps)
                    for x in small: cc[ix[x,y]]+=1
                    if any(c>=h for c in cc):continue
                    nextst=[]
                    if y==k-1:
                        if small:nextst.append(st)
                    elif not long[y]:
                        if st[y]<s-1:nextst.append(st[:y]+(st[y]+1,)+st[y+1:])
                    elif st[y]<s:
                        nextst.append(st[:y]+(st[y]+1,)+st[y+1:])
                        if st[y]==a and small:nextst.append(st)
                    for u in nextst:
                        key=(u,tuple(cc),y); on,om,oc=dd.get(key,(0,-1,0))
                        # Inflate previous gap maximally; equal filler at both ends is forbidden.
                        if pnum and not last==y==f:
                            val=pmax+1+(last!=f and y!=f)
                            if val>om:om,oc=val,pnum
                            elif val==om:oc+=pnum
                        dd[key]=(on+num,om,oc)
            d=dd
        assert not any(all(not long[x] or st[x]==s for x in range(k-1)) for st,_,_ in d)
    return [out[i] for i in range(degree(k,a,b,h)+1)],(best,count)


def witness(k,a,b,h):
    s=a+b
    if h==1:
        # degree witness: all lower labels long, disjoint active spans
        v=tuple(y for y in range(k-1) for _ in range(s))
        z=reduce_word(v,k,a,b,h); assert z and z[0]==v
        # primitive witness: all lower labels short
        v=tuple(y for y in range(k-1) for _ in range(s-1))
        z=reduce_word(v,k,a,b,h); return z[0],fill_primitive(z[0],z[1])
    if k==1:return (), (0,)
    F=Fraction; q=h-1; ev=[]
    def span(y,l,r):ev.extend([(F(l),y),(F(r),y)])
    def marks(y,l,r,n):
        ev.extend((F(l)+(F(r)-F(l))*F(i+1,n+1),y) for i in range(n))
    if k==2:
        span(0,0,4);marks(1,0,4,q)
    elif k==3:
        span(0,0,4);span(1,3,7);marks(1,3,4,q-1);marks(2,0,3,q);marks(2,4,7,q)
    else:
        span(0,0,4);span(1,3,7);span(2,6,10);marks(1,3,4,q-1);marks(2,6,7,q-1)
        l,r=F(2),F(8)
        for y in range(3,k-1):
            nl=1+F(1,y-1);nr=9-F(1,y-1)
            span(y,nl,nr);marks(y,nl,l,q-1);marks(y,r,nr,q-1);marks(y,4,6,q);l,r=nl,nr
        marks(k-1,0,l,q);marks(k-1,r,10,q);marks(k-1,4,6,q)
    core=tuple(y for _,y in sorted(ev));v=tuple(y for y in range(k-1) for _ in range(a-1))+core+tuple(y for y in range(k-1) for _ in range(b-1))
    z=reduce_word(v,k,a,b,h);assert z is not None and z[0]==v
    return v,fill_primitive(v,z[1])


def main():
    checks=words=0
    for k in range(1,5):
        for a,b,h in product(range(1,4),range(1,4),range(1,5)):
            if k==4 and (a+b>4 or h>3):continue
            B,P=skeleton(k,a,b,h)
            L=degree(k,a,b,h); lit,LP=literal(k,a,b,h,L+2)
            assert B[-1]>0 and P[0]==primmax(k,a,b,h),(k,a,b,h,B,P)
            assert P==LP,(k,a,b,h,P,LP)
            assert lit==[sum(c*comb(n,i) for i,c in enumerate(B) if i<=n) for n in range(L+3)],(k,a,b,h)
            checks+=1
    for k in range(1,31):
        for a,b,h in product(range(1,5),range(1,5),range(1,8)):
            v,w=witness(k,a,b,h)
            assert w is not None and len(w)==primmax(k,a,b,h) and all(x!=y for x,y in zip(w,w[1:]))
            assert reduce_word(w,k,a,b,h) is not None
            if h>1: assert len(v)==degree(k,a,b,h)
            words+=1
    print('PASS',checks,'independent DFA / skeleton cases;',words,'explicit primitive and pole witnesses')

if __name__=='__main__':main()
