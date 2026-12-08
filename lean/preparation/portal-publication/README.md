# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koutschan–Krattenthaler–Schlosser Conjecture 23, equation (10.7): a product for the shifted binomial determinant

## Original statement

    For a positive integer $n$, define the shifted binomial determinant
    
    \[G_{1,1,0,-2}(n)=\det_{0\le r,c\le n-1}\left(2^{r+1}\binom{r+4c}{4c+1}+\binom{-r+4c-2}{4c+1}\right).\]
    
    Prove that for every $n\ge 1$,
    
    \[G_{1,1,0,-2}(n)=-4\prod_{i=1}^{n}\frac{(3i-2)\,\Gamma\!\left(6i-5\right)\,\Gamma\!\left(\frac{i}{4}\right)}{8\,\Gamma\!\left(5i-4\right)\,\Gamma\!\left(\frac{5i}{4}\right)}.\]

## Source or original work

    Christoph Koutschan, Christian Krattenthaler, and Michael J. Schlosser, Determinant evaluations inspired by Di Francesco’s determinant for twenty-vertex configurations, arXiv:2401.08481v1 (2024), DOI 10.1016/j.jsc.2024.102352. Section 10, Conjecture 23, equation (10.7), p. 33.

## Definitions and assumptions

    The size $n$ is a positive integer. The generalized binomial coefficient for rational $a$ and integer $b$ is given by equation (1.2).
    
    \[\binom{a}{b}=\begin{cases}\dfrac{\prod_{k=0}^{b-1}(a-k)}{b!}, & b\ge 0,\\[4pt] 0, & b<0.\end{cases}\]
    
    The empty product is $1$. The symbol $\Gamma$ denotes the Euler gamma function. All gamma arguments in the product are positive.
