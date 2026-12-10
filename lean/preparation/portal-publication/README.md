# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Diamond-distance equality for Schur channels (Yu–Duan–Xu, Eq. (8))

## Original statement

    Let $S_d$ be the set of Schur quantum channels on $M_d(\mathbb{C})$ and let $U_d$ be the set of unitary conjugation channels $X\mapsto UXU^\dagger$. Set $\Lambda_d=S_d\cap\operatorname{Conv}(U_d)$. For a set $\mathcal A$ of channels, write
    $$D(\Phi,\mathcal A)=\inf_{\Psi\in\mathcal A}\|\Phi-\Psi\|_\diamond.$$
    
    Does
    $$D(\Phi,\operatorname{Conv}(U_d))=D(\Phi,\Lambda_d)$$
    hold for every finite dimension $d$ and every $\Phi\in S_d$?

## Source or original work

    Nengkun Yu, Runyao Duan and Quanhua Xu, Bounds on the distance between a unital quantum channel and the convex hull of unitary channels, with applications to the asymptotic quantum Birkhoff conjecture, arXiv:1201.1172v1 (2012). §V, p. 8, Theorem 3 and Eq. (8), and p. 9, the paragraph immediately after its proof beginning “It seems quite likely”. The question concerns the second inequality.

## Definitions and assumptions

    A quantum channel is a complex-linear, completely positive, trace-preserving map. For a fixed orthonormal basis, a channel $\Phi$ is Schur if some matrix $C$ satisfies $\Phi(X)=C\circ X$ for all $X$, where $\circ$ is entrywise multiplication. Equivalently, $C$ is positive semidefinite and $C_{ii}=1$. The convex hull consists of finite mixtures with nonnegative real weights summing to one. The diamond norm has the normalization in §II, so the distance between two channels is $\|\Phi-\Psi\|_\diamond$.

## Source attribution

Authors: Nengkun Yu, Runyao Duan, Quanhua Xu

Location: §V, p. 8, Theorem 3 and Eq. (8), and p. 9, the paragraph immediately after its proof beginning “It seems quite likely”. The question concerns the second inequality.

Yu, Duan and Xu proved the two bounds of Eq. (8) and left the equality in the second inequality open in arXiv:1201.1172v1. TrureTuring proved that equality for every Schur channel in the cited fixed Lean declaration.

Previous manuscript commit: `fbc977d8d54b936db88bd8778aa9914ff676f491`

## 中文题面

设 $S_d$ 为 $M_d(\mathbb{C})$ 上的 Schur 量子信道集合，$U_d$ 为酉共轭信道 $X\mapsto UXU^\dagger$ 的集合。令 $\Lambda_d=S_d\cap\operatorname{Conv}(U_d)$。对于信道集合 $\mathcal A$，记
$$D(\Phi,\mathcal A)=\inf_{\Psi\in\mathcal A}\|\Phi-\Psi\|_\diamond.$$

问题是下列等式是否对每个有限维数 $d$ 和每个 $\Phi\in S_d$ 成立。
$$D(\Phi,\operatorname{Conv}(U_d))=D(\Phi,\Lambda_d)$$
