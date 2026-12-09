# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are rank-threshold graphs on symmetric matrices always of positive Latin-square type? (Lee, §6.3)

## Original statement

    Let \(K\) be any finite field and let \(m\) be a positive integer with \(m\equiv 3\pmod 4\) or \(m\equiv 0\pmod 4\). Set \(d=(m+3)/2\) if \(m\equiv 3\pmod 4\) and \(d=(m+2)/2\) if \(m\equiv 0\pmod 4\). Let \(V\) be the set of all symmetric \(m\times m\) matrices over \(K\). Join distinct \(A,B\in V\) when \(\operatorname{rank}_K(A-B)\ge d\).
    
    For every such \(K\) and \(m\), do there exist positive integers \(n,t\) such that \(|V|=n^2\), every vertex has degree \(t(n-1)\), and the set of restricted adjacency eigenvalues is exactly \(\{n-t,-t\}\)?

## Source or original work

    Jon Lee, The dimension of multi-index assignment polytopes and Latin-square transversal polytopes, via association schemes, arXiv:2611.12780v1 (2026). Final paragraph of §6.3 (printed p. 34). Section 2.3 (printed p. 5) defines Latin-square type with positive parameters.

## Definitions and assumptions

    The restricted adjacency spectrum is taken over \(\mathbb{R}\) on the subspace orthogonal to the all-ones vector. Thus \(\lambda\in\mathbb{R}\) belongs to it exactly when there is a nonzero function \(f:V\to\mathbb{R}\) with \(\sum_{A\in V} f(A)=0\) and \(\sum_{B\sim A} f(B)=\lambda f(A)\) for every \(A\in V\).
