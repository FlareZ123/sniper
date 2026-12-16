"""Exact local certificates for all-order carousel rigidity at m=5,7.
No optimization, floating point, or external dependencies. A listed violating
extension must exhibit an actual noncarousel positive m-support, or an actual
carousel with an already excluded exterior margin. All signs are integer.
"""
from itertools import combinations, product
from functools import lru_cache

# m, x row in the old signed carousel order, P, P weights, Q, prior forbidden margins
CERTS = [
 (5, '-++++', (0,1,5), (1,1,1), (0,1,2), ()),
 (7, '--+++++', (0,1,2,3,7), (1,3,3,1,1), (0,1,2,3,6), ()),
 (7, '-+-++++', (0,1,2,3,7), (1,1,1,1,1), (0,1,2,3,4), ()),
 (7, '-++-+++', (0,1,3,4,7), (1,1,1,1,1), (0,3,4,5,6), ()),
 (7, '-++++++', (0,1,7), (1,1,1), (0,1,4,5,6), (3,)),
]

def signs(word): return tuple(1 if c=='+' else -1 for c in word)

def host(m,p,q=()):
    n=m+1+bool(q)
    a=[[0]*n for _ in range(n)]
    for i,j in combinations(range(m),2):
        a[i][j]=(-1)**(i+j); a[j][i]=-a[i][j]
    for i,v in enumerate(p): a[m][i]=v; a[i][m]=-v
    if q:
        for i,v in enumerate(q): a[m+1][i]=v; a[i][m+1]=-v
    return a

def payoff(a,x,s,w): return sum(a[x][i]*k for i,k in zip(s,w))
def sign(x):
    assert x != 0
    return 1 if x>0 else -1

def positive(a,s,w): return all(x>0 for x in w) and all(payoff(a,i,s,w)==0 for i in s)
def regular(a,s): return all(payoff(a,i,s,[1]*len(s))==0 for i in s)
def cone(a,s):
    for r in combinations(s,3):
        if all(payoff(a,i,r,(1,1,1))==0 for i in r):
            if any(abs(payoff(a,i,r,(1,1,1)))==3 for i in s if i not in r): return True
    return False

def witness(a,m,prior):
    # Pfaffians locate candidate witnesses. The actual row equations and
    # positivity are explicitly verified; the formula need not be trusted.
    @lru_cache(None)
    def pf(s):
        if not s: return 1
        return sum((-1)**(j+1)*a[s[0]][s[j]]*pf(s[1:j]+s[j+1:]) for j in range(1,len(s)))
    for s in combinations(range(len(a)),m):
        w=tuple((-1)**j*pf(s[:j]+s[j+1:]) for j in range(m))
        if all(x<0 for x in w): w=tuple(-x for x in w)
        if positive(a,s,w) and (not regular(a,s) or cone(a,s)):
            return (0,s,w)
        if prior and regular(a,s) and not cone(a,s):
            for i in range(len(a)):
                if i not in s and abs(payoff(a,i,s,(1,)*m)) in prior:
                    return (1,s,i)
    return None

def run():
    # Rotation of old signed-order labels preserves the carousel; arc reversal
    # (with reverse order) handles negative margins. Each positive nonconstant
    # bad margin appears in the following table of rotation representatives.
    for m in (5,7):
        all_reps={min(p[i:]+p[:i] for i in range(m)) for p in product((-1,1),repeat=m) if 3<=sum(p)<m}
        assert all_reps=={signs(s) for k,s,*_ in CERTS if k==m}
    total=0
    receipts=[]
    for m,s,P,w,Q,prior in CERTS:
        p=signs(s); a=host(m,p); qweights=(1,)*len(Q)
        assert positive(a,P,w) and regular(a,Q) and not cone(a,Q)
        assert len(Q)==m-2
        assert sum(sign(payoff(a,i,P,w)) for i in range(m+1) if i not in P)==-(m+1-len(P))
        assert sum(sign(payoff(a,i,Q,qweights)) for i in range(m+1) if i not in Q)==1
        blocked=[0,0]; tested=0
        for y in product((-1,1),repeat=m+1):
            a2=host(m,p,y)
            if sign(payoff(a2,m+1,P,w))<=sign(payoff(a2,m+1,Q,qweights)): continue
            tested+=1; t=witness(a2,m,prior)
            assert t is not None, (m,s,y)
            blocked[t[0]]+=1
            receipts.append((m,s,y,t))
        print(m,s,'P',P,'w',w,'Q',Q,'violating rows',tested,'positive noncarousel / prior margin',blocked)
        total+=tested
    print('PASS:',total,'exact violating rows; all have explicit forbidden witnesses.')
    return receipts
if __name__=='__main__': run()
