"""Combined terminal target-adaptive and internal universal-joint closure."""
from mixed_terminal67 import *
from mixed_internal67 import *
import mixed_internal67 as stream
from mixed_local_terminal67 import target_local_term

def root_accept_2(A):
    for p,(d,i,q,_) in enumerate(c.TGT):
        if d!=2:continue
        for a,b in product(range(3),repeat=2):
            if c.plus(c.E[a],c.E[b])==q and A[a*N+p]&(c.ADJ[p]<<(b*N)):return True
    return False

def bundle_antichain(R,F,ins):
    groups=defaultdict(list); seen=set()
    count=0
    for n,d,pump in ins:
        count0=count; failures=0
        for A in stream.internal_tables(R,F,n,d,pump):
            count+=1
            if not root_accept_2(A):failures+=1
            if A in seen:continue
            # Don't retain all distinct large tables just for de-duplication.
            if c.addmin(groups[c.walk_end(A)],A):seen.add(A)
        print('internal',n,d,pump,'cases',count-count0,'min',sum(map(len,groups.values())),'no root',failures,flush=True)
        if failures: raise AssertionError('internal root unaccepted')
    return [A for L in groups.values() for A in L],count

def discover_combined(mi,mt):
    R,B,T,W=c.discover();ins=shapes(mi,False);ts=shapes(mt,True)
    for rnd in range(20):
        R=roots_diag(B);T=[];Bnew=defaultdict(list)
        for (h,s),Fs in R.items():
            for A in Fs:c.addmin(Bnew[1,min(2,s+1)],c.bridge(h,A));c.addmin(T,c.trans(h,A))
        W=c.walks(T,W)
        for A in W:c.addmin(Bnew[2,2],c.close(A))
        for k,Fs in B.items():
            for A in Fs:c.addmin(Bnew[k],A)
        L=global_types(T,W);S=signatures(L);print('types',len(L),'signatures',len(set(S)),flush=True)
        for n,d,pump in ts:
            assert not pump
            A=(target_adaptive_term(R,L,S,n,d) if mt==3 else target_local_term(R,L,n,d));key=(c.adddeg(0,n+d),2)
            for G in A:c.addmin(Bnew[key],G)
            print('term',n,d,'min',len(Bnew[key]),'empty',sum(not any(x) for x in A),flush=True)
        F=path_families(T,W)
        J,count=bundle_antichain(R,F,ins);print('J',len(J),flush=True)
        V=two_sided_walks(T,J)
        for A in V:c.addmin(Bnew[2,2],c.close(A))
        print('ROUND',rnd,'R',sum(map(len,R.values())),'B',[(k,len(v)) for k,v in Bnew.items()],'T',len(T),'W',len(W),'J',len(J),'V',len(V),flush=True)
        if all(set(Bnew.get(k,[]))==set(B.get(k,[])) for k in set(B)|set(Bnew)):return R,Bnew,T,W,J,V,ts,ins
        B=Bnew;c.IMAGE.clear();gc.collect()
    raise AssertionError('not closed')

def verify_combined(R,B,T,W,J,V,ts,ins):
    if max(n+d for n,d,_ in ts)==3:verify_terminal(R,B,T,W,ts)
    else:
        from mixed_local_terminal67 import verify_terminal as vterm
        vterm(R,B,T,W,ts)
    F=path_families(T,W);count=Counter();groups=defaultdict(list)
    for A in V:groups[c.walk_end(A)].append(A)
    def covered(A):return c.contains(groups[c.walk_end(A)],A) or c.contains(groups[-1],A)
    for n,d,pump in ins:
        for A in stream.internal_tables(R,F,n,d,pump):assert covered(A);count['internal']+=1
    for A in V:
        assert c.contains(B[2,2],c.close(A));count['theta-close']+=1
        for D in T:
            assert covered(c.comp(A,D));count['right']+=1
            assert covered(c.comp(D,A));count['left']+=1
    print('PASS combined',dict(count),flush=True)

if __name__=='__main__':
    assert (c.MARKER,c.DIFF,c.PARTDIFF,c.BAL,c.PARTBAL,c.EXACT)==(2,4,4,2,4,4)
    p=argparse.ArgumentParser();p.add_argument('--internal',type=int,default=3);p.add_argument('--terminal',type=int,default=3);a=p.parse_args();verify_combined(*discover_combined(a.internal,a.terminal))
