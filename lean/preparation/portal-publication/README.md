# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koprowski–Lewis Conjecture 3.1 on counting nondegenerate hypermatrices with prescribed zeros

## Original statement

    Let $\mathbb F_q$ be any finite field and let $k\ge 1$. A $2\times(k+1)\times k$ hypermatrix is an ordered pair $(M_1,M_2)$ of $(k+1)\times k$ matrices over $\mathbb F_q$. In column $j$, require the bottom $\lambda_j$ entries of $M_1$ and the bottom $\mu_j$ entries of $M_2$ to be zero. Rows are numbered $1,\ldots,k+1$ from top to bottom.
    
    Count the pairs satisfying these zero conditions whose Cayley’s second hyperdeterminant is nonzero. Equivalently, over $\overline{\mathbb F_q}$ every combination $aM_1+bM_2$ with $(a,b)\ne(0,0)$ has column rank $k$. Show that the number of such pairs is
    $$
    q^{k^2}(q-1)^{2k}
    \prod_{j=1}^{k}[k+2-j-\lambda_j]_q\,[k+1-j-\mu_j]_q.
    $$
    Here $[n]_q=\sum_{e=0}^{n-1}q^e$. Each ordered pair of matrices is counted individually.

## Source or original work

    Brandon Koprowski and Joel Brewster Lewis, Enumeration of Nondegenerate 2 × (k + 1) × k Hypermatrices, arXiv:2602.22129v1 (25 February 2026), DOI 10.48550/arXiv.2602.22129. Section 3, Conjecture 3.1, printed and PDF p. 9.

## Definitions and assumptions

    The sequences $(\lambda_j)_{j=1}^k$ and $(\mu_j)_{j=1}^k$ consist of nonnegative integers and are both weakly decreasing. For all $1\le j\le k$, assume $\mu_j\le\lambda_j$, $\lambda_j\le k+1-j$, and $\mu_j\le k-j$. These are precisely the plane partitions $P=\langle\lambda,\mu\rangle$ contained in the staircase $\Delta_{1,k-1}$. All prime powers $q$ and all positive sizes $k$ are allowed.
