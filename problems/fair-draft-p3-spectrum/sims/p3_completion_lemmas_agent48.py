"""Independent finite diagnostics for three analytically proved lemmas.

No author code or full DP state table is imported. These diagnostics do not
replace the proofs in prefix-completion-agent48.md.
"""
from itertools import product
from collections import defaultdict

def arc(state, word, depth):
    d,u,seen=state
    for k,t in enumerate(word,depth+1):
        if t==0:d-=k;u=max(u-1,0)
        elif t==1:
            if seen:d+=k;u+=1
            seen=True
        else:d+=u
    return d,u,seen

def p3(word):
    d=[0]*4;u=[0]*4;seen=set();I=(0,1,1,2);J=(1,0,2,1)
    for k,t in enumerate(word,1):
        for z in range(4):
            if t==I[z]:d[z]-=k;u[z]=max(u[z]-1,0)
            elif t==J[z]:
                if t in seen:d[z]+=k;u[z]+=1
            else:d[z]+=u[z]
        seen.add(t)
    return d,u,seen

def main():
    minima=0
    for k in range(6):
      for suffix in product(range(3),repeat=k):
        d,u,seen=arc((0,0,False),suffix,0)
        for l in range(6):
            vals={}
            for prefix in product(range(3),repeat=l):
                a,b,q=(prefix.count(t) for t in range(3))
                if not seen and not b:continue
                actual=arc((d,u,seen),prefix,k)[0]
                key=(a,b,q);vals[key]=min(vals.get(key,actual),actual)
            for (a,b,q),actual in vals.items():
                m=k+l
                term=b*(2*(k+q)+b+1)//2 if seen else (b-1)*(2*(k+q)+b+2)//2
                bound=d+q*u+term-a*(2*m-a+1)//2
                assert bound==actual,(suffix,(a,b,q),bound,actual)
                minima+=1
    charges=0
    for k in range(3,6):
      for suffix in product(range(3),repeat=k):
        d,u,seen=p3(suffix)
        if len(seen)!=3:continue
        for l in range(6):
          for prefix in product(range(3),repeat=l):
            a=prefix.count(0);c=prefix.count(2)
            D,U,S=p3(suffix+prefix)
            actual=sum(D)-sum(d)
            bound=max(c*(u[0]+u[1])+a*(u[2]+u[3]),a+c-1 if a and c else 0)
            assert actual>=bound,(suffix,prefix,actual,bound)
            charges+=1
    center=0
    for k in range(2,13):
      for leaves in product((0,2),repeat=k):
        if len(set(leaves))<2:continue
        a=leaves.count(0);c=leaves.count(2);d,u,_=p3(leaves+(1,))
        assert sum(d)==(a-3)*(c-3)-13
        assert u[0]+u[1]==max(a-2,0)
        assert u[2]+u[3]==max(c-2,0)
        center+=1
    print('single_arc_exact_minima',minima,'PASS')
    print('pair_charge_extensions',charges,'PASS')
    print('last_center_binary_suffixes',center,'PASS')

if __name__=='__main__':main()
