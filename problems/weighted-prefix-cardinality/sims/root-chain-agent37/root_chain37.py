"""Exact SP-aware unary-chain marker certificates. Standard library only."""
from fractions import Fraction as Q
from itertools import combinations, product
from collections import defaultdict
import random, json

def sp(C):
    C=set(C)
    todo={v[len(u):] for u in C for v in C if len(v)>len(u) and v.startswith(u)}
    seen=set()
    while todo:
        z=todo.pop()
        if not z or z in C:return None
        if z in seen:continue
        seen.add(z)
        for w in C:
            if w.startswith(z):todo.add(w[len(z):])
            if z.startswith(w):todo.add(z[len(w):])
    return seen

def mu(w,p=Q(2,3)):
    return p**w.count('a')*(1-p)**w.count('b')

def in_star(z,C):
    dp={0}
    for i in range(len(z)+1):
        if i not in dp:continue
        for c in C:
            if z.startswith(c,i):dp.add(i+len(c))
    return len(z) in dp

def root_extension(z,C,R):
    return in_star(z,C) or any(z.startswith(r) and in_star(z[len(r):],C) for r in R)

def parts(c):
    core=c.rstrip('a')
    return core,len(c)-len(core)

def neighborhoods(C,R,refined=True):
    out={}
    for c in C:
        x,j=parts(c); S=set()
        for d in C:
            y,h=parts(d)
            if x.endswith(y):z=x[:len(x)-len(y)]
            elif y.endswith(x):z=y[:len(y)-len(x)]
            else:continue
            if not refined or root_extension(z,C,R):S.add(h)
        assert j in S
        out[c]=S
    return out

def prefix_union(V,p):
    V=set(V)
    A=[v for v in V if not any(len(u)<len(v) and v.startswith(u) for u in V)]
    return sum((mu(v,p) for v in A),Q(0))

def gap(C,H,p,literal=False):
    K=max(map(len,C)); I=max(len(c)-len(c.lstrip('a')) for c in C)
    stop=max(K,I+max(H)+1)
    result=p**stop
    for s in range(K,stop):
        if literal:
            V=[]
            for h in H:
                lead=s-h
                if lead<0:continue
                start='a'*lead+'b'
                V.extend(c[len(start):] for c in C if c.startswith(start))
            result+=(1-p)*p**s*(1-prefix_union(V,p))
        else:
            mass=Q(0)
            for h in H:
                i=s-h
                for c in C:
                    ci=len(c)-len(c.lstrip('a'))
                    if ci==i:mass+=mu(c,p)/p**i
            result+=p**s*max(Q(0),1-p-mass)
    return result

def forbidden_gaps(C):
    out=set()
    for c in C:
        pos=[i for i,x in enumerate(c) if x=='b']
        out.update(v-u-1 for u,v in zip(pos,pos[1:]))
    return out

def gap_forbidden(C,H,p):
    # A previous root before the last b cannot cross a missing b-a^s-b factor.
    used=forbidden_gaps(C)
    I=max(len(c)-len(c.lstrip('a')) for c in C)
    stop=max(I+max(H)+1,1+max(used,default=-1))
    result=p**stop
    for s in range(max(H),stop):
        if s in used:continue
        V=[]
        for h in H:
            lead=s-h
            if lead<0:continue
            start='a'*lead+'b'
            V.extend(c[len(start):] for c in C if c.startswith(start))
        result+=(1-p)*p**s*(1-prefix_union(V,p))
    return result

def forbidden_certificates(C,p=Q(2,3)):
    R=sp(C); assert R is not None
    N=neighborhoods(C,R)
    G={c:gap_forbidden(C,N[c],p) for c in C}
    weighted=[]
    for kind in range(3):
        rho=lambda h:Q(1) if kind==0 else p**(-h) if kind==1 else p**h
        total=sum((mu(c,p)*rho(parts(c)[1])*G[c]/sum((p**h*rho(h) for h in N[c]),Q(0)) for c in C),Q(0))
        weighted.append(total)
    deficit=1-sum((mu(c,p) for c in C),Q(0))
    union=prefix_union(C,p)
    assert max(weighted)<=deficit*union,(C,'forbidden_normalized',weighted,deficit,union)
    for c in C:assert G[c]>=gap(C,N[c],p,True)
    return N,weighted

