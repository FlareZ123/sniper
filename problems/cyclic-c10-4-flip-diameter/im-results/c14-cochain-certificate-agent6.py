"""Exact integer cochain certificate: dist(A,B) >= 69 in C(14,4)."""
from base64 import b64decode
from itertools import combinations
from math import comb

N,D,K=14,31,45
A={(0,2,4),(0,2,5),(0,5,12),(0,6,11),(0,6,12),(0,7,10),(0,7,11),(0,8,10),(1,5,11),(1,5,12),(1,5,13),(1,6,11),(1,6,12),(1,7,9),(1,7,10),(1,7,11),(1,8,10),(2,4,11),(2,4,12),(2,4,13),(2,5,11),(2,5,12),(2,5,13),(2,6,9),(2,6,10),(2,6,11),(2,7,9),(2,7,10),(2,7,11),(3,5,7),(3,5,8),(3,5,9),(3,5,10),(3,5,11),(3,6,8),(3,6,9),(3,6,10),(3,6,11),(3,7,9),(6,11,13),(7,10,12),(7,10,13),(7,11,13),(8,10,12),(8,10,13)}
B={(0,2,9),(0,3,7),(0,3,8),(0,3,9),(0,4,6),(0,4,7),(0,4,8),(0,4,9),(1,3,6),(1,3,7),(1,3,8),(1,3,9),(1,4,6),(1,4,7),(1,9,13),(1,10,12),(1,10,13),(1,11,13),(2,4,6),(2,9,12),(2,9,13),(2,10,12),(2,10,13),(3,9,12),(3,9,13),(3,10,12),(4,6,13),(4,7,13),(4,8,11),(4,8,12),(4,8,13),(4,9,11),(4,9,12),(4,9,13),(4,10,12),(5,7,12),(5,7,13),(5,8,10),(5,8,11),(5,8,12),(5,8,13),(5,9,11),(6,8,10),(6,8,11),(6,8,12)}
ENCODED="Pj4+PT4+PT0+HyQjPiwjHz09Nj4+JCIpPT4lBgYePgEBAR4AAQEADAUfHDg9Pj49PT49PT4+ODw+Hx8fIB8NAQEAHwEBAQEfAwIAFAQABB8gHhQZFQEAAAEEAQMCAAEBAwIBHggRACIBAAEAACAdAQABAAMBAQEBBQIBAB8DAAEHIBcBCRoKAQERAAABCSAnIgEdIAEWDh8mKTAhHz4fPT09Pj09PT4yHiQ4MiA+IB0fGRsVAAAAAQEAAB8cDAE+IA0BHgMABwECHRoZAwEBEgAAAQUJHQAWCQESIwcBAhcBAQEBAQAAAAEFCQAPDQEBHAEBChABAQEBEAAAAQEACAEBAAEBAB0ZDQABAQARHR8aFAE9Oj4ZIx84PTg9AAEBAAEAABMIAQUQHwsIEhIeBSAnICwTHx0BAAEBAAABABwGAQEBCAEBAgwBAAAAHx8ABAcAAAEHAAAFAB8fIAAcHwAJCB8kJBIBFz4tODE1Pjc+HQsEAAAAHgEKAQECAQEBEgAAAB8+HwAPIA0AAwMBAAIfID4+AB4WEgEBMSYrPQEJPhkyOTk+Pj4fAAcgHQABBxAAGh8+Ph8AHgECFwwhOykOESE+MSgXPj4fPgAeIB89Oj40IAo9OD4YGAw5PiQ+PT0+BhcfIj09PTs9PT0+PSQBAAEBAQAeAQAAAQEAAAABBgEBABAbDQE+PSkAMAEAAQEAGBsBAQENHR8BAQkGBgQBBQEBICAJABcBAQEBAQUBBAEHHBUBAQEPAQEBAAEBFhUeEAcBEgEVARsLAQ0GARsQGjMFAQEKBwEBAQYzPT4oPT49PT0nAQgHCgEBABsFAQUBACENCQoBAwQBAAcBAAEBAAEFAQECAB8BAQEBAQEBAAECAAMcHwoBAQEBEQQBAAEFBRQkMCMCAQABAQECGxcJNz4xOzQrPT0bCAkLAQEeFgUBARcBAQ8YCgcgIDg9AQEGAQUBBAEFAQE2ITk9FgEBARABEyAaLBQWPRAZKz0iISENAQEYMwEBAS0BHTY9PT0jAQEHIAEJHgUUMCckKQETPSYkOjUSDy49LD0XGRI7KCkKDgQ6PSAcDiM+KD06MT09LD09PR4eAQwlJh4SAQAJBgYBAQABAQEBAQEBAAEBGiAhHwADAAcBAQABCAEBHx0JABABBQ4cLwAAAQEAMwEEAQMBBB0mNAABAQABAR8uNzsGLz49PT49MSATAQEBAQEfAQEBAR0BAQESAQcIHx49AAEBEh8eAQEEAQIeHx09BxsXIBkBHywPOhUQIgEBFjYVAxoAAQEvNB0GEDAXIDY9PT0kLh4qNgQiKxknHQobFgEFNBEBMCc7PT49MD46LygBBQkUEgk9OhkSLj0+CCMgFiQeAT0xHgIVFQEBAQ4+BwEBET0BCys9GRw+PT0+FhsaLz4NIyQpEgo9MR4tJjk1PjggOT0YPS8BBwIBFzgLBCUcEgc1PhQfFjIgKz49Pj49PBw+PR8mLiM5KREGGgIeMyUnPj4bIj4wNj49PT09JB8PGSA9PjEgKC0+GD09JisbATMGDg4PICAgPTMeJS4nMzohPT4+PTMnHz0pDj0rLSggDjYVOjYyPj4+IBcgKCo+Oz09KDI9PTAxPT4mID09PjgxOyQYHB8MBgEBGj4xHy89PT49PTkrPS49PR49PiAAPT0+LT0XICEHARMFEAEAPT0+ICAfAQAAGwEBAQEAAQEABgUe"

def separated(t):
    return min(t[1]-t[0],t[2]-t[1],N+t[0]-t[2])>=2

def intertwines(a,b):
    return a[0]<b[0]<a[1]<b[1]<a[2]<b[2] or b[0]<a[0]<b[1]<a[1]<b[2]<a[2]

for T in (A,B):
    assert len(T)==K and all(separated(t) for t in T)
    assert not any(intertwines(a,b) for a,b in combinations(T,2))
assert not A&B
raw=b64decode(ENCODED,validate=True)
assert len(raw)==comb(N-1,5) and max(raw)<=2*D
z=dict(zip(combinations(range(1,N),5),(x-D for x in raw),strict=True))

def weight(s):
    return z.get(s,0)

def potential(T):
    cells=[s for s in combinations(range(N),5) if all(not separated(t) or t in T for t in combinations(s,3))]
    assert len(cells)==comb(N-3,2)
    return sum(map(weight,cells))

deltas=[sum((-1)**i*weight(s[:i]+s[i+1:]) for i in range(6)) for s in combinations(range(N),6)]
assert len(deltas)==3003 and max(map(abs,deltas))<=D
assert sum(abs(x)==D for x in deltas)==703
p,q=potential(A),potential(B)
assert (p,q)==(-1096,1043) and q-p==69*D
assert max(sum(v in t for t in A|B) for v in range(N))==20
upper=2*K-(6*K+N-1)//N
assert upper==70
print("circuits:",len(deltas),"saturated:",703,"potentials:",p,q,"denominator:",D,"diameter bracket:",(69,upper))
