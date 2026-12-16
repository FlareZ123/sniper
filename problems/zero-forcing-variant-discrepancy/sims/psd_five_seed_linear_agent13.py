"""Finite diagnostics of the five-seed two-spare and frozen-track lemmas.
Requires psd_four_seed_linear_agent13.py in the same directory.
Tests actual component schedules of generated chronological-lane graphs.
"""
import argparse
import random
from collections import Counter
from psd_four_seed_linear_agent13 import components


def instance(rng, p):
    lengths=[rng.randint(2,16) for _ in range(p)]
    if sum(lengths)<5: lengths[0]+=5
    lanes=[]; label={}; index={}
    for i,n in enumerate(lengths):
        L=list(range(len(label),len(label)+n)); lanes.append(L)
        for j,v in enumerate(L): label[v]=i; index[v]=j
    adj={v:set() for v in label}
    def edge(v,w): adj[v].add(w); adj[w].add(v)
    pos=[0]*p; active={L[0] for L in lanes}; birth={v:0 for v in active}
    end={}; ordinary=[]; allowed=set()
    for L in lanes:
        for v,w in zip(L,L[1:]): edge(v,w)
    while True:
        for v in active:
            for w in active:
                if label[v]<label[w]: allowed.add((v,w))
        choices=[i for i,L in enumerate(lanes) if pos[i]+1<len(L)]
        if not choices: break
        i=rng.choice(choices); v,w=lanes[i][pos[i]:pos[i]+2]
        pos[i]+=1; e=len(ordinary)+1; end[v]=birth[w]=e
        ordinary.append((v,w)); active.remove(v); active.add(w)
    for v in active: end[v]=len(ordinary)+1
    density=rng.uniform(.015,.6)
    for v,w in sorted(allowed):
        if rng.random()<density: edge(v,w)
    blue={L[0] for L in lanes}
    for v,w in ordinary:
        assert v in blue and adj[v]-blue=={w}; blue.add(w)
    assert blue==set(label)
    if 2<=p<=5 and rng.random()<.75:
        # Endpoint seed blocks create spare sources; internal singletons
        # produce packed one-cut and two-cut endpoint configurations.
        orient=[L if rng.randrange(2) else L[::-1] for L in lanes]
        if rng.random()<.7:
            counts=[1]*p
            for _ in range(5-p):
                i=rng.choice([j for j,L in enumerate(orient) if counts[j]<len(L)])
                counts[i]+=1
            seeds={v for L,c in zip(orient,counts) for v in L[:c]}
        else:
            seeds={rng.choice(L) for L in lanes}
            seeds.update(rng.sample(sorted(set(label)-seeds),5-len(seeds)))
    else: seeds=set(rng.sample(sorted(label),5))
    return lanes,label,index,birth,end,adj,seeds


