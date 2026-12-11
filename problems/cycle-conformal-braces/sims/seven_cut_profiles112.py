from itertools import combinations, permutations, combinations_with_replacement

def candidates(k):
    for a in range(k//2+1):
        b=k-a
        S=tuple(range(k)); A=set(S[:a]); B=set(S[a:])
        paths=set()
        # Four-port F path; close through distinct outside components.
        for Q0 in combinations(S,4):
            Q=set(Q0); x=len(Q&A)
            for p,q in combinations(Q0,2):
                e=(p in A)+(q in A); f=3-2*x+e
                for n in range(k-3):
                    for mid in permutations(set(S)-Q,n):
                        P=(p,)+mid+(q,)
                        segs=tuple(1-(u in A)-(v in A) for u,v in zip(P,P[1:]))
                        left=set(S)-Q-set(mid)
                        paths.add((f,segs,len(left&A),len(left&B)))
        print('k,a',k,a,'cycles',len(paths))
        # Number of full components is < k by the earlier obstruction.
        for n in range(2,k):
            good=[]
            for f in range(2-a,b-1):
                for ds in combinations_with_replacement(range(2-a,b-1),n-1):
                    if f+sum(ds)!=b-a: continue
                    d=(f,)+ds
                    if any(not 2-a<=sum(d[i] for i in U)<=b-2
                           for l in range(1,n) for U in combinations(range(n),l)):
                        continue
                    def safe():
                        for u,segs,aa,bb in paths:
                            if len(segs)>n-1: continue
                            for ix in permutations(range(1,n),len(segs)):
                                rem=list(d);rem[0]-=u
                                for i,v in zip(ix,segs): rem[i]-=v
                                if sum(max(0,t) for t in rem)>bb or sum(max(0,-t) for t in rem)>aa:
                                    return False
                        return True
                    if safe(): good.append(d)
            if good: print(' ',n,good)
if __name__=='__main__':
    import sys
    for k in map(int,sys.argv[1:] or [7]): candidates(k)
