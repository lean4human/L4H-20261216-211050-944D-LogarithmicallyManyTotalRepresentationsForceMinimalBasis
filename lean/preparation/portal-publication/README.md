# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Logarithmic bounds on total representations and minimal additive bases (Erdős Problem 870)

## Original statement

    For every integer $k\ge 3$, does there exist a real constant $c=c(k)>0$ such that every additive basis $A\subseteq\mathbb{Z}_{>0}$ of order $k$ with $R_{A,k}(n)\ge c\log n$ for all sufficiently large $n$ contains a minimal additive basis of order $k$?

## Source or original work

    Paul Erdős and Melvyn B. Nathanson’s question as stated in Thomas F. Bloom, Erdős Problem 870, main statement.

## Definitions and assumptions

    A representation of a positive integer $n$ is a multiset of $s$ elements of $A$ with $1\le s\le k$ and sum $n$. Repeated summands are allowed and permutations count once. Let $R_{A,k}(n)$ be the total number of such multisets, and let $\log$ denote the natural logarithm.
    
    A set $A$ is an additive basis of order $k$ if $R_{A,k}(n)>0$ for all sufficiently large $n$. A subset $B\subseteq A$ is a minimal additive basis of order $k$ if it is a basis of order $k$ and no proper subset of $B$ is a basis of that order. The constant $c$ is chosen for the order $k$. The threshold for the logarithmic bound may depend on the basis.
