# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Triangle inequality for the Tóth–Pitrik decomposition quantum Wasserstein distance

## Original statement

    For each finite-dimensional complex Hilbert space and finite family of Hermitian observables \(H_1,\ldots,H_N\), define the squared cost of unit vectors \(\psi,\phi\) by
    \[
    c_H(\psi,\phi)=\tfrac12\sum_{n=1}^N\bigl(\langle\psi,H_n\psi\rangle-\langle\phi,H_n\phi\rangle\bigr)^2.
    \]
    For density matrices \(\rho,\sigma\), let \(\widetilde D_{\mathrm{DPT,decomp}}(\rho,\sigma)\) be the nonnegative square root of the minimum of \(\sum_k p_k c_H(\psi_k,\phi_k)\) over common-weight finite pure-state ensembles satisfying
    \[
    \sum_k p_k|\psi_k\rangle\langle\psi_k|=\rho,\qquad
    \sum_k p_k|\phi_k\rangle\langle\phi_k|=\sigma .
    \]
    Does
    \[
    \widetilde D_{\mathrm{DPT,decomp}}(\rho,\tau)
    \le \widetilde D_{\mathrm{DPT,decomp}}(\rho,\omega)
       +\widetilde D_{\mathrm{DPT,decomp}}(\omega,\tau)
    \]
    hold for every such observable family and every triple of density matrices \(\rho,\omega,\tau\), with \(\omega\) allowed to be mixed?

## Source or original work

    Géza Tóth and József Pitrik, Quantum Wasserstein distance and its relation to several types of fidelities, arXiv:2506.14523v6 (12 February 2026). §III C.3, “Triangle inequality,” pp. 11–12. The opening paragraph asks about the triangle inequality, and Theorem 10, Eq. (114), proves the pure-middle-state case. See Eqs. (81)–(83), pp. 8–9, and Eq. (19), p. 3, for the definition.

## Definitions and assumptions

    Each density matrix is positive semidefinite with trace one. Ensemble length is arbitrary and finite, each \(\psi_k\) and \(\phi_k\) has norm one, and the real weights satisfy \(p_k\ge 0\) and \(\sum_k p_k=1\). The same observable family is used for all three distances. The two marginal matrices are prescribed exactly on each leg.
