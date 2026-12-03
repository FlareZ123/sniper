"""Independent exact fort enumeration for first-step lower PSD-irredundance counterexample."""
from collections import Counter
E=((0,1),(0,2),(0,4),(0,5),(1,2),(2,6),(3,4),(3,5),(3,6),(4,5))

def bits(x):
    return [i for i in range(x.bit_length()) if x>>i&1]

def exact(n,edges):
    adj=[0]*n
    for u,v in edges:adj[u]|=1<<v;adj[v]|=1<<u
    full=(1<<n)-1
    forts=[]
    for F in range(1,full+1):
        if any((adj[v]&F).bit_count()==1 for v in bits(full^F)): continue
        reached=F&-F
        while True:
            new=reached
            for u in bits(reached):new|=adj[u]&F
            if new==reached:break
            reached=new
        if reached==F:forts.append(F)
    irr={S for S in range(full+1) if all(any(F&S==(1<<v) for F in forts) for v in bits(S))}
    forc={S for S in range(full+1) if all(F&S for F in forts)}
    maxirr={S for S in irr if all(S|1<<v not in irr for v in bits(full^S))}
    minforc={S for S in forc if all(S^1<<v not in forc for v in bits(S))}
    return forts,maxirr,minforc

if __name__=='__main__':
    for n,edges in [(7,E),(8,E+((6,7),(2,7),(3,7)))]:
        f,i,z=exact(n,edges)
        print(n,'connected forts',len(f),'maximal IR',sorted(Counter(S.bit_count() for S in i).items()),'minimal forcing',sorted(Counter(S.bit_count() for S in z).items()))
        print('smallest maximal IR',[bits(S) for S in sorted(i) if S.bit_count()==min(T.bit_count() for T in i)])
        if n==7:assert Counter(S.bit_count() for S in i)=={3:26};assert Counter(S.bit_count() for S in z)=={3:20}
        else:assert Counter(S.bit_count() for S in i)=={3:3,4:43};assert Counter(S.bit_count() for S in z)=={4:33}
    print('PASS: independent connected-fort certificate')
