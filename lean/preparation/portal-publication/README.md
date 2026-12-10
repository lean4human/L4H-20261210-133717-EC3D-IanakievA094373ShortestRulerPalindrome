# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ianakiev’s OEIS A094373 conjecture on shortest palindromes in the ruler sequence

## Original statement

    Let $F(m)$ be OEIS A007843, the least positive integer $h$ such that $2^m\mid h!$. Define the successive starting indices of the maximal constant runs of $F$ by $S(0)=0$ and
    $$S(r+1)=\min\{m\in\mathbb N:S(r)<m,\ F(m)\ne F(S(r))\}.$$
    For $i\ge 1$, let $B(i)=S(i)-S(i-1)$ be the length of the $i$th run.
    
    Set $P(1)=1$. For $i\ge 2$, let $P(i)$ be the least length $L\ge 2$ for which the consecutive block of $B$ starting at $i$ is palindromic. Thus $B(i+t)=B(i+L-1-t)$ for every $0\le t<L$. Write $A$ for OEIS A094373, so $A(0)=1$ and $A(e+1)=2^e+1$ for every $e\ge 0$.
    
    The conjecture asserts that all the specified minima exist and that both of the following hold.
    
    1. The strictly increasing list of positions where $P$ takes a value for the first time is $A(0),A(1),A(2),\ldots$. Explicitly, for every $i\ge 1$, $P(j)\ne P(i)$ for all $1\le j<i$ if and only if $i=A(m)$ for some $m\in\mathbb N$.
    2. For every $m\ge 2$, $P(A(m-1))=A(m)$.

## Source or original work

    Ivan N. Ianakiev, comment on A094373, The On-Line Encyclopedia of Integer Sequences, August 20, 2019. OEIS A094373, COMMENTS, Ivan N. Ianakiev’s comment of August 20, 2019, beginning “Take A007843 and count the repeated values”, clauses (1) and (2). OFFSET and Frank M. Jackson’s January 29, 2012 comment give the indexing and formula for A094373.

## Definitions and assumptions

    All indices, factorial arguments and block lengths are natural numbers. $A$, $F$ and $S$ are indexed from zero, and $B$ and $P$ are used at positive indices.
