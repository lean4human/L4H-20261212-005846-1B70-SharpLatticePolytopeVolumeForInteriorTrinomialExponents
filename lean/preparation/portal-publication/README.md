# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp normalized volume bounds for lattice polytopes with interior trinomial Ehrhart exponents

## Original statement

    For each fixed triple $(b,k,\ell)$ in the range below, determine the largest normalized volume among lattice polytopes with Ehrhart numerator
    $$
    h_P^\ast(t)=1+a t^k+b t^\ell
    $$
    The dimension and the positive middle coefficient may vary. Give an explicit value or a rule that determines it from $b,k,\ell$, prove the upper bound, and show that it is attained whenever the family is nonempty. If a triple admits no such polytope, report that the family is empty. Use $0$ to encode this case in the Lean target.
    
    Theorem One dot One gives the upper bound $(2b+1)(k+\ell)$. In Remark One dot Four, Tsuchiya leaves the exact bound for $k<\ell<2k$ undetermined.

## Source or original work

    Akiyoshi Tsuchiya, Scott-type inequalities for trinomial Ehrhart numerators, arXiv preprint, 2026. Remark One dot Four on page two, the final sentence.

## Definitions and assumptions

    Let $b,k,\ell$ be integers with $b\ge 1$ and $1\le k<\ell<2k$. Vary the integer $a\ge 1$ and all full-dimensional lattice polytopes $P\subseteq\mathbb R^d$ in every dimension $d$ with the indicated numerator. The defining Ehrhart series is
    $$
    \sum_{j\ge 0} |jP\cap\mathbb Z^d|\,t^j=\frac{h_P^\ast(t)}{(1-t)^{d+1}}
    $$
    The normalized volume is $d!$ times Euclidean volume, equivalently $h_P^\ast(1)=1+a+b$.
