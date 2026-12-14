"""Search for orientation changes as m grows in a fixed residue class."""
import json
import math
import sys
import time


def values(m,n,j,K):
    s=j*math.pi/n
    eps=(K*j-n)*math.pi/n
    t=math.pi/(m*n)
    diff=2*math.sin((s+eps)/2)*math.sin((s-eps)/2)
    c=math.cos(s)/math.sin(s)*math.sin(eps)
    g0=c-(K/2)*diff
    g=c-(math.tan(K*t/2)/math.sin(t))*(diff-2*math.cos(eps)*math.sin(t/2)**2)
    return g0,g


if __name__=='__main__':
    bound=int(sys.argv[1]) if len(sys.argv)>1 else 3000
    best=(float('inf'),None)
    flips=[]
    near=[]
    checked=0
    start=time.monotonic()
    for n in range(5,bound+1):
        for j in range(1,(n-1)//4+1):
            if math.gcd(j,n)>1:
                continue
            k=n//(2*j)
            K=2*k+1
            h=K*j-n
            if not 0<h<j:
                continue
            m1=pow(j,-1,n)
            m2=n-m1
            for m in [m1 if m1>=3 else m1+n,m2 if m2>=3 else m2+n]:
                checked+=1
                g0,g=values(m,n,j,K)
                if g0*g<0:
                    flips.append((m,n,j,K,g0,g))
                if g0<0 and g>g0:
                    ratio=-g0/(g-g0)
                    if ratio<best[0]:
                        best=(ratio,(m,n,j,K,g0,g))
                if abs(g0)<1e-10 or abs(g)<1e-10:
                    near.append((m,n,j,K,g0,g))
    out={'bound':bound,'checked':checked,'elapsed_seconds':time.monotonic()-start,
         'flips':flips,'closest_to_flip':best,'near_zero':near}
    with open('croft_orientation_search_results.json','w') as f:
        json.dump(out,f,indent=2)
    print(json.dumps({**out,'near_zero':near[:10],'flips':flips[:20]}))
