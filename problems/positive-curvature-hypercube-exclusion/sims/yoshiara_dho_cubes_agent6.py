"""Exact finite-field checks of Yoshiara DHO cube closure (standard library)."""
import math
import argparse

FIELDS = [(3,0xb),(4,0x13),(5,0x25),(6,0x43),(7,0x83),
          (8,0x11b),(9,0x211),(10,0x409),(11,0x805),(12,0x1053),
          (13,0x201b),(15,0x8003),(17,0x20009)]

def mul(a,b,poly,n):
    z=0
    while b:
        if b&1: z ^= a
        b >>= 1
        a <<= 1
        if a >> n: a ^= poly
    return z

def log_tables(n,p):
    q=1<<n
    for g in range(2,q):
        ex=[1]
        for _ in range(1,q-1):
            t=mul(ex[-1],g,p,n)
            if t==1 or t==0: break
            ex.append(t)
        if len(set(ex)) == q-1 and mul(ex[-1],g,p,n)==1:
            lg=[None]*q
            for i,x in enumerate(ex): lg[x]=i
            return ex,lg
    raise RuntimeError("no primitive root")

def check(n,p):
    q=1<<n
    ex,lg=log_tables(n,p)
    eligible=[i for i in range(1,n) if math.gcd(n,i)==1]
    stats={}
    pairs=0
    for m in eligible:
        for h in eligible:
            pairs+=1
            r=math.gcd(m-h,n)
            k=(pow(2,h,q-1)-1)*pow(pow(2,m,q-1)-1,-1,q-1)%(q-1)
            if k not in stats:
                f=[0]+[ex[k*lg[x]%(q-1)] for x in range(1,q)]
                assert len(set(f))==q
                inv=[0]*q
                for x,y in enumerate(f): inv[y]=x
                g=[1^inv[1^f[t]] for t in range(q)]
                fixed={b for b in range(2,q) if g[b]==b}
                close={b for b in range(2,q) if f[1^inv[1^f[b]]]==(1^f[1^b])}
                assert close=={b for b in range(2,q) if g[g[b]]==b}
                stats[k]=(fixed,close)
            fixed,close=stats[k]
            subfield={b for b in range(2,q) if ((1<<r)-1)*lg[b]%(q-1)==0}
            assert fixed==subfield
            assert bool(close)==(r>1)
            assert subfield<=close
            # This extra equality is only a finite observation, not assumed in proof.
            assert close==subfield, (n,m,h,close-subfield)
    print("e=%d eligible pairs=%d distinct exponent permutations=%d PASS"
          %(n,pairs,len(stats)),flush=True)
    return pairs,len(stats)

if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument("--max-e",type=int,default=17)
    args=ap.parse_args()
    pairs=perms=0
    for n,p in FIELDS:
        if n<=args.max_e:
            a,b=check(n,p)
            pairs+=a
            perms+=b
    print("Total:",pairs,"parameter pairs,",perms,"distinct permutations")
