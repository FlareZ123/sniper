#!/usr/bin/env python3
"""Exact explicit strong packings from the zero-excess bridge construction."""
from base64 import b64decode
from collections import Counter
from itertools import product

# Byte triples: each byte is an alphabet label. No compression or optimizer.
WORDS14 = "AAANAAEHAAYEAAcMAAgLAAkGAAkKAAoFAAoJAAsIAAwDAA0AAA0BAQANAQEKAQYMAQcLAQgAAQgHAQkJAQoIAQsBAQsEAQwFAQwGAQ0CAgELAgINAgMCAgQKAgUEAgYKAgcJAggJAgkFAgoNAgsMAgwDAg0IAwAJAwIFAwMEAwQNAwUMAwYLAwcIAwgIAwkMAwoDAwsKAwwLAw0CBAAKBAEMBAIHBAMNBAQLBAUJBAYFBAcGBAgGBAkIBAoEBAsHBAwCBA0DBQAMBQEJBQIEBQMKBQQIBQUHBQYNBQcFBQgDBQkLBQoCBQsGBQwHBQ0GBgAHBgEMBgQGBgQJBgUDBgUNBgYIBgcFBggEBgkCBgoLBgsABgwBBg0KBwAABwELBwQFBwQMBwUGBwUIBwYBBwcKBwgDBwkEBwoHBwsCBwwNBw0JCAAKCAENCAILCAMICAMJCAQHCAUBCAYACAcECAgCCAkBCAoGCAsDCAwMCA0FCQABCQEGCQIJCQIMCQMLCQQACQUKCQYECQcNCQgFCQkACQoCCQsDCQwICQ0HCgALCgEACgICCgIICgMMCgQECgUACgYGCgcHCggKCgkDCgoBCgsFCgwJCg0NCwAGCwEICwIKCwMFCwMHCwQDCwULCwYJCwcBCwgBCwkCCwoMCwsNCwwACw0EDAAJDAEIDAIBDAMDDAMGDAQBDAUCDAYFDAcEDAgNDAkHDAoADAsLDAwKDA0MDQAIDQEBDQIDDQIGDQMADQQCDQUFDQYHDQcADQgMDQkNDQoKDQsJDQwEDQ0L"
REPS27 = "AAARAAECAAIBAAYWAAcVAAgTAAwUAAwaAA0KAA4SAA8JAA8ZABAHABIMABIXABMFABQGABUPABUYABYOABcIABgEABgNABkQABoLAwMDAwQVAwUKAwYRAwcTAwgZAwkSAwoMAwwPAw0XAw4PAw8VAxALAxENAxIQAxMMAxQYAxUSAxYJAxgWAxkYAxoOBgYGBgcIBggaBgkJBgkTBgoRBgoYBgsQBgsWBgwKBg0OBg4NBg8XBhAZBhMLBhUMBhkSCQoNCQsTCQ0aCQ8SCRUQCRYXCRgZCRkVDAwMDBEPDBIWDBUUDBcZDBgRDw8PDxEQDxMWDxQTDxYaDxoSEhIYEhMUEhoXFRUVFRcWGBgY"
REPS40 = "AAAbAAEkAAInAAMlAAgWAAkSAAodAAscAAwgAA0jAA4ZABYMABYTABcXABcmABgKABgYABkDABkeABoUABoVABsJABwIABwNAB0aAB0fAB4iAB8hACAGACEPACIQACMHACQLACURACYOACcBAQEXAQMjAQgQAQkJAQoYAQsbAQwOAQ0ZAQ4aARYPARYRARcKARgGARgNARkMARkUARohARscARseARwmAR0TAR0gAR4IAR4WAR8VASAHASEfASIdASMkASUSASYlAScLBAQHBAUdBAYaBAgRBAkWBAobBAsaBAwWBA0nBA4cBA8TBBAdBBEQBBIPBBMZBBQjBBUeBBYcBBciBBgSBBkYBBokBBsFBBwgBB0YBB4mBB8bBCAlBCEUBCIZBCQXBCUfBCYVBCceBQUgBQcYBQgZBQkhBQoUBQsnBQwbBQ0dBQ4mBQ8WBRAcBREjBRISBRMVBRQiBRUfBRYeBRckBRgQBRkdBRoZBRsXBRwRBR4aBR8cBSITBSMlBSQYBSUPBSYeBScWCAgPCAkaCAoMCAshCBAQCBEWCBIKCBcbCBgOCBomCBsRCBwiCB0XCB4SCQoZCQsVCQwPCQ0OCQ8jCQ8kCRAmCREYCREcCRIgCRMUCRQSCRUMCRUNCRcWCRgTCRkQCRsfCRwnCR4eCR8aCSAXCSQRCSYiCSclCgoTCgsRCg0PCg8dChAMChAjChEgChILChIUChMnChUbChYmChcZChwcCh8fCiAeCiEWCiMVCiQkCiUiCicaCwseCwwZCxAaCxAhCxEmCxIbCxMdCxMjCxQYCxQcCxYXCxglCxkWCx0PCyAUCyMgCyUTCyYRDw8PDxAgDxEkDxcUDxgZDxkaDxweDx4QEBEVEBIkEBMhEBQnEBcfEBgcEBkTEBslEB4gEB8XECIbECUmEREfERIZERQeERcdERsnER0hESIaEhMWEhYnEhcaEhwXEh0kEiEdEiMjEiUbEicgFhkfFhojFhsdFh0bFiEaFiIlFxgiFx4YFyEjFyMZFyUhGBsaGB0lGB4hGCQbGCciGRkZGRsmGSUkGScbGh0mGh4lGiUcGickHR0e"

