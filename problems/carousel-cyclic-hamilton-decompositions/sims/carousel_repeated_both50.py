"""Reserve-flexible 5^f q^g bases for terminal repeated-3 lifting."""
from collections import Counter, defaultdict, deque
from math import gcd
from carousel_small_prime_lift50 import W, check, rep, lift
from carousel_five_base_cert50 import angle

def ceil(a,b): return (a+b-1)//b

def reserve_pair(a,b,c,mode):
    n=a*b
    z=next(d for d in range(1,(n+1)//2) if gcd(d,n)==1 and angle(n,d,c,mode))
    return {z,rep(2*z,n)}

def paired_patterns(m,v,c):
    units=[z for z in range(1,(m+1)//2) if gcd(z,m)==1]
    return [W(m,s) for i in range(v//2) for s in (units[i%len(units)],-units[i%len(units)])]+([W(m,c)] if v%2 else [])

def slots(patterns):
    out=[[None]*len(P) for P in patterns]; loc=defaultdict(list)
    for i,P in enumerate(patterns):
        for j,y in enumerate(P):loc[y].append((i,j))
    return out,loc

def put(out,positions,vals):
    assert len(positions)==len(vals)
    for (i,j),d in zip(positions,vals):assert out[i][j] is None;out[i][j]=d

def adjust(out,alt,r):
    for (i,j),a,b in alt:
        s=sum(d for d in out[i] if d is not None)
        out[i][j]=a if (s+a)%r else b
        assert sum(out[i])%r

def designate(patterns,loc,eligible,t):
    loads=Counter();des=[]
    for i,P in enumerate(patterns):
        y=next(y for y in P if eligible(y) and loads[y]<t)
        p=(i,P.index(y));loc[y].remove(p);loads[y]+=1;des.append((y,p))
    return des

def repeat25(b,q,c,mode='full'):
    a=25;n=a*b;hold=reserve_pair(a,b,c,mode);u=(b//q+1)//2
    rows=defaultdict(list);cols=defaultdict(list)
    for d in range(1,(n+1)//2):rows[d%a].append(d);cols[d%b].append(d)
    P=paired_patterns(b,4,5);B,Bpos=slots(P);A,Apos=slots(paired_patterns(a,u,q))
    heldcols={d%b for d in hold};used=set(hold);load=Counter();Balts=[]
    for y,p in designate(P,Bpos,lambda y:y%q and y not in heldcols,1):
        ab=[]
        for r in (1,2):
            d=min((d for d in cols[y] if d%5==r and d not in used),key=lambda d:(load[d%a],d))
            used.add(d);load[d%a]+=1;ab.append(d)
        Balts.append((p,*ab))
    for y,L in Bpos.items():
        if y%q:continue
        mandatory=[d for d in cols[y] if d%5==0]
        vals=(mandatory+[d for d in cols[y] if d%5])[:len(L)]
        put(B,L,vals);used.update(vals)
    Aal=[];special=(5,10)
    # Put possible column-zero forced entries into different patterns.
    for idx,x in enumerate(special):
        mandatory=[d for d in rows[x] if d%q==0 and d not in used]
        assert len(mandatory)<=1
        if mandatory:
            p=next(p for p in Apos[x] if p[0]==idx);Apos[x].remove(p);put(A,[p],mandatory);used.update(mandatory)
    # Block 0 uses row 10, block 1 uses row 5; balance remaining.
    for i in range(u):
        x=10 if i%2==0 else 5
        p=next(p for p in Apos[x] if p[0]==i);Apos[x].remove(p)
        l=[d for d in rows[x] if d%q and d not in used]
        d=l[0];e=next(e for e in l if e%q!=d%q);used.update((d,e));Aal.append((p,d,e))
    for x in special:
        vals=[d for d in rows[x] if d%q and d not in used][:len(Apos[x])]
        put(A,Apos[x],vals);used.update(vals)
    # Fill remaining forced entries, then row--column flow.
    avail={};req={}
    for x,L in Apos.items():
        if x in special:continue
        mandatory=[d for d in rows[x] if d%q==0 and d not in used]
        put(A,L[:len(mandatory)],mandatory);used.update(mandatory)
        del L[:len(mandatory)]
        req[x]=len(L);avail[x]=[d for d in rows[x] if d%q and d not in used]
        assert req[x]<=len(avail[x])
    # Augmenting paths for integral bipartite b-matching; row--column edges capacity 1.
    chosen={x:set() for x in req};owners=defaultdict(set)
    for x in req:
        for _ in range(req[x]):
            Q=deque([('r',x)]);prev={('r',x):None};end=None
            while Q and end is None:
                typ,z=Q.popleft()
                if typ=='r':
                    for d in avail[z]:
                        y=d%b;k=('c',y)
                        if y in chosen[z] or k in prev:continue
                        prev[k]=('r',z)
                        if len(owners[y])<2:end=k;break
                        Q.append(k)
                else:
                    for row in sorted(owners[z]):
                        k=('r',row)
                        if k not in prev:prev[k]=('c',z);Q.append(k)
            assert end is not None
            k=end
            while prev[k] is not None:
                row=prev[k][1];col=k[1];chosen[row].add(col);owners[col].add(row)
                k=prev[k]
                if prev[k] is not None:
                    col=prev[k][1];chosen[row].remove(col);owners[col].remove(row);k=prev[k]
    for x,L in Apos.items():
        if x in special:continue
        vals=[d for d in avail[x] if d%b in chosen[x]];put(A,L,vals);used.update(vals)
    adjust(A,Aal,q)
    # Release unused A alternatives, so their p-multiples are covered by B.
    for p,d,e in Aal:used.remove(e if A[p[0]][p[1]]==d else d)
    for y,L in Bpos.items():
        if not y%q:continue
        pool=[d for d in cols[y] if d not in used]
        mandatory=[d for d in pool if d%5==0]
        assert len(mandatory)<=len(L)
        vals=(mandatory+[d for d in pool if d%5])[:len(L)];put(B,L,vals);used.update(vals)
    adjust(B,Balts,5)
    free=check(n,A+B);assert hold<=free
    return A+B

def simple_q(a,q,c,mode='full',finite=False,seed=0):
    """Large analytic cases; finite=True only searches literal certificates."""
    from random import Random
    rng=Random(seed);n=a*q;s=(a//5+1)//2;h=(a-1)//2
    hold=set() if finite else reserve_pair(a,q,c,mode);H={d%q for d in hold}
    rows=defaultdict(list);cols=defaultdict(list)
    for d in range(1,(n+1)//2):rows[d%a].append(d);cols[d%q].append(d)
    t=ceil(s,q-3 if finite else q-5);R=s+t
    pat=paired_patterns(q,R,5)
    # In certificate search vary scales while retaining balanced quotas.
    if finite:
        units=list(range(1,(q+1)//2));rng.shuffle(units)
        pat=[W(q,z) for i in range(R//2) for z in (units[i%len(units)],-units[i%len(units)])]+([W(q,5)] if R%2 else [])
    B,Bpos=slots(pat);special=a==25 and not finite
    des=designate(pat,Bpos,lambda y:y not in H,t) if special else None
    T=H|{y for y,p in des} if special else set()
    A,Apos=slots([W(a,q)]);used=set(hold)
    # Forced q-multiples, then ordinary balanced fillers and the two extras.
    for x,L in Apos.items():
        forced=[d for d in rows[x] if d%q==0]
        put(A,L[:len(forced)],forced);used.update(forced);del L[:len(forced)]
    fillers=[]
    for j in range(1,h):
        x=-q*j%a;L=Apos[x];assert len(L)==1
        d=(1+2*(q-1)*j//a)*a-q*j
        if finite:
            d=rng.choice([z for z in rows[x] if z not in used])
        elif d in hold:
            d=next(z for z in rows[x] if z not in used and z%q not in T)
        put(A,L,[d]);used.add(d);fillers.append((x,L[0],d));L.clear()
    for x,L in Apos.items():
        if not L:continue
        pool=[d for d in rows[x] if d not in used and d%q not in T]
        d=rng.choice(pool) if finite else pool[0];put(A,L,[d]);used.add(d)
    if sum(A[0])%q==0:
        x,p,d=next((x,p,d) for x,p,d in fillers if any(z not in used and z%q not in T for z in rows[x]))
        e=next(z for z in rows[x] if z not in used and z%q not in T);A[p[0]][p[1]]=e;used.remove(d);used.add(e)
    if des is None:des=designate(pat,Bpos,lambda y:y not in H,t)
    alt=[]
    for y,p in des:
        cls=defaultdict(list)
        for d in cols[y]:
            if d not in used and d%5:cls[d%5].append(d)
        cs=sorted(cls,key=lambda k:-len(cls[k]));assert len(cs)>=2
        d=cls[cs[0]][0];e=cls[cs[1]][0];used.update((d,e));alt.append((p,d,e))
    for y,L in Bpos.items():
        pool=[d for d in cols[y] if d not in used];mandatory=[d for d in pool if d%5==0]
        assert len(mandatory)<=len(L)
        us=[d for d in pool if d%5]
        if finite:rng.shuffle(us)
        vals=(mandatory+us)[:len(L)];put(B,L,vals);used.update(vals)
    adjust(B,alt,5);free=check(n,A+B);assert hold<=free
    return A+B

def tests():
    from carousel_repeated_both_certs50 import CERT
    nreq=0;count=0
    for (a,q),certs in CERT.items():
        n=a*q;assert len(certs)==1;blocks=certs[0]
        free=check(n,blocks);pairs=[u for u in free if rep(2*u,n) in free]
        for c in range(1,n):
            if gcd(c,n)==1:
                assert any(angle(n,u,c,'full') for u in pairs);nreq+=1
        assert any(angle(n,u,9,'nine') for u in pairs);nreq+=1
        for c in (9,27):lift(n,blocks,c,3);count+=1
    for q in (7,11,13,17,19,23):
        for b in (q*q,q*q*q):
            if b>1500:continue
            for c in (9,27):
                B=repeat25(b,q,c,'nine' if c==9 else 'full');lift(25*b,B,c,3);count+=1
    for a in (25,125,625):
        for q in (7,11,13,17,19,23,29,31,37,41):
            if (a,q) in CERT:continue
            for c in (9,27):
                B=simple_q(a,q,c,'nine' if c==9 else 'full');lift(a*q,B,c,3);count+=1
    print('PASS',nreq,'finite reserve requirements;',count,'exact terminal lifts')

if __name__=='__main__':tests()
