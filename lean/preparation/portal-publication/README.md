# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Molinari’s Conjecture 1 on the Hückel determinant of a honeycomb triangle

## Original statement

    For every integer $n\ge 0$, take a honeycomb triangle with rows of $1,3,\ldots,2n+1$
    sites and independent boundary weights $x_0,\ldots,x_n$ and $y_0,\ldots,y_n$.
    Prove that its Hückel matrix $H_n(x,y)$ and the following $(n+1)\times(n+1)$ matrix
    $M_n(x,y)$ have the same determinant. The indices $i,j$ of $M_n$ run from $0$ to $n$
    and correspond to boundary rows $n-i,n-j$.
    
    $$
    (M_n)_{ij}=
    \begin{cases}
    x_{n-i}+y_{n-i} & i=j,\\
    (-1)^{j-i}\binom{n-i}{j-i}y_{n-i} & i<j,\\
    \binom{n-j}{i-j}x_{n-j} & i>j.
    \end{cases}
    $$

## Source or original work

    Luca Guido Molinari, Graphene nanocones and Pascal matrices – some determinantal conjectures, arXiv:2206.14428v2 (2022), DOI 10.48550/arXiv.2206.14428. §3, Conjecture 1, printed p. 5. The blocks of the Hückel matrix are on p. 4.

## Definitions and assumptions

    Use the row blocks of §3 with site indices $0,\ldots,2m$ in row $m$.
    The apex block is $T_0=[x_0+y_0]$. For $m>0$, the block $T_m$ has unit entries
    between adjacent sites in both directions, $y_m$ at $(0,2m)$ and $x_m$ at $(2m,0)$.
    For $1\le m\le n$, the block $R_m$ with row indices in row $m$ and column indices in
    row $m-1$ has unit entries at $(2a+1,2a)$ for $0\le a<m$. The opposite block is
    $R_m^{\mathsf T}$, and all unspecified entries are zero. Thus $H_n$ has size $(n+1)^2$.
    The Lean formulation permits weights in any commutative ring, including the complex numbers
    of the paper's physical setting.
