# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shala’s Question 7.4 on weak and strong coset-likeness of atomistic lattices

## Original statement

    Does there exist a finite atomistic lattice that is weakly coset-like but fails to be strongly coset-like? The Lean target states the universal implication that every finite atomistic weakly coset-like lattice is strongly coset-like. A disproof answers the existence question affirmatively.
    
    For a finite lattice $L$ with distinct bottom and top, write $J$ for the set of its join-irreducible elements and $J_x=\{j\in J\mid j\le x\}$. With $\mu_L$ the Möbius function of the lattice, set
    $$
    P(L,s)=\sum_{x\in L\setminus\{\bot\}}\mu_L(x,\top)\left(\frac{|J|}{|J_x|}\right)^{-s},\qquad s\in\mathbb{C}.
    $$
    The lattice is weakly coset-like if there are a positive integer $N$ and coefficients $a_1,\ldots,a_N\in\mathbb{C}$ such that $P(L,s)=\sum_{n=1}^N a_n n^{-s}$ for every $s\in\mathbb{C}$. It is strongly coset-like if $|J_x|\mid |J|$ for every $x\ne\bot$.

## Source or original work

    Besfort Shala, The Probabilistic Zeta Function of a Finite Lattice, arXiv:2112.13766v6, 24 April 2023. arXiv:2112.13766v6, §7, Question 7.4, first sentence, p. 16.

## Definitions and assumptions

    Consider finite lattices with $\bot\ne\top$. Atomistic means every element is a join of atoms.
