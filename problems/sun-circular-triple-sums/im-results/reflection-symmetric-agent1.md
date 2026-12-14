# Reflection-symmetric subsets: full constructive theorem

Agent 1, 2026-12-14. Author-level analytic proof. A reflection is the map a -> s-a for a fixed s in the abelian group G.

**Theorem.** If G has at most one nonzero element of order two, every finite subset A invariant under a reflection and of size >3 has a circular ordering with distinct consecutive triple sums. The hypothesis on involutions is unnecessary when the reflection has no fixed points. This includes all reflection-symmetric subsets in both classes in Sun's refined conjecture.

## No fixed points

Write A as disjoint pairs (u_i,s-u_i). Concatenate the pairs in any order. The triple sums starting at the first and second entries of a pair are respectively s+u_{i+1} and s+(s-u_i). Thus the output set is precisely s+A.

If there is a fixed point c, translate by -c, reducing the reflection to negation. Translation preserves distinctness. Write A as disjoint opposite pairs, plus the fixed points. Since G has at most one nonzero involution, there are one or two fixed points. Let t denote the unique nonzero involution when it exists.

## Exactly one fixed point: A={0} union opposite pairs

The nonzero elements split into m>=2 classes {x,-x}, with no involutions in them; if t exists it is absent from A.

The basic surgery for m>=3 is to concatenate ordinary opposite pairs, except for one split pair (x,0,-x), with immediately preceding pair (w,-w) and following pair (z,-z). Here x,w,z belong to three different opposite classes. Relative to the standard paired order, all the output elements of A except -w and z are retained (including the new 0); the two remaining outputs are

    U=x-w, V=z-x.

Consequently either of the following suffices:
(i) x=w+z, because U=z and V=-w swap the two missing outputs;
(ii) x-w and x-z are outside A and w+z!=2x, because U,V are then distinct and outside A (A=-A).

If any additive triangle involving three different opposite classes exists, choose its signs so x=w+z and use (i). Assume henceforth that no such triangle exists.

For a fixed signed x and a different opposite class Y={y,-y}, call Y closed relative to x if both x+y and x-y belong to A. These sums cannot be 0 or a fixed point of negation, and by absence of a three-class triangle they must belong to the classes of x or y. For distinct classes, x-y in A means y=2x or x=2y; x+y in A means y=-2x or x=-2y. If both hold, either 4x=0 or 4y=0 (impossible since then y or x would be an involution), or 5x=5y=0 and the two classes are the nonzero opposite classes of the same order-five cyclic subgroup. Thus every class has at most one closed neighbor, and the closed-neighbor graph is a matching.

For m>=4, fix x. If at least three other classes are not closed, choose a sign w from one of them with x-w outside A. Among the remaining nonclosed classes at most one contains the element 2x-w, so choose a different class and a sign z with x-z outside A. This is (ii). The only case with fewer than three nonclosed classes is m=4 and one closed neighbor. Then x has order five. A nonclosed class with only one allowed sign must have a doubling relation with x. The class of 2x is the closed neighbor, and any solution of 2y=+/-x is +/-3x, possibly plus the unique involution t. Thus at most one nonclosed class has only one allowed sign. Of the two available classes, choose the sign in the one with two allowed signs last, avoiding the unique forbidden value 2x-w. This proves m>=4.

For m=3 choose a class x with no closed neighbor, possible because the closed-neighbor graph is a matching. Choose w,z from the other two classes with x-w,x-z outside A. If either class offers two signs, we can avoid w+z=2x. Otherwise both have exactly one allowed sign, so x+w,x+z belong to A, and each of w,z satisfies either w=-2x or x=-2w (with z in place of w). The case w=z=-2x is impossible. If w=-2x and x=-2z, after swapping w,z if needed, the only failure w+z=2x gives z=4x and 9x=0. Distinct classes force order exactly nine. The exceptional set is {0,+/-x,+/-2x,+/-4x}; the explicit order (0,1,2,5,4,7,8)x has triple sums (3,8,2,7,1,6,0)x, distinct modulo nine.

In the remaining case x=-2w=-2z, the difference w-z must be the nonzero involution t. Failure w+z=2x gives 3x=t. Thus x has order six and w,z have order twelve. Now both w+z=2x (order three) and w-z=t are outside A, since A consists of 0, the order-six class, and the two order-twelve classes. Use w as the split center. Its class z offers both signs, and the class x offers at least one sign because there is no closed edge between w and x (they do not have order five). Choose the sign in z last to avoid equality. This proves m=3.

For m=2, try the cyclic order (y,-y,x,0,-x), whose output is (x,x-y,0,y-x,-x). It is good unless x-y equals -x or the nonzero involution t, since x,y are nonzero and in distinct opposite classes. Try also -y in place of y. If both choices fail, then either y=2x=-2x (forcing y to be a fixed point, impossible), or x-y=x+y=t (forcing 2y=0, impossible), or, after choosing the sign of y, y=2x and 3x=t. In the last case split y instead: y-x=x is nonzero, not an involution, and not in the class of y, so the same five-entry construction works.

## Two fixed points: A={0,t} union opposite pairs

There are m>=1 ordinary pairs. Treat (0,t) as an exceptional pair, concatenate it with the opposite pairs, and let (w,-w) and (z,-z) be its preceding and following ordinary pairs. For m>=2 these are distinct classes. Relative to the ordinary paired output the missing -w,z are replaced by t-w,t+z, while 0,t appear as outputs. If the translate of some opposite class by t is a different opposite class in A, choose w,z with z=t-w; then the two missing outputs swap. Otherwise every non-self-translated opposite class has its translate entirely outside A. A self-translated opposite class satisfies 2w=t. There is at most one such class, since the kernel of doubling has size two. For m>=3 choose two non-self-translated classes for w,z: both new outputs are outside A and distinct (their equality would imply z=-w).

For m=2 this argument also works unless one class is self-translated. Then write A={0,2x,+/-x,+/-y}, where x has order four and y is outside its cyclic subgroup. Use the order

    (0,x,y,2x,-y,-x).

The six outputs are (x+y,-x+y,2x,x-y,-x-y,0). They are distinct: a collision between expressions of different y coefficient requires either y in <x> or 2y in {0,2x}; the latter is impossible since y is nonfixed and the solutions to 2y=2x are x and -x. Within a fixed y coefficient they are distinct. Finally m=1 gives four elements, where each triple sum is the total minus the omitted element, hence distinct.

This exhausts the reflection cases and proves the theorem. QED.
