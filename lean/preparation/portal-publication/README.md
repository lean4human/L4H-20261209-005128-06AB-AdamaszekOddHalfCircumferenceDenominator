# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Adamaszek's Conjecture 1.4 on hard-square denominators for cylinders with odd half-circumference

## Original statement

    For every integer $n\ge 0$, does there exist a polynomial $h_{4n+2}(t)$ such that the formal generating function of the Witten indices of the cylinders of circumference $4n+2$ satisfies $$f_{4n+2}(t)=\frac{h_{4n+2}(t)}{(1+t^2)\prod_{i=1}^{n}(1-t^{2(4n+2-3i)})}$$?

## Source or original work

    Michał Adamaszek. Hard squares on cylinders revisited. arXiv:1202.1655v2 (16 April 2012). §1, Conjecture 1.4, p. 2, first displayed equality. §3, p. 4, gives the degenerate cycle convention. Theorem 7.6, pp. 14–15, gives the product bounds and the conditional proof.

## Definitions and assumptions

    Let $P_m$ be the path on $m$ vertices and $C_c$ the cycle on $c$ vertices, with $P_0$ the empty graph and $C_2=P_2$. The cylindrical grid is the Cartesian product $P_m\times C_c$. For a finite graph $G$, write $Z(G)=1-\chi(\operatorname{Ind}(G))=\sum_{S\text{ independent in }G}(-1)^{|S|}$, including the empty independent set. Set $f_c(t)=\sum_{m=0}^{\infty}Z(P_m\times C_c)t^m$. Here $c=4n+2$. For $n=0$ the product is empty, and for $n\ge 1$ its exponents are $8n-2,8n-8,\ldots,2n+4$, decreasing by six. The numerator and denominator may share common factors. Equivalently, the product of the displayed denominator and $f_{4n+2}$ is a polynomial, necessarily with integer coefficients.
