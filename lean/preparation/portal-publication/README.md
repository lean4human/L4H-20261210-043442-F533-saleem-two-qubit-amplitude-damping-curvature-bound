# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Saleem et al.’s entanglement-curvature conjecture for two qubits with amplitude damping

## Original statement

    Let $\rho_0$ be any two-qubit density matrix independent of the real coupling $g$. For any common damping rate $\kappa>0$, let $\rho_g(t)$ evolve from $\rho_0$ by Eq. (41) with the flip-flop Hamiltonian of Eq. (21) at $\eta_{xy}=1$ and the jump operators in Appendix B.
    
    For every $t>0$ and every $g\in\mathbb{R}$ at which $g'\mapsto C(\rho_{g'}(t))$ is twice continuously differentiable on some neighborhood of that coupling, does the signed curvature of entanglement satisfy
    $$
    -\partial_g^2 C(\rho_g(t)) \le F_Q(g,t)=\operatorname{Re}\operatorname{Tr}\bigl(\rho_g(t)L^2\bigr)
    $$
    for every Hermitian symmetric logarithmic derivative $L$ of $\rho_g(t)$ with respect to $g$ at fixed $t$? Here $C$ is Wootters concurrence.

## Source or original work

    Saleem et al., Quantum Fisher Information and the Curvature of Entanglement, arXiv:2504.13729v4 (5 June 2026), §IV.B, p. 9. The dynamics are specified in §IV, Eq. (41), and the jump convention is given in Appendix B.

## Definitions and assumptions

    Use the ordered computational basis $|00\rangle,|01\rangle,|10\rangle,|11\rangle$. The initial matrix $\rho_g(0)=\rho_0$ is positive semidefinite with trace one and may be mixed. The time equation is imposed entry by entry for all real $g$ and $t$ along the trajectory. The observation is at positive time. Put
    $$
    \begin{aligned}
    H_g &= g\bigl(|01\rangle\langle10|+|10\rangle\langle01|\bigr),\\
    \sigma_- &= (\sigma_x-i\sigma_y)/2=|1\rangle\langle0|,\\
    J_1 &= \sigma_-\otimes I_2,\qquad J_2=I_2\otimes\sigma_-,\\
    \mathcal D[J](A)&=JAJ^\dagger-\tfrac12(J^\dagger JA+AJ^\dagger J),\\
    \partial_t\rho_g(t)&=-i[H_g,\rho_g(t)]+\kappa\bigl(\mathcal D[J_1](\rho_g(t))+\mathcal D[J_2](\rho_g(t))\bigr).
    \end{aligned}
    $$
    For a density matrix $A$, put $S=\sigma_y\otimes\sigma_y$ and let $\lambda_1\ge\lambda_2\ge\lambda_3\ge\lambda_4$ be the nonnegative square roots of the eigenvalues of $AS\overline{A}S$, counted with multiplicity. The bar denotes entrywise conjugation. Then $C(A)=\max(0,\lambda_1-\lambda_2-\lambda_3-\lambda_4)$. For an SLD take $L=L^\dagger$ with $\partial_g\rho_g(t)=(\rho_g(t)L+L\rho_g(t))/2$. The $g$ derivatives hold $t$ and $\kappa$ fixed.
