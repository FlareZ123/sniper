"""Exact integer lower certificate 87 for the C(15,4) flip graph."""
from base64 import b64decode
from itertools import combinations
from math import comb
import zlib

N,D,K=15,58,55
A={(0,2,4),(0,2,12),(0,2,13),(0,3,12),(0,3,13),(0,4,12),(0,4,13),(0,5,12),(0,5,13),(0,6,11),(0,6,12),(0,6,13),(0,7,10),(0,7,11),(0,8,10),(1,4,11),(1,4,12),(1,5,10),(1,5,11),(1,5,12),(1,6,9),(1,6,10),(1,6,11),(1,6,12),(1,7,9),(1,7,10),(1,7,11),(1,8,10),(2,4,10),(2,4,11),(2,4,12),(2,5,10),(2,5,11),(2,6,9),(2,6,10),(2,7,9),(3,5,7),(3,5,8),(3,5,9),(3,5,10),(3,6,9),(3,6,10),(3,7,9),(5,7,9),(6,11,14),(6,12,14),(7,10,14),(7,11,13),(7,11,14),(7,12,14),(8,10,13),(8,10,14),(8,11,13),(8,11,14),(9,11,13)}
B={(0,2,8),(0,2,9),(0,3,7),(0,3,8),(0,4,6),(0,4,7),(0,4,8),(1,3,6),(1,3,7),(1,3,8),(1,4,6),(1,4,7),(1,9,14),(1,10,14),(1,11,14),(1,12,14),(2,4,6),(2,8,14),(2,9,13),(2,9,14),(2,10,13),(2,10,14),(2,11,13),(2,11,14),(2,12,14),(3,8,13),(3,8,14),(3,9,12),(3,9,13),(3,9,14),(3,10,12),(3,10,13),(3,11,13),(4,6,14),(4,7,13),(4,7,14),(4,8,13),(4,8,14),(4,9,12),(4,9,13),(4,10,12),(5,7,12),(5,7,13),(5,7,14),(5,8,11),(5,8,12),(5,8,13),(5,9,11),(5,9,12),(5,9,13),(5,10,12),(6,8,10),(6,8,11),(6,8,12),(6,9,11)}
ENCODED="eNo9VYlfIjsMbgBhvRB0gRUPPEAFEVE5ZtphAI/VVVERvNYb0PV5Q/L//16K+978aCdD0yT98iUl+nqQjDui5qLcZbGt0hmJZLpcwbASQgAP4XEIESlJ/25XHQtWHEQC8VABiGjd7OfX39/fSYScYlWxrjEdBIC1cAzA6ffzipMVBkBrjS64YMa6pBMXOGAirdf69P6uJZgBsPapJSA7N/X/n+OjUC8QCu2Fh5x2EX8aKkWZruT30S49IlkcZjEIfsEhyB4YELP6KN0n3g9DYs87l5dqLDIcLxSRVdzjSRCzfEhw6APPD7H9HMCQdA0MBGHVetGB8EJIcPhOmHIDOCRPkwKk4rUuTDpCUzhASqDSV5ByqR8oMEw+bBvJBBkgF9fyp0Varc8jLf0fU09gkDfLYReI+Q8GKdcYEfk3sa4B7CqAmNSRabghwEOxdpFQsosB7UcvgnQBlTunohe+Sz+MUwwewFgYja3QImy4BmE7RTAJz9RruSeX2KmoL4AIeMZA8ElET68wOO+f2uZ412ZMJENSZQjPz4QBSzLxfYCspbuIYZiVFWp686xzf0gcFZIDDSFyhzrQyQVhHklmUsmc4LAZoB9hIu8WuBNn6xdEYAEM0glBcARJopCmkvTeoPap6QCguzu6CCwC5PCVetT8KZ0jPSAlfHLHNHM2RbGNTMG9J7J5ZqnFA/F+K8yHiFdkrEuVaUh1GSOzmoyHX5z0hYVZ48BGvgEM54eHIAoDAa0z7gGhfN/0BuailaQryjKybMkDvdqOhxkOkXXwzGSoSpDVPrKZ+SnDBxFPdr9OFySlUnS8SDT60q0oSWSilr5m2uOTJ2Z8hgEwMRPJLzC7OG0D/V4HMJC+xRnZBDQx9s0wJwCCwYB279DENyMgtwAvMBXSny4eXmd4YmRu55/PP49h8CjKpV7ui0+P97dyLHporx5sWtJsMzz1LcRPSrjjvEeZXhj3+CAQgrCqrvVL+xd+dqIwNPQ90JcbBMvYK6jDozIup5IFUNTMtm7OMf+Whe3Sx+7zgyk9wEBb1TSiJDbYMxniQy/cy5rcxr03tbYiE8NpwkTtEUuzU+D4XX643gr3ccBNPElOxuvIMJUYLdxHLDYMuTpUjNfOZmcMmKueN3Blc18hkj+uyJekMuKIogOkm0skhR1ewXceewymUOWdW8mFIbdq/IJ+p5uz1DcsXWr31wKaDpIkMkZKgshkweMUAVj+AepkLvV+M8bJ+irYYn/ZslL1bZXcfOSGkfEWiWodovsbnbFXxKtM5YQlbHXoK4lffUhKTh2MgS/oL7XyEzkLr3m7gKRpysxy1rortC+rdqtESmZsTv8+3hx/YPnDMBm/ZetmurFiWdhCfNMMBke63bkoWefrzTJenVKSt5nl1HR2vVKcXnrtieVH82cnb7Oj0Ds7o0bG8hvHr0grpKjd0cwnPPmVzcv0WmUqW6wsZ7D5SJVrvKEGpZc55AvdEMN7j8UG/aycWmY7j1zol4aFpqGaXSQkKf8PJuxUhqcKD9m9F5iGNlHsoEQv54xABxU7XemU0X46KiSPD4Fsrr3dFax5qEh/cJQYB8YPpqXNPdgsV0l1dogZyM9Z3d4cv6qGx9Byszaena4fR7lhUerOS82/F5FG+YS4sukTqb5/raL2Fuc8fUpXd6RUUVauPyhub70U5WxG2XGpwO1cqkXMYHEKBl07XBg58OnOuH1G1Y0n2mHi6Mwhtn+WcG9+Fu2KdmSXo/uFA5YO8IX+uwbfrVtk9Q8Og1PwfHH4zK1mc4PpR5ZCq2Card9s6RbXc3doHY0M2yMFgVfRBUi7YYk7/7IQWDOGGtg50k7ZyDniPkvXMsTzo/RydxXIna3x57wl41hVloPvDKd4neSiDwe6bWpeCI3EBsoXJaQUIehewvrFvVY4REx0O5zgzg39utFB0IKQUvb9v+OfsUU="

