#!/usr/bin/env python3
"""All-height exact gap-box enumeration using PARI/GP, with unconditional thueinit.
Fails closed on incomplete enumeration, warnings/errors, or regression mismatch.
This is not a uniform bound when the gap box grows without bound.
"""
import argparse
import subprocess
from math import gcd
from quartic_gap125 import data, verify, bounded

GP = r"""
runpair(r,s)={
  my(k=gcd(r,s),R=r/k,S=s/k,A=R*(r^2-5),B=S*(s^2-5));
  my(C=R*B^3-S*A^3,F=factor(C),D,tnf,K,sol,u,v,L,d,m,n,x1,y1,z1,w1,hit=0);
  if(C<=0,error("nonpositive resultant"));
  for(i=1,matsize(F)[1],if(!isprime(F[i,1]),error("uncertified factor")));
  D=divisors(C);
  if(#D!=prod(i=1,matsize(F)[1],F[i,2]+1),error("divisor count"));
  tnf=thueinit(R*x^3-S,1);
  for(i=1,#D,
    K=D[i]; sol=thue(tnf,K);
    for(j=1,#sol,
      u=sol[j][1];v=sol[j][2];
      if(R*u^3-S*v^3!=K,error("invalid Thue solution"));
      if(u*v>0 && gcd(u,v)==1,
        if(u<0,u=-u;v=-v);
        L=B*v-A*u;
        my(K0=R*u^3-S*v^3);
        if(L%K0==0 && L/K0>0,
          if(issquare(L/K0,&d),
            m=d*u;n=d*v;
            x1=m+r;z1=m-r;w1=n+s;y1=n-s;
            if(x1>z1 && z1>=w1 && w1>y1 && y1>=5 &&
              x1%2 && y1%2 && z1%2 && w1%2,
              if(x1^4-10*x1^2+y1^4-10*y1^2!=z1^4-10*z1^2+w1^4-10*w1^2,
                error("invalid collision"));
              print("HIT ",x1," ",y1," ",z1," ",w1);hit++;
            )
          )
        )
      )
    )
  );
  print("PAIR ",r," ",s," ",C," ",#D," ",hit);
};
"""


def all_height(T, timeout):
    if T < 2:
        raise ValueError("gap cutoff must be >= 2")
    script = GP + f"\nfor(r=1,{T-1},for(s=r+1,{T},runpair(r,s)));\nprint(\"COMPLETE\");\nquit;\n"
    p = subprocess.run(["gp", "-q", "-f", "-s", "256000000"],
                       input=script, text=True, capture_output=True, timeout=timeout)
    if p.returncode or p.stderr.strip():
        raise RuntimeError(f"GP failure: {p.returncode}\n{p.stderr}\n{p.stdout[-2000:]}")
    pairs = {}
    hits = set()
    observed = {}
    complete = False
    for line in p.stdout.splitlines():
        if not line.strip():
            continue
        row = line.split()
        if row[0] == "HIT":
            c = tuple(map(int, row[1:]))
            r, s, K, C = verify(*c)
            assert 1 <= r < s <= T and c not in hits
            hits.add(c)
            observed[r, s] = observed.get((r,s), 0)+1
        elif row[0] == "PAIR":
            r,s,C,n,h = map(int,row[1:])
            assert (r,s) not in pairs and C == data(r,s)[-1] and n>0
            pairs[r,s] = n,h
        elif row == ["COMPLETE"]:
            assert not complete
            complete = True
        else:
            raise RuntimeError(f"unexpected GP output: {line}")
    assert complete and set(pairs)=={(r,s) for r in range(1,T) for s in range(r+1,T+1)}
    assert all(h==observed.get(key,0) for key,(n,h) in pairs.items())
    print(f"ALL-HEIGHT COMPLETE: gap pairs={len(pairs)} Thue calls={sum(n for n,h in pairs.values())} collisions={len(hits)}")
    return sorted(hits)


if __name__ == "__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--gap",type=int,default=12)
    p.add_argument("--height",type=int,default=100001,help="independent finite replay cutoff")
    p.add_argument("--timeout",type=int,default=900)
    a=p.parse_args()
    hits=all_height(a.gap,a.timeout)
    count,expected=bounded(a.height,a.gap)
    actual=[c for c in hits if c[0]<=a.height]
    assert actual==expected, (actual,expected)
    print("bounded replay PASS:",count,"chords",len(expected),"collisions")
    for c in hits:
        print(c,"half-gaps",verify(*c)[:2])
    by_level={}
    for x,y,z,w in hits:
        D=(x**4-10*x*x+y**4-10*y*y+18)//384
        by_level.setdefault(D,set()).update([(x,y),(z,w)])
    triples={D:sorted(v) for D,v in by_level.items() if len(v)>=3}
    print("levels with >=3 represented pairs witnessed by this gap box:",triples)
