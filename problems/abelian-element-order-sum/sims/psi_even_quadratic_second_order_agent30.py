#!/usr/bin/env python3
"""Independent exact tail-schedule and quadratic coefficient diagnostics."""
from fractions import Fraction

def tails(J,previous,min_first):
    yield ()
    def rec(seq,last,gap):
        yield tuple(seq)
        for t in range(last+gap,J+1):
            yield from rec(seq+[t],t,t-last)
    for t in range(max(previous+1,min_first),J+1):
        yield from rec([t],t,t-previous)

def can_finish(h,g,j,last,gap):
    d=max(gap,j+1-last); r=h-last-g
    return d<=g and r>=0 and (r+g-1)//g<=r//d

def forced_word(m,ats,bts,q1):
    h=2*m; J=m+2; E={2:-1}
    for t in ats: E[t]=E.get(t,0)-1
    for t in bts: E[t]=E.get(t,0)+1
    E=[(i,e) for i,e in sorted(E.items()) if e]
    H=[1]; S=[1]; marks=[]; last=gap=0
    for j in range(1,J+1):
        v=1-sum(e*H[j-i] for i,e in E if i<=j)
        if j<=m:
            a=sum(S[i]*S[j-i] for i in range(1,j))+(q1 if j==m else 0)
            bit=(v-a)&1; sj=(v-bit-a)//2
            if j==m and sj==0: return None
            S.append(sj)
        else:
            a=sum(S[i]*S[j-i] for i in range(j-m,m+1))+q1*S[j-m]
            bit=v-a
            if bit not in (0,1): return None
        if bit:
            if not marks:
                if j!=1: return None
                gap=2
            else:
                if j-last<gap: return None
                gap=j-last
            last=j; marks.append(j)
        H.append(v-bit)
    if not marks or marks[0]!=1: return None
    maxg=min(h-1,bts[0] if bts else h-1,ats[0]-4 if ats else h-1)
    gs=[g for g in range(max(3,gap),maxg+1) if can_finish(h,g,J,last,gap)]
    return (marks,gs,S) if gs else None

def qtwo(eps,t,s):
    L=[(-((u+1)//2) if eps==1 else 1+u//2) if u<t else ((1-eps*t)//2) for u in range(s+1)]
    b=[eps if u<t else 0 for u in range(s+1)]
    def conv(a,b,v):
        return sum(a[u]*b[v-u] for u in range(v+1)) if v>=0 else 0
    return -Fraction(conv(L,L,s)-conv(L,L,s-1),2)-conv(b,L,s)

def main():
    total=0
    for m in range(16,31):
        J=m+2; K=J//3+1
        for ats in tails(J,2,K):
            if ats and ats[0]<7: continue
            for bts in tails(J,0,K):
                for q1 in (1,2):
                    total+=1
                    assert forced_word(m,ats,bts,q1) is None,(m,ats,bts,q1)
    cnt=0
    for t in range(3,202,2):
        for eps in (1,-1):
            for s in range(2*t+3):
                assert qtwo(eps,t,s)>=0
                cnt+=1
        assert [int(2*qtwo(1,t,s))%2 for s in range(6)]==[0,0,1,1,1,1]
    print("tail cases",total,"survivors 0; exact quadratic coefficients",cnt)

if __name__=="__main__":
    main()
