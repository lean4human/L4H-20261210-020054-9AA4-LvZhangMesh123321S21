# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Joint equidistribution of the mesh patterns 123 and 321 (Lv–Zhang Conjecture 2, S21)

## Original statement

    Let $S_n$ be the set of permutations of $\{1,\ldots,n\}$. Use the common shading $R=\{0,1,2\}^2\cup\{(3,3)\}$ for the mesh patterns $q_1=(123,R)$ and $q_2=(321,R)$.
    
    In a permutation $\pi\in S_n$, choose positions $i_1<i_2<i_3$. At any other position $j$, the cell of $(j,\pi_j)$ has coordinates
    $$
    \bigl(\#\{a\in\{1,2,3\}:i_a<j\},\ \#\{a\in\{1,2,3\}:\pi_{i_a}<\pi_j\}\bigr).
    $$
    The triple is an occurrence of $q_1$ if its values are strictly increasing and every other point has its cell outside $R$. For $q_2$, require strictly decreasing values and the same shading condition.
    
    Let $A(\pi)$ and $B(\pi)$ count the occurrences of $q_1$ and $q_2$, respectively. Prove or disprove that for every $n,k,\ell\ge 0$,
    $$
    \#\{\pi\in S_n:A(\pi)=k,\ B(\pi)=\ell\}
    =\#\{\pi\in S_n:A(\pi)=\ell,\ B(\pi)=k\}.
    $$

## Source or original work

    Shuzhen Lv and Philip B. Zhang, Joint Equidistributions of Mesh Patterns 123 and 321 with Symmetric and Minus-Antipodal Shadings, arXiv:2501.00357v3 (25 February 2026). §2.4, Conjecture 2, pair S21, printed p. 9 (PDF page 9). Theorem 3 on pp. 10–11 establishes Wilf-equivalence.

## Definitions and assumptions

    The parameters $n$, $k$, and $\ell$ are nonnegative integers. For $n=0$, $S_0$ consists of the empty permutation.
