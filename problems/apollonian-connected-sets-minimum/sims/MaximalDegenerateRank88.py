#!/usr/bin/env python3
"""Exact finite-prime checks of the source-position linear polymatroid theorem.
Uses the companion exterior checker for literal Vandermonde wedges, not the
Hilbert-function formula to compute matrix ranks. Finite tests, not the proof.
"""
import argparse, itertools as it, random
from MaximalDegenerate88 import P, rank, columns, dag

def basis(rows):
    out=[]
    for r in rows:
        if rank(out+[r])>len(out):out.append(r)
    return out

def sources(S,parents):
    seen={S[0]};out=[]
    for h,v in enumerate(S[1:]):
        if not parents[v]&seen:out.append(h)
        seen.add(v)
    return out

def path_sources(S,k):
    return [h for h,(u,v) in enumerate(zip(S,S[1:])) if v-u>k]

def dot(x,y):return sum(a*b for a,b in zip(x,y))%P

def source_rank(L,I,U):
    return rank([tuple(dot(l,u) for u in U) for h in I for l in L[h]])

def matrix_col(c,L,u):
    b=len(c)//len(L);out=[]
    for h,ls in enumerate(L):
        for l in ls:
            z=dot(l,u);out.extend(z*x%P for x in c[h*b:(h+1)*b])
    return tuple(out)

def path_total(n,k,j,L,U):
    return sum(source_rank(L,path_sources(S,k),U) for S in it.combinations(range(1,n+1),j))

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-n',type=int,default=8);ap.add_argument('--systems',type=int,default=3);a=ap.parse_args()
    full=restricted=marks=overlap=0
    for n in range(3,a.max_n+1):
        for k in range(1,n-1):
            for j in range(2,n-k+1):
                seed=8819000+n*10000+k*100+j
                ss,cc=columns(n,k,j,seed);s=j-1
                for q in range(1,min(4,s+1)+1):
                    rng=random.Random(seed*10+q)
                    U=[tuple(int(i==r) for i in range(q)) for r in range(q)]
                    for style in range(3):
                        if style==0:
                            L=[basis([tuple(pow(h+2,i,P) for i in range(q))]) for h in range(s)]
                        elif style==1:
                            L=[basis([tuple(rng.randrange(P) for _ in range(q)) for z in range(rng.randrange(q+1))]) for h in range(s)]
                        else:
                            L=[[u for u in U if rng.randrange(2)] for h in range(s)]
                        target=path_total(n,k,j,L,U)
                        actual=rank([matrix_col(c,L,u) for c in cc for u in U]);assert actual==target,(n,k,j,q,style,actual,target)
                        full+=1;overlap+=int(n<(j-1)*k)
                        for kind in range(a.systems+2):
                            parents=dag(n,k,rng,kind)
                            ii=[sources(S,parents) for S in ss]
                            rr=[source_rank(L,I,U) for I in ii]
                            assert sum(rr)<=target
                            if kind==0:assert sum(rr)==target
                            us=[basis([tuple(rng.randrange(P) for _ in range(q)) for z in range(rng.randrange(q+1))]) if rng.randrange(4) else [] for S in ss]
                            needed=sum(source_rank(L,I,uu) for I,uu in zip(ii,us))
                            got=rank([matrix_col(c,L,u) for c,uu in zip(cc,us) for u in uu]);assert got>=needed,(n,k,j,q,style,kind,got,needed)
                            restricted+=1
                            A={v for v in range(1,n+1) if rng.randrange(2)};B={v for v in range(1,n+1) if rng.randrange(2)}
                            ra=path_total(n-len(A),k,j,L,U);rb=path_total(n-len(B),k,j,L,U);rab=path_total(n-len(A|B),k,j,L,U)
                            assert sum(r for S,r in zip(ss,rr) if A.intersection(S))<=target-ra
                            assert sum(r for S,r in zip(ss,rr) if A.intersection(S) and B.intersection(S))<=target-ra-rb+rab
                            marks+=2
        print('n',n,'full ranks',full,'restricted',restricted,'mark inequalities',marks,flush=True)
    print('PASS',full,overlap,restricted,marks)
if __name__=='__main__':main()
