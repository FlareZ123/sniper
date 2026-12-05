"""Diagnostics for the reserve-privacy and support-cover attacks (not a proof census)."""
from random import Random

rng = Random(20261205)
count = [0, 0, 0]

def word(n, K, tag):
    return tuple(K.get(i, 100 + tag*n+i) for i in range(n))

def attack(n, t, A, B, C=None, j=None, repeat=None, mode='privacy'):
    # Distinct tags ensure mutually fresh petals. All fixed labels are <100.
    a = len(A)
    x = list(word(n,A,1)); z = [None]*n; coal=[]
    def add(K):
        w=word(n,K,len(coal)+10); coal.append(w); return w
    def fill(K, words, cap):
        left=[i for i in range(n) if z[i] is None]
        assert all(i not in K for i in left)
        assert len(left)<=len(words)*cap, (mode,n,t,A,B,C,j,len(left),len(words),cap)
        for k,i in enumerate(left):z[i]=words[k//cap][i]
    if mode=='privacy':
        if repeat is not None:x[j]=repeat
        y=list(word(n,A,2));y[j]=x[j];coal.append(tuple(y))
        assert tuple(x)!=tuple(y)
        E=set(B)-set(A); c=len(E)
        if c and j not in E:
            P=[add(A) for _ in range(c)]; Q=[add(B) for _ in range(t-1-c)]
            for i,p in zip(sorted(E),P):z[i]=p[i]
        elif c>=2:
            P=[add(A) for _ in range(c-1)];Q=[add(B) for _ in range(t-c)]
            for i,p in zip(sorted(E-{j}),P):z[i]=p[i]
        else:
            P=[add(A)];Q=[add(B) for _ in range(t-2)]
        for i,v in A.items():z[i]=v
        z[j]=x[j]
        base=sum(z[i]==v for i,v in B.items())
        if c<=1 and not (c and j not in E):
            left=[i for i in range(n) if z[i] is None]
            if left:z[left[0]]=P[0][left[0]]
        fill(B,Q,a+1-base)
        threshold=a+1; count[0]+=1
    elif mode=='support':
        b=2 if len(B)==a else 1
        E=sorted(set(B)-set(A)-set(C))[:b]
        assert len(E)==b
        p=add(A);Q=[add(C) for _ in range(b)];P=[add(B) for _ in range(t-1-b)]
        for i,v in A.items():z[i]=v
        for i,q in zip(E,Q):z[i]=q[i]
        for i,v in B.items():
            if z[i] is None:z[i]=v
        fill(B,P,2);threshold=a;count[1]+=1
    else:
        # A is smaller, B larger, j is outside both; score threshold |A|+1.
        y=list(word(n,A,2));y[j]=x[j];coal.append(tuple(y))
        E=sorted(set(B)-set(A));c=len(E)
        P=[add(A) for _ in range(c)]; Q=[add(B) for _ in range(t-1-c)]
        for i,v in A.items():z[i]=v
        z[j]=x[j]
        for i,p in zip(E,P):z[i]=p[i]
        fill(B,Q,c);threshold=a+1;count[2]+=1
    x=tuple(x); assert len(coal)==t and len(set(coal+[x]))==t+1
    assert all(any(w[i]==z[i] for w in coal) for i in range(n))
    agr=lambda w:sum(u==v for u,v in zip(w,z))
    assert agr(x)>=threshold>=max(map(agr,coal)),(mode,n,t,A,B,C,j,z,agr(x),list(map(agr,coal)))

capacity=0
for t in range(3,81):
 for n in range(t+1,2*t):
  for a in range(1,min(t-2,n-t-1)+1):
   assert n-a-1<=1+2*(t-2);capacity+=1
   for c in range(1,a+1):
    assert n-a-1-c<=(c+1)*(t-1-c);capacity+=1
    if c>=2:
     assert n-a-c<=c*(t-c);capacity+=1
     if a>=3:assert n-a-c<=c*(t-1-c);capacity+=1
   if a>=3:
    assert n-a-2<=2*(t-3);capacity+=1
    assert n-a-1<=2*(t-2);capacity+=1

for _ in range(20000):
    t=rng.randrange(4,21); n=rng.randrange(t+3,2*t);a=rng.randrange(1,n-t)
    def K(s):return {i:rng.randrange(3) for i in rng.sample(range(n),s)}
    A=K(a);B=K(rng.choice([a,max(0,a-1)]));j=rng.choice(list(set(range(n))-set(A)))
    if A!=B:
        repeat=rng.choice([None,B.get(j)])
        E=set(B)-set(A)
        if not (len(B)==a and E=={j} and repeat==B[j] and all(A[i]==B[i] for i in set(A)&set(B))):
            attack(n,t,A,B,j=j,repeat=repeat)
    if a>=3:
        B=K(rng.choice([a,a-1]));C=K(rng.choice([a,a-1]))
        if len(set(B)-set(A)-set(C))>=(2 if len(B)==a else 1) and (len(C)<a or set(C)-set(A)-set(B)):
            attack(n,t,A,B,C,mode='support')
        B=K(a);S=set(rng.sample(list(B),a-2));S.add(rng.choice(list(set(range(n))-set(B))))
        A={i:B.get(i,0) for i in S};j=rng.choice(list(set(range(n))-set(A)-set(B)))
        attack(n,t,A,B,j=j,mode='smaller')
print('PASS capacity inequalities:',capacity,'literal attacks (privacy, support, smaller):',count)
