import ProjectiveSignedRemoval115

-- These are the eight closed integer claims used in Sections 2 and 4 of
-- the pinned prose manuscript. They are not the full projective theorem.
namespace OrganizerProjectiveRemovalAudit

example : forall (q eta k f : Int), 1 < q -> f = q * k - eta ->
    0 <= (f + eta) * (f - (q - eta)) :=
  @ProjectiveSignedRemoval115.adjacent_nonnegative

example : forall (C F U : Int), 0 < C -> C < F -> F <= U ->
    U * (F - C) * F <= (U - C) * F * F :=
  @ProjectiveSignedRemoval115.tail_zero

example : forall (q eta C F U : Int), 0 < eta -> q - eta <= C -> 0 <= C ->
    C < F -> F <= U ->
    (U - (q - eta)) * (F - C) * (F + eta) <=
    (U - C) * (F + eta) * (F - (q - eta)) :=
  @ProjectiveSignedRemoval115.tail_adjacent

example : forall (q eta k : Int), 2 <= q -> 0 <= k -> 1 <= eta -> eta < q ->
    (q - 1) * (q * k + eta) - eta * (q - eta) <=
    2 * (q - 1) * ((q - 1) * k + eta - 1) :=
  @ProjectiveSignedRemoval115.adjacent_gap

example : forall (D M V R L A B : Int), 0 <= D -> 0 <= M -> 0 < D + M ->
    A + B * M <= V -> A - L <= B * D -> (D + M) * R <= M * (V - L) ->
    A <= V - R :=
  @ProjectiveSignedRemoval115.moment_aggregate

example : forall (q s D N : Int), 2 <= q -> s <= 2 * D -> 0 <= N ->
    N * (q - 1) * s <= 2 * N * (q - 1) * D :=
  @ProjectiveSignedRemoval115.zero_gap_scaled

example : forall (q eta k N : Int), 2 <= q -> 0 <= k -> 1 <= eta -> eta < q -> 0 <= N ->
    N * (q - 1) * (q * k + eta) - N * eta * (q - eta) <=
    2 * N * (q - 1) * ((q - 1) * k + eta - 1) :=
  @ProjectiveSignedRemoval115.adjacent_gap_scaled

example : forall (q k T b : Int), 2 <= q -> 1 <= k -> k < q -> q <= T ->
    2 <= b -> b < q -> Not (k * ((q - k) * T - 1) = (b - 1) * (q - b)) :=
  @ProjectiveSignedRemoval115.large_rank_exclusion

end OrganizerProjectiveRemovalAudit
