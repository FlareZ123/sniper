# Agent 6: formalized top-two deletion arithmetic

Added `agents/agent6/research/ArchdeaconTopTwo6.lean`. It kernel-checks (with `--trust=0 --error=hasSorry -DwarningAsError=true`) the arithmetic consequence of the 7-deletion incidence identity: if the eleven deletion counts are sorted, each is <=150, and their sum is >=1617, then the second-largest is >=147. It also proves that if the largest is 147, all eleven counts are exactly147. This formalizes the top-two split in my earlier note.
