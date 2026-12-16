"""General tight-compatible mixed blocks, literal routing and incidence credits.
Uses single_outsider60.py and strict_paving_star60.py. Standard library only.
"""
from collections import Counter
from itertools import combinations
import random
from single_outsider60 import Router, path

# An original arc is (row, outgoing, incoming, role). Split children
# preserve original outgoing labels; a crossed pair receives types L and R.
def split(arcs):
    n=len(arcs)
    assert len({a for _,a,_,_ in arcs})==n
    assert all(arcs[j][2]==arcs[(j+1)%n][1] for j in range(n))
    for i,(p,a,z,t) in enumerate(arcs):
        for j in range(i+1,n):
            q,u,w,v=arcs[j]
            if p!=q: continue
            assert {t,v}=={'C','O'}
            # Switch incoming endpoints of the two arcs; this divides the
            # original label vertices into disjoint directed cycles.
            if t=='C':
                low=[(p,a,w,'L')]+arcs[j+1:]+arcs[:i]
                high=[(p,u,z,'R')]+arcs[i+1:j]
            else:
                low=[(p,u,z,'L')]+arcs[i+1:j]
                high=[(p,a,w,'R')]+arcs[j+1:]+arcs[:i]
            assert len(low)>=2 and len(high)>=2
            return split(low)+split(high)
    return [arcs]


def plan(X,Y,H):
    W=[(x-y)&h for x,y,h in zip(X,Y,H)]
    M=[(y-x)&h for x,y,h in zip(X,Y,H)]
    OX=[next(iter(x-h)) for x,h in zip(X,H)]
    OY=[next(iter(y-h)) for y,h in zip(Y,H)]
    pending={i for i in range(len(X)) if OX[i]!=OY[i]}
    core=[]; blocks=[]
    def edges(include_O):
        d={}
        for i,(ws,ms) in enumerate(zip(W,M)):
            for a in sorted(ws):
                d.setdefault(a,[]).extend((b,(i,'C')) for b in sorted(ms))
        if include_O:
            for i in sorted(pending):
                d.setdefault(OX[i],[]).append((OY[i],(i,'O')))
        return d
    def shortest(d):
        best=None
        # First shortest directed cycle; path() records the arc witness.
        for a,es in d.items():
            for b,iv in es:
                p=path(d,b,a)
                if p is not None:
                    c=[(iv,a,b)]+p
                    if best is None or len(c)<len(best): best=c
        return None if best is None else [(i,a,b,t) for (i,t),a,b in best]
    def consume(c):
        assert len({i for i,a,b,t in c if t=='C'})==sum(t=='C' for _,_,_,t in c)
        assert len({i for i,a,b,t in c if t=='O'})==sum(t=='O' for _,_,_,t in c)
        for i,a,b,t in c:
            if t=='C': W[i].remove(a); M[i].remove(b)
            else: pending.remove(i)
    # Extract pure core cycles first, permitting global before/after scheduling.
    while True:
        c=shortest(edges(False))
        if c is None: break
        consume(c); core.append(c)
    while pending or any(W):
        c=shortest(edges(True)); assert c is not None
        consume(c)
        t=sum(ty=='O' for _,_,_,ty in c); assert t>=1
        blocks.append((c,split(c),t))
    assert not any(M)
    return core,blocks


def rowword(arcs):
    c=arcs[::-1]
    return [i for i,a,b,t in c],[a for i,a,b,t in c],[t for i,a,b,t in c]

