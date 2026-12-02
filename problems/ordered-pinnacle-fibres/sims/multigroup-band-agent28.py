from itertools import product, permutations
from collections import Counter


def states(groups, barriers, d):
    g=len(groups)
    def walk(a,seq):
        if len(seq)==d:
            return [seq+tuple(sum(a[:j]) for j in range(1,g))]
        ans=[]; start=0
        for i,num in enumerate(a):
            if num:
                b=list(a); b[i]-=1
                for rank in range(start,start+num):
                    ans.extend(walk(b,seq+(rank,)))
            start+=num
            if i<g-1:start+=barriers[i]
        return ans
    return walk(groups,())


def prediction(groups,barriers,d):
    if len(groups)==1 or d<=1:return 'D'
    if d>min(groups[0],groups[-1]):return 'U'
    if d>min(groups) or d>min(barriers)+1:return 'N'
    return 'L'


def kind(codes):
    # Upper-set bit signatures: a join exists iff intersection is a principal upper set.
    n=len(codes)
    if not n:return 'empty'
    m=len(codes[0])
    minima=tuple(map(min,zip(*codes))) if m else ()
    maxima=tuple(map(max,zip(*codes))) if m else ()
    S=set(codes)
    assert len(S)==n
    if minima not in S or maxima not in S:return 'U'
    full=(1<<n)-1
    masks=[]
    for i in range(m):
        eq={}
        for j,c in enumerate(codes):eq[c[i]]=eq.get(c[i],0)|(1<<j)
        z=0; row={}
        for x,b in sorted(eq.items(),reverse=True):z|=b;row[x]=z
        masks.append(row)
    ups=[]
    for c in codes:
        z=full
        for i,x in enumerate(c):z &= masks[i][x]
        ups.append(z)
    inv={a:i for i,a in enumerate(ups)}
    assert len(inv)==n
    for i,a in enumerate(ups):
        for b in ups[:i]:
            if a&b not in inv:return 'N'
    # Join-prime test for join-irreducibles (finite lattices).
    lowers=[0]*n
    for i,a in enumerate(ups):
        while a:
            b=a&-a;j=b.bit_length()-1;lowers[j]|=1<<i;a-=b
    lower_signatures=set(lowers)
    for j in range(n):
        low=lowers[j] & ~(1<<j)
        if not low:continue
        if low not in lower_signatures:continue
        bad=[a for i,a in enumerate(ups) if not (lowers[i]>>j)&1]
        for i,a in enumerate(bad):
            for b in bad[:i]:
                k=inv[a&b]
                if (lowers[k]>>j)&1:return 'L'
    return 'D'


def lex_witness(groups,barriers,d):
    if prediction(groups,barriers,d)!='N':return None
    a=list(groups); g=len(a)
    internal=next((j for j in range(1,g-1) if a[j]<d),None)
    if internal is not None:
        j=internal;L=a[j];t=L+1;prefix=(0,)*(d-t);a[0]-=d-t
        A=sum(a[:j])+sum(barriers[:j])
        right=A+L+barriers[j]
        p=prefix+(0,)+(A-1,)*L
        q=prefix+(A,)*L+(0,)
        u=prefix+(A,)*L+(A+barriers[j],)
        v=prefix+(right,)+(A,)*L
    else:
        j=min(range(g-1),key=lambda j:barriers[j]);B=barriers[j];t=B+2
        prefix=(0,)*(d-t);a[0]-=d-t
        A=sum(a[:j])+sum(barriers[:j]);L=a[j];w=B+1
        p=prefix+(A,)*w+(A+L-1,)
        q=prefix+(A+L+B,)+(A,)*w
        u=prefix+(A+L+B,)+(A,)*(w-1)+(A+L,)
        v=prefix+(A+L+B,)*w+(A+L-1,)
    return p,q,u,v


def test():
    cases=Counter();codes_total=0;witnesses=0
    for g in range(1,5):
        for a in product(range(1,5),repeat=g):
            if sum(a)>8:continue
            for b in product(range(1,4),repeat=g-1):
                for d in range(min(3,sum(a))+1):
                    if d<=1 and any(x!=1 for x in b):continue
                    if d==2 and any(x>2 for x in b):continue
                    c=states(a,b,d);pred=prediction(a,b,d);actual=kind(c)
                    assert actual==pred,(a,b,d,pred,actual)
                    codes_total+=len(c);cases[actual]+=1
                    if pred=='N':
                        p,q,u,v=lex_witness(a,b,d)
                        lookup={x[:d]:x for x in c}
                        P,Q,U,V=(lookup[x] for x in (p,q,u,v))
                        z=tuple(map(max,zip(P,Q)))
                        w=tuple(map(min,zip(U,V)))
                        assert all(x<=y for x,y in zip(z,w))
                        assert not any(all(x<=y<=v for x,y,v in zip(z,C,w)) for C in c)
                        witnesses+=1
        print('groups',g,'cases',dict(cases),'codes',codes_total,'witnesses',witnesses,flush=True)
    print('PASS')

if __name__=='__main__':test()
