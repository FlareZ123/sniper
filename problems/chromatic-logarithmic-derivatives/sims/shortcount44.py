#!/usr/bin/env python3
"""Independent bounded-composition Burnside count, using core automorphism lists."""
import collections,sys

def load(path):
    with open(path) as f:
        hdr=list(map(int,f.readline().split())); extended=len(hdr)==2; n=hdr[-1]
        for i in range(n):
            c,p,a,*rest=map(int,f.readline().split()); assert c==i
            S=tuple(map(int,f.readline().split()));assert len(S)==p
            A=[tuple(map(int,f.readline().split())) for _ in range(a)]
            if extended:
                for _ in range(rest[0]+1):f.readline()
            yield S,A

def count(A,p,L,cap=55):
    total=0
    for a in A:
        vis=set();cycles=[]
        for i in range(p):
            if i in vis:continue
            j=i;k=0
            while j not in vis:vis.add(j);k+=1;j=a[j]
            cycles.append(k)
        dp=[1]+[0]*cap
        for k in cycles:
            new=[0]*(cap+1)
            for i,n in enumerate(dp):
                if n:
                    for v in range(1,L+1):
                        if i+k*v>cap:break
                        new[i+k*v]+=n
            dp=new
        total+=sum(dp)
    assert total%len(A)==0
    return total//len(A)

if __name__=='__main__':
    R=list(load(sys.argv[1]));L=int(sys.argv[2]);done={1,18,23,25,30,48};seen=set();total=collections.Counter();maxdepth=0
    expected={i for i,(S,A) in enumerate(R) if len(S)>8 and i not in done}
    for path in sys.argv[3:]:
        for line in open(path):
            t=line.split();assert t[0]=='core',line
            D={t[i]:int(t[i+1]) for i in range(0,len(t),2)};i=D['core'];assert i in expected and i not in seen;seen.add(i)
            S,A=R[i];assert len(S)==D['p'] and D['maxlen']==L and D['failed']==0
            assert D['raw']==count(A,len(S),L)==D['invalid']+D['skip']+D['tests'],D
            maxdepth=max(maxdepth,D.pop('depth'));D.pop('core');D.pop('p');D.pop('maxlen');total.update(D)
    assert seen==expected,(seen,expected)
    print('PASS',len(seen),'core counts;',dict(total),'maxdepth',maxdepth)
