# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Melds of losing thick hooks in CRIM (Conjecture 7)

## Original statement

    Let $n\ge 0$ and let $(H_1,\ldots,H_n)$ be an ordered list of thick hooks. Suppose that each $H_i$ is a losing position in normal-play CRIM. Prove or refute that $H_1\diamond\cdots\diamond H_n$ is also losing.

## Source or original work

    Ina Bašić, Eric Gottlieb, and Matjaž Krnc. CRIM: A Natural Game on Integer Partitions. arXiv preprint 2606.16828, version 1, 2026. Section 5.1, Understanding operations on partitions, Conjecture 7, page 19 (printed and PDF).

## Definitions and assumptions

    An integer partition is a finite weakly decreasing list of positive integers, including the empty list $[]$. A thick hook is the partition $[c^a,b^{r-a}]$ for integers $r>a\ge 2$ and $c>b\ge 2$, where an exponent denotes the number of copies of a part. The parameters may vary with the factor.
    
    A CRIM move deletes one row from the Young diagram, or deletes one column and closes the gap. In the list of parts, a move at column $j$ decreases every part at least $j$ by one and discards parts that become zero. The player with no legal move loses, and a position is losing if the player to move has no winning strategy.
    
    For nonempty partitions $\mu=[\mu_1,\ldots,\mu_k]$ and $\lambda=[\lambda_1,\ldots,\lambda_m]$, their ordered meld is
    $$\mu\diamond\lambda=[\mu_1+\lambda_1,\ldots,\mu_1+\lambda_m,\mu_1,\ldots,\mu_k].$$
    Meld is associative and $[]$ is its two-sided identity. The empty meld is $[]$.