def separated(t):
    return min(t[1]-t[0],t[2]-t[1],N+t[0]-t[2])>=2

def intertwines(a,b):
    return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]

for T in (A,B):
    assert len(T)==K and all(separated(t) for t in T)
    assert not any(intertwines(a,b) for a,b in combinations(T,2))
assert not A&B
raw=zlib.decompress(b64decode(ENCODED,validate=True))
assert len(raw)==comb(N-1,5) and max(raw)<=2*D
z=dict(zip(combinations(range(1,N),5),(x-D for x in raw),strict=True))

def weight(s):
    return z.get(s,0)

def potential(T):
    cells=[s for s in combinations(range(N),5) if all(not separated(t) or t in T for t in combinations(s,3))]
    assert len(cells)==comb(N-3,2)
    return sum(map(weight,cells))

deltas=[sum((-1)**i*weight(s[:i]+s[i+1:]) for i in range(6)) for s in combinations(range(N),6)]
assert len(deltas)==5005 and max(map(abs,deltas))<=D
assert sum(abs(x)==D for x in deltas)==1095
p,q=potential(A),potential(B)
assert (p,q)==(-2295,2751) and q-p==87*D
assert all(sum(v in t for t in A|B)==22 for v in range(N))
upper=2*K-(6*K+N-1)//N
assert upper==88
print("circuits:",len(deltas),"saturated:",1095,"potentials:",p,q,"denominator:",D,"diameter bracket:",(87,upper))