def certificates(C,p=Q(2,3)):
    R=sp(C); assert R is not None
    K=max(map(len,C)); I=max(len(c)-len(c.lstrip('a')) for c in C)
    N=neighborhoods(C,R)
    terminal=sum((mu(c,p) for c in C if max(N[c])==parts(c)[1]),Q(0))*p**K
    horizon=sum((mu(c,p)*p**max(0,max(N[c])-parts(c)[1]+I+1-K)/len(N[c]) for c in C),Q(0))*p**K
    weighted=[]
    for kind in range(3):
        rho=lambda h: Q(1) if kind==0 else p**(-h) if kind==1 else p**h
        total=Q(0)
        for c in C:
            H=N[c]; j=parts(c)[1]
            total+=mu(c,p)*rho(j)*gap(C,H,p,True)/sum((p**h*rho(h) for h in H),Q(0))
        weighted.append(total)
    deficit=1-sum((mu(c,p) for c in C),Q(0))
    assert 0<deficit
    assert terminal<=deficit,(C,'terminal',terminal,deficit)
    assert horizon<=deficit,(C,'horizon',horizon,deficit)
    assert max(weighted)<=deficit,(C,'weighted',weighted,deficit)
    for c in C:
        assert gap(C,N[c],p,True)>=gap(C,N[c],p,False)
    return R,N,deficit,terminal,horizon,weighted

def family(M):
    A='aa'; B='bb'; U='ba'; V='ab'
    C={A*i+t for i in range(M) for t in (B,U,V)}-{B}
    C|={B*j+t for j in range(1,M+1) for t in (A,U,V)}
    C.add(U+A*M)
    return sorted(C)

def root_chain_checks(C,R,N,max_factors=3):
    # Literal positive checks of the necessity implication, independent of
    # root-extension dynamic programming: enumerate actual C* roots.
    roots={'':None}; layer={'':None}
    for _ in range(max_factors):
        nxt={u+c:c for u in layer for c in C}
        assert len(nxt)==len(layer)*len(C)
        for u,c in nxt.items():
            assert u not in roots
            roots[u]=c
        layer=nxt
    chains=defaultdict(list)
    for u,c in roots.items():
        if c is not None:chains[u.rstrip('a')].append((u,c))
    count=0
    for chain in chains.values():
        for u,c in chain:
            for v,d in chain:
                assert parts(d)[1] in N[c]
                count+=1
    return count

def run():
    counts={'ud_codes':0,'rational_certificates':0,'literal_chain_pairs':0,'strict_filtered':0,'strict_union':0}
    W=[''.join(t) for k in range(1,5) for t in product('ab',repeat=k) if 'b' in t]
    test=[]
    for n in range(1,4):
        for C in combinations(W,n):
            R=sp(C)
            if R is not None:test.append(C)
    rng=random.Random(370062)
    for _ in range(300):
        C=set()
        for _ in range(12):
            k=rng.randrange(2,10)
            c=''.join(rng.choice('ab') for _ in range(k))
            if 'b' in c and sp(C|{c}) is not None:C.add(c)
        if C:test.append(tuple(sorted(C)))
    for C0 in test:
      for C in (C0,tuple(c[::-1] for c in C0)):
        counts['ud_codes']+=1
        for p in (Q(1,3),Q(1,2),Q(2,3)):
            R,N,*_=certificates(C,p)
            counts['rational_certificates']+=5
        old=neighborhoods(C,R,False)
        if any(N[c]!=old[c] for c in C):counts['strict_filtered']+=1
        if any(gap(C,N[c],Q(2,3),True)>gap(C,N[c],Q(2,3),False) for c in C):counts['strict_union']+=1
        if len(C)<=3:counts['literal_chain_pairs']+=root_chain_checks(C,R,N)
    fam=[]
    p=Q(2,3);q=1-p
    for M in range(2,17):
        C=family(M); R,N,delta,terminal,_,_=certificates(C,p)
        assert len(C)==6*M and max(map(len,C))==2*M+2
        assert R=={'a'*(2*M)}
        assert all('a' in c and 'b' in c for c in C)
        assert delta==(1-p*q)*p**(2*M)+q**(2*M+2)
        T={c for c in C if max(N[c])==parts(c)[1]}
        assert T==set(C)-{'ba'}
        assert terminal/p**(2*M+2)>Q(1,2)
        oldupper=[]
        for D in (C,[c[::-1] for c in C]):
            J=neighborhoods(D,sp(D),False)
            for c in D:assert gap(D,J[c],p)<=p**(4*M+1)
            b=sum((mu(c,p)*p**(-parts(c)[1])*gap(D,J[c],p) for c in D),Q(0))
            oldupper.append(b/p**(2*M+2))
        fam.append({'M':M,'n':len(C),'K':2*M+2,'deficit_ratio':str(delta/p**(2*M+2)),'new_terminal_ratio':str(terminal/p**(2*M+2)),'old_uniform_rho_upper_ratios':[str(x) for x in oldupper]})
    print(json.dumps({'status':'PASS','counts':counts,'families':fam},indent=2))

if __name__=='__main__':run()
