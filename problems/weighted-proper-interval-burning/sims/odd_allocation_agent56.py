import random

def allocate(M,q,demands,deleted=()):
    """Return lists of labelled odd capacities or None. Large-M constructive criterion."""
    t=len(demands); deleted=set(deleted); s=len(deleted); P=q*t+s+1; K=1024*P
    slots={(v,j) for v in range(1,2*M,2) for j in range(q)}-deleted
    assert sum(v for v,j in slots)==sum(demands)
    if t==0: return [] if not slots else None
    if M<=K or M<100*P*t: raise ValueError('small branch: exact finite DP')
    order=sorted(range(t),key=lambda i:demands[i]); last=order[-1]
    small=[i for i in order if demands[i]<K]; large=[i for i in order if demands[i]>=K and i!=last]
    result=[[] for _ in demands]
    D=tuple(demands[i] for i in small); state={tuple(0 for _ in small):()}
    for slot in sorted(x for x in slots if x[0]<K):
        v,j=slot
        for vec,cert in list(state.items()):
            for k,cap in enumerate(D):
                if vec[k]+v<=cap:
                    nxt=vec[:k]+(vec[k]+v,)+vec[k+1:]
                    if nxt not in state: state[nxt]=cert+((small[k],slot),)
        if D in state: break
    if D not in state:return None
    chosen=set()
    for i,slot in state[D]:result[i].append(slot);chosen.add(slot)
    def mate(slot):v,j=slot;return (2*M-v,j)
    for slot in list(chosen):slots.remove(slot)
    for slot in set(deleted)|chosen:
        m=mate(slot)
        if m in slots:result[last].append(m);slots.remove(m)
    if M%2:
        for j in range(q):
            if (M,j) in slots:result[last].append((M,j));slots.remove((M,j))
    forbidden={M}|{v for v,j in deleted|chosen}|{2*M-v for v,j in deleted|chosen}
    def reserve(i,vals):
        new=set((v,0) for v in vals)
        assert new<=slots
        for x in new:slots.remove(x);result[i].append(x)
        for x in new:
            y=mate(x)
            if y in slots:slots.remove(y);result[last].append(y)
            forbidden.update((x[0],y[0]))
    for i in large:
        d=demands[i];r=d%(2*M)
        if not r:continue
        D=d if d<2*M else (r if r>=K else r+2*M)
        assert K<=D<=d and D<2*M+K
        vals=[]
        if D%2:
            v=next(v for v in range(1,2*M,2) if v not in forbidden)
            assert v<=2*len(forbidden)+1
            vals=[v];forbidden.update((v,2*M-v));D-=v
        x=next(x for x in range(1,2*M,2) if x<D-x<2*M and x not in forbidden and D-x not in forbidden)
        vals.extend((x,D-x));reserve(i,vals)
    pairs=[((v,j),(2*M-v,j)) for v,j in slots if v<M]
    assert 2*len(pairs)==len(slots)
    pos=0
    for i in range(t):
        left=demands[i]-sum(v for v,j in result[i])
        assert left>=0 and left%(2*M)==0,(i,left)
        end=pos+left//(2*M)
        for pair in pairs[pos:end]:result[i].extend(pair)
        pos=end
    assert pos==len(pairs)
    flat=[z for row in result for z in row]
    assert len(set(flat))==len(flat)==q*M-s
    assert all(sum(v for v,j in row)==d for row,d in zip(result,demands))
    return result

def main():
    rng=random.Random(56); tests=0
    for t,q,s in [(2,1,0),(3,1,3),(4,2,2),(5,1,4),(1,3,7)]:
        P=q*t+s+1;K=1024*P;M=max(K+1,100*P*t)
        for trial in range(15):
            deleted=set(rng.sample([(v,j) for v in range(1,2*M,2) for j in range(q)],s))
            available=[(v,j) for v in range(1,2*M,2) for j in range(q) if (v,j) not in deleted]
            total=sum(v for v,j in available)
            if t==1:d=[total]
            elif trial%3==0:
                tiny=rng.sample([v for v,j in available if v<min(21,K)],t-1);d=tiny+[total-sum(tiny)]
            elif trial%3==1:
                d=[K+rng.randrange(2*M) for _ in range(t-1)];d+=[total-sum(d)]
            else:
                d=[total//t]*(t-1);d+=[total-sum(d)]
            assert allocate(M,q,d,deleted) is not None
            tests+=1
    print('PASS',tests,'constructive allocation cases (label deletions, small bins, residues, balanced bins)')
if __name__=='__main__':main()
