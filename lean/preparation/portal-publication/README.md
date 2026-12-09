# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Schreyer–Paulin–Trutschnig Conjecture (C2), upper bound for extreme-value copulas

## Original statement

    Given a bivariate extreme-value copula law $\mu$, set $D=(U_1-U_2)(V_1-V_2)$ for two independent draws $(U_1,V_1)$ and $(U_2,V_2)$ with law $\mu$. Write Kendall's tau as $\tau(\mu)=\Pr(D>0)-\Pr(D<0)$ and Spearman's rho as $\rho(\mu)=12\int uv\,d\mu(u,v)-3$.
    
    Does every such law satisfy the following inequality?
    
    $$
    \rho(\mu)\le \frac{3\tau(\mu)}{2+\tau(\mu)^3}
      -\frac{(1-\tau(\mu))^2\tau(\mu)^4}{3}.
    $$

## Source or original work

    Manuela Schreyer, Roland Paulin and Wolfgang Trutschnig. On the exact region determined by Kendall’s tau and Spearman’s rho. arXiv:1502.04620v2, 20 April 2017. Section 6, printed p. 18, Conjecture (C2), right-hand inequality with the function R_ev.

## Definitions and assumptions

    The law $\mu$ is a Borel probability measure on $\mathbb{R}^2$ with both marginals uniform on $[0,1]$. Its joint distribution function $C(u,v)=\mu(({-\infty},u]\times({-\infty},v])$ satisfies $C(u^r,v^r)=C(u,v)^r$ for every $u,v\in[0,1]$ and every real $r>0$.
