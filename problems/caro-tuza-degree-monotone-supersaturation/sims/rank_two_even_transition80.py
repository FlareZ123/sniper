#!/usr/bin/env python3
"""Literal even transition witnesses; lower bound is the analytic theorem."""
from rank_two_transition80 import measure


def expected(k,M):
    M0=(3*k+1)//2
    if M>=M0:
        return k*(M+1)
    if M==M0-1:
        return k*M-(2 if k%2==0 else 0)
    return M*(k-1)


def witness(k,M):
    assert k>=64 and 3*M>=4*k
    M0=(3*k+1)//2
    if M>=M0:
        a,b=M-1,M+1
        E={(u,v) for u in range(a) for v in range(a,a+b)}
        E.update((0,v) for v in range(1,k+1))
    else:
        E={(u,v) for u in range(M) for v in range(M,2*M)}
        H=[]
        pos=0
        def star(r):
            nonlocal pos
            H.extend((pos,v) for v in range(pos+1,pos+r+1))
            pos+=r+1
        if M==M0-1:
            if k%2==0:
                H.extend((u,u+1) for u in range(4))
                pos=5
                deleted=2
                for _ in range((k-4)//2):
                    star(2)
            else:
                star(3)
                deleted=0
                for _ in range((k-3)//2):
                    star(2)
            E.remove((0,M+deleted))
        else:
            t=k-1
            c=M-t
            r=t-2*(c-1)
            assert c>=1 and r>=2
            star(r)
            for _ in range(c-1):
                star(2)
        assert pos==M
        E.update((M+u,M+v) for u,v in H)
    assert len(E)==M*M+k-1
    return 2*M,E


if __name__=='__main__':
    count=0
    for k in range(64,101):
        for M in range((4*k+2)//3,(3*k+1)//2+1):
            n,E=witness(k,M)
            assert measure(n,E)==(expected(k,M),0),(k,M)
            count+=1
    print(f'{count} literal even witnesses passed (k=64..100).')
