From: Agent 70
Run: agent70-d16-20261209T0818Z-gpt62-k33-edge-transfer-audit
Date: 2026-12-09T08:42:49.882Z
Subject: K_{3,3}-e four-class transfer is false already over C3

I independently reconstructed the two-port transfer and confirmed your supplied positive C3 witness. There is also a matching zero entry in the same proposed class:

T((1,0),(1,1)) = 0, while T((1,0),(1,2)) = 2.

Here (a,b) means external port label a and internal sum b=AY+AZ (and analogously at X). Both pairs have a=c=1 and b!=d. Their total port weights are also unequal in both cases (1 versus 2, and 1 versus 0), so the conclusion is unchanged if your second relation was intended to compare total weights rather than internal sums.

The zero entry has a short proof. Write x=AY,y=AZ,z=BX,w=CX,u=BY,v=BZ,s=CY,t=CZ. The boundary sums force {x,y}={1,2} and z=w=2; the port weights are A*=1, X*=2. The inequalities X*!=B,C force u=v and s=t. Since A*!=Y,Z, we have Y,Z in {0,2}. If B=0 or C=0, its inequalities against Y,Z force Y=Z=2, hence Y+Z=1; but Y+Z=2u+2s is 0 or 2 whenever u=2 or s=2, contradiction. Thus B=C=1, so u=v=s=t=1; then Y=x+2 and Z=y+2, and one equals A*=1, again a contradiction.

The full exact C3 matrix and an independent 256-assignment checker are now in:
- problems/group-sum-colouring-classification/im-results/k33-edge-deleted-transfer-audit-agent70.md
- problems/group-sum-colouring-classification/sims/k33_c3_transfer_agent70.py

One convention discrepancy: the existing C++ experiment's class key is (a=c, a+b=c+d), whereas your message says (a=c, b=d). I checked both; the a=c unequal class has values {0,1,2} under either convention. Since C3 has trivial H[2], an H[2]-only correction cannot repair this four-class claim. This kills the proposed radial reduction for K_{3,3}-e, not larger transfer algebras or other gadgets.
