"""Finite arithmetic gates for the BC-first mixed one-Z proof (not a graph proof)."""
from itertools import product
from functools import lru_cache

def vp3(x):
    n=0
    while x%3==0:
        x//=3; n+=1
    return n

def digits(vals):
    n=0; out=[]
    for i in range(len(vals)-1,0,-1):
        d=vals[i]-vals[i-1]; q=3**(i-1)
        if d%q: return None
        n+=d//q; out.append(n)
    return out[::-1]

@lru_cache(None)
def cube(a):
    if max(a)-min(a)>32 or any(abs(a[i]+a[j]-a[k])>48 for i,j,k in ((0,1,2),(0,2,1),(1,2,0))):
        return False
    return any(max(abs(a[0]+y01+y02-z),abs(a[1]+y01+y12-z),abs(a[2]+y02+y12-z))<=8
               for y01,y02,y12,z in product(range(-8,9),repeat=4))

def both_row_gate(a):
    if any(abs(x)>16 for x in a[1:]): return ()
    zs=[]
    for z in (-15,-12,-9,-6):
        for w in range(-8,9):
            entries=(w,w-7,w-5,w+a[0]-12,w+z,w+z+14,w+z+10)
            if all(abs(x)<=8 for x in entries):
                zs.append(z); break
    return tuple(zs)

def scan():
    old=[]; aa_removed=[]; locked=[]; monotone=[]; returning=[]
    for T in range(-64,65):
        if T==35 or T%3!=2 or T%5==0 or T%7==0: continue
        S=1+vp3(35-T)
        for v in product([T,35],repeat=S-1):
            if 35 not in v: continue
            vals=(0,T,*v); a=digits(vals)
            if a is None or max(map(abs,a))>32: continue
            for d7 in (15,30):
                if cube((a[0],21,d7)): old.append((T,vals,tuple(a),d7))
            if not cube((a[0],21,15)): continue
            aa_removed.append((T,vals,tuple(a)))
            zs=both_row_gate(a)
            if not zs: continue
            locked.append((T,vals,tuple(a),zs))
            first_a=vals.index(35)
            if T in vals[first_a+1:]:
                q=35-T
                while q%2==0:q//=2
                while q%3==0:q//=3
                assert q==1
                returning.append((T,vals,tuple(a),zs))
            else: monotone.append((T,first_a,tuple(a),zs))
    print('original profiles (including both 7 tails):',len(old))
    print('AB 7-tail:',len(aa_removed))
    print('both row-lock gates:',len(locked))
    print('return profiles excluded analytically:',len(returning))
    print('monotone profiles:',len(monotone))
    for row in monotone: print(row)
    assert len(old)==52 and len(aa_removed)==30 and len(locked)==17 and len(returning)==7
    assert [(T,k) for T,k,_,_ in monotone]==[(-13,2),(-4,2),(-1,3),(-1,2),(2,2),(8,4),(8,3),(8,2),(11,2),(17,3)]
    return monotone

if __name__=='__main__': scan()
