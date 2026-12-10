# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Curtz's six-residue denominator conjecture (OEIS A189733)

## Original statement

    Let $B(m,n)$ be the upper triangular array of rational numbers defined for $0\le m\le n$ by
    $$
    B(m,m)=0,\qquad B(m,m+1)=\frac{(-1)^m}{m+1},\qquad
    B(m,n)=B(m+1,n-1)+B(m,n-1)\quad(n\ge m+2).
    $$
    
    Let $a(n)$ be the positive denominator of $B(0,n)$ in lowest terms, with $a(n)=1$ when $B(0,n)=0$. Prove that for every natural number $k$, including $0$,
    $$
    \begin{aligned}
    (a(6k),a(6k+1),a(6k+2),a(6k+3),a(6k+4),a(6k+5))\\
    ={}&(1,3k+1,2k+1,3k+2,1,6k+6).
    \end{aligned}
    $$

## Source or original work

    Paul Curtz, The On-Line Encyclopedia of Integer Sequences, A189733 (entry dated 23 May 2011), FORMULA (%F), first paragraph.

## Definitions and assumptions

    All indices are nonnegative integers. The recurrence applies for $n\ge m+2$.
