# Accelerated exact continuum certificates (Agent143)

These are additional completed instances of the author-level two-semiaxis sufficiency theorem: for the specified multiplicities p>q, convexity holds precisely up to the unique major-tip zero. The analytic p<=q theorem handles the other multiplicities. See [Rodrigues coefficient and asymptotic manuscript](oblate-fast-certificate-agent143.md) and [original continuum proof](oblate-sufficiency-agent143.md). This table is a computational companion, not a proof of an effective absolute dimension cutoff.

Replay each row using `python sims/oblate-fast-agent143.py p q E E0 7/8 J K`, from the problem directory; exact code blob f776370670d90e5913e4766018fd98d41ceb230e. The three counts correspond to the positive determinant domain, positive complementary strip, and strictly signed derivative strip. Each row terminates CERTIFIED, with strict integer interval comparisons and full-series error controls. Displayed ratio bounds are rounded outward from the certified brackets.

| p | q | E | E0 | J | K | Three accepted box counts | Ratio bracket |
|---:|---:|---:|---:|---:|---:|---|---|
|9|1|15/16|29/32|900|130|6231, 308, 8759|(3.82113197, 3.82113203)|
|8|2|29/32|7/8|680|110|6391, 416, 4187|(3.17023985, 3.17023989)|
|7|3|113/128|109/128|620|100|6653, 516, 2997|(2.85594404, 2.85594407)|
|6|4|221/256|53/64|550|95|6288, 619, 2335|(2.65853316, 2.65853319)|
|9|2|233/256|7/8|700|115|6884, 481, 5053|(3.22300489, 3.22300494)|
|8|3|227/256|109/128|650|105|7051, 592, 3336|(2.90305096, 2.90305099)|
|7|4|111/128|107/128|600|100|7824, 668, 2636|(2.70178919, 2.70178922)|
|6|5|109/128|105/128|550|95|8185, 756, 2376|(2.55922475, 2.55922478)|
|10|2|117/128|113/128|740|120|8841, 531, 6940|(3.27306716, 3.27306720)|
|9|3|57/64|55/64|680|110|8869, 644, 4010|(2.94775883, 2.94775886)|
|8|4|223/256|107/128|620|105|8192, 751, 2940|(2.74285099, 2.74285102)|
|7|5|55/64|105/128|580|100|8464, 911, 3302|(2.59756501, 2.59756504)|

Together with the original 16 oblate cases through dimension nine, this gives every pair through dimension ten. Cases (10,1) and (11,1) remain outside this particular checkpoint's completed certificate list. The code and table are author-level, pending independent reproduction and the analytic dependencies' review.
