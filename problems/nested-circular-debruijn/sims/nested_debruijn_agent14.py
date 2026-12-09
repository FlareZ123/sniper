#!/usr/bin/env python3
"""Deterministic construction and finite diagnostics; no proof relies on this script."""
import argparse

def is_db(w,n):
    if n<1 or len(w)!=2**n or set(w)-{'0','1'}: return False
    s=w+w[:n-1]
    return len({s[i:i+n] for i in range(len(w))})==2**n

def extend(w,n):
    assert is_db(w,n)
    k=n+2; d=k-1; mask=(1<<d)-1
    first=int(w[:d],2); u=first; used=bytearray(1<<k)
    for c in w[d:]:
        a=(u<<1)|int(c)
        assert not used[a]
        used[a]=1; u=a&mask
    last=u; stack=[last]; bits=[]
    while stack:
        u=stack[-1]
        for b in (0,1):
            a=(u<<1)|b
            if not used[a]:
                used[a]=1; stack.append(a&mask); break
        else:
            v=stack.pop()
            if stack: bits.append(str(v&1))
            else: assert v==last
    assert all(used)
    linear=w+''.join(reversed(bits))
    assert len(linear)==2**k+d and linear[-d:]==linear[:d]
    ans=linear[:2**k]
    assert ans.startswith(w) and is_db(ans,k)
    return ans

def all_db(n):
    d=n-1
    if d==0:
        yield '01'; yield '10'; return
    mask=(1<<d)-1; size=1<<n
    for root in range(1<<d):
        def visit(u,used,s):
            if len(s)==size:
                if u==root: yield format(root,f'0{d}b')+s[:-d]
                return
            for b in (0,1):
                a=(u<<1)|b
                if not (used>>a)&1:
                    yield from visit(a&mask,used|(1<<a),s+str(b))
        yield from visit(root,0,'')

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--max-n',type=int,default=5)
    p.add_argument('--chain-to',type=int,default=18)
    args=p.parse_args()
    for n in range(1,args.max_n+1):
        words=list(all_db(n))
        assert len(words)==2**(2**(n-1))
        for w in words: 
            assert is_db(w,n); extend(w,n)
        print(f'order {n}: {len(words)} rooted words, all +2 completions valid',flush=True)
        if n<args.max_n:
            pairs={w[:2**n] for w in all_db(n+1) if is_db(w[:2**n],n)}
            for w in pairs:
                assert w[:n]==w[0]*n and w[-n:]==str(1-int(w[0]))*n
            print(f'order {n}: {len(pairs)} prefixes admitting +1, all constant/opposite endpoints',flush=True)
    w='0110'; assert is_db(w[:2],1) and is_db(w,2)
    for n in range(4,args.chain_to+1,2):
        w=extend(w,n-2); print(f'chain through order {n}: valid, length {len(w)}',flush=True)
    for n in [1]+list(range(2,args.chain_to+1,2)): assert is_db(w[:2**n],n)
if __name__=='__main__': main()
