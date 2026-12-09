#!/usr/bin/env python3
"""Exact independent histogram checks for the four-vertex pendant path theorem.
No external dependencies. All finite checks are diagnostics, not proof premises.
"""
from collections import Counter
from itertools import product
import random

# A monomial is (x count,y count). Negative coefficients allowed.
def add(*ps):
    out = Counter()
    for p in ps:
        out.update(p)
    return {k:v for k,v in out.items() if v}

def scale(p,c):
    return {k:c*v for k,v in p.items() if c*v}

def mul(p,q):
    out=Counter()
    for (a,b),c in p.items():
        for (u,v),d in q.items():
            out[a+u,b+v]+=c*d
    return {k:v for k,v in out.items() if v}

def shift(p,k):
    return {(a+k,b+k):v for (a,b),v in p.items()}

def hom(p,s):
    return tuple(sorted((a,b,c) for (a,b),c in p.items() if a+b==s))

ONE={(0,0):1}; X={(1,0):1}; Y={(0,1):1}; Z={(1,1):1}
G=add(Y,scale(X,-1)); OPZ=add(ONE,Z)
G2=mul(G,G)
# Gadget order: root, attachment u, short leaf a, inner b, far leaf c.
FORK_EDGES=((0,1),(1,2),(1,3),(3,4))
FORK_LABELS=(0,1,1,0,1)

def connected_masks(n,edges):
    adj=[0]*n
    for u,v in edges:
        adj[u]|=1<<v;adj[v]|=1<<u
    good=[]
    for mask in range(1,1<<n):
        reach=mask&-mask; frontier=reach
        while frontier:
            low=frontier&-frontier;frontier^=low
            new=adj[low.bit_length()-1]&mask&~reach
            reach|=new;frontier|=new
        if reach==mask:good.append(mask)
    return good

def mon(mask,labels):
    y=sum(labels[i] for i in range(len(labels)) if mask>>i&1)
    return mask.bit_count()-y,y

GADGET_MASKS=connected_masks(5,FORK_EDGES)

def interval_deck(word):
    out=Counter();m=len(word)
    for i in range(m):
        y=0
        for j in range(i,m):
            y+=word[j];out[j-i+1-y,y]+=1
    return dict(out)

def transfer_deck(word,labels=FORK_LABELS):
    """Literal enumeration of intervals and omitted intervals, not a fit to K."""
    out=Counter(interval_deck(word))
    ym=sum(word);m=len(word)
    for mask in GADGET_MASKS:
        x,y=mon(mask,labels)
        if not mask&1:
            out[x,y]+=1;continue
        out[x+m-ym,y+ym]+=1  # omit nothing
        for i in range(m):
            omitted_y=0
            for j in range(i,m):
                omitted_y+=word[j];length=j-i+1
                out[x+m-ym-(length-omitted_y),y+ym-omitted_y]+=1
    return dict(out)

def graph_edges(p):
    # root index 0; gadget 1..4; remaining cycle vertices 5..p+3
    cyc=[0]+list(range(5,p+4))
    return list(FORK_EDGES)+list(zip(cyc,cyc[1:]+cyc[:1]))

def full_deck_masks(masks,bits,n):
    out=[0]*((n+1)*(n+1))
    for mask,size in masks:
        y=(mask&bits).bit_count();out[size*(n+1)+y]+=1
    return tuple(out)

def as_tuple(deck,n):
    out=[0]*((n+1)*(n+1))
    for (x,y),c in deck.items():out[(x+y)*(n+1)+y]=c
    return tuple(out)

def first_profile(bits,n,incidence):
    out=[0]*n
    for i in range(n):
        if bits>>i&1:
            for k,val in enumerate(incidence[i]):out[k]+=val
    return tuple(out)

def canonical(bits,n):
    rev=bits&31
    for i in range(5,n):
        rev|=((bits>>i)&1)<<(n+4-i)
    return min(bits,rev)

