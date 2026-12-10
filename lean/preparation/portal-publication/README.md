# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin and Barker’s recurrence and generating function for two-column binary arrays (OEIS A240513)

## Original statement

    For each positive integer $n$, let $a(n)$ be the number of $n\times 2$ arrays with entries in $\{0,1\}$ whose top-left entry is $0$ and in which no cell has exactly two orthogonal neighbours with the same entry as that cell. Do the following two empirical formulas in OEIS A240513 hold?
    
    $$
    a(n)=2a(n-1)+a(n-2)-a(n-3)-2a(n-4)+a(n-5),
    \qquad n\ge 6,
    $$
    
    $$
    F(x)=\sum_{n\ge 1}a(n)x^n
    =\frac{x(2-x)(1-x^2-2x^3)}{(1-x)(1-x-2x^2-x^3+x^4)}.
    $$

## Source or original work

    R. H. Hardin (sequence author, 6 April 2014) and Colin Barker (generating function, 24 February 2018), OEIS A240513, revision 11 as recorded in the fixed dossier. NAME, OFFSET, AUTHOR, FORMULA entries 1 and 2. The empirical recurrence is unsigned.

## Definitions and assumptions

    Rows and columns are labelled. The neighbours of a cell are its horizontally or vertically adjacent cells within the array. The entry $1$ may be absent. Arithmetic in the recurrence is over $\mathbb{Z}$. Set $a(0)=0$ for the power series. The denominator has constant coefficient $1$, so the displayed quotient is taken in $\mathbb{Z}[[x]]$, and the Lean goal states the identity after multiplication by that denominator.
