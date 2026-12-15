"""Replay the catalogue for e=6,7,9; independent orbit normalization of each missing set."""
import itertools, subprocess, sys
P=17
def mov(t,g):
    if g==0:return (t+1)%P if t!=P else P
    if g==1:return (3*t)%P if t!=P else P
    return P if t==0 else 0 if t==P else pow(t,-1,P)
def canonical(M,low):
    seen={(tuple(sorted(M)),low)}
    todo=list(seen)
    while todo:
        S,a=todo.pop()
        for g in range(3):
            y=(tuple(sorted(mov(t,g) for t in S)),mov(a,g))
            if y not in seen:seen.add(y);todo.append(y)
    K=min(S for S,a in seen)
    return K,{a for S,a in seen if S==K}
for e in (6,7,9):
    run=subprocess.run([sys.argv[1],str(e)],check=True,text=True,capture_output=True)
    print(run.stderr.splitlines()[-1],flush=True)
    cache={};groups={};cnt=0
    for line in run.stdout.splitlines():
        p=line.split();assert p[0]=='B' and int(p[1])==e
        bad=int(p[2]);pts=[divmod(int(z),17) for z in p[3:]]
        assert len(set(pts))==17+e and len(set(a for a,b in pts))==5
        M=tuple(x for x in range(17) if bad>>x&1)+(17,)
        assert len(M)==14-e
        for u in range(17):
            if u not in M:assert len({(b-u*a)%17 for a,b in pts})==17
        if M not in cache:cache[M]=canonical(M,17)
        K,L=cache[M];groups.setdefault(K,set()).update(L);cnt+=1
    counts=sorted(map(len,groups.values()))
    print('e',e,'actual local supports',cnt,'types',len(groups),'allowed lows',counts,flush=True)
    assert counts=={6:[1,1,2],7:[1],9:[1,1,1,1]}[e]
    assert 2*sum([] if not counts else [max(counts)])<13-e
