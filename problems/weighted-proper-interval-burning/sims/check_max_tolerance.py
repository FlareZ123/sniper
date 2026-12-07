#!/usr/bin/env python3
"""Independent literal-ball replay of the sparse max-tolerance reduction."""
from collections import Counter
from itertools import permutations
import random
from check_fixed_two_delay import slot_params, literal_cover, core_partition, check_cover


def top_slots(a,b,L):
    T=(a-1)//(b-a)
    return [2*k+1 for k,t in slot_params(a,b,L) if t==T and k>T]


def build(a,b,L,M,parts):
    T=(a-1)//(b-a); h=T+1
    assert T+2<=L<M
    slots=slot_params(a,b,M)
    w=[]; prefix=[]
    for r,(k,t) in enumerate(slots):
        if k<=t:
            prefix.append((r,len(w)+k)); w += [b]*(2*k+1)
    core=len(w)
    assert all(2*h+1<=p<=2*L-1 for p in parts)
    assert sum(parts)==sum(top_slots(a,b,L))
    assert sum(1 if p%2 else 2 for p in parts)==len(top_slots(a,b,L))
    for p in parts:
        w += [b]*h+[a]*(p-2*h)+[b]*h
    pad=len(w)
    w += [b]*h+[a]*(a*M*M-pad-h)
    allowed=[r for r,(k,t) in enumerate(slots) if k>t and not(t==T and k<L)]
    first=next(r for r in allowed if slots[r][1]==T)
    allowed.remove(first); allowed.insert(0,first)
    witness=list(prefix); p=pad
    for r in allowed:
        k,t=slots[r]; witness.append((r,p+k)); p+=2*k+1
    assert p==len(w)
    return w,witness,core,pad


def part_samples(slots,L,T,rng):
    """All samples satisfy exact parity count, volume, and cutoff."""
    out={tuple(slots)}
    for _ in range(24):
        v=list(slots); rng.shuffle(v); parts=[]
        while v:
            z=v.pop()
            if v and rng.randrange(2):
                j=next((i for i,x in enumerate(v) if z+x<=2*L-1),None)
                if j is not None: z+=v.pop(j)
            parts.append(z)
        rng.shuffle(parts); out.add(tuple(parts))
        # Preserve parity and mass, but break matching constraints.
        for _ in range(6):
            if len(parts)<2: break
            i,j=rng.sample(range(len(parts)),2)
            if parts[i]+2<=2*L-1 and parts[j]-2>=2*T+3:
                parts[i]+=2; parts[j]-=2
                out.add(tuple(parts))
    return sorted(out)


def nmts_core(a,b,x,y,z):
    assert len(set(x+y+z))==len(x+y+z) and sum(x)+sum(y)==sum(z)
    T=(a-1)//(b-a); C=max([T]+x+y+z)+1
    L=4*C+max(z)+2
    Y=[2*(C+v)+1 for v in x]+[2*(3*C+v)+1 for v in y]
    fillers=Counter(top_slots(a,b,L)); fillers.subtract(Y)
    assert all(v>=0 for v in fillers.values())
    parts=[2*(4*C+v)+2 for v in z]+list(fillers.elements())
    return L,Y,parts


def main():
    rng=random.Random(11124049)
    tests=yes=no=0
    for a in range(1,6):
        for b in range(a+1,a+5):
            T=(a-1)//(b-a)
            for L in range(T+2,min(6,16//a)):
                M=L+1; slots=top_slots(a,b,L)
                for parts in part_samples(slots,L,T,rng):
                    # No huge exact subset enumeration.
                    if a*M>16: continue
                    w,wp,start,pad=build(a,b,L,M,parts)
                    alloc=core_partition(slots,parts)
                    expected=alloc is not None
                    actual=literal_cover(w,a*M)
                    assert actual==expected,(a,b,L,parts,actual,expected)
                    if expected:
                        avail={r for r,(k,t) in enumerate(slot_params(a,b,M)) if t==T and T<k<L}
                        centers=list(wp); p=start
                        for j,part in enumerate(parts):
                            for jj,zz in alloc:
                                if jj==j:
                                    r=next(r for r in avail if 2*(r//a)+1==zz)
                                    avail.remove(r); centers.append((r,p+r//a)); p+=zz
                        assert not avail and p==pad
                        check_cover(w,centers,a*M); yes+=1
                    else: no+=1
                    tests+=1
    # Fixed heavy mass under arbitrarily long padding: upper promise covers.
    pads=0
    for a in range(1,7):
        for b in range(a+1,a+5):
            T=(a-1)//(b-a); L=T+2
            parts=top_slots(a,b,L)
            M=max(L+1,(b*sum(parts)+a-1)//a)
            if a*M*M>300000: continue
            for pp in part_samples(parts,L,T,rng):
                w,centers,start,pad=build(a,b,L,M,pp)
                count=w.count(b)
                check_cover(w,centers+[(a*M,start)],a*M+1)
                w2,centers2,start2,pad2=build(a,b,L,M+1,pp)
                assert w2.count(b)==count
                check_cover(w2,centers2+[(a*(M+1),start2)],a*(M+1)+1)
                pads+=1
    # Check NMTS numerical role separation on distinct balanced tiny sources.
    numeric=pos=neg=0
    for _ in range(1000):
        m=rng.randrange(2,5); v=rng.sample(range(1,20),2*m); x=v[:m]; y=v[m:]
        if rng.randrange(2):
            rng.shuffle(y); z=[u+v for u,v in zip(x,y)]
        else:
            z=rng.sample(range(2,38),m-1); z+=[sum(x)+sum(y)-sum(z)]
        if min(z)<=0 or len(set(x+y+z))!=3*m: continue
        expected=any(sorted(u+v for u,v in zip(x,p))==sorted(z) for p in permutations(y))
        a=rng.randrange(1,8); b=a+rng.randrange(1,5)
        L,Y,parts=nmts_core(a,b,x,y,z)
        T=(a-1)//(b-a)
        assert all(2*T+3<=p<=2*L-1 for p in parts)
        assert sum(parts)==sum(top_slots(a,b,L))
        assert sum(1 if p%2 else 2 for p in parts)==len(top_slots(a,b,L))
        targets=parts[:m]
        def pair(ys,ts):
            if not ts: return not ys
            u=ys[0]
            for j in range(1,len(ys)):
                s=u+ys[j]
                if s in ts:
                    tt=list(ts); tt.remove(s)
                    if pair(ys[1:j]+ys[j+1:],tt): return True
            return False
        assert pair(Y,targets)==expected
        numeric+=1; pos+=expected; neg+=not expected
    print('literal subset cases',tests,'YES',yes,'NO',no)
    print('promise upper-cover pairs',pads,'distinct NMTS numerical cases',numeric,'YES',pos,'NO',neg,'PASS')

if __name__=='__main__':
    main()
