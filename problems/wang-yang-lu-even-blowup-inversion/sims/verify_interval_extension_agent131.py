"""Independent literal enumeration of rank-five interval augmentations.
All checked pairs are outside the rank-four single-absorption cover.
"""
import random,itertools

def gram(x,y,alt):
    if alt:
        y=(y&~15)|((y&5)<<1)|((y&10)>>1)
    return (x&y).bit_count()%2

def data(labels,order,alt):
    n=len(labels)
    cols=[sum(((x>>j)&1)<<i for i,x in enumerate(labels)) for j in range(4)]
    basis={}
    for x in cols:
        while x:
            i=x.bit_length()-1
            if i in basis: x^=basis[i]
            else: basis[i]=x;break
    if len(basis)!=4:return None
    def q(x):
        for i in sorted(basis,reverse=True):
            if x>>i&1:x^=basis[i]
        return x
    cross={sum(gram(x,z,alt)<<i for i,z in enumerate(labels)):x for x in range(16)}
    S=[(1<<n)-1]
    for v in order:S.append(S[-1]^(1<<v))
    P=list(map(q,S));ints={}
    for l in range(n):
        for r in range(l+1,n+1):
            I=S[l]^S[r];c=q(I)
            if c:ints.setdefault(c,[]).append((l,r,I))
    return q,cross,S,P,ints

def fast(w1,w2,D,alt):
    q,cross,S,P,ints=D;a,b=q(w1),q(w2);mask=0
    assert a not in P and b not in P
    for s,p in enumerate(P):
        c=a^p
        if c not in ints:continue
        for t,pt in enumerate(P):
            if b^pt!=c:continue
            if s==t:return 3
            for l,r,I in ints[c]:
                assert s not in (l,r) and t not in (l,r)
                x=cross[w1^S[s]^I];y=cross[w2^S[t]^I]
                o=int(s<t)^gram(x,y,alt)^1^int(l<s<r)^int(l<t<r)
                mask|=1<<o
                if mask==3:return mask
    return mask

def brute(w1,w2,labels,order,alt):
    n=len(labels);mask=0
    for l in range(n):
        for r in range(l+1,n+1):
            I=sum(1<<v for v in order[l:r]);neworder=order[:l]+order[l:r][::-1]+order[r:]
            newlabels=[x+16*((I>>i)&1) for i,x in enumerate(labels)]
            # Verify actual corrected core arcs after the added Gram coordinate.
            for i,j in itertools.combinations(range(n),2):
                v,w=order[i],order[j]
                assert (1^gram(labels[v],labels[w],alt)^gram(newlabels[v],newlabels[w],alt))==int(neworder.index(v)<neworder.index(w))
            S=[(1<<n)-1]
            for v in neworder:S.append(S[-1]^(1<<v))
            # For nonzero quotient intervals the 32 cross labels are unique.
            # Keeping every label also handles dependent added columns.
            cross={}
            for x in range(32):
                z=sum(gram(x,y,alt)<<i for i,y in enumerate(newlabels))
                cross.setdefault(z,[]).append(x)
            E=[[(s,x) for s,p in enumerate(S) for x in cross.get(w^p,[])] for w in (w1,w2)]
            for (s,x),(t,y) in itertools.product(*E):
                if s==t:return 3
                mask|=1<<(int(s<t)^gram(x,y,alt))
            if mask==3:return mask
    return mask

def run():
    rng=random.Random(131);tests=pos=strict=0
    for alt in (0,1):
        for _ in range(50):
            labels=[rng.randrange(16) for i in range(12)];order=list(range(12));rng.shuffle(order)
            D=data(labels,order,alt)
            if D is None:continue
            q,cross,S,P,ints=D;diffs={(a^b,a^c) for a,b,c in itertools.product(P,repeat=3)}
            Q=set(q(x) for x in range(1<<12))-set(P);bad=[x for x in range(1<<12) if q(x) in Q]
            for j in range(15):
                if j<5:w1=rng.choice(bad);w2=w1^rng.choice(list(cross))
                elif j<10:
                    c=rng.choice(list(ints));s,t=rng.sample(range(13),2)
                    w1=S[s]^ints[c][0][2]^rng.choice(list(cross));w2=S[t]^ints[c][0][2]^rng.choice(list(cross))
                    if q(w1) not in Q or q(w2) not in Q:continue
                else:w1,w2=rng.choices(bad,k=2)
                f=fast(w1,w2,D,alt);b=brute(w1,w2,labels,order,alt);assert f==b,(f,b,w1,w2,alt)
                tests+=1
                if f==3:
                    pos+=1
                    for z,t in itertools.combinations(sorted(Q),2):
                        ws=(q(w1),q(w2),z,t)
                        if all((a^b,a^c) not in diffs for a,b,c in itertools.combinations(ws,3)):
                            strict+=1;break
    print("tests",tests,"universal rank-five pairs",pos,"pairs extend to no-triple 4-tuple",strict)
    assert tests>1000 and pos>0 and strict>0

if __name__=="__main__":run()
