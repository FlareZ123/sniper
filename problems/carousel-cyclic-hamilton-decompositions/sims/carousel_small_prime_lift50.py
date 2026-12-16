from collections import Counter, defaultdict
from math import gcd

def W(m,c):
    h=(m-1)//2
    def w(l):return [i//2 if i%2==0 else l-1-i//2 for i in range(l)]
    v=w(h+1)+[2*h-i for i in reversed(w(h))]
    return [c*(v[(j+1)%m]-v[j])%m for j in range(m)]

def check(n,blocks):
    used=set()
    for B in blocks:
        k=len(B);assert n%k==0 and gcd(sum(B),n)==k
        assert all(1<=d<=(n-1)//2 and d not in used for d in B) and len(set(B))==k
        used.update(B);s=0;seen=set()
        for d in B:seen.add(s%k);s+=d
        assert len(seen)==k
    assert all(gcd(d,n)==1 for d in range(1,(n+1)//2) if d not in used)
    return set(range(1,(n+1)//2))-used

def rep(x,m):return min(x%m,-x%m)
def reserve(m,free,b):
    for x in range(1,(m+1)//2):
        if 25*x<7*m or (18*x>=7*m if b==9 else 50*x>21*m):continue
        u=b*x%m
        if rep(u,m) in free and rep(2*u,m) in free:return u
    raise ValueError(('no reserve',m,b))

def spare_lift(m,b,u,free,next_b):
    N=m*b;used={rep(u,m),rep(2*u,m)}
    for v in free:
        if rep(2*v,m) not in free or {v,rep(2*v,m)}&used:continue
        for z in range(v,N,m):
            if gcd(z,N)!=1:continue
            x=rep(z*pow(next_b,-1,N),N)
            if 25*x>=7*N and (18*x<7*N if next_b==9 else 50*x<=21*N):
                return {rep(z,N),rep(2*z,N)}
    raise ValueError(('no spare',m,b,next_b))

def match(lists,r,R):
    k=len(lists);t=len(lists[0]);assert k%2==1 and k>=3
    if r==3:
        rows=[];total=0
        for a,b in zip(lists[:-1:2],lists[1:-1:2]):
            aa={i:[x for x in a if x%3==i] for i in (1,2)};bb={i:[x for x in b if x%3==i] for i in (1,2)}
            if len(aa[1])==len(bb[2]):
                A=aa[1]+aa[2];B=bb[2]+bb[1]
            else:
                s=1 if len(aa[1])>len(aa[2]) else 2
                A=[aa[s].pop()]+aa[1]+aa[2];B=[bb[s].pop()]+bb[2]+bb[1];total+=2*s
            rows.extend([A,B])
        last=lists[-1][:];i=next(i for i,v in enumerate(last) if (total+v)%3);last[0],last[i]=last[i],last[0];rows.append(last)
    else:
        rows=[x[:] for x in lists];A=rows[-2];partial=[sum(x[i] for x in rows[:-2])%r for i in range(t)]
        while True:
            vals=[(x+y)%r for x,y in zip(partial,A)];counts=Counter(vals);z,c=counts.most_common(1)[0]
            if c<=t-R:break
            inds=[i for i,v in enumerate(vals) if v==z];i=inds[0];j=next(j for j in inds if (A[j]-A[i])%r);A[i],A[j]=A[j],A[i]
        forbid=[-(x+y)%r for x,y in zip(partial,A)];pool=rows[-1][:];last=[]
        for i,z in enumerate(forbid):
            j=next((j for j,v in enumerate(pool) if v%r!=z),None)
            if j is not None:last.append(pool.pop(j))
            else:
                j=next(j for j,v in enumerate(last) if v%r!=z and forbid[j]!=z);last.append(last[j]);last[j]=pool.pop()
        rows[-1]=last
    out=list(map(list,zip(*rows)));assert all(sum(B)%r for B in out);return out

def lift(m,old,b,r,next_b=None):
    free=check(m,old);u=reserve(m,free,b);N=m*b;h=(b-1)//2;R=(b//r+1)//2;x=u*pow(b,-1,m)%m
    withheld=spare_lift(m,b,u,free,next_b) if next_b else set();rows=defaultdict(list)
    for d in range(1,(N+1)//2):rows[d%m].append(d)
    p=(b+1)//4
    if b in (9,27):p=(b+1)//4 if u<=m//2 else (b+1)//4-(1 if b==9 else 2)
    choices=[]
    for j in range(1,h):
        a=(-m*j+b*x)%N;c=(-m*j-b*x)%N
        choices.append((a if 1<=a<=N//2 else None,c if 1<=c<=N//2 else None))
    forced=sum(c is None for a,c in choices);assert forced<=p<=sum(a is not None for a,c in choices)
    filler=[];more=p-forced
    for a,c in choices:
        if c is None:filler.append(a)
        elif a is not None and more:filler.append(a);more-=1
        else:filler.append(c)
    filler += [m+b*x,m*h-b*x];assert all(1<=d<=N//2 for d in filler)
    pool=defaultdict(list)
    for d in rows[0]+filler:pool[d%b].append(d)
    B=[pool[y].pop() for y in W(b,m)];assert gcd(sum(B),N)==b
    for d in B:rows[d%m].remove(d)
    S={r*j%m for j in range(1,(m+1)//2)};c=2*u%m
    if c*pow(2,-1,m)%m in S:c=-c%m
    scales=[c,-c%m]*(R//2)+([c] if R%2 else [])
    patterns=[W(m,s) for s in scales];out=[[None]*m for _ in patterns];slots=defaultdict(list);adjust=defaultdict(list)
    for i,(s,P) in enumerate(zip(scales,patterns)):
        j0=P.index(s)
        for j,y in enumerate(P):(adjust if j==j0 else slots)[y].append((i,j))
    alternatives={};oldrows={z for B0 in old for a in B0 for z in (a,-a%m)}
    for y in range(1,m):
        pool=rows[y];allowed=[d for d in pool if d not in withheld]
        for i,j in adjust[y]:
            a=next(d for d in allowed if d%r);allowed.remove(a)
            z=next(d for d in allowed if d%r and (d-a)%r);allowed.remove(z);alternatives[i]=(j,a,z)
        mandatory=[d for d in allowed if d%r==0];extra=len(slots[y])-len(mandatory);assert extra>=0
        for d in mandatory:allowed.remove(d)
        fill=mandatory[:]
        for _ in range(extra):
            if r==3 and y in oldrows:
                counts=Counter(d%3 for d in allowed);s=max(counts,key=counts.get);d=next(d for d in allowed if d%3==s)
            else:d=allowed[0]
            allowed.remove(d);fill.append(d)
        for (i,j),d in zip(slots[y],fill):out[i][j]=d;pool.remove(d)
    for i,P in enumerate(out):
        j,a,z=alternatives[i];s=sum(d for d in P if d is not None);d=a if (s+a)%r else z;P[j]=d;rows[d%m].remove(d)
    new=[B]+out
    for B0 in old:
        for sign in (1,-1):new.extend(match([rows[sign*a%m] for a in B0],r,R))
    check(N,new);assert withheld<=check(N,new);return new

if __name__=='__main__':
    count=0
    for m in (11,13,17,19,23,29,31):
        for b in (13,17,19,23,25,27,81,9):
            if gcd(m,b)!=1:continue
            r=next(p for p in (3,5,7,11,13,17,19,23,29,31) if b%p==0)
            try:reserve(m,check(m,[]),b)
            except ValueError:continue
            A=lift(m,[],b,r);count+=1
            for B,R in ((9,3),(27,3),(25,5),(125,5),(81,3)):
                if gcd(m*b,B)!=1:continue
                A=lift(m,[],b,r,B);C=lift(m*b,A,B,R);count+=1
                if R==5 and gcd(m*b*B,9)==1:
                    C=lift(m*b,A,B,R,9);lift(m*b*B,C,9,3);count+=1
    print('PASS',count,'constructive instances')
