# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hereditary sphere wedges for categorical products of paths

## Original statement

    For every pair of positive integers $n$ and $m$, does the categorical product $P_n\times P_m$ belong to $\mathcal{SW}$? Equivalently, for every nonempty subset $S\subseteq V(P_n\times P_m)$, is the geometric realization of $\mathcal I((P_n\times P_m)[S])$ contractible or homotopy equivalent to a wedge of spheres?

## Source or original work

    Andrés Carnero Bravo, On independence complexes of graph products, second arXiv version, Section Three, Question Eighteen, page eight.

## Definitions and assumptions

    The path $P_k$ has vertices $1,\ldots,k$, with edges between consecutive integers. In the categorical product $P_n\times P_m$, vertices $(i,j)$ and $(i',j')$ are adjacent exactly when $\lvert i-i'\rvert=1$ and $\lvert j-j'\rvert=1$.
    
    For a graph $G$, the induced subgraph $G[S]$ retains all edges of $G$ with both endpoints in $S$. The faces of $\mathcal I(G[S])$ are the independent vertex subsets of $G[S]$. The class $\mathcal{SW}$ requires property $\mathcal{SP}$ on each induced subgraph. Property $\mathcal{SP}$ means that the independence complex is contractible or homotopy equivalent to an ordinary wedge of spheres. The spheres may have different dimensions, including zero.
    
    The paper leaves the vertexless induced subgraph implicit. We use the nonempty induced subgraph convention, as indicated by the paper's inclusion of all paths and complete graphs in $\mathcal{SW}$.
