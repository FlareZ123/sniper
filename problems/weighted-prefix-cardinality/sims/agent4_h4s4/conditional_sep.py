"""Node-local clique inequalities, verified by exact residual reachability.

For fixed selected words and state bits, two additional words conflict if their
joint residual closure meets a forbidden bit. A clique in that conditional graph
is an at-most-one set, even if its members are compatible at the root.
"""
import itertools

def separate(P,local,bad,bounds,x,score,maxrows=120):
    from closure_h4 import bits,closure,spread,clique_greedy
    N=len(P.V);M=P.M
    selected=[i for i in range(N) if bounds[i]==(1,1)]
    order=sorted([i for i in range(N) if bounds[i]==(0,1) and x[i]>1e-7],key=lambda i:(-x[i],-score[i],i))
    if len(order)<2:return 0
    # Restrict the proposal graph to the positive support. Exactness doesn't
    # depend on which incompatible pairs or maximal cliques are proposed.
    A=P.Fadj.copy();seed=P.s0;zero=1
    for i in selected:
        A=[a|b for a,b in zip(A,P.Vadj[i])];seed|=P.s1[i]
    for i,j in itertools.combinations(selected,2):seed|=P.s2[i][j]
    for u in range(1,M):
        lo,hi=bounds[N+u-1]
        if lo:seed|=1<<u
        if not hi:zero|=1<<u
    C=closure(A);rr=spread(seed,C)
    q={};re={}
    for i in order:
        q[i]=rr|P.s1[i]
        for k in selected:q[i]|=P.s2[i][k]
        re[i]=spread(q[i],C,P.Vadj[i])
        assert not re[i]&zero
    B=bad.copy();act=sum(1<<i for i in order)
    # Greedy clique separation on the positive support, all proposed edges
    # checked by an enabled path to an already forbidden state.
    for pos,i in enumerate(order):
        for j in order[pos+1:]:
            if B[i]>>j&1:continue
            if spread(re[i]|re[j]|P.s2[i][j],C,P.Vadj[i],P.Vadj[j])&zero:
                B[i]|=1<<j;B[j]|=1<<i
    added=0
    for i in order:
        H=[i]+clique_greedy(B[i]&act,B,order)
        if sum(x[j] for j in H)>1+1e-7:
            added+=local.unit(H,tag='conditional-clique')
            if added>=maxrows:return added
    # Conditional group start and kill: all members force/reject a state
    # in the current branch; a conditional clique chooses at most one.
    for u in range(1,M):
        if bounds[N+u-1]!=(0,1):continue
        z=x[N+u-1]
        reachmask=sum(1<<i for i in order if re[i]>>u&1)
        if sum(x[i] for i in bits(reachmask))>z+1e-7:
            for i in bits(reachmask):
                H=[i]+clique_greedy(B[i]&reachmask,B,order)
                if sum(x[j] for j in H)>z+1e-7:
                    added+=local.add([(j,1) for j in H]+[(local.z(u),-1)],0,'conditional-start')
                    if added>=maxrows:return added
    return added
