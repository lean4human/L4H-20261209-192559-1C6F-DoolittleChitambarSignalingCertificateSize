# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Doolittle–Chitambar conjecture on input certificate size for signaling dimension

## Original statement

    Let $n,n',d$ be positive integers with $1\le d<n'$, and let $P$ be a classical channel from $[n]$ to $[n']$. Suppose $P$ cannot be simulated exactly with $d$ messages and shared randomness. Prove that there exists a nonempty input subset $I\subseteq[n]$ with $|I|\le \binom{n'}{d}$ for which $P|_I$ also cannot be simulated with $d$ messages and shared randomness. The restriction keeps all $n'$ outputs and the same conditional probabilities for inputs in $I$.

## Source or original work

    Brian Doolittle and Eric Chitambar, Certifying the Classical Simulation Cost of a Quantum Channel, arXiv:2102.12543v1 (2021). § III.B, PDF p. 6, first paragraph after Theorem 2, sentence beginning “We conjecture that in general”.

## Definitions and assumptions

    Here $[r]=\{1,\ldots,r\}$. For each input $x$, the numbers $P(y\mid x)$ are nonnegative and sum to $1$ over $y$. A $d$-message simulation consists of a probability distribution $q$ on a finite shared seed set, independent of the input, and conditional probability kernels $T_\lambda(j\mid x)$ and $R_\lambda(y\mid j)$ for each seed $\lambda$. They satisfy
    $$
    P(y\mid x)=\sum_\lambda q(\lambda)\sum_{j\in[d]}R_\lambda(y\mid j)T_\lambda(j\mid x)
    $$
    for every input $x$ and output $y$.
