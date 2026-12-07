"""Terminal multiplication by 3 via target-marked starter partitions."""
from collections import Counter, defaultdict
from math import gcd
from carousel_small_prime_lift50 import W, check, rep

def terminal3(m,old):
    free=check(m,old);N=3*m
    pairs=[u for u in sorted(free) if rep(2*u,m) in free]
    for a in pairs:
        if 4*a<=m or a%3==m%3:continue
        A={a,rep(2*a,m)}
        for z in pairs:
            Z={z,rep(2*z,m)}
            if z%3 or A&Z:continue
            y=next((d for d in free-A-Z if d%3==m%3),None)
            if y is not None:break
        else:continue
        break
    else:raise ValueError(('terminal reserve',m))
    T=[m,m+z,m+2*z if 4*z<m else m-2*z]
    assert gcd(sum(T),N)==3
    rows=defaultdict(list)
    for d in range(1,(N+1)//2):
        if d not in T:rows[d%m].append(d)
    pattern=W(m,m-2*a);slots=Counter(pattern);copies=[];used=set(T)
    for B in old:
        L=[];flex=[]
        for d in B:
            opts=[x for x in rows[d] if x%3]
            L.append(opts[0])
            if len(opts)==2:flex.append((len(L)-1,opts[1]))
        if sum(L)%3==0:
            i,x=flex[0];L[i]=x
        assert sum(L)%3;copies.append(L)
        for d in L:rows[d%m].remove(d)
    pool={}
    for x,k in slots.items():
        l=rows[x];mandatory=[d for d in l if d%3==0]
        vals=(mandatory+[d for d in l if d%3])[:k];assert len(vals)==k and len(mandatory)<=k
        pool[x]=vals
    if sum(sum(L) for L in pool.values())%3==0:
        pool[y]=[d for d in rows[y] if d!=pool[y][0]];assert len(pool[y])==1
    B=[pool[x].pop() for x in pattern]
    new=[T,B]+copies;check(N,new);return new

def pick_terminal_hold(m,b,r,v):
    N=m*b;L=[rep(v+j*m,N) for j in range(b) if gcd(v+j*m,r)==1]
    a=next(x for x in L if 4*x>N and x%3!=N%3)
    z=next(x for x in L if x!=a and x%3==0)
    y=next(x for x in L if x not in (a,z) and x%3==N%3)
    H={a,rep(2*a,N),z,rep(2*z,N),y};assert len(H)==5;return H

def pick_reserves(m,free,b):
    if m==7:
        u=2*b%m;return u,rep(2*u,m)
    for x in range(1,(m+1)//2):
        if 25*x<7*m or 50*x>21*m:continue
        u=b*x%m;A={rep(u,m),rep(2*u,m)}
        if not A<=free:continue
        for v in free-A:
            if rep(2*v,m) in free-A:return u,v
    raise ValueError(('first reserve',m,b))

def pair_alts(pool,d,r):
    cls=defaultdict(list)
    for x in pool:
        if x%r:cls[x%r].append(x)
    L=[x for k in sorted(cls) for x in cls[k][:d]][:2*d];assert len(L)==2*d
    out=list(zip(L[:d],L[d:]));assert all((a-b)%r for a,b in out);return out

def mark_rows(lists,N,upto):
    t=len(lists[0]);covered=set();rows=[]
    for L in lists[:upto]:
        target=[d for d in L if d%3==N%3];other=[d for d in L if d%3!=N%3]
        pos=sorted(set(range(t))-covered)+sorted(covered);A=[None]*t
        for i,d in zip(pos,target+other):A[i]=d
        covered.update(pos[:len(target)]);rows.append(A)
    return rows,covered

def final_matching(partial,L,r,need,N):
    t=len(L);owner=[None]*t
    def aug(i,seen):
        for j,x in enumerate(L):
            if j in seen or (partial[i]+x)%r==0 or i in need and x%3!=N%3:continue
            seen.add(j)
            if owner[j] is None or aug(owner[j],seen):owner[j]=i;return True
        return False
    for i in sorted(range(t),key=lambda i:i not in need):assert aug(i,set())
    A=[None]*t
    for j,i in enumerate(owner):A[i]=L[j]
    return A

def marked_match(lists,r,R,N):
    k=len(lists);t=len(lists[0]);last=lists[-1]
    if R==1:
        rows,cov=mark_rows(lists,N,k-1);U=set(range(t))-cov;A=rows[-1]
        targetlast=[d for d in last if d%3==N%3];assert len(U)<=len(targetlast) and targetlast
        def partial():return [sum(L[i] for L in rows)%r for i in range(t)]
        P=partial()
        if len(U)==len(targetlast):
            if len(U)>=2 and len({P[i] for i in U})==1:
                i,j=sorted(U)[:2];A[i],A[j]=A[j],A[i]
            elif len(U)==1:
                i=next(iter(U))
                if (P[i]+targetlast[0])%r==0:
                    j=next(j for j in range(t) if j!=i and A[j]%3!=N%3);A[i],A[j]=A[j],A[i]
        P=partial()
        if len(set(P))==1:
            allowed=[j for j in range(t) if not(len(U)==len(targetlast)==1 and j in U)]
            i,j=next((i,j) for i in allowed for j in allowed if i<j and (A[i]%3==N%3)==(A[j]%3==N%3))
            A[i],A[j]=A[j],A[i];P=partial()
        # Hall for the full set: distinct forbidden residues among unrestricted positions.
        unrestricted=sorted(set(range(t))-U)
        if len({P[i] for i in unrestricted})==1:
            i,j=next((i,j) for i in unrestricted for j in unrestricted if i<j and (A[i]%3==N%3)==(A[j]%3==N%3))
            A[i],A[j]=A[j],A[i];P=partial()
        rows.append(final_matching(P,last,r,U,N))
    else:
        rows,cov=mark_rows(lists,N,k-2);U=set(range(t))-cov
        L=lists[-2];target=[d for d in L if d%3==N%3];other=[d for d in L if d%3!=N%3]
        assert len(target)>=len(U)
        A=[None]*t
        for i,d in zip(sorted(U)+sorted(cov),target+other):A[i]=d
        P=[sum(L[i] for L in rows)%r for i in range(t)]
        while True:
            vals=[(x+y)%r for x,y in zip(P,A)];z,c=Counter(vals).most_common(1)[0]
            if c<=t-R:break
            I=[i for i in cov if vals[i]==z];i=I[0];j=next(j for j in I if (A[j]-A[i])%r);A[i],A[j]=A[j],A[i]
        rows.append(A);rows.append(final_matching([(x+y)%r for x,y in zip(P,A)],last,r,set(),N))
    out=list(map(list,zip(*rows)));assert all(sum(B)%r and any(d%3==N%3 for d in B) for B in out);return out

def last_lift(m,old,b,r):
    free=check(m,old);u,v=pick_reserves(m,free,b);N=m*b;h=(b-1)//2;R=(b//r+1)//2;x=u*pow(b,-1,m)%m
    held=pick_terminal_hold(m,b,r,v);rows=defaultdict(list)
    for d in range(1,(N+1)//2):rows[d%m].append(d)
    p=(b+1)//4;choices=[]
    for j in range(1,h):
        a=(-m*j+b*x)%N;c=(-m*j-b*x)%N
        choices.append((a if 1<=a<=N//2 else None,c if 1<=c<=N//2 else None))
    forced=sum(c is None for a,c in choices);assert forced<=p<=sum(a is not None for a,c in choices)
    fill=[];more=p-forced
    for a,c in choices:
        if c is None:fill.append(a)
        elif a is not None and more:fill.append(a);more-=1
        else:fill.append(c)
    fill += [m+b*x,m*h-b*x];assert all(1<=d<=N//2 for d in fill)
    pool=defaultdict(list)
    for d in rows[0]+fill:pool[d%b].append(d)
    B=[pool[y].pop() for y in W(b,m)];assert gcd(sum(B),N)==b
    for d in B:rows[d%m].remove(d)
    S={r*j%m for j in range(1,(m+1)//2)};c=2*u%m
    if c*pow(2,-1,m)%m in S:c=-c%m
    scales=[c,-c%m]*(R//2)+([c] if R%2 else []);patterns=[W(m,s) for s in scales]
    out=[[None]*m for _ in patterns];slots=defaultdict(list);adjust=defaultdict(list)
    for i,(s,P) in enumerate(zip(scales,patterns)):
        j0=P.index(s)
        for j,y in enumerate(P):(adjust if j==j0 else slots)[y].append((i,j))
    if R==1:
        candidates=[d for y in range(1,m) if y not in S and y not in (u,-u%m) for d in rows[y] if d not in held and d%3==N%3]
        d=candidates[0];targets=[d]
    else:
        targets=[d for y in range(1,m) if y not in (u,-u%m) for d in rows[y] if d%r==0 and d%3==N%3][:R];assert len(targets)==R
    for i,d in enumerate(targets):
        y=d%m;pos=next(pos for pos in slots[y] if pos[0]==i);slots[y].remove(pos);out[i][pos[1]]=d;rows[y].remove(d)
    alternatives={};oldrows={z for B0 in old for a in B0 for z in (a,-a%m)}
    for y in range(1,m):
        pool=rows[y];allowed=[d for d in pool if d not in held]
        for (i,j),(a,z) in zip(adjust[y],pair_alts(allowed,len(adjust[y]),r)):
            allowed.remove(a);allowed.remove(z);alternatives[i]=(j,a,z)
        mandatory=[d for d in allowed if d%r==0];extra=len(slots[y])-len(mandatory);assert extra>=0
        for d in mandatory:allowed.remove(d)
        vals=mandatory[:]
        for _ in range(extra):
            d=next((d for d in allowed if d%3!=N%3),allowed[0]) if y in oldrows else allowed[0]
            allowed.remove(d);vals.append(d)
        for (i,j),d in zip(slots[y],vals):out[i][j]=d;pool.remove(d)
    for i,P in enumerate(out):
        j,a,z=alternatives[i];s=sum(d for d in P if d is not None);d=a if (s+a)%r else z;P[j]=d;rows[d%m].remove(d)
    new=[B]+out
    for B0 in old:
        for sign in (1,-1):new.extend(marked_match([rows[sign*a%m] for a in B0],r,R,N))
    assert all(any(d%3==N%3 for d in B) for B in new);assert held<=check(N,new)
    return new

def base_hold(a,b,q):
    N=a*b;L=[rep(1+j*a,N) for j in range(b) if gcd(1+j*a,q)==1]
    x=next(x for x in L if 4*x>N and x%3!=N%3)
    z=next(z for z in L if z!=x and z%3==0)
    hold={x,rep(2*x,N),z,rep(2*z,N)}
    C=Counter(rep(d,b) for d in hold)
    y=next(y for y in L if y not in (x,z) and y%3==N%3 and C[rep(y,b)]<2)
    hold.add(y);assert len(hold)==5;return hold

def repeated_base(a,p,b,q):
    from carousel_repeated_both50 import ceil,paired_patterns,slots,put,adjust,designate
    import networkx as nx
    n=a*b;s=(a//p+1)//2;u=(b//q+1)//2;phi=b-b//q;t=ceil(s,phi-7);R=s+t
    held=base_hold(a,b,q);H={d%b for d in held};rows=defaultdict(list);cols=defaultdict(list)
    for d in range(1,(n+1)//2):rows[d%a].append(d);cols[d%b].append(d)
    AP=paired_patterns(a,u,q);BP=paired_patterns(b,R,p);A,Apos=slots(AP);B,Bpos=slots(BP)
    used=set(held);load=Counter();Balt=[];Aalt=[];mark=n%3
    for y,pos in designate(BP,Bpos,lambda y:y%q and y not in H,t):
        pair=[]
        for r in (1,2):
            d=min((d for d in cols[y] if d%p==r and d not in used),key=lambda d:(load[d%a],d));used.add(d);load[d%a]+=1;pair.append(d)
        Balt.append((pos,*pair))
    targets=[d for y in Bpos if y%q==0 for d in cols[y] if d%p==0 and d%3==mark][:R];assert len(targets)==R
    for i,d in enumerate(targets):
        L=Bpos[d%b];pos=next(pos for pos in L if pos[0]==i);L.remove(pos);put(B,[pos],[d]);used.add(d)
    for y,L in Bpos.items():
        if y%q:continue
        mandatory=[d for d in cols[y] if d%p==0 and d not in used]
        vals=(mandatory+[d for d in cols[y] if d%p and d%3!=mark])[:len(L)]
        put(B,L,vals);used.update(vals)
    targets=[d for d in range(q,(n+1)//2,q) if d%p and d%3==mark and d not in used]
    for i in range(u):
        d=next(d for d in targets if d%a in AP[i] and d not in used)
        L=Apos[d%a];pos=next(pos for pos in L if pos[0]==i);L.remove(pos);put(A,[pos],[d]);used.add(d)
    special=(p,2*p)
    for idx,x in enumerate(special):
        mandatory=[d for d in rows[x] if d%q==0 and d not in used];assert len(mandatory)<=1
        if mandatory:
            pos=next(pos for pos in Apos[x] if pos[0]==idx);Apos[x].remove(pos);put(A,[pos],mandatory);used.update(mandatory)
    for i in range(u):
        x=2*p if i%2==0 else p;pos=next(pos for pos in Apos[x] if pos[0]==i);Apos[x].remove(pos)
        l=[d for d in rows[x] if d%q and d not in used];d=l[0];e=next(e for e in l if (e-d)%q);used.update((d,e));Aalt.append((pos,d,e))
    for x in special:
        vals=[d for d in rows[x] if d%q and d not in used][:len(Apos[x])];put(A,Apos[x],vals);used.update(vals)
    K=(b-1)//2-u-5;F=(a+1)//2+2*(R-1)*(u-1);C=ceil(F,K)
    graph=nx.DiGraph();avail={}
    for x,L in Apos.items():
        if x in special:continue
        mandatory=[d for d in rows[x] if d%q==0 and d not in used]
        put(A,L[:len(mandatory)],mandatory);used.update(mandatory);del L[:len(mandatory)]
        graph.add_edge('source',('r',x),capacity=len(L));avail[x]=[d for d in rows[x] if d%q and d not in used]
        for d in avail[x]:graph.add_edge(('r',x),('c',d%b),capacity=1);graph.add_edge(('c',d%b),'sink',capacity=C)
    flow,sol=nx.maximum_flow(graph,'source','sink');assert flow==sum(len(Apos[x]) for x in avail)
    for x,L in avail.items():
        vals=[d for d in L if sol[('r',x)][('c',d%b)]];put(A,Apos[x],vals);used.update(vals)
    adjust(A,Aalt,q)
    for pos,d,e in Aalt:used.remove(e if A[pos[0]][pos[1]]==d else d)
    for y,L in Bpos.items():
        if not y%q:continue
        pool=[d for d in cols[y] if d not in used];mandatory=[d for d in pool if d%p==0]
        assert len(mandatory)<=len(L);vals=(mandatory+[d for d in pool if d%p])[:len(L)];put(B,L,vals);used.update(vals)
    adjust(B,Balt,p);new=A+B;assert held<=check(n,new);assert all(any(d%3==mark for d in L) for L in new);return new

def simple5_base(b,q):
    from carousel_repeated_both50 import ceil
    n=5*b;h=(b-1)//2;M=(b//q+1)//2;G=ceil(M,4);mark=n%3
    L=[rep(1+5*j,n) for j in range(b) if gcd(1+5*j,q)==1]
    x=next(x for x in L if 4*x>n and x%3!=mark);H={rep(x,b),rep(2*x,b)}
    z=next(z for z in L if z%3==0 and not H&{rep(z,b),rep(2*z,b)})
    H|={rep(z,b),rep(2*z,b)};y=next(y for y in L if y%3==mark and rep(y,b) not in H)
    hold={x,rep(2*x,n),z,rep(2*z,n),y};assert len(hold)==5
    heldcols={d%b for d in hold};targets=defaultdict(list)
    for r in range(1,5):
        for _ in range(G):
            d=next(d for d in range(r,(n+1)//2,5) if d%3==mark and d%q and d%b not in heldcols)
            targets[r].append(d);heldcols.add(d%b)
    reserve=hold|{d for L in targets.values() for d in L};assert len(heldcols)==len(reserve)
    cols=defaultdict(list)
    for d in range(1,(n+1)//2):cols[d%b].append(d)
    pat=W(b,5);counts=Counter(pat);pool={};filler={};load=Counter()
    for y,k in counts.items():
        forced=[d for d in cols[y] if d%5==0];pool[y]=forced[:]
        if k>len(forced):
            assert k==len(forced)+1;filler[y]=[d for d in cols[y] if d%5 and d not in reserve]
    fixed={}
    for y in sorted(filler,key=lambda y:(len(filler[y])>1,y)):
        d=min(filler[y],key=lambda d:(load[d%5],d));fixed[y]=d;load[d%5]+=1
    if sum(fixed.values())%5==0:
        y=next(y for y,L in filler.items() if len(L)>1);fixed[y]=next(d for d in filler[y] if d!=fixed[y])
    for y,d in fixed.items():pool[y].append(d)
    B=[pool[y].pop() for y in pat];new=[B];rem=set(range(1,(n+1)//2))-set(B)-hold
    for r in range(1,5):
        L=sorted(d for d in rem if d%5==r);nu=[d for d in L if d%q==0];us=[d for d in L if d%q];T=targets[r][:]
        while len(nu)>=4:
            d=T.pop();us.remove(d);new.append(nu[:4]+[d]);nu=nu[4:]
        if nu:
            d=T.pop();us.remove(d);g=nu+[d]
            while len(g)<4:g.append(us.pop())
            e=next(e for e in us if (sum(g)+e)%q);new.append(g+[e])
    assert hold<=check(n,new);assert all(any(d%3==mark for d in L) for L in new);return new