def check_instance(data, counts):
    lanes,label,index,birth,end,adj,seeds=data; k=5; p=len(lanes)
    tokens={v:[] for v in label}
    for i,L in enumerate(lanes):
        tokens[L[0]].append((i,0)); tokens[L[-1]].append((i,1))
    def marks(C): return frozenset(z for v in C for z in tokens[v])
    def lane_fragments(C,i):
        out=[]; run=[]
        for v in lanes[i]:
            if v in C: run.append(v)
            elif run: out.append(run); run=[]
        if run: out.append(run)
        return out
    def interior(v,C):
        L=lanes[label[v]]; j=index[v]
        return 0<j<len(L)-1 and L[j-1] in C and L[j+1] in C
    def own(C,P):
        return {u for u in P if any(label[u]==label[v] for v in adj[u]&C)}
    nodes=[]
    def visit(C,P,depth):
        i=len(nodes); nodes.append(None)
        assert set().union(*(adj[v]-C for v in C))<=P and len(P)==k
        chosen={}
        for u in sorted(P):
            N=adj[u]&C
            if len(N)==1:
                v=next(iter(N))
                if v not in chosen or label[u]!=label[v]: chosen[v]=u
        chosen=sorted((v,u) for v,u in chosen.items())
        Q=(P-{u for v,u in chosen})|set(v for v,u in chosen)
        ch=[]; ok=bool(chosen); R=set(C); I=0
        for v,u in chosen: I+=interior(v,R); R.remove(v)
        if chosen:
            for D in components(adj,R):
                j,success=visit(D,frozenset(Q),depth+1); ch.append(j); ok &=success
        nodes[i]=(C,P,depth,chosen,ch,I)
        return i,ok
    roots=[]; success=True
    for C in components(adj,set(label)-seeds):
        i,ok=visit(C,frozenset(seeds),1); roots.append(i); success &=ok
    counts['graphs']+=1; counts['successful_graphs']+=int(success); counts['nodes']+=len(nodes)
    marked={i for i,n in enumerate(nodes) if marks(n[0])}; paths=[]
    def path(i):
        seq=[]
        while True:
            seq.append(i); ch=[j for j in nodes[i][4] if j in marked]
            if not ch: break
            for j in ch[1:]: path(j)
            i=ch[0]
        paths.append(seq)
    for i in roots:
        if i in marked: path(i)
    assert len(paths)<=2*p
    blocks=[]; bads=0
    for seq in paths:
        block=[]
        for i,j in zip(seq,seq[1:]):
            C,P,_,chosen,_,_=nodes[i]; D,Q=nodes[j][:2]
            labels={label[u] for u in P}; nextlabels={label[u] for u in Q}
            L={label[v] for v in C}&labels; L2={label[v] for v in D}&nextlabels
            bad=marks(C)!=marks(D) or labels!=nextlabels or L!=L2 or any(set(lanes[label[v]])<=C for v,u in chosen)
            if bad:
                bads+=1
                if block: blocks.append(block); block=[]
            else: block.append((i,j))
        if block: blocks.append(block)
    assert bads+len(paths)<=96*p and len(blocks)<=96*p
    B5=7*((1<<13)-1)

    def two_lane(block,L):
        C,P=nodes[block[0][0]][:2]; white={v for v in C if label[v] in L}; blue=set(P)
        def stats(R):
            B=set().union(*(adj[v]&blue for v in R)); F=sum(len(lane_fragments(R,i)) for i in L)
            e=len(marks(R)); W=len({label[v] for v in R}); x=sum(label[u] not in L for u in B); b=len(B)
            assert b<=k and F+W-e<=b and x<=b-W
            return F,b+e+x
        def weight(st): F,z=st; return F*((1<<(z+1))-1)
        budget=sum(weight(stats(R)) for R in components(adj,white)); assert budget<=B5
        events=0
        for i,j in block:
            C,P,_,chosen,_,_=nodes[i]
            for v,u in chosen:
                R=next(R for R in components(adj,white) if v in R)
                assert R<=C and u in blue and adj[u]&R=={v}
                st=stats(R); event=interior(v,R); white.remove(v); blue.add(v)
                ch=[stats(D) for D in components(adj,R-{v})]
                assert all(z<=st[1]-event for F,z in ch)
                assert sum(F for F,z in ch)<=st[0]+event
                assert weight(st)-sum(weight(s) for s in ch)>=event
                events+=event
        assert events==sum(nodes[i][5] for i,j in block) and events<=budget
        counts['restricted_events']+=events

    def check_word(word, transfers, limit):
        assert len(word)<=limit
        assert len(transfers)==max(0,len(word)-1)
        prev=None; used=set(); reversals=set(); oldtrack=None
        for j,(track,cut,sgn,released) in enumerate(transfers):
            s,v=word[j]; nxt,target=word[j+1]
            assert released==nxt and cut==v and label[nxt]==label[cut]!=label[target]
            if sgn==1: assert end[nxt]<=birth[v]<end[s]
            else: assert birth[nxt]>=end[v]>birth[s]
            if sgn!=prev:
                used.clear()
                if prev is not None:
                    key=(prev,oldtrack,track); assert key not in reversals; reversals.add(key)
                    counts['word_reversals']+=1
            assert track not in used; used.add(track); prev=sgn; oldtrack=track
        counts['max_word']=max(counts['max_word'],len(word))

    def one_spare(sub,L,es,frozen):
        cross=[]
        for i,j in sub:
            C,P,_,chosen,_,_=nodes[i]; c=[(u,v) for v,u in chosen if label[u]!=label[v]]
            assert len(c)<=1
            if c:
                assert P-own(C,P)=={c[0][0]} and label[c[0][1]] not in frozen
                cross.append((C,c[0]))
        word=[uv for C,uv in cross]; transfers=[]
        for (C,(s,v)),(D,(a,z)) in zip(cross,cross[1:]):
            i=label[v]; e=es[i]; assert label[a]==i
            if e==2:
                frags=lane_fragments(C,i); assert len(frags)==2
                f=next(f for f in frags if v in f); endpoint=next(x for x in f if tokens[x])
                track=(i,tokens[endpoint][0][1]); white=[x for x in f if x in D]
            else:
                assert len(lane_fragments(C,i))==1
                track=(i,e if e==0 else 2); white=[x for x in D if label[x]==i]
            assert white
            sgn=1 if all(index[x]>index[v] for x in white) else -1
            assert all(sgn*(index[x]-index[v])>0 for x in white)
            assert sgn*(index[v]-index[a])>0
            transfers.append((track,v,sgn,a))
        check_word(word,transfers,101)
        counts['one_spare_crosses']+=len(word); counts['one_spare_transfers']+=len(transfers)

    def two_spares(sub,L,es,frozen):
        active=[z for z in range(len(sub)) if any(label[u]!=label[v] for v,u in nodes[sub[z][0]][3])]
        if not active: return
        moving=L-frozen; orient={i:1 if (i,1) in marks(nodes[sub[0][0]][0]) else -1 for i in moving}
        assert all(es[i]==1 for i in moving)
        def order(v): return orient[label[v]]*index[v]
        def state(z):
            C,P,_,chosen,_,_=nodes[sub[z][0]]; ownv=own(C,P); spare=P-ownv; pending={}
            for i in moving:
                fs=lane_fragments(C,i); assert len(fs) in (1,2)
                bs=sorted((u for u in ownv if label[u]==i),key=order)
                assert len(bs)==len(fs)
                if len(fs)==2:
                    assert sum(label[v]==i for v in adj[bs[-1]]&C)==2
                    pending[i]=bs[-1]
            assert len(spare)+len(pending)==2
            return C,P,chosen,ownv,spare,pending
        C,P,chosen,ownv,spare,pending=state(active[0]); n=0
        loc={}; held={}; words=[[],[]]; transfer_record=[{},{}]
        for v in sorted(spare): loc[v]=n; n+=1
        for i,b in sorted(pending.items()): held[i]=(n,b,None); n+=1
        assert n==2
        for step,z in enumerate(active):
            C,P,chosen,ownv,spare,pending=state(z)
            assert set(loc)==set(spare) and set(held)==set(pending)
            assert all(held[i][1]==b for i,b in pending.items())
            assert sorted(list(loc.values())+[a[0] for a in held.values()])==[0,1]
            cross=[(v,u) for v,u in chosen if label[u]!=label[v]]
            cuts={i:[] for i in moving}
            for i,h in held.items(): cuts[i].append(h)
            for v,u in cross:
                assert label[v] in moving and u in loc
                tok=loc.pop(u); rec=len(words[tok]); words[tok].append((u,v))
                cuts[label[v]].append((tok,v,rec))
                counts['two_spare_crosses']+=1
            counts['two_spare_rounds']+=1
            counts['pending_cross_rounds']+=bool(pending)
            counts['double_cross_rounds']+=len(cross)==2
            if step+1==len(active): break
            z2=active[step+1]; D,Q,nextchosen,nextown,nextsp,nextpending=state(z2)
            descendant={}
            for i in moving:
                cuts[i].sort(key=lambda h:order(h[1]))
                bs=sorted((u for u in ownv if label[u]==i),key=order)
                a=bs[0]; old=[a]+[h[1] for h in cuts[i]]
                assert len(old)==len(set(old))
                assert order(a)<min((order(v) for v in old[1:]),default=10**9)
                descendant[i]=old
            # The only updates between cross nodes are same-lane moves.
            for q in range(z,z2):
                moves={u:v for v,u in nodes[sub[q][0]][3] if label[u]==label[v]}
                for i in moving: descendant[i]=[moves.get(v,v) for v in descendant[i]]
            held={}
            for i in moving:
                ds=descendant[i]; assert ds==sorted(ds,key=order)
                bs=sorted((u for u in nextown if label[u]==i),key=order)
                assert ds[-len(bs):]==bs
                release=len(cuts[i])-int(i in nextpending)
                for j,(tok,v,rec) in enumerate(cuts[i][:release]):
                    a=ds[j]; assert a in nextsp and a not in loc and order(a)<order(v)
                    assert all(order(x)>order(v) for x in D if label[x]==i)
                    loc[a]=tok
                    if rec is not None:
                        transfer_record[tok][rec]=((i,2),v,orient[i],a)
                        counts['two_spare_releases']+=1
                if i in nextpending:
                    h=cuts[i][-1]; assert h[1]==nextpending[i]==ds[-1]
                    held[i]=h
                    counts['pending_retained']+=1
            assert set(loc)==set(nextsp)
        for tok in (0,1):
            # Ignore a release after the token's last use: it has no next edge.
            tr=[transfer_record[tok][j] for j in range(max(0,len(words[tok])-1))]
            check_word(words[tok],tr,40)
        assert sum(map(len,words))<=80

    for block in blocks:
        C,P=nodes[block[0][0]][:2]; L={label[v] for v in C}&{label[u] for u in P}; w=len(L)
        counts[f'blocks_w{w}']+=1
        if w<=2: two_lane(block,L); continue
        es={i:sum(z[0]==i for z in marks(C)) for i in L}
        def flag(C,i):
            if es[i]!=2: return 0
            fs=lane_fragments(C,i); missing=len(lanes[i])-sum(map(len,fs))
            if missing==1: assert len(fs)==2; return 1
            if missing==2 and len(fs)==3: return 2
            return 3
        def flags(C): return tuple(flag(C,i) for i in sorted(L))
        subs=[]; sub=[]; changes=0
        for i,j in block:
            if flags(nodes[i][0])!=flags(nodes[j][0]):
                changes+=1
                if sub: subs.append(sub); sub=[]
            else: sub.append((i,j))
        if sub: subs.append(sub)
        assert changes<=3*w
        counts['packed_changes']+=changes
        for sub in subs:
            C,P=nodes[sub[0][0]][:2]
            frozen={i for i in L if flag(C,i) in (1,2)}
            base=sum(2 if es[i]==0 or (es[i]==2 and flag(C,i)!=1) else 1 for i in L)
            assert base<=5
            for i,j in sub:
                R,Q,_,chosen,_,_=nodes[i]
                assert all(label[v] in L-frozen for v,u in chosen)
                assert len(own(R,Q))>=base
            if base==5:
                assert all(label[u]==label[v] for i,j in sub for v,u in nodes[i][3])
            elif base==4: one_spare(sub,L,es,frozen)
            else:
                assert base==3 and w==3
                two_spares(sub,L,es,frozen)
        assert sum(nodes[i][5] for i,j in block)<=B5
    I=sum(nodes[i][5] for i in marked)
    assert I<=96*p*(5+B5)
    if success:
        t=max((n[2] for n in nodes),default=0)
        M=[i for i in roots if i not in marked]
        for i in marked: M.extend(j for j in nodes[i][4] if j not in marked)
        assert len(M)<=4+2*p+I
        for i in M: assert len(nodes[i][0])<=245*(t-nodes[i][2]+1)


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--trials',type=int,default=3000); ap.add_argument('--seed',type=int,default=180915); args=ap.parse_args()
    rng=random.Random(args.seed); counts=Counter()
    for p in (2,3,4,5,6,8):
        for _ in range(args.trials): check_instance(instance(rng,p),counts)
    print('PASS',dict(counts))

if __name__=='__main__': main()
