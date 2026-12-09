"""Independent finite checks for block-amplified safe flips (stdlib only)."""
from collections import Counter, defaultdict, deque
from functools import lru_cache
from itertools import product
import argparse


def step(S,g):
    return tuple(sorted([x+2*(x>g) for x in S]+[g+1,g+2])[1:])


def extend(P,s):
    Q=Counter()
    for S,c in P.items():
        h=S[0] if S else 1
        for g in (range(h) if s=='A' else range(h,2*len(S)+1)):
            Q[step(S,g)]+=c
    return Q


def profile(w):
    P=Counter({():1})
    for s in w: P=extend(P,s)
    return P


def ordered(S,T):
    return all(x<=y for x,y in zip(S,T))


def ballot(w):
    h=0
    for s in w:
        h+=1 if s=='A' else -1
        if h<0: return False
    return True


def transport(p):
    m=len(p)+2; M=2*m+1
    S=profile(p+'AA'); T=profile(p+'BA')
    X={x:c*(M-x[0]) for x,c in S.items()}; Y={y:c*(M-y[0]) for y,c in T.items()}
    source=0; sink=1; residual=defaultdict(Counter)
    def add(u,v,c):
        residual[u][v]+=c; residual[v][u]+=0
    total=sum(X.values()); target=sum(Y.values())
    for x,c in X.items(): add(source,('S',x),c)
    for y,c in Y.items(): add(('T',y),sink,c)
    for x in X:
        for y in Y:
            if ordered(x,y): add(('S',x),('T',y),total)
    flow=0
    while True:
        q=deque([source]); prev={source:None}
        while q and sink not in prev:
            u=q.popleft()
            for v,c in residual[u].items():
                if c>0 and v not in prev: prev[v]=u; q.append(v)
        if sink not in prev: break
        u=sink; cap=total
        while prev[u] is not None: cap=min(cap,residual[prev[u]][u]); u=prev[u]
        u=sink
        while prev[u] is not None:
            v=prev[u]; residual[v][u]-=cap; residual[u][v]+=cap; u=v
        flow+=cap
    assert flow==total,(p,total,target,flow)
    print('transport',p,total,target,flow)


def weighted_completion(max_m=4,max_suffix=5):
    @lru_cache(None)
    def F(S,w):
        if not w:return 1
        h=S[0]; gset=range(h) if w[0]=='A' else range(h,2*len(S)+1)
        return sum(F(step(S,g),w[1:]) for g in gset)
    Q={():1}; checks=0
    for m in range(1,max_m+1):
        Q=extend(Q,'A')+extend(Q,'B'); M=2*m+1
        words=[]
        for l in range(max_suffix+1):
            for chars in product('AB',repeat=l):
                w=''.join(chars)
                if ballot(w) or any(w[i]=='B' and ballot(w[:i]) and w[:i].count('A')==w[:i].count('B') and ballot(w[i+1:]) for i in range(l)):
                    words.append(w)
        for S in Q:
            for T in Q:
                if not ordered(S,T):continue
                for w in words:
                    assert F(T,w)*(M-S[0])>=F(S,w)*(M-T[0]),(S,T,w)
                    checks+=1
        F.cache_clear()
    print('weighted_completion_checks',checks)


def rows(max_n=9):
    D={((),0):1}; checks=0
    for n in range(1,max_n+1):
        E=defaultdict(int)
        for (S,w),v in D.items():
            for g in range(2*n-1):
                T=step(S,g); b=bool(S and g>=S[0]); E[(T,(w<<1)|int(b))]+=v
        D=E; H=Counter()
        for (S,w),v in D.items(): H[w]+=v
        b=Counter()
        for w,h in H.items():
            b[w.bit_count()]+=h; s=format(w,f'0{n}b').replace('0','A').replace('1','B')
            for t in range(2,n+1):
                if s[t-1]!='A' or not ballot(s[t:]):continue
                target=H[w|1<<(n-t)]
                assert target*t>=h*(t-1),(n,w,t)
                if t<n and t>=5:
                    assert target*t*(5*t*t+18*t+7)>=h*3*(t-1)*(t+1)*(3*t+2),(n,w,t)
                if t<n and s[:t-1] in ('AA','AAA','AAB','ABA'):
                    assert target>=h,(n,w,t)
                checks+=1
        for j in range((n-4)//2+1): assert b[j+1]>b[j],(n,j,b)
        print('row',n,'profiles',len(D),'sign_words',len(H),'coefficients',[b[j] for j in range(n)])
    print('safe_flip_checks',checks)


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--max-n',type=int,default=9); args=parser.parse_args()
    for p in ('AA','AAA','AAB','ABA'): transport(p)
    weighted_completion()
    rows(args.max_n)
    print('PASS')

if __name__=='__main__':main()
