#!/usr/bin/env python3
"""Independent exact record-phase enumeration of 0121 and {0120,0121}."""
from collections import Counter, defaultdict
from math import comb
import argparse

def mul(P,Q,N):
    out=Counter()
    for (m,a),p in P.items():
        for (n,b),q in Q.items():
            if m+n<=N: out[m+n,a+b]+=p*q
    return out

def shift(P,n,a,N,c=1):
    return Counter({(m+n,b+a):c*p for (m,b),p in P.items() if m+n<=N})

def phase_polys(N):
    # T_d: exactly d ordered letters, all used. H_d starts with a
    # designated maximum and uses exactly d specified smaller letters.
    T=[Counter({(0,0):1})]; H=[]
    for d in range(N):
        v=shift(T[d],1,0,N)
        for j in range(1,d+1):
            v+=shift(mul(T[j],H[d-j],N),0,1,N,comb(d,j))
        nxt=Counter()
        for (m,a),c in v.items():
            for k in range(m,N+1): nxt[k,a]+=c
        T.append(nxt)
        H.append(shift(T[d]+nxt,1,0,N))
        assert all(m>=d+1 and a<=d for m,a in H[d])
    return H

def insert_zeros(H,N):
    out=[]
    for poly in H:
        v=Counter()
        for (m,a),c in poly.items():
            for j in range(m-a):
                for r in range(j,N-m+1):
                    v[m+r,a+j]+=c*comb(m-1-a,j)*comb(r+a,a+j)
        out.append(v)
    return out

def record_counts(N,pair,H):
    dp=[Counter() for _ in range(N+1)]
    out=[1]+[2**(n-1) if pair else 1 for n in range(1,N+1)]
    for l in range(1,N):
        if pair:
            for k in range(1,l//2+1):
                for i in range(k): dp[l][i,k-i]+=comb(l,2*k)
        else: dp[l][0,1]+=1
    by_len=[defaultdict(list) for _ in H]
    for d,poly in enumerate(H):
        for (m,a),c in poly.items(): by_len[d][m].append((a,c))
    for l in range(1,N):
        for (i,u),p in dp[l].items():
            for d in range(min(i,N-l-1)+1):
                c0=p*comb(i,d)
                for m,items in by_len[d].items():
                    if l+m>N: continue
                    for a,c in items:
                        v=c0*c
                        out[l+m]+=v
                        if l+m<N:
                            for j in range(u+a):
                                dp[l+m][i-d+j,u+a-j]+=v
    return out

def literal_counts(N,pair):
    # Completely literal forbidden quadruples ending at the new letter.
    out=[1]+[0]*N
    def go(w,a):
        out[len(w)]+=1
        if len(w)==N: return
        for q in range(a+2):
            bad=False
            for i in range(len(w)-2):
                for j in range(i+1,len(w)-1):
                    if w[i]>=w[j]: continue
                    for k in range(j+1,len(w)):
                        if w[j]<w[k] and (q==w[j] or (pair and q==w[i])):
                            bad=True; break
                    if bad: break
                if bad: break
            if not bad: go(w+(q,),a+(q>w[-1]))
    go((0,),0)
    return out

def live_counts(N,pair):
    # Independently enumerate using live seen positive rank sets.
    states=Counter({(0,1,(),True):1}); out=[1,1]
    for n in range(2,N+1):
        nxt=Counter()
        for (last,B,seen,zero),v in states.items():
            S=set(seen)
            for q in range(B+1):
                if q==0 and not zero: continue
                dead={s for s in S if s<q}
                zz=zero and not(pair and dead)
                SS=(S-dead)|({q} if q else set())
                BB=B+(q>last)
                live=[x for x in range(1,BB+1) if x not in dead]
                rank={x:j+1 for j,x in enumerate(live)}
                nxt[(rank[q] if q else 0,len(live),tuple(sorted(rank[x] for x in SS)),zz)]+=v
        states=nxt; out.append(sum(states.values()))
    return out

def main():
    p=argparse.ArgumentParser()
    p.add_argument('-n',type=int,default=20)
    p.add_argument('--literal',type=int,default=10)
    a=p.parse_args(); N=a.n
    H=phase_polys(N); Z=insert_zeros(H,N)
    for pair,poly in [(False,Z),(True,H)]:
        c=record_counts(N,pair,poly)
        literal=literal_counts(min(N,a.literal),pair)
        live=live_counts(N,pair)
        assert c[:len(literal)]==literal,(pair,c[:len(literal)],literal)
        assert c==live,(pair,c,live)
        print(('pair' if pair else '0121'),c)
    print('PASS: independent literal and live-state counts agree with exact scalar record phases.')

if __name__=='__main__': main()