class MultiRouter(Router):
    def flexible(self,R,A,T,i):
        assert T[i] in ('L','R')
        b,h=self.B[R[i]],self.H[R[i]]
        a,z=A[i],A[i-1]
        if T[i]=='L':
            assert len(b&h)==self.r-1 and a in h and z not in h
            assert (b-h).isdisjoint(A)
        else:
            assert len(b&h)==self.r-2 and a not in h and z in h
            assert ((b-h)-{a}).isdisjoint(A)
        for j in range(1,len(A)-1):
            q=A[(i+j)%len(A)]
            mid=b-{q}|{z} if q in b else b-{a}|{q}
            assert self.valid(mid)
        return True
    def leaf(self,arcs):
        R,A,T=rowword(arcs); n=len(R); start=len(self.swaps)
        self.check_cycle(R,A)
        want={j:self.B[j]-{A[i]}|{A[i-1]} for i,j in enumerate(R)}
        C=[i for i,t in enumerate(T) if t=='C']
        assert all(self.is_core(R,A,i) for i in C)
        for i,t in enumerate(T):
            if t=='O':
                h=self.H[R[i]]; b=self.B[R[i]]
                assert len(b&h)==self.r-1 and A[i] not in h and A[i-1] not in h
            elif t in ('L','R'): self.flexible(R,A,T,i)
        charged=False
        if len(C)==n:
            charged=self.cycle(R,A)
        elif n==2: self.cheap_leaf(R,A)
        elif len(C)==n-1:
            i=next(i for i,t in enumerate(T) if t!='C')
            R,A=self.rotate(R,A,i); T=T[i:]+T[:i]
            if T[0]=='O': charged=self.cycle(R,A,True)
            elif any(self.safe(R,A,i) for i in range(1,n)):
                self.star(R,A,next(i for i in range(1,n) if self.safe(R,A,i)))
            else:
                # General short-cut rules below also cover one crossing.
                charged=self.boundary_route(R,A,T)
        elif any(self.safe(R,A,i) for i in C):
            self.star(R,A,next(i for i in C if self.safe(R,A,i)))
        else: charged=self.boundary_route(R,A,T)
        assert all(self.B[j]==want[j] for j in R)
        assert len(self.swaps)-start<=n-int(not charged)
        if charged and C and len(C)<n:
            boundary={a for i,t in enumerate(T) if t=='O' for a in (A[i],A[i-1])}
            assert all(self.outsider(R[i]) in boundary for i,t in enumerate(T) if t=='C')
        return charged
    def boundary_route(self,R,A,T):
        n=len(R); C=[i for i,t in enumerate(T) if t=='C']
        f={i:A.index(self.outsider(R[i])) for i in C}; S=set(f.values())
        assert all(f[i] not in (i,(i-1)%n) for i in C)
        q=next((i for i in C if i in S and f[i]!=(i+1)%n),None)
        if q is not None: self.cut(R,A,q,1); return False
        q=next((i for i in C if i in S and (i-1)%n in S and n>=4),None)
        if q is not None: self.cut(R,A,q,n-2); return False
        assert all(T[(i+1)%n]!='C' for i in S if T[i]=='C')
        for i,t in enumerate(T):
            if t not in ('L','R'): continue
            if i in S: self.cut(R,A,i,1); return False
            if (i-1)%n in S: self.cut(R,A,i,n-2); return False
        assert all(T[i]=='O' or T[(i+1)%n]=='O' for i in S)
        self.fallback(R,A); return True


def global_route(X,Y,H,pivot=None):
    Q=MultiRouter(X,H); r=Q.r; k=len(X)
    assert all(len(x&h)==len(y&h)==r-1 for x,y,h in zip(X,Y,H))
    assert Counter(a for x in X for a in x)==Counter(a for y in Y for a in y)
    OX=[next(iter(x-h)) for x,h in zip(X,H)]
    OY=[next(iter(y-h)) for y,h in zip(Y,H)]
    D={i for i in range(k) if OX[i]!=OY[i]}; F=k-len(D); U=len(D)
    core,blocks=plan(X,Y,H)
    before=[]; after=[]; purebad=[]
    def hard(c,O):
        R,A,T=rowword(c); return len(R)==3 and all(O[j]==A[(i+1)%3] for i,j in enumerate(R))
    for c in core:
        if not hard(c,OX): before.append(c)
        elif not hard(c,OY): after.append(c)
        else: purebad.append(c)
    # For a selected dynamic row, arrange all other blocks where that row
    # is a core visit to avoid one of its two outsider values when possible.
    # Each leaf's pure O boundary is known from the original split plan.
    ambiguous=0; own=None
    if pivot in D:
        for B in blocks:
            if any(i==pivot and t=='O' for i,a,b,t in B[0]): own=B; break
        assert own is not None
        early=[]; late=[]
        for B in blocks:
            if B is own: continue
            vals=set()
            for leaf in B[1]:
                if any(i==pivot for i,a,b,t in leaf):
                    vals|={x for i,a,b,t in leaf if t=='O' for x in (a,b)}
            if OX[pivot] not in vals: early.append(B)
            elif OY[pivot] not in vals: late.append(B)
            else: ambiguous+=1; early.append(B)
        blocks=early+[own]+late
    g=0; bad=[0]*k; corebad=[0]*k; mixbad=[0]*k; ownbad=0; crossing=0; hardleaves=0
    for c in before+purebad:
        b=Q.leaf(c); assert b==(c in purebad); g+=not b
        for i,a,z,t in c: bad[i]+=b; corebad[i]+=b
    for B in blocks:
        orig,leaves,t=B; bb=[0]*k
        for leaf in leaves:
            b=Q.leaf(leaf); g+=not b; hardleaves+=b
            for i,a,z,ty in leaf:
                bad[i]+=b; mixbad[i]+=b; bb[i]+=b; crossing+=ty in ('L','R')
                if b and ty=='C':
                    assert any(Q.outsider(i) in (a1,b1) for _,a1,b1,ty1 in leaf if ty1=='O') or all(ty1=='C' for _,_,_,ty1 in leaf)
        assert all(x<=t for x in bb)
        if B is own: ownbad=bb[pivot]
    for c in after:
        assert not Q.leaf(c); g+=1
    assert Q.B==Y
    T=sum(len(x&y) for x,y in zip(X,Y)); W=k*r-T
    c=[len(x&y&h) for x,y,h in zip(X,Y,H)]
    I=Counter(a for i in D for a in (OX[i],OY[i]))
    assert len(Q.swaps)<=W-g and len(Q.swaps)<=W
    for i in range(k):
        assert g+bad[i]>=r-c[i]-(i not in D)
        if i in D: assert corebad[i]==0 and mixbad[i]<=U and g>=r-c[i]-U
        else: assert corebad[i]<=F-1 and mixbad[i]<=I[OX[i]]
    basic=any(F+sum(c)-c[i]>=U for i in D)
    fixed=any(sum(c)-c[i]>=I[OX[i]] for i in range(k) if i not in D)
    if pivot in D:
        assert bad[pivot]<=ambiguous+ownbad
        assert ambiguous<=min(I[OX[pivot]]-1,I[OY[pivot]]-1)
    dyn=pivot in D and T-c[pivot]>=ambiguous+ownbad
    if basic or fixed or dyn: assert len(Q.swaps)<=r*(k-1)
    return {'ok':len(Q.swaps)<=r*(k-1),'g':g,'W':W,'T':T,'U':U,'F':F,'basic':basic,'fixed':fixed,'dyn':dyn,'cross':crossing,'hard':hardleaves,'blocks':len(blocks),'ambiguous':ambiguous,'ownbad':ownbad,'bad':bad,'swaps':len(Q.swaps)}


