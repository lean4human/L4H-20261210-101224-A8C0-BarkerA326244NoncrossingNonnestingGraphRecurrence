# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s OEIS A326244 conjecture on noncrossing and nonnesting graphs

## Original statement

    For $n\in\mathbb{N}$, let $a(n)$ be the number of labeled simple graphs on the ordered vertex set $\{1,\ldots,n\}$ with no pair of crossing edges and no pair of nesting edges. For edges $\{i,j\}$ and $\{k,\ell\}$ with $i<j$ and $k<\ell$, they cross if $i<k<j<\ell$ or $k<i<\ell<j$, and they nest if $i<k<\ell<j$ or $k<i<j<\ell$.
    
    Prove that for every $n>2$,
    $$a(n)=6a(n-1)-8a(n-2)+4a(n-3).$$

## Source or original work

    The On-Line Encyclopedia of Integer Sequences, A326244 (bibkey barker2019a326244). Gus Wiseman submitted the entry on June 20, 2019. The recurrence is the second formula in Colin Barker’s June 28, 2019 contribution under FORMULA.

## Definitions and assumptions

    The vertex labels are fixed. Isolated vertices are allowed, and edges sharing a vertex satisfy neither forbidden order. At $n=0$, the label set is empty. The recurrence is an equality in $\mathbb{Z}$.
