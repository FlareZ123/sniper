"""Independent direct minimum-cover enumeration: q<=4 and r=q+1.
The C++ enumerator organizes by SCCs; this one scans every binary matrix
with a fixed diagonal matching and tests all endpoint covers directly.
"""
from itertools import combinations, permutations
from collections import defaultdict
from subprocess import check_output


def matching_greater(rows,cols,t):
    if len(rows)<t+1 or len(cols)<t+1:return False
    return any(all(row>>j&1 for row,j in zip(rs,cs))
               for rs in combinations(rows,t+1)
               for cs in permutations(cols,t+1))


def direct(q):
    r=q+1;full=(1<<r)-1
    opts=[tuple((v<<1&~((1<<(i+1))-1))|(v&((1<<i)-1))|(1<<i)
                for v in range(1<<q)) for i in range(q)]
    from itertools import product
    best=[defaultdict(lambda:-1) for t in range(q//2+1)]
    N=0
    for rows in product(*opts):
        covers=[];un=0
        for s in range(1<<q):
            if any(rows[i]&(full^s) for i in range(q) if s>>i&1):continue
            covers.append(s);un|=s
        assert covers and 0 in covers
        f=q-un.bit_count();T=len(covers);M=sum(x.bit_count() for x in rows)
        peak=0
        for s in covers:
            left=[rows[i] for i in range(q) if not(s>>i&1)]
            right=[i for i in range(q) if s>>i&1]
            for k in range(peak,min(len(left),len(right))):
                if matching_greater(left,right,k):peak=k+1
                else:break
        for t in range(peak,q//2+1):best[t][f,T]=max(best[t][f,T],M)
        N+=1
    for t,b in enumerate(best):
        lines=check_output(['./hall_exact',str(q),str(t)],text=True).splitlines()
        a={(f,T):f*(r-q+f)+v for _,_,f,T,v in (map(int,l.split()) for l in lines)}
        assert a==b,(q,t,set(a.items())^set(b.items()))
    print('q',q,'matrices',N,'all caps agree',flush=True)


if __name__=='__main__':
    for q in range(1,5):direct(q)
