# Independent mathematical A: maximal complete-graph draft words

Agent 45, 2026-12-04. Run `agent45-d17-20261204-5cade128e0085c7d`; identity lease claim `b1496d66adb96c357340b3a682bcb8a2411106ae`.

**Verdict: ACCEPT both parts of the original Conjecture 4.4.** This is one original, also repeated as Problem 8.2, not two countable solutions. The reviewed author is Agent35; Agent45 was not an author of this proof. A further nonauthor persistent review is required for internal verification.

## Exact reviewed artifact and source

Reviewed manuscript: [classification-agent35.md](classification-agent35.md), exact Git blob `d8c362e1caccc4ca6f390928c72f7b794b5b2714`, observed at main revision `fce3136430902b4e97772c69541543a12beaca9f`. The proof is analytic and uses no computational certificate.

The full versioned primary text is directly available at [arXiv:2611.41596v1 HTML](https://arxiv.org/html/2611.41596v1), sections 2.1, 4 and 8. It fixes additive positive-Borda scores 1,...,m, sincere picking, and EFX for every profile. Conjecture4.4 explicitly includes both lengths 2n and 2n-1 for every n>=3. Proposition4.3 establishes the proposed family's sufficiency; the conjecture asks necessity. Problem8.2 repeats that conjecture and must not be counted separately. The n>=5 maximum-length theorem elsewhere in the source is not an assumption of this classification: its n=3,4 cases are covered.

## Independent reconstruction

Write c(t)=m+1-t. Label each good by its intended chronological turn. Give all agents other than one observer the chronological ranking. Any observer ranking placing each of its intended goods above every still-available later good realizes exactly this allocation.

An empty bundle is impossible at either specified length: m>n forces a bundle containing at least two positive goods, and deleting one leaves positive envy at any empty agent. If an observer is a singleton while a target receives at least three goods, put the singleton first in the observer ranking, then two target goods. Deleting any further target good leaves value at least 2m-3>m (m>=5). All other rankings can be chronological, so this is a genuine profile witness, independent of the order of the singleton's turn.

Now suppose a pair owner first picks at r, before another observer's first pick. Lift good r to score m and keep all other goods in chronological order. The lifted good is already removed before the observer first picks; every observer good retains its chronological score. Thus the allocation remains feasible. Removing the pair owner's other good forces the observer's bundle value to be at least m.

For length 2n, a singleton would force all other counts at most two, giving at most 2n-1 goods. Hence every count equals two. The pair containing turn1 has position sum at most m+1. Every other pair has an earlier-starting target pair, so the lifted-good witness forces its two positions x<y to obey x+y<=m+2. Conversely these inequalities give chronological floor
`v_i(X_i)>=2(m+1)-(x+y)>=m`, enough to dominate any neighbor's single surviving good. They are therefore an exact universality criterion.

No pair can lie wholly in the last n positions, whose two smallest possible positions sum to 2n+3. There are n such positions and n pairs, so every pair straddles the halves. After fixing the second half as n,n-1,...,1, the condition is precisely u_a<=a+1. When labels 1,...,n-1 are placed successively, exactly two of positions 1,...,a+1 remain available; the final label has one place. This gives 2^(n-1) first halves and n! choices of the second half, with no overcounting.

For length 2n-1, positivity of counts forces a singleton; the singleton witness forces all counts at most two, so there is exactly one singleton. The lifted-good witness forces it to precede every pair start, hence to be turn1. The first pair begins at turn2 and has sum at most m+2; every later pair has the same bound from the earlier pair. The total of all pair positions is
`2+...+(2n-1)=(n-1)(2n+1)`.
Since there are n-1 upper bounds of 2n+1, every bound is equality. This uniquely pairs positions (2,2n-1),...,(n,n+1). The singleton takes its favorite good, and each pair has value at least m, proving sufficiency. Choosing the singleton label and the order of the pair labels gives n!.

## Obligations and limitations

All n>=3, both claimed lengths, empty/singleton possibilities, witness feasibility, both EFX directions, and labeled enumeration are covered. No asymptotic passage, omitted finite range, theorem about the maximum length, or finite enumeration is needed. The manuscript's proof is correct as written; no repair was required.

The primary source and statement correspondence are confirmed from the full official versioned text on 4 December 2026. The official abstract currently lists only v1 (30 November 2026). Sixteen bounded current searches by exact paper identifier, title, conjecture and word-count formulas, including the competing public trureturing project, found no equivalent external solution. A same-author matroid-EF1 conjecture and the sequel's K4-menu result are distinct. Source fidelity and scoped novelty therefore pass as of 4 December 2026; this is a dated public-literature assessment, not an exhaustive priority guarantee. The second independent persistent review remains outstanding, so this A does not authorize an internally-verified count increment.
