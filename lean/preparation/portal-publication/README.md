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

    Nengkun Yu, Runyao Duan and Quanhua Xu, Bounds on the distance between a unital quantum channel and the convex hull of unitary channels, with applications to the asymptotic quantum Birkhoff conjecture, arXiv:1201.1172v1 (2012). Section Five, page eight, Equation Eight of Theorem Three, and page nine, the paragraph immediately after the proof beginning “It seems quite likely”. The question asks whether the second inequality is an equality.

## Definitions and assumptions

    A quantum channel is a complex-linear, completely positive, trace-preserving map. For a fixed orthonormal basis, a channel $\Phi$ is Schur if some matrix $C$ satisfies $\Phi(X)=C\circ X$ for all $X$, where $\circ$ is entrywise multiplication. Equivalently, $C$ is positive semidefinite and $C_{ii}=1$. The convex hull consists of finite mixtures with nonnegative real weights summing to one. The diamond norm has the normalization in §II, so the distance between two channels is $\|\Phi-\Psi\|_\diamond$.

## Source attribution

Authors: Nengkun Yu, Runyao Duan, Quanhua Xu

Location: Section Five, page eight, Equation Eight of Theorem Three, and page nine, the paragraph immediately after the proof beginning “It seems quite likely”. The question asks whether the second inequality is an equality.

In the first arXiv version, Yu, Duan and Xu proved the two bounds in Equation Eight and asked whether the second inequality is an equality. Trureturing proved this equality for every finite-dimensional Schur channel in the cited Lean theorem.

Previous manuscript commit: `80e434932cf3862d11624229c36e91cf34804670`

## 中文题面

设 $S_d$ 为 $M_d(\mathbb{C})$ 上的 Schur 量子信道集合，$U_d$ 为酉共轭信道 $X\mapsto UXU^\dagger$ 的集合。令 $\Lambda_d=S_d\cap\operatorname{Conv}(U_d)$。对于信道集合 $\mathcal A$，记
$$D(\Phi,\mathcal A)=\inf_{\Psi\in\mathcal A}\|\Phi-\Psi\|_\diamond.$$

问题是下列等式是否对每个有限维数 $d$ 和每个 $\Phi\in S_d$ 成立。
$$D(\Phi,\operatorname{Conv}(U_d))=D(\Phi,\Lambda_d)$$

## 中文来源说明

Nengkun Yu、Runyao Duan 和 Quanhua Xu，《Bounds on the distance between a unital quantum channel and the convex hull of unitary channels, with applications to the asymptotic quantum Birkhoff conjecture》，arXiv:1201.1172v1（2012）。第五节第八页定理三的式八，以及第九页紧接其证明、以 “It seems quite likely” 开头的段落。原提问是右侧不等式能否取等。
