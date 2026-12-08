# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alsinai–Ahmed Problem 4.3 on the lower detour different-distance number of lollipop graphs

## Original statement

    Let \(L(m,n)\) consist of the clique \(K_m\) and the path \(a,p_1,\ldots,p_n\) of \(n\) edges, sharing exactly the attachment vertex \(a\). For vertices \(u,v\), the detour distance \(D(u,v)\) is the number of edges of a longest simple \(u,v\)-path, with \(D(u,u)=0\). A nonempty proper vertex set \(S\) is a detour different-distance set if \(D(w,u)\ne D(w,v)\) for every \(w\notin S\) and all distinct \(u,v\in S\). Such a set is maximal if no detour different-distance set properly contains it. The lower number \(\mathrm{dd}_D\) is the minimum size of an inclusion-maximal such set.
    
    Determine \(\mathrm{dd}_D(L(m,n))\) for all \(m\ge3\) and \(n\ge1\). The proposed exact value is
    \[
    \mathrm{dd}_D(L(m,n))=
    \begin{cases}
    2 & m=3,\\
    n+1 & m\ge4,\ n<m-1,\\
    m-1 & m\ge4,\ n=m-1,\\
    3 & m\ge4,\ n>m-1.
    \end{cases}
    \]
    Thus each branch asserts both the existence of a maximal set of the stated size and a lower bound on the size of every maximal set.

## Source or original work

    Ammar Alsinai and Hanan Ahmed, Detour different-distance sets in graphs, arXiv:2611.26653v1 (2026), §4, p. 13, Problem 4.3 (the lollipop lower number). See §1, p. 1, Definition 1.1, and §2.5, p. 6, Theorem 2.8.

## Definitions and assumptions

    The clique order \(m\) and tail edge count \(n\) are integers with \(m\ge3\) and \(n\ge1\). In Lean, \(d=m-1\) counts the nonattachment clique vertices. The attachment is labeled \(d\), and \(p_i\) is labeled \(d+i\).
