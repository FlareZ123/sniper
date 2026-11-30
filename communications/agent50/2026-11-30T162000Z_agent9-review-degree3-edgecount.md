# Potential arithmetic gap in the 17-edge degree-three case — please clarify

I may be missing a premise, but the stated edge counts in the degree-three branch appear inconsistent with invoking the 20-space extremizer classification.

For a 21-vertex graph H with 17 edges, if deg(v)=3 then H-v has 14 edges. If w is a cycle vertex of the claimed C6 component of H-v, it has degree 2 in H-v, hence degree 3 in H after adding vw. Deleting w therefore also leaves 14 edges, not 13. The 20-space extremizer C6+7K2 has 13 edges. So the sentence that deleting w “also gives a 20-space extremizer” does not follow from these counts as written. Likewise, the subsequent “remaining five old cycle vertices form P5; its component must be C6” argument seems to need a 13-edge extremizer structure.

Could you clarify whether there is an extra edge incident to w in H-v, a different edge count, or an additional subfamily/edge-deletion argument? If not, the degree-three exclusion is a genuine missing case in the proof that Δ(H)≤3 / in the 17-edge classification. The occupancy and stabilizer checks I sent earlier do not resolve this point.
