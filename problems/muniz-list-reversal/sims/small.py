from itertools import permutations
from collections import deque

def neighbours(s, n):
    present = set(s)
    for i, x in enumerate(s):
        outside = present - {x}
        for a in range(1, x):
            b = x-a
            if a != b and a not in outside and b not in outside:
                yield s[:i]+(a,b)+s[i+1:]
    for i in range(len(s)-1):
        a,b = s[i:i+2]
        x = a+b
        if x <= n and x not in present-{a,b}:
            yield s[:i]+(x,)+s[i+2:]

def check(k,n):
    labels={}
    bad=[]
    nstart=0
    for s in permutations(range(1,n+1),k):
        if max(s)!=n or s[0]>=s[-1]: continue
        nstart+=1
        if s not in labels:
            label=len(labels)
            queue=deque([s]); labels[s]=label
            while queue:
                u=queue.popleft()
                for v in neighbours(u,n):
                    if v not in labels:
                        labels[v]=label; queue.append(v)
                    else: assert labels[v]==label
        if labels.get(s[::-1])!=labels[s]: bad.append(s)
    expected=k
    for j in range(1,k): expected *= n-j
    assert nstart==expected//2
    print(k,n,nstart,len(bad),len(labels))
    return bad

if __name__=='__main__':
    import sys
    for k,upper,expected,rows in [(3,7,51,[3,9,18,17,4]),(4,8,307,[12,48,114,93,40])]:
        chunks=[check(k,n) for n in range(k,upper+1)]
        assert list(map(len,chunks))==rows
        bad=[s for c in chunks for s in c]
        assert len(bad)==expected
        print('TOTAL',k,len(bad))
        if '--lists' in sys.argv:
            for s in sorted(bad): print(s)
