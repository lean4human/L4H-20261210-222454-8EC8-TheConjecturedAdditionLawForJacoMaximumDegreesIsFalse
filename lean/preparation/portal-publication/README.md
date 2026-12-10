# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The conjectured addition law for Jaco maximum degrees is false

## Original statement

    Here $J_n(1)$ is the finite linear Jaco graph on vertices $v_1,\dots,v_n$: $a_i=\#\{j<i: R_j\ge i\}$, $R_i=2i-a_i$, and $v_i\to v_j$ is an arc iff $i<j\le R_i$. $\Delta_n$ is the maximum degree of the underlying simple graph and $\mathcal J_n$ the set of maximum-degree vertices. Kok et al. conjectured that for $n,m\ge3$, $n\ne m$: $\Delta_{n+m}=\Delta_n+\Delta_m$ if $|\mathcal J_n|=1$ or $|\mathcal J_m|=1$, and $\Delta_{n+m}=\Delta_n+\Delta_m+1$ otherwise. Both branches fail: for $(n,m)=(3,11)$ both $\mathcal J_3=\{v_2\}$ and $\mathcal J_{11}=\{v_7\}$ are singletons but $\Delta_{14}=8\ne 2+7$; for $(4,10)$ neither $\mathcal J_4=\{v_2,v_3\}$ nor $\mathcal J_{10}=\{v_6,v_7\}$ is a singleton but $\Delta_{14}=8\ne 2+6+1$. Hence the conjectured law does not hold for all such $n,m$.

## Source or original work

    The cited manuscript, version 3.

## Definitions and assumptions

    None beyond the definitions; the statement is a refutation.
