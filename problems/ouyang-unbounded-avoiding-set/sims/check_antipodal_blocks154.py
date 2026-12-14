#!/usr/bin/env python3
"""Exact analytic exclusion of all five cyclic154 target representatives."""

from fractions import Fraction as F
from pathlib import Path
import json

import check_blocks153 as finite
import check_transport_spectrum149 as core
from check_spectral_window129 import cos_interval, minimum_square_sum

N=154


def moment_upper(card,lower,cert):
    den=cert["denominator"]
    value=36*den*card*card+cert["alpha"]*card*(N-card)
    for h,b in cert["single"]:
        used_lower=max(lower,34) if h==N//2 else lower
        value+=b*(card*card-N*used_lower)
    value+=sum(g for hs,g in cert["triple"])*(3*card*card-N*(3*card-N))
    for points,g in cert["blocks"]:
        p=len(points);t=(p*card)//N
        lower_sum=t*p*card-N*t*(t+1)//2
        value+=g*(p*(p-1)//2*card*card-N*lower_sum)
    return F(value,N*den)


def initial_window(cap):
    rows=[]
    for x in range(1,(N+1)//2+1):
        y=N+1-x
        if y>=N:continue
        prod=x*y*(N-x)*(N-y)
        for m in range(x+1):
            gap=6*x*y-N*m
            if gap>0 and gap*gap>cap*cap*prod:continue
            if any(m+minimum_square_sum(N-a,6*d-m)>=
                   (F(36*d*d,N)+cap*cap*F(d*(N-d),N))
                   for a,d in [(x,y),(y,x)]):continue
            rows.append((x,y,m))
    return rows


def main():
    here=Path(__file__).resolve().parent
    finite.N=core.N=N
    cosine=[finite.ceil_fraction(finite.COS_DEN*cos_interval(r,N)[1])
            for r in range(N)]
    lower_cache={}
    results=[]
    caps=[F(4226,1000),F(4201,1000),F(4222,1000),F(4201,1000),F(4201,1000)]
    for cls,cap in enumerate(caps,1):
        path=here/f"blocks154_class{cls}_certificate.json"
        cert=json.loads(path.read_text())
        assert cert["antipodal_correlation_lower"]==34
        projected=[s%77 for s in cert["labels"]]
        assert len(set(projected))==6
        pdiffs=[(s-t)%77 for s in projected for t in projected if s!=t]
        assert len(pdiffs)==len(set(pdiffs))==30
        squares,weights=finite.expand_and_check(cert,cosine)
        assert all(F(v,finite.COS_DEN)<cap*cap for v in squares)
        initial=initial_window(cap)
        margins=[]
        for x,y,m in initial:
            if x not in lower_cache:
                lower_cache[x]=core.correlation_lower_bounds(x,y)
            la,ld=lower_cache[x]
            for card,other,lower in [(x,y,la),(y,x,ld)]:
                upper=moment_upper(card,lower,cert)
                required=m+minimum_square_sum(N-other,6*card-m)
                # The hypothesis q_B(77)>=34 is impossible on either side.
                assert required>upper,(cls,x,y,m,card)
                margins.append(F(required)-upper)
        assert margins
        results.append({"class":cls,"labels":cert["labels"],
            "spectral_cap":str(cap),"initial_parameter_count":len(initial),
            "conditional_branches_excluded":len(margins),
            "minimum_moment_contradiction_margin":str(min(margins)),
            "certificate_file":path.name,
            "finite_translate_terms":len(cert["blocks"]),
            "conclusion":"Neither side can have seventeen full antipodal fibers"})
    print(json.dumps({"status":"PASS","N":N,"classes":results,
        "general_antipodal_theorem_requires_full_fibers":17,
        "conclusion":"No positive-surplus matching for any of the five targets"},indent=2))


if __name__=="__main__":main()