def gadget_shell_profile(bits,n):
    return (bits&31,tuple(((bits>>i)&1)+((bits>>(n+4-i))&1) for i in range(5,(n+5)//2)))

def check_full(p,exhaustive_decks=True):
    n=p+4; masks0=connected_masks(n,graph_edges(p));masks=[(s,s.bit_count()) for s in masks0]
    incidence=[[sum(1 for s,k in masks if k==j and s>>i&1) for j in range(1,n+1)] for i in range(n)]
    moment_map={}; deck_map={}; rng=random.Random(p); count=0;deckcount=0
    for bits in range(1<<n):
        if canonical(bits,n)!=bits:continue
        count+=1
        f=first_profile(bits,n,incidence)
        prof=gadget_shell_profile(bits,n)
        assert moment_map.setdefault(f,prof)==prof, (p,bits,"first profile")
        if exhaustive_decks or rng.randrange(128)==0:
            deck=full_deck_masks(masks,bits,n)
            assert deck_map.setdefault(deck,bits)==bits,(p,bits,"deck collision")
            deckcount+=1
            labels=tuple((bits>>i)&1 for i in range(n))
            assert as_tuple(transfer_deck(labels[5:],labels[:5]),n)==deck,(p,bits,"transfer")
    return count,deckcount,len(masks)

def word_for(r,d=None):
    orientation=[i%2 for i in range(r)]
    if d is not None:
        orientation[d]^=1;orientation[d+1]^=1
    return tuple(b for a in orientation for b in (a,1-a))

def check_hard(r):
    assert r%2==0 and r>=2
    base=word_for(r);D0=transfer_deck(base);I0=interval_deck(base)
    A=Counter(mon(mask,FORK_LABELS) for mask in GADGET_MASKS if mask&1)
    assert dict(A)==add(X,mul(Z,mul(add(ONE,Y),add(ONE,X,Z))))
    B=add(scale(ONE,-1),X,scale(Z,2),mul(Z,Y))
    assert add(dict(A),scale(ONE,-1))==mul(OPZ,B)
    M=scale(mul(G,add(X,Z,mul(Z,Y),mul(Z,Z))),-1)
    K=mul(mul(X,X),mul(G,{(0,i):c for i,c in enumerate((1,3,4,3,1))}))
    DD=add(ONE,X,Z,mul(Y,Z))
    assert K==mul(G,add(mul(B,DD),ONE,scale(Z,-1)))
    constant_numerator=mul(G2,add(Z,scale(ONE,-1)))
    common=None;rep_decks=[];H=r//2;n=2*r+5
    for d in range(r-1):
        e=r-2-d;sign=(-1)**d;w=word_for(r,d)
        I=interval_deck(w);D=transfer_deck(w)
        assert mul(OPZ,add(I,scale(I0,-1)))==add(constant_numerator,scale(add(shift(M,d),shift(M,e)),sign))
        c=add(D,scale(add(shift(K,d),shift(K,e)),-sign))
        if common is None:
            common=c
            assert mul(OPZ,add(c,scale(D0,-1)))==mul(add(ONE,scale(shift(dict(A),r-2),-1)),constant_numerator)
        assert c==common,(r,d,"common")
        if d<H:rep_decks.append(D)
    assert len({tuple(sorted(x.items())) for x in rep_decks})==H
    query_classes=[];max_exc=0;checks=0
    for s in range(1,n+1):
        c=hom(common,s);resp=[hom(D,s) for D in rep_decks]
        exc=[a for a in resp if a!=c];assert len(exc)==len(set(exc));assert len(exc)<=3
        max_exc=max(max_exc,len(exc));query_classes.append(resp);checks+=H
    q=(H-1+2)//3
    if q:
        js=list(range(2,H,3))
        if len(js)<q:js.append(H-1)
        assert len(js)==q
        transcripts={tuple(query_classes[2*j+2][d] for j in js) for d in range(H)}
        assert len(transcripts)==H,(r,js,H)
    if H>=3:assert max_exc==3
    return r-1,checks

def root_gadget_minimum():
    """Exhaustive small connected rooted simple graphs and all binary labels.
    Count cancellations at xy=-1 by signed x-exponent Laurent coefficients.
    """
    counts={}
    for n in range(1,6):
        edges=[(u,v) for u in range(n) for v in range(u+1,n)]
        graphs=0;minus=plus=0
        for em in range(1<<len(edges)):
            chosen=[e for j,e in enumerate(edges) if em>>j&1]
            masks=connected_masks(n,chosen)
            if (1<<n)-1 not in masks:continue
            graphs+=1
            roots=[s for s in masks if s&1]
            for labels in product(range(2),repeat=n):
                coeff=Counter()
                for mask in roots:
                    x,y=mon(mask,labels);coeff[x-y]+=(-1)**y
                val={k:v for k,v in coeff.items() if v}
                minus+=val=={0:-1};plus+=val=={0:1}
        counts[n]=(graphs,minus,plus)
    assert counts[1][1:]==(0,0) and counts[2][1:]==(0,0)
    assert counts[3][1]>0 and counts[3][2]==0 and counts[4][2]==0 and counts[5][2]>0
    return counts

if __name__=='__main__':
    total=checks=0
    for r in list(range(2,34,2))+[50,100,150]:
        a,b=check_hard(r);total+=a;checks+=b
    print('PASS hard families:',19,'literal decks:',total,'size comparisons:',checks,flush=True)
    for p in (7,11,13):
        counts=check_full(p,exhaustive_decks=(p<=11))
        print('PASS p',p,'canonical first profiles, literal full decks, connected masks:',counts,flush=True)
    print('PASS root-gadget cancellation census:',root_gadget_minimum(),flush=True)
