"""Chronological blocker and support refinement of mask_bound92."""
from mask_bound92 import *

# Enhanced necessary supports, using chronological exterior blockers.
def supported_mask(c,w,mask):
    n=len(c);e,O,D,caps=initial(c)
    data=mask_data(c,w,mask)
    if data is None:return None
    T,U,V,caps=data
    N=len(w); ext={}; counts=Counter();r=0
    for i,d in enumerate(w):
        if mask>>i&1:
            j=n+e-1-r-d;r+=1;ext[i]=j;counts[j]+=1
    # Greedy earliest possible mixed closes after relaxing actual carries to
    # initial cap, endpoint support and parity. This is complete for the
    # relaxed mixed-only scheduling problem, not for the original history.
    pending=[];blocked={}; mixed_slots={j:set() for j in U[0]|U[1]}
    for i,d in enumerate(w):
        if i in ext:
            j=ext[i]
            if pending and j<=pending[-1]:return None
            if counts[j]==1:pending.append(j)
        else:
            blocked[i]=pending[-1] if pending else -1
            if pending:
                j=pending[-1];pi=d%2
                if j in U[pi] and d<=caps[pi][j] and j+d in O and j+d<n:
                    pending.pop()
    if pending:return None
    # Actual mixed closes lie in their open/next-lower-exterior window, and
    # cannot precede their greedy close. Record greedy times separately.
    pending=[];earliest={};opened={}
    for i,d in enumerate(w):
        if i in ext:
            j=ext[i]
            if counts[j]==1:pending.append(j);opened[j]=i
        elif pending:
            j=pending[-1];pi=d%2
            if j in U[pi] and d<=caps[pi][j] and j+d in O and j+d<n:
                earliest[j]=i;pending.pop()
    for j in opened:
        deadline=next((i for i in range(opened[j]+1,N) if i in ext and ext[i]<j),N)
        pi=0 if j in U[0] else 1
        mixed_slots[j]={i for i in range(earliest[j],deadline) if i not in ext and w[i]%2==pi
                         and w[i]<=caps[pi][j] and j+w[i]<n and j+w[i] in O
                         and blocked[i]<=j}
        if not mixed_slots[j]:return None
    slots=[tuple(i for i in range(N) if i not in ext and w[i]%2==pi) for pi in range(2)]
    # Each internal-only pair cannot straddle a known exterior event with
    # smaller label. Both events in same gap between such barriers, and
    # earlier displacement strictly larger than later.
    sup={}
    for j in T:
        seg=0; groups=defaultdict(list)
        for i,d in enumerate(w):
            if i in ext:
                if ext[i]<j:seg+=1
            elif j>blocked[i] and d<=caps[d%2][j] and j+d<n and j+d in O:
                groups[seg].append(i)
        S=[set(),set()]
        for I in groups.values():
            for i in I:
                if any((w[i]%2!=w[k]%2) and (i<k and w[i]>w[k] or k<i and w[k]>w[i]) for k in I):
                    S[w[i]%2].add(i)
        if not S[0] or not S[1]:return None
        sup[j]=S
    for pi in range(2):
        for j in U[pi]:
            s=[set(),set()];s[pi]=mixed_slots[j];sup[j]=s
    return T,U,slots,sup


def permanent_rows(row_masks,m):
    """Rectangular injection count; rows labeled, cols labeled."""
    # DP over subsets of the rows, process columns.
    s=len(row_masks)
    if not s:return 1
    if s>m:return 0
    dp={0:1}; allrows=(1<<s)-1
    for i in range(m):
        active=sum(1<<j for j,R in enumerate(row_masks) if R>>i&1)
        nd=dict(dp)
        for a,f in dp.items():
            opts=active&~a
            while opts:
                b=opts&-opts;opts-=b
                nd[a|b]=nd.get(a|b,0)+f
        dp=nd
    return dp.get(allrows,0)


def feasible_matching(row_masks,available):
    """Augmenting-path test for a 0-1 bipartite matching."""
    owner={}
    def augment(j,seen):
        opts=row_masks[j]&available
        while opts:
            b=opts&-opts;opts-=b
            if b in seen:continue
            seen.add(b)
            if b not in owner or augment(owner[b],seen):owner[b]=j;return True
        return False
    return all(augment(j,set()) for j in sorted(range(len(row_masks)),key=lambda j:(row_masks[j]&available).bit_count()))


def projection_small(row_sel,row_other,m):
    """Exact partial matching projection with arbitrary support.
    Count partial assignments by occupied columns, and test existential
    matchability of all unrecorded rows on the complement.
    """
    rows=sorted(row_sel,key=int.bit_count);dp={0:1};full=(1<<m)-1
    for R in rows:
        nd={}
        for a,f in dp.items():
            opts=R&~a
            while opts:
                b=opts&-opts;opts-=b
                nd[a|b]=nd.get(a|b,0)+f
        dp=nd
    return sum(f for a,f in dp.items() if feasible_matching(row_other,full^a))


