#!/usr/bin/env python3
"""Ten extra local certificates and exact degree/type identities.
Uses the same vertex labels as the regular and near-regular manuscripts.
"""
from near_regular_certificate24 import mat, extend, local_path
from itertools import combinations

WITNESSES = [
 (37,1,6,0,'013 035 034 014 012'),
 (37,1,6,1,'013 134 345 145 125 012'),
 (37,1,14,0,'013 134 123 125 012'),
 (37,1,14,1,'013 134 145 125 012'),
 (53,1,14,0,'013 134 123 125 012'),
 (53,1,14,1,'013 134 145 125 012'),
 (53,2,14,0,'013 034 134 145 125 012'),
 (53,2,14,1,'013 034 134 145 125 012'),
 (53,3,14,0,'013 134 145 125 012'),
 (53,3,14,1,'013 134 145 125 012'),
]

def check():
    for base,t,u,e,p in WITNESSES:
        local_path(extend(extend(mat(4,base),t),u+(e<<4)),p)
    allowed={33:[0,3,4,5,6,7,12,13,14,15],37:[0,1,4,5,6,7,10,12,13,14,15],39:[0,1,4,5,7,10,13,15],43:[0,3,4,7,10,12,15],53:[0,1,2,3,4,5,6,7,10,12,13,14,15]}
    # Check each signed degree-difference expansion, using the base outdegrees
    # and the individual external contributions, not floating arithmetic.
    identities=[(33,2,3,1,[4,5,6,7],[]),
                (33,1,0,-1,[6,14],[5,13]),
                (37,2,1,3,[4,5,12,13],[10]),
                (37,0,1,2,[1,5,13],[6,10,14]),
                (53,2,3,3,[4,5,6,7],[10]),
                (53,0,1,1,[1,5,13],[2,6,10,14])]
    for b,i,j,k,p,q in identities:
        g=mat(4,b); assert sum(g[i])-sum(g[j])==k
        assert [t for t in allowed[b] if ((t>>i)&1)-((t>>j)&1)==1]==p
        assert [t for t in allowed[b] if ((t>>i)&1)-((t>>j)&1)==-1]==q
    perm=[1,0,3,2]
    for a,b in [(33,63),(37,55),(53,53)]:
        g=mat(4,a)
        assert sum((not g[perm[i]][perm[j]])<<k for k,(i,j) in enumerate(combinations(range(4),2)))==b
    assert sum((1-((2>>perm[i])&1))<<i for i in range(4))==14
    print('PASS ten local paths; six degree identities; three dual base symmetries; type 2 to 14')

if __name__=='__main__':check()
