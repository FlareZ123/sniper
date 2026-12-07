"""Exact scalar and literal path diagnostics for the rank-tilted decoder.
Uses the existing reverse-carry edge generator (no finite census premise).
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from math import ceil, comb, factorial as f


def carries(c):
    q = [0]
    for x in c:
        q.append(max(0, q[-1] + x - 1))
    return q


def edges(c):
    n = len(c)
    q = carries(c)
    e = q[-1]
    z = max(j for j in range(n + 1) if q[j] == 0)
    highest = max((j for j in range(1, n + 1) if c[j-1] == 1), default=0)
    out = []
    for j in range(1, n + 1):
        x = c[j-1]
        if not (x == 1 and j == highest or x == 2 and j > highest):
            continue
        b = next((v for v in range(j, n + 1) if q[v] == 0), n+e)
        d = b-j
        t = list(c); t[j-1] -= 1
        if d and b <= n:
            r = max(v for v in range(j) if q[v] == 0)+1
            tb = sum(x == 2 for x in c[r-1:b])
            prefix = sum(x == 2 for x in c[:r-1])
        else:
            r = tb = prefix = 0
        out.append((j,x,b,d,tuple(t),r,tb,prefix))
    return z, out


def check_paths(max_n=7):
    paths = pairs = cells = 0
    cst=Q(6601,576)
    for n in range(1,max_n+1):
        def dfs(c,history):
            nonlocal paths,pairs,cells
            if not any(c):
                paths += 1
                opens = [e for e in history if e[1]==2 and e[3] and e[2]<=n]
                L = sum(e[3]==0 for e in history)
                counts = Counter(e[5] for e in opens)
                i = len(opens)
                assert len(counts)<=L
                remaining = counts.copy()
                assigned = {}
                R=i
                correction=Q(1)
                for j,x,b,d,_,r,tb,prefix,T in history:
                    if x==2 and d and b<=n:
                        assert T<=R and remaining[r]<=tb
                        m=remaining[r]
                        correction*=1+cst*Q(m,R)
                        remaining[r]-=1
                        assigned[j]=(r,prefix,R)
                        R-=1
                    if x==1 and j in assigned:
                        oldroot,oldprefix,oldR=assigned.pop(j)
                        if oldroot==j:
                            assert d==0
                        else:
                            pairs+=1
                            assert d>0 and b<=n and prefix>=oldprefix and R<oldR
                            assert R==0 or Q(prefix,R)>=Q(oldprefix,oldR)
                assert not assigned and R==0
                if i:
                    a=ceil(Q(i,L)); C=ceil(cst*a)
                    unbalanced=Q(f(i))
                    for m in counts.values(): unbalanced/=f(m)
                    b,s=divmod(i,L)
                    balanced=Q(f(i),f(b)**(L-s)*f(b+1)**s)
                    assert unbalanced*correction<=balanced*comb(i+C,C)
                return
            z,es=edges(c)
            T=sum(x==2 for x in c[:z])
            groups=defaultdict(list)
            for e in es: groups[e[3]].append(e)
            for group in groups.values():
                ic=[e for e in group if e[1]==1 and e[3] and e[2]<=n]
                io=[e for e in group if e[1]==2 and e[3] and e[2]<=n]
                assert len({e[5] for e in io})==len(io)
                for close in ic:
                    for op in io:
                        cells+=1
                        assert op[5]>close[5] and op[7]>=close[7]+close[6]
            for e in es: dfs(e[4],history+[e+(T,)])
        dfs((2,)*n,[])
    return paths,pairs,cells


def main():
    p=Q(3,25);q=Q(71,100);g=1+q/(2*p)-p/(2*q);c=q*g/(2*p)
    B6=(p*q*g)**-6*(1-q)**-1*(1-p-q)**-2
    assert Q(f(15)*f(16))**6>=B6**31*(q*Q(109,100))**12
    assert Q(f(16))**6>=B6**16*(q*Q(3,2))**6
    assert 17**6>=B6
    for L0,m,C,S in [(20000,16,184,Q(109,100)),(6000,28,321,Q(3,2))]:
        assert C>=m*c
        assert 3*(m*L0+1)*comb(m*L0+C,C)<=S**L0
        assert Q(L0+1,L0)**(C+1)<=S
    print('exact scalar inequalities PASS')
    print('literal paths, paired positive closes, competitor-order cells:',check_paths())

if __name__=='__main__':main()