@lru_cache(maxsize=None)
def root_upper(d,precision=24):
    """Ceiling of 2**precision * (d!)**(1/d), entirely integer."""
    if d<=0:return 0
    Q=1<<precision; v=factorial(d)*Q**d
    lo=0;hi=d*Q+1
    while hi-lo>1:
        mid=(lo+hi)//2
        if mid**d>=v:hi=mid
        else:lo=mid
    return hi


def bregman_upper(rows,m,precision=24):
    """Exact rational upward rounding of Bregman after adding dummy rows."""
    s=len(rows)
    if not s:return 1
    if s>m or any(r==0 for r in rows):return 0
    Q=1<<precision;prod=1
    for r in rows:prod*=root_upper(r.bit_count(),precision)
    prod*=root_upper(m,precision)**(m-s)
    return prod//(Q**m*factorial(m-s))


def general_projection(sel,other,m,limit=14):
    if any(not r for r in sel+other):return 0
    if len(sel)+len(other)!=m:return 0
    if not feasible_matching(sel+other,(1<<m)-1):return 0
    if m<=limit:return projection_small(sel,other,m)
    # Either the partial injection bound or full permanent bound; no
    # division by an unproved multiplicity of unselected completions.
    return min(bregman_upper(sel,m),bregman_upper(sel+other,m))


def supported_capacity(c,w,mask,limit=14):
    old=mask_capacity(c,w,mask)
    if old[-1]==0:return old[-1]
    data=supported_mask(c,w,mask)
    if data is None:return 0
    T,U,slots,sup=data
    R=[{},{}]
    for pi in range(2):
        for j in T|U[pi]:
            R[pi][j]=sum(1<<k for k,i in enumerate(slots[pi]) if i in sup[j][pi])
    def proj(S0):
        S=[S0,T-S0];f=1
        for pi in range(2):
            f*=general_projection([R[pi][j] for j in S[pi]],
                [R[pi][j] for j in ((T|U[pi])-S[pi])],len(slots[pi]),limit)
        return f
    ans=min(old[-1],proj(T),proj(set()))
    # Choose a parity with fewer supported slots per label; all choices
    # are valid one-event skeletons, so optimization need not be exhaustive.
    S0={j for j in T if R[0][j].bit_count()<=R[1][j].bit_count()}
    ans=min(ans,proj(S0))
    if len(T)<=7:
        J=sorted(T)
        for a in range(1<<len(J)):
            S0={j for k,j in enumerate(J) if a>>k&1}
            ans=min(ans,proj(S0))
    return ans


def audit_supported(N,wide):
    ct=words=masked=improved=cert=0;ex=[]
    for n in range(1,N+1):
        for c in product((0,2),repeat=n):
            if c[0]==0 or c[-1]==0:continue
            q=carries(c)
            if any(x==0 and (i==0 or q[i-1]==0) for i,x in enumerate(c)):continue
            e=q[n-1];p=sum(c)-e;target=factorial((p+1)//2)
            F=defaultdict(Counter)
            for h in histories(c):
                w=tuple(d for j,d,b in h);mask=sum((1<<i) for i,(j,d,b) in enumerate(h) if b>=n)
                F[w][mask]+=1;ct+=1
            for w,actual in F.items():
                words+=1;up0=up1=0
                for mask in set(masks(c,w)):
                    f=actual[mask];old=mask_capacity(c,w,mask)[-1];new=supported_capacity(c,w,mask)
                    assert f<=new<=old,(c,w,mask,f,old,new)
                    up0+=old;up1+=new;masked+=1
                assert sum(actual.values())<=up1,(c,w,actual,up0,up1)
                improved+=up1<up0;cert+=up1<=target<up0
                if up1<=target<up0 and len(ex)<10:ex.append((c,w,sum(actual.values()),up0,up1,target))
        print('supported n',n,'histories',ct,'words',words,'masks',masked,'improved',improved,'cert',cert,flush=True)
    rng=random.Random(9204179)
    for _ in range(wide):
        n=rng.randrange(2,31);c=tuple(2*rng.randrange(2) for _ in range(n));
        if not any(c):continue
        nc=c;h=[]
        while any(nc):
            j,d,b,nc=rng.choice(moves(nc));h.append((j,d,b))
        w=tuple(d for j,d,b in h);mask=sum(1<<i for i,(j,d,b) in enumerate(h) if b>=n)
        D=supported_mask(c,w,mask);assert D is not None,(c,w,mask)
        T,U,slots,sup=D
        for i,(j,d,b) in enumerate(h):
            if b<n:assert i in sup[j][d%2],(c,w,mask,i,j,d,sup)
        assert supported_capacity(c,w,mask)>=1
    print('supported wide',wide,'examples',ex,'PASS',flush=True)

if __name__=="__main__":
    parser=argparse.ArgumentParser();parser.add_argument("--n",type=int,default=6);parser.add_argument("--wide",type=int,default=200)
    args=parser.parse_args();audit_supported(args.n,args.wide)
