#!/usr/bin/env python3
"""Finite diagnostics of the two infinite constructions, not proof by enumeration."""
def adjacent(N):
    used=set(); chosen=[]
    for t in range(4,N+1,2):
        if t in used:
            assert t+1 not in used
            continue
        triple=t,t+1,t*(t+1)
        assert len(set(triple))==3 and not used.intersection(triple)
        a,b,c=sorted(triple)
        assert a*(b+c)==b*c
        used.update(triple); chosen.append(t)
    assert all(t in used for t in range(4,N+1,2))
    holes=[t for t in range(4,N+1) if t not in used]
    expected=[t*(t+1)+1 for t in chosen if t*(t+1)+1<=N]
    assert holes==expected
    return len(chosen),len(holes),holes[:10]

def coprime3(N):
    used=set(); repairs=[]; starts=[]
    for n in range(5,N+2,2):
        if n%3==0: continue
        if n%3==2: e=n-1
        elif n+1 not in used: e=n+1
        else:
            e=n-1; repairs.append(n)
            assert e%9==0
        triple=n,e,n*e
        assert len(set(triple))==3 and not used.intersection(triple)
        a,b,c=sorted(triple)
        assert a*(b+c)==b*c
        used.update(triple);starts.append(n)
    assert all(n in used for n in range(4,N+1) if n%3)
    assert all(n%9==0 for n in used if n%3==0)
    return len(starts),len(repairs),repairs[:10]

if __name__=='__main__':
    N=1_000_000
    print('adjacent',N,adjacent(N))
    print('coprime3',N,coprime3(N))
