# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Volkoff's conjecture on exact pair-tunneling ground states

## Original statement

    In the fixed-$N$ sector of two bosonic modes, use the ordered Dicke basis $(|N-k,k\rangle)_{k=0}^N$. Let $H_N$ be the matrix of $(a_0^\dagger)^2 a_1^2+(a_1^\dagger)^2 a_0^2$, where $a_j^\dagger$ and $a_j$ are the creation and annihilation operators for mode $j$. Its entries are
    $$
    (H_N)_{k,k+2}=(H_N)_{k+2,k}=\sqrt{(N-k-1)(N-k)(k+1)(k+2)} \qquad (0\le k\le N-2),
    $$
    with all other entries zero.
    
    For a real parameter $c$ and a sign $s\in\{+1,-1\}$, put
    $$
    P_{N,c,s}(x,y)=(x^2+2icxy-y^2)^{N/2}+s(x^2-2icxy-y^2)^{N/2},
    $$
    where $i^2=-1$. The unnormalized vector of Eq. (20) has coordinates
    $$
    v_{N,c,s}(k)=\sqrt{(N-k)!\,k!}\,[x^{N-k}y^k]P_{N,c,s}(x,y) \qquad (0\le k\le N).
    $$
    
    Is it true that for every even integer $N\ge 4$ there exist $c\in\mathbb{R}$ and $s\in\{+1,-1\}$ for which $v_{N,c,s}$ is nonzero and is an exact ground-state eigenvector of $H_N$? In other words, there must be a real $\lambda$ with $H_Nv_{N,c,s}=\lambda v_{N,c,s}$ and $\lambda\le\mu$ for every real eigenvalue $\mu$ of $H_N$ on the full fixed-$N$ sector.

## Source or original work

    T. J. Volkoff, Optimal and near-optimal probe states for quantum metrology of number conserving two-mode bosonic Hamiltonians, arXiv:1610.05807v1 (18 October 2016). Section V.A, p. 7, the sentence beginning “We conjecture that for each N ≥ 4”. The even-particle setting and the ansatz are on p. 6 at Eq. (20). The matrix coefficients are specified by Eq. (A1) in Appendix A, p. 12.

## Definitions and assumptions

    The particle number $N$ is even and at least $4$. The parameter $c$ is real, and the sign may be chosen separately for each $N$. Any nonzero scalar multiple represents the same ground-state ray.