def generate(rng,r,k,U):
    """Construct compatible roles via random original label cycles, then
    independently choose legal fixed outsiders. Shared active labels can be
    added at other rows' outsiders; anchor overlaps are checked incrementally.
    """
    H=[set() for _ in range(k)]; X=[set() for _ in range(k)]; Y=[set() for _ in range(k)]
    OX=[None]*k; OY=[None]*k; serial=0; pending=set(range(U))
    def fresh(n):
        nonlocal serial
        a=list(range(serial,serial+n)); serial+=n; return a
    # Generate mixed blocks first; allow C+O repeat of a row in the same word.
    for trial in range(200):
        if not pending: break
        os=rng.sample(sorted(pending),rng.randrange(1,min(4,len(pending))+1))
        cs=[i for i in range(k) if len(X[i])<r-1]
        if len(os)==1 and not cs: continue
        cs=rng.sample(cs,rng.randrange(1 if len(os)==1 else 0,len(cs)+1))
        roles=[(i,'O') for i in os]+[(i,'C') for i in cs]
        if len(roles)<2: continue
        rng.shuffle(roles); A=fresh(len(roles)); trialH=[h.copy() for h in H]
        legal=True
        for j,(i,t) in enumerate(roles):
            a,z=A[j],A[j-1]
            if t=='C':
                if (a in (OX[i],OY[i])) or (z in (OX[i],OY[i])): legal=False; break
                trialH[i]|={a,z}
        for j,(i,t) in enumerate(roles):
            if t=='O' and (A[j] in trialH[i] or A[j-1] in trialH[i]): legal=False; break
        if not legal or any(len(h&j)>r-3 for h,j in combinations(trialH,2)): continue
        H=trialH
        for j,(i,t) in enumerate(roles):
            a,z=A[j],A[j-1]
            if t=='C': X[i].add(a); Y[i].add(z)
            else: OX[i]=a; OY[i]=z; pending.remove(i)
    if pending: return None
    # Fill core discrepancies with arbitrary cycle sizes; favor Hamiltonian.
    for _ in range(5*r*k):
        avail=[i for i in range(k) if len(X[i])<r-1]
        if len(avail)<2: break
        R=rng.sample(avail,len(avail) if rng.random()<.8 else rng.randrange(2,len(avail)+1))
        A=fresh(len(R)); trialH=[h.copy() for h in H]
        for j,i in enumerate(R): trialH[i]|={A[j],A[j-1]}
        if any(len(h&j)>r-3 for h,j in combinations(trialH,2)): continue
        H=trialH
        for j,i in enumerate(R): X[i].add(A[j]); Y[i].add(A[j-1])
    for i in range(k):
        same=set(fresh(r-1-len(X[i]))); H[i]|=same; X[i]|=same; Y[i]|=same
        H[i].update(fresh(max(0,r-len(H[i]))))
        if i>=U:
            choices=sorted(set(range(serial))-H[i]); OX[i]=OY[i]=rng.choice(choices) if choices else fresh(1)[0]
        X[i].add(OX[i]); Y[i].add(OY[i])
    return X,Y,H

if __name__=='__main__':
    rng=random.Random(6002); hist=Counter(); worst=None
    for _ in range(220):
        r=rng.randrange(5,12); k=rng.randrange(3,10); U=rng.randrange(1,k+1)
        v=generate(rng,r,k,U)
        if v is None: continue
        R=global_route(*v,pivot=rng.randrange(U))
        hist['cases']+=1; hist['basic']+=R['basic']; hist['fixed']+=R['fixed']; hist['dynamic']+=R['dyn']; hist['high-discrepancy']+=R['T']<r; hist['crossed-leaves']+=R['cross']; hist['hard-leaves']+=R['hard']; hist['majority-changed']+=R['U']>R['F']; hist['zero-agreement']+=R['T']==0
        if not R['ok']:
            hist['not-certified-sharp']+=1
            if worst is None or R['swaps']-r*(k-1)>worst[0]: worst=(R['swaps']-r*(k-1),r,k,U,R,v)
    print(dict(hist)); print('worst',None if worst is None else worst[:5])
    if worst is not None: print('fixture',repr(worst[-1]))
