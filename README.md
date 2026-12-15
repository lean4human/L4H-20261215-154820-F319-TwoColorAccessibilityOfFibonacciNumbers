# Two-color accessibility of the Fibonacci numbers

## Original statement

For every coloring of the positive integers with two available colors and every integer $k\ge 2$, there exist positive integers $x_1<\cdots<x_k$ of one color such that $x_{i+1}-x_i$ is a Fibonacci number whenever $1\le i<k$.

## Source or original work

Open Problem Garden attributes two-color accessibility to Bruce M. Landman and Aaron Robertson in Avoiding Monochromatic Sequences With Special Gaps.

## Definitions and assumptions

The permitted gaps are $F_n$ with $n\ge 1$, where $F_0=0$, $F_1=1$ and $F_{n+2}=F_{n+1}+F_n$. A coloring need not use both colors. The gap may vary from step to step.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

3-accessibility of Fibonacci numbers

https://web.archive.org/web/20250207170745id_/http://www.openproblemgarden.org/op/3_accessibility_of_fibonacci_numbers

File SHA-256: c091cff31f3978a23d103828ac6cf3e962014f2715e1d39fc27e7cec785d3466

Open Problem Garden, node 1825, Discussion, second paragraph [LR1], with the definition in the first paragraph

A set $ S $  is $ r $-accessible if for any $ r $-coloring of $ \mathbb{N} $, $ r\in \mathbb{N} $, there exist long monochromatic $ S $-diffsequences, i.e., for any $ k\in \mathbb{N}\backslash \{ 1\} $  there is a monochromatic sequence $ \{ x_1,x_2,\ldots ,x_k\} $  such that $ x_{i+1}-x_i \in S $ , for all $ i\in \{ 1,2,\ldots ,k-1\} $.

The set of Fibonacci numbers $ F $  is 2-accessible. [LR1]
