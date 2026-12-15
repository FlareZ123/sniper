#!/usr/bin/env python3
"""Finite diagnostics for the tetrad-support affine smoothing theorem."""
import collections
import itertools
import random

def span(basis):
    out=[0]
    for v in basis:
        if v not in out:
            out += [x^v for x in out]
    return out

def components(words,n):
    t=[v for v in words if v.bit_count()==4]
    assert all((u&v).bit_count()%2==0 for u in t for v in t)
    blocks=[]
    for v in t:
        hits=[b for b in blocks if b&v]
        b=v
        for h in hits:
            b |= h
            blocks.remove(h)
        blocks.append(b)
    ans=[]
    for b in blocks:
        ts=[v for v in t if v&b]
        assert all(v&b==v for v in ts)
        pairs=None
        if b.bit_count()>8:
            sigs=collections.defaultdict(int)
            for i in range(n):
                if b>>i&1:
                    sigs[tuple(bool(v>>i&1) for v in ts)] |= 1<<i
            pairs=list(sigs.values())
            assert all(p.bit_count()==2 for p in pairs)
            assert set(ts)=={u|v for u,v in itertools.combinations(pairs,2)}
            assert len(span(ts))==2**(len(pairs)-1)
        ans.append((b,ts,pairs))
    return ans,t

def packing(ts):
    # Small diagnostic only.
    covered={0}
    for v in ts:
        covered.update(x|v for x in list(covered) if not x&v)
    return max(x.bit_count()//4 for x in covered)

def check_code(words,n,representatives):
    blocks,t=components(words,n)
    T=span(t)
    for x in representatives:
        atoms=collections.Counter((x^v).bit_count() for v in T)
        assert sum(atoms.values())==len(T)
        A=0
        for b,ts,pairs in blocks:
            wts=collections.Counter(((x&b)^v).bit_count() for v in span(ts))
            if pairs is None:
                A += len(wts)>1
            else:
                a=sum((x&p).bit_count()!=1 for p in pairs)
                A+=a
                if a<len(pairs):
                    assert len(wts)==a+1 and all(k%2==len(pairs)-a&1 for k in wts)
                    assert max(wts.values())*1==max(collections.Counter((len(pairs)-a+2*v.bit_count()) for v in range(1<<a)).values())*(1<<(len(pairs)-a-1))
                else:
                    assert len(wts)==len([j for j in range(len(pairs)+1) if j%2==((x&b).bit_count()//2)%2])
        changing=[v for v in t if (x^v).bit_count()!=x.bit_count()]
        p=packing(changing)
        assert A*2>=p
        if len({k%4 for k in atoms})==1:
            L=0
            for v in changing:L|=v
            assert L.bit_count()<=8*p
            assert 16*A>=L.bit_count()
        # A generous absolute-constant bound; this is only a sanity check.
        assert max(atoms.values())**2*(A+1)<=64*len(T)**2
    return len(T),len(t)

def success(rows,x,c):
    return all((rows[i]&x).bit_count()%2==c for i in range(len(rows)) if x>>i&1)

def check_tournament(rows):
    n=len(rows); cases=0
    for c in (0,1):
        for d in range(1<<n):
            B=[row^(((d>>i&1)^c)<<i) for i,row in enumerate(rows)]
            solutions=[x for x in range(1<<n) if x.bit_count()%2==1 and all((B[i]&x).bit_count()%2==(d>>i&1) for i in range(n))]
            if not solutions:continue
            C=[solutions[0]^x for x in solutions]
            assert all((u&v).bit_count()%2==0 for u in C for v in C)
            check_code(C,n,[solutions[0]])
            cases+=1
    # Literal diagonal survival, including addition and deletion.
    trades=0
    for x in range(1<<n):
        if not x.bit_count()%2:continue
        c=(x.bit_count()-1)//2%2
        if not success(rows,x,c):continue
        for I in itertools.combinations(range(n),4):
            w=sum(1<<i for i in I)
            if x&w not in (0,w):continue
            y=x^w
            if not success(rows,y,c):continue
            if any((rows[i]&w).bit_count()%2 for i in range(n) if not w>>i&1):continue
            ds=[d for d in range(1<<n) if all((rows[i]&x).bit_count()%2==(d>>i&1) for i in range(n) if not x>>i&1)]
            retained=0
            for d in ds:
                B=[row^(((d>>i&1)^c)<<i) for i,row in enumerate(rows)]
                retained+=all((B[i]&y).bit_count()%2==(d>>i&1) for i in range(n))
            assert retained*(16 if x&w else 1)==len(ds)
            trades+=1
    return cases,trades

def main():
    rng=random.Random(8315081)
    count=0
    for n in range(4,17):
        for _ in range(25):
            basis=[]
            for j in range(100):
                v=rng.randrange(1<<n)
                if v and not v.bit_count()%2 and all(not (v&w).bit_count()%2 for w in basis) and v not in span(basis):
                    basis.append(v)
            words=span(basis)
            check_code(words,n,[rng.randrange(1<<n) for _ in range(8)])
            count+=1
    # Large D_{2k} components and exceptional E7/E8 components.
    for k in range(2,9):
        basis=[3|(3<<(2*j)) for j in range(1,k)]
        check_code(span(basis),2*k,[0,(1<<(2*k))-1]+[rng.randrange(1<<(2*k)) for _ in range(20)])
    for basis,n in [([0b1111000,0b1100110,0b1010101],7),([0b11110000,0b11001100,0b10101010,0b11111111],8)]:
        check_code(span(basis),n,range(1<<n))
    cases=trades=0
    for n in (5,7,9):
        for _ in range(10):
            rows=[0]*n
            for i,j in itertools.combinations(range(n),2):
                if rng.randrange(2):rows[i]|=1<<j
                else:rows[j]|=1<<i
            a,b=check_tournament(rows);cases+=a;trades+=b
    print("PASS",count,"random self-orthogonal codes; large paired and E7/E8 components;",cases,"literal odd affine fibres;",trades,"pure exterior-even quartet trades")
if __name__=="__main__":
    main()
