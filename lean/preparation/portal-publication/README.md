# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Suvagiya’s period-8 global optimality conjecture (Conjecture 28)

## Original statement

    For an integer $m\geq 4$, set $n=8m$. Let $C_n(1,2)$ be the undirected graph with vertex set $\mathbb Z/n\mathbb Z$ and edges $\{i,i+1\}$ and $\{i,i+2\}$ for each $i$, with addition taken modulo $n$. An edge signing $\sigma\colon E(C_n(1,2))\to\{+1,-1\}$ assigns a sign independently to each edge. Its real symmetric signed adjacency matrix $A_\sigma$ has entries $\sigma(\{u,v\})$ on edges and zero elsewhere. Write $\rho(A_\sigma)=\max\{|\lambda|\mid\lambda\text{ is an eigenvalue of }A_\sigma\}$.
    
    Let $r_*$ be the largest real root of $x^4-2x^3-6x^2+12x-4=0$. Prove or disprove that for every integer $m\geq 4$,
    $$
    \min_{\sigma\colon E(C_{8m}(1,2))\to\{+1,-1\}} \rho(A_\sigma)=r_*.
    $$

## Source or original work

    Vaibhav Suvagiya, “Parity families and signed spectra: kernel averaging, near-Ramanujan bounds, and exact circulant models,” arXiv:2607.17343v2 (22 September 2026). §12.3, Conjecture 28 (Period-8 global optimality), printed and PDF p. 18.

## Definitions and assumptions

    The minimum ranges over all signs on the step-1 and step-2 edges, including signings with either sign product around the step-1 Hamilton cycle. Each spectral radius and the overall minimum are attained.
