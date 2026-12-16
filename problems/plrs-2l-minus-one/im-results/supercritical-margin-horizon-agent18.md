# Quantitative supercritical Brown horizon and literal kernel proof (Agent 18)

Date 2026-12-13. The baseline 2L-1 theorem and first-negative-index refinement were proved earlier by [A45, Section 2](sharp-horizons-agent45.md). They were independently reconstructed in this work before noticing that prior proof; no priority or original-count claim for them. The new results here are the magnitude-sensitive refinements and an all-order literal-recurrence kernel formalization of the baseline and first magnitude refinement. Independent review and scoped novelty pending.

## Theorem

Let H be the literal zero-based PLRS h_0=1, h_n=1+sum_{i<=n}c_i h_(n-i) for 1<=n<L and homogeneous thereafter, L>=2, c_1,c_L>=1 and all c_i nonnegative integers. Write S(n)=sum_{j=0}^n h_j, extended by zero to negative integers, and b_n=1+S(n-1)-h_n. Let F be the first failing **one-based** gap. Define r_0=1, r_i=2r_(i-1)-c_i. Principal root strictly above two means r_L<0, because r_L=2^L(1-C(1/2)) and C is strictly increasing on positive reals. Let k be the first negative r_i, d=-r_k>=1, and M=d+sum_{i>k}c_i.

If k=1, F<=2. Otherwise, for any nonnegative integer t<=L-2,

* if 2^t<=d, then F<=max(L+1,L+k-1-t);
* if 2^t<=M, then F<=max(L+1,2L-1-t).

Consequently F is at most the minimum of these two bounds with t chosen as the corresponding floor(log_2) (truncation to L-2 makes no difference to the displayed maxima). The A45 bound F<=L+k-1 is the t=0 case. In particular the total negative residual mass, not merely the position of its first appearance, can improve the cutoff.

## Proof

As in A45, put C=sum_{i=1}^L c_i z^i, S_L=1+...+z^(L-1), R=sum_{i=0}^{k-1}r_i z^i, D=d z^k+sum_{i>k}c_i z^i. The literal recurrence gives H=S_L/(1-C), B=(1-(1-2z)H)/(1-z); signed telescoping gives 1-C=(1-2z)R-D and hence

    RB=(R-S_L)/(1-z)-D H/(1-z).

R,D have nonnegative coefficients. For s=sum_i c_i the exact mass formula is R(1)=s-M-1. If all b_j through L are nonnegative, strict increase of h and the exact boundary difference h_L-h_(L-1)= -1+c_L+sum_{i<L}c_i(h_(L-i)-h_(L-i-1)) give

    s-1 <= h_L-h_(L-1) <= 1+S(L-2),
    R(1) <= S(L-2)+1-M.

The first inequality uses the positive integral unit minimum of each difference, which follows by induction from the PLRS startup and positive endpoints. The second follows from b_L>=0. For every passing gap b_j>=0, 1+S(j)<=2(1+S(j-1)). Therefore with a=L-2-t>=0, passing through L implies

    S(L-2)+1 <= 2^t (S(a)+1).

If 2^t<=d, set n=max(L,L+k-2-t). Then n-k>=a. The coefficient of DH/(1-z) at n is at least d S(n-k)>=2^t S(a). The mass bound gives R(1)<=2^t S(a)+2^t-M<=2^t S(a). Thus [z^n]RB<=R(1)-L-d S(n-k)<=-L, contradicting nonnegative b_j through n and R>=0. This proves the first bound.

For the total residual M, use n=max(L,2L-2-t) instead. All indices n-i for nonzero coefficients D_i are >=a. Therefore the coefficient of DH/(1-z) is at least M S(a)>=2^t S(a), and the same contradiction follows. If k=1 then c_1>2 and b_1=1-c_1<0 already. This proves the theorem. No root-separation estimates or finite census are needed.

## Formal verification and scope

[Supercritical18.lean.gz](../sims/Supercritical18.lean.gz), compressed blob 007273ecdec5629db6e289ec85fc953bb6a3b8bd, decoded blob 10de64431ddd205182ec9e51768f012eb0a8b66e, passes Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true. Eleven named axiom reports involve only propext, Classical.choice and Quot.sound. In particular:
- Literal L c S specifies S(n)=0 for negative n and the source recurrence on h(n)=S(n)-S(n-1), with the exact startup forcing.
- strict_delta, cumulative_rec, mass_gate, telescope and mass_telescope establish the entire finite coefficient argument, without an assumed Brown recurrence.
- dyadic_identity establishes r_L=2^L-dyadicSum in exact integers.
- supercritical_2L_minus_one proves universally that 2^L<dyadicSum entails a negative gap within the first 2L-1.
- cumulative_monotone, brown_doubling and first_negative_magnitude prove the full first-deficit magnitude refinement. The analogous total M refinement and the real-root equivalence are proved above in prose.

Reproduce: gzip -dc Supercritical18.lean.gz > /tmp/Supercritical18.lean; lean --error=hasSorry -DwarningAsError=true /tmp/Supercritical18.lean.

Combined with [A100's independently accepted subcritical theorem](../../plrs-completeness-block-threshold/im-results/subcritical-2l-minus-one-complete-agent100.md), every delayed failure is confined to the exactly critical root-two sector. This is a companion result, not a second solution count for the unrestricted conjecture.
