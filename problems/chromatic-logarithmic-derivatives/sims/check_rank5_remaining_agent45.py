#!/usr/bin/env python3
"""Independent Burnside checks of full direct cores and rank-four components.
Usage: python check_remaining.py cores.txt log ...
Input is the same exact core file emitted by prepare_moment_rank5_agent45.py.
Only PASS lines accepted; complete first-coordinate coverage required for a completed core.
"""
import collections, pathlib, sys
it=iter(pathlib.Path(sys.argv[1]).read_text().split())
N=int(next(it)); assert N==67
C={}
for i in range(N):
    n,p,a,k=map(int,[next(it) for _ in range(4)]); assert n==i
    S=tuple(int(next(it)) for _ in range(p))
    A=[tuple(int(next(it)) for _ in range(p)) for _ in range(a)]
    assert len(set(A))==len(A)
    C[i]=(S,A,k)
assert next(it,None) is None
def fixed(P,L):
    seen=set(); c=[]
    for i in range(len(P)):
        if i not in seen:
            j=i;k=0
            while j not in seen:seen.add(j);k+=1;j=P[j]
            c.append(k)
    d=[1]+[0]*(L-len(P))
    for s in c:
        for i in range(s,len(d)):d[i]+=d[i-s]
    return sum(d)
rec=collections.defaultdict(list)
for path in sys.argv[2:]:
    for line in pathlib.Path(path).read_text().splitlines():
        t=line.split(); assert t[0]=='PASS' and t[1] in ('core','component'),line
        kind=t[1];i=int(t[2]);p=int(t[4]);L=int(t[6]);a,b=map(int,t[8:10]);assert 1<=a<=b<=L
        d={t[j]:int(t[j+1]) for j in range(t.index('raw'),t.index('sec'),2)}
        assert d['raw']==d['invalid']+d['skip']+d['tests']
        S,A,k=C[i]
        if kind=='component':
            assert i in (3,4,21,22) and not k and L==46 and p==len(S)-1 and d['skip']==0
            code={sum(((x&s).bit_count()%2)<<j for j,s in enumerate(S)) for x in range(32)}
            single=[u.bit_length()-1 for u in code if u.bit_count()==1];assert len(single)==1
        else:assert L==55 and p==len(S)
        rec[kind,i].append((a,b,d))
for (kind,i),records in sorted(rec.items()):
    S,A,k=C[i];L=55 if kind=='core' else 46
    if kind=='component':
        code={sum(((x&s).bit_count()%2)<<j for j,s in enumerate(S)) for x in range(32)}
        col=next(u.bit_length()-1 for u in code if u.bit_count()==1)
        assert all(P[col]==col for P in A)
        A=[tuple(v-(v>col) for j,v in enumerate(P) if j!=col) for P in A]
        assert len(A)==len(set(A))
    total=collections.Counter(); covered=set()
    for a,b,d in records:
        r=set(range(a,b+1));assert not covered&r;covered|=r
        total.update({x:y for x,y in d.items() if x!='depth'})
    if covered==set(range(1,L+1)):
        count=sum(fixed(P,L) for P in A);assert count%len(A)==0 and count//len(A)==total['raw'],(kind,i,count,total)
        print('BURNSIDE PASS',kind,i,'p',len(A[0]),'depth',max(d['depth'] for a,b,d in records),dict(total))
    else:print('PARTIAL',kind,i,'covered',sorted(covered),dict(total))