def decode(data):
    b = b64decode(data, validate=True)
    assert len(b)%3 == 0
    return list(zip(b[::3], b[1::3], b[2::3]))

def expand(data, permutations):
    W = set()
    for w in decode(data):
        orbit = set()
        for p in permutations:
            t = tuple(p[x] for x in w)
            for k in range(3):
                orbit.add(t[k:]+t[:k])
        assert W.isdisjoint(orbit)
        W.update(orbit)
    return W

def labels40():
    return ([('N+',h,r) for h in range(2) for r in range(2)]
            + [('N-',h,r) for h in range(2) for r in range(2)]
            + [('Z+',h,0) for h in range(7)]
            + [('Z-',h,0) for h in range(7)]
            + [('P',h,r) for h in range(2) for r in range(9)])

def template(x,y,z,offsets):
    tx,h,r = x; ty,k,s = y
    if (tx,ty) in [('N+','P'),('P','N-')] and h==k: return 2
    if (tx,ty)==('Z+','Z-') and (k-h)%z in offsets: return 2
    if (tx,ty) in [('N+','N-'),('N+','Z-'),('Z+','N-')]: return 0
    if (tx,ty)==('N-','N+') and h==k: return 0
    return 1

def get_witnesses():
    W14 = set(decode(WORDS14)); assert len(W14)==len(decode(WORDS14))
    V27 = [(t,h,0) for t in ['N+','N-','Z+','Z-']+['P']*5 for h in range(3)]
    W27 = expand(REPS27, [[(x//3)*3+(x+k)%3 for x in range(27)] for k in range(3)])
    V40 = labels40(); assert len(V40)==40
    lookup = {v:i for i,v in enumerate(V40)}
    perm = [lookup[t,(-h)%7 if t.startswith('Z') else 1-h,r] for t,h,r in V40]
    W40 = expand(REPS40,[list(range(40)),perm])
    return [(14,W14,None,None,None),(27,W27,V27,3,range(3)),(40,W40,V40,7,(1,2,5,6))]

def verify(q,W,V,z,offsets,size):
    assert len(W)==size and all(0<=x<q for w in W for x in w)
    pairs=[(0,1),(1,2),(2,0)]
    C=[Counter((w[i],w[j]) for w in W) for i,j in pairs]
    if V is not None:
        for k,a,b in product(range(3),range(q),range(q)):
            assert C[k][a,b]==template(V[a],V[b],z,offsets), (q,k,a,b)
    sums=Counter(); balls=Counter()
    for a,b,c in product(range(q),repeat=3):
        s=C[0][a,b]+C[1][b,c]+C[2][c,a]
        assert s<=4, (q,a,b,c,s)
        sums[s]+=1
        balls[s-2*int((a,b,c) in W)]+=1
    assert max(balls)<=4
    print('PASS q',q,'words',len(W),'pair counts',dict(sorted(Counter(C[0][a,b] for a,b in product(range(q),repeat=2)).items())),'strong sums',dict(sorted(sums.items())),'balls',dict(sorted(balls.items())))

if __name__=='__main__':
    for (q,W,V,z,offsets),size in zip(get_witnesses(),[198,738,1620]):
        verify(q,W,V,z,offsets,size)
