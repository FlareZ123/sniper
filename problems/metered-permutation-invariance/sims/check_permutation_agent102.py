"""Exhaustive shortest failing-prefix check for the sorted-suffix theorem."""
from itertools import combinations_with_replacement, permutations

def failure_index(a,n,t):
    q=[]
    for i,v in enumerate(a,1):
        p=v
        while p in q:
            p+=1
        if p>n:
            return i
        q.append(p)
        if len(q)>t:
            q.pop(0)
    return len(a)+1

def predicted(a,n,t):
    for i,b in enumerate(sorted(a,reverse=True)):
        d=n+1-i-b
        if d==0:
            return i+1
        if d>t:
            return len(a)+1
    return len(a)+1

if __name__ == "__main__":
    cases=0
    for n in range(1,7):
        for m in range(1,8):
            for a in combinations_with_replacement(range(1,n+1),m):
                perms=set(permutations(a))
                for t in range(1,n+2):
                    literal=min(failure_index(p,n,t) for p in perms)
                    assert literal==predicted(a,n,t),(a,n,t,literal,predicted(a,n,t))
                    cases+=1
    print(f"{cases} exact shortest-prefix cases PASS")
