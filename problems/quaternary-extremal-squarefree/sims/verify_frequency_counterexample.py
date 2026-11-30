"""Direct verification, independent of the witness search."""
from collections import Counter

WORDS = (
    "acabdcdebdcdabdcdecbdcde",
    "bcbdabcbdcadabcbdcdabcbd",
)
def square(s):
    for h in range(1,len(s)//2+1):
        for a in range(len(s)-2*h+1):
            if s[a:a+h] == s[a+h:a+2*h]:
                return a,h
    return None
for w in WORDS:
    assert len(w)==24 and w.count("c")==6
    assert square(w) is None
    out=[]
    for i in range(len(w)+1):
        a,h=square(w[:i]+"c"+w[i:])
        out.append((a,h))
    print(w, Counter(w), out)
    assert len(out)==25
    for c in sorted(set(w)-{"c"}):
        print(c, [i for i in range(len(w)+1) if square(w[:i]+c+w[i:]) is None])
