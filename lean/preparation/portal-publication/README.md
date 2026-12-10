# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kepler’s Remark 4.3 on counting signed support-two eigenvectors of the Bα matrix

## Original statement

    Let $G=(V,E)$ be any finite simple undirected graph, and let $\alpha\in[0,1]$. Write $A(G)$ for its adjacency matrix, $D(G)$ for its degree matrix and $L(G)=D(G)-A(G)$ for its Laplacian. Define
    
    $$B_\alpha(G)=\alpha A(G)+(1-\alpha)L(G)=(1-\alpha)D(G)+(2\alpha-1)A(G).$$
    
    How many real eigenvectors of $B_\alpha(G)$ have exactly one coordinate equal to $1$, exactly one equal to $-1$, and all remaining coordinates equal to $0$? Let $X$ be the set of these vectors, so $x\in X$ if it has that coordinate pattern and $B_\alpha(G)x=\lambda x$ for some $\lambda\in\mathbb R$.
    
    Partition $V$ into classes $\mathcal C_\alpha(G)$ by the following equivalence relation:
    
    - If $\alpha=\tfrac12$, vertices $u,v$ are equivalent when $d_G(u)=d_G(v)$.
    - If $\alpha\ne\tfrac12$, vertices $u,v$ are equivalent when they are twins, meaning $w\sim_G u\iff w\sim_G v$ for every $w\in V\setminus\{u,v\}$. This includes both adjacent and nonadjacent twin pairs.
    
    Let $P$ consist of the unordered pairs of distinct vertices lying in the same class. These pairs represent the admissible unordered supports. Prove the exact counts
    
    $$|P|=\sum_{C\in\mathcal C_\alpha(G)}\binom{|C|}{2},\qquad |X|=2\sum_{C\in\mathcal C_\alpha(G)}\binom{|C|}{2}.$$
    
    Each such unordered support has two possible orientations, yielding the signed vectors $e_u-e_v$ and $e_v-e_u$, where $e_u$ is the coordinate vector at $u$.

## Source or original work

    Garrett Kepler, Some Spectral Properties of the Bα Matrix of a Graph, arXiv:2607.25221v1 (arXiv stamp 28 July 2026, manuscript dated 29 July 2026), DOI 10.48550/arXiv.2607.25221. §4, Remark 4.3, printed and PDF p. 8. The graph conventions and Definition 1.5 are on p. 1.

## Definitions and assumptions

    $G$ is a finite simple undirected graph and $\alpha\in[0,1]$. There is no connectivity or minimum-degree hypothesis. Eigenvalues and eigenvector coordinates are real. The signed vectors are counted individually, with a prescribed $+1$ and $-1$.
