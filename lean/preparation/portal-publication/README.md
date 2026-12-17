# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil–McKay asymptotic count of Latin rectangles in the original theorem’s range

## Original statement

    Let $L(k,n)$ count the labelled $k\times n$ Latin rectangles on $n$ symbols. For every sequence $k\colon\mathbb{N}\to\mathbb{N}$ with $k(n)=o(n^{6/7})$, write $k=k(n)$. As $n\to\infty$,
    
    $$
    L(k,n)\sim (n!)^k
    \left(\frac{[n;k]}{n^k}\right)^n
    \left(1-\frac{k}{n}\right)^{-n/2}\exp\!\left(-\frac{k}{2}\right).
    $$
    
    Here $\sim$ means that the quotient of the left-hand side by the right-hand side tends to $1$.

## Source or original work

    C. D. Godsil and Brendan D. McKay, Asymptotic Enumeration of Latin Rectangles, Journal of Combinatorial Theory, Series B 48, no. 1 (1990), 19–44. DOI 10.1016/0095-8956(90)90128-M. Printed page 20, Theorem 1.1 and equation (3), including the falling-factorial definition immediately below. The matrices are defined on printed page 19.

## Definitions and assumptions

    For each positive integer $n$, a $k\times n$ Latin rectangle is a matrix with entries in $\{1,\ldots,n\}$ such that every row and every column has pairwise distinct entries. The rows, columns and symbols have fixed labels. This gives $L(0,n)=1$ for the empty matrix. Write the falling factorial as
    
    $$
    [n;k]=\prod_{i=0}^{k-1}(n-i)=n(n-1)\cdots(n-k+1),\qquad [n;0]=1.
    $$
    
    The growth condition means $k(n)/n^{6/7}\to 0$. It implies $0\leq k(n)<n$ for all sufficiently large $n$, where the comparison function in the statement is positive.
