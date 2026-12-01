#import "modules/notes.typ": *

#show: thm-rules

#let pm = $plus.minus$
#let langle = $chevron.l$
#let rangle = $chevron.r$

#show: noteworthy.with(
  paper-size: "a4",
  language: "EN",
  title: "Parametrized and Exact Algorithms",
  author: "Arjun Maneesh Agarwal",
  prof : "G. Philip",
  course-desc: [
    The main book will be Parametrized Algorithms by Cygan et. al (chapters 1 to 7, 13 and 15). Other than that < copy from moodle >. 
  ],
  contact-details: "thearjunagarwal.github.io",
  toc-title: "Table of Contents"
)

= Philip's Wisdom
 "Why do you want to solve an algorithms problem, probably to make more money. Or kill more people. Or maybe save more people."

 "They are a complexity theorist. They want nothing to do with algorithms."

 "Sometimes, nobody knows the algorithm. Not even LLMs."

 "Tar(z|j)an jumped in to solve it."

 "We will now talk about minors. Not legal minors, graph minors."

 "I don't know how to pronounce this. For that you'll have to ask the French prof. They'll only pronounce 3 letters. I know that only 10% of the letters will be pronounced, I just don't know which 10%."

 "Now that I have done French, I will do German."

 "See this where my knowledge of German helps, to waste time."

 (about a benchmark algorithm) "He was just starting PhD when he found it. So it was not in final year of masters. No need to worry."

 "I like saying Principal of Inclusion-Exclusion is a special case of Mobius inversion because it sounds smart. I don't know how to prove it. I might have held it my head at some point, but maybe I should now ask LLM to explain it to me like I am five."

= Brief Intro and Motivation
Parametrized Algorithms starts where the first algorithms course ends: NP Completeness.

Most algorithms we saw in the algorithms course have complexity $O(n^c)$ for some constant $c$. This raises the question if that is true of all problems, sadly, this is where NP Hardness and Completeness comes in. While we don't know if we can solve them polytime, these NP Complete problems span thousands of fields and experts in their field have tried finding fast algorithms. As these problems are complete, all reduce to each other which implies that if one of them succeed, all of them succeed. Unfortunately, they have all failed, which is the sort of silence that speaks quite loudly.

So how do we cope with this? One is Approx Algorithms. The other idea is Random Algorithms. Another is heuristics and meta-heuristics (taken from physics and biology and what not).

In theory, NP Completeness implies all the problems are equally hard modulo some polynomial time translations. However, some problems were easier to solve in practice.

#example[
  Type Inference for Hindley-Milner type system is unconditionally not solvable in polynomial time (in the size $n$ of the input programme) as it hard for the class EXP (that is problems that can be solved in $O(2^"poly")$ time) (from Maivson, POPL 1990) and $"P" subset.neq "EXP"$ (Time Hierarchy theorem)

  However, we don't think about the size of programme while writing code. And the compiler happily (or sadly) infers the type quite quickly.
]

#thm[
  Type inference for Hindley-Milner Type ststem can be solved in $O(2^k n)$ time where
    - $n$ is the size of input programme,
    - $k$ is the nesting depth of types in the programmes
  (Lichtenstein and Porveli, POPL 1985)
]

The idea is to pick something that tends to something that is usually small in practice and limit the exponential blow up to that parameter.

So our roadmap is: pick a parameter $k$ that could be natural or something more convoluted, try to find an algorithm of time complexity $O(f(k) n^c)$. If we succeed the problem is Fixed Parameter Tractable aka FPT.

#definition(title:"Vertex Cover")[
  Vertex cover of a graph $G$ is a subset $S subset.eq V(G)$ such that $G backslash S$ has no edges.
]
#definition(title:"Vertex Cover (Standard Parametrization)")[
  Input: Graph $G$, $k in NN$

  Parameter: $k$

  Question: Does $G$ have a vertex cover of size $<= k$?
]
#remark[
  This can be thought of as choosing a subset as guard posts such that all the roads are guarded.

  Also, please make sure to not confuse this with *Dominating Set* (which is choosing vertices to put 1 edge radius umbrellas to cover everyone).
]

While vertex cover is NP Complete, we can see a simple algorithm that runs in $cal(O)^*(2^k)$ time (we can also do it in $cal(O)^*(1.4656^k)$ time as we'll later see and in $cal(O)^*(1.2529^k)$ as we shall not see).

The idea is that given an edge, one of the two vertices neighboring it have to be in the vertex cover. This is a local property and can be abused to get the algorithm.

#psudo(title: [Vertex Cover In $O(2^k n)$ time])[
  + func existVertexCover($G, k$):
    + pick edge $u v in V(G)$
    + return existVertexCover( $G backslash {u}, k - 1$) OR existVertexCover( $G backslash {v}, k - 1$)
]

= Definitions
#definition(title : "Classical Language")[
Let $Sigma$ be a finite alphabet, for example $Sigma = {0,1}$ or $Sigma = "ASCII"$. A classical language over $Sigma$ is $L subset.eq Sigma^*$, for example $L = {"All valid Haskell programmes"}$.]
#definition(title:"Parametrized Language")[
A parametrized language over $Sigma$ is $L subset.eq Sigma^* times NN$, for example $L = {(x,k) | x "is a valid Haskell programme", k "is the nesting depth of the type declarations in" x}$.

For a fixed $k$, $L_k = {(x,k) | (x,k) in L}$ is the $k$-th slice of $L$
]

#definition(title : "Slice-wise Polynomial Time (XP)")[
  A parametrized language $L$ is slice-wise polynomial time solvable (XP) if there exists an algorithm $cal(A)$ and a computable function $f$ such that:
  - For all $x, k$, $cal(A)$ runs in $<= |x|^f(k)$ time on input $(x,k)$
  - $(x,k) in L <==> cal(A)((x,k)) = #text[*YES*]$
]

#definition(title : "Fixed Parameter Tractable (FPT)")[
  A parametrized language $L$ is fixed parameter tractable (FPT) if there exists an algorithm $cal(A)$ and a computable function $f$ such that:
  - For all $x,k$, $cal(A)$ runs in $<= f(k) |x|^c$ time on input $(x,k)$ where $c$ is a constant independent of $|x|$ and $k$.
  - $(x,k) in L <==> cal(A)((n,k)) = #text[*YES*]$.
]
For notational convenience, $f(k) |x|^c$ is abbreviated $cal(O)^* (f(k))$.

One motivation could be this table:
#table(
  columns: 4,
  [$(n^(k+1))/(2^k n)$], [$n = 50$], [$n = 100$], [$n = 150$],
  [$k=2$],[$625$],[$2500$],[$5625$],
  [$k=3$],[$15625$],[$125000$],[$421875$],
  [$k=10$],[$10^12$],[$8 times 10^13$],[$3.7 times 10^16$],
  [$k=20$],[$1.8 times 10^26$],[$5 times 10^30$],[$2.1 times 10^35$]
)

= Exact Exponential Algorithms
An example could be Hamiltonian Path.
#definition(title: "Hamiltonian Path")[
  Input: Given a graph $G$ and vertex $v in V$

  Question: Does there exist a path $P$ starting at $v$ which covers all vertices of $G$ without repeating vertices or edges.
]

This problem is NP Hard, however using a DP on sets, we can do this in $cal(O)^* (2^n)$ instead of the brute force $cal(O)^*(n!)$.

Another example is Chromatic Number
#definition(title : "Chromatic Number")[
  Input: Given a graph $G$ and $k in NN$

  Question: Can we properly color the graph $G$ using $k$ colors
]

While there is a $cal(O)^*(2^k)$ algorithm, we can see an interesting and simple $cal(O)^*(3^k)$ algorithm.

Consider all the subset of vertices and store all the independent sets (that means can be 1 colored). Now consider subsets of vertices and store all the ones that can be partitioned into independent sets (which will take $3^n$ time as we are basically 3 partitioning the vertices into $S = X union.sq Y$ and $V backslash S$) giving us the 2-colorable subsets. Repeat with $3$ coloring and so on. This will give an $underbrace(cal(O)^*(2^n)+cal(O)^*(3^n)+cal(O)^*(3^n)+dots+cal(O)^*(3^n), k "terms") = cal(O)^*(3^n)$.

= Kernalization
#todo[
  Introduction with sorting and cycle detection idea
]

#example(title:"European Rail Network Problem")[
  Given an input of $1,40,000$ trains, $25,000$ stations and $16,00,000$ single train stops (valid trains and station pairs).

  Our question is if there is any subset $T$ of trains, they wanted to find a smallest set $S$ of stations such that each train $T$ stops at atleast one of the stations in $S$.

  This is roughly equivalent to the red-blue dominating set which is NP Hard. However, Karsten Werhe gave a set of reduction rules (similar to the cycle detection) that would split this into small cases which he could solve by hand.
  #todo[
    Section 4.6 of Fundamentals of Parametrized Complexity by Downey and Fellow
  ]
]

This is a weird place as if we had a polynomial algorithm that could reduce the size of an NP problem by even 1 bit, we could just use the same algorithm to keep reducing it to 1 single bit (which would be the answer).

So what do we do?

#todo[Parametrization of Kernel]

For vertex cover, we can use the following reduction rules:
- If there is a vertex $v$ of degree zero in $G$, then delete $v$ from $G$ to get $G'$. Output: $(G', k)$
- If there is a vertex $v$ if degree $>= k+1$ in $G$, then delete $v$ from $G$ to get $G'$. Output: $(G', k-1)$

Let $(hat(G), hat(k))$ be an instnce to which none of the reduction rules applies. We then brute force from there.

We now need to prove:
1. Yes $<==>$ Yes
2. $|hat(G)| + hat(k) <= f(k)$ for some computable function of $k$.

#proof[
  #todo[]
]

#definition(title: "Kernalization")[
  Let $L subset.eq Sigma^* times NN$ be a parametrized language. A *kernalization* algorithm (also called *reduction to problem kernel*) for $L$ is an algorithm that given an instance $(x,k)$ runs in time polynomial in $(|x| + k)$ and outputs an instance $(x', k')$ such that
  1. $|x'| + k' <= g(k)$ for some computable $g$
  2. $(x,k) in L <==> (x', k') in L$
  $(x',k')$ is called a kernel of $L$ of size $g(k)$.
]

#thm(title: "First Theorem of Parametrized Complexity")[
  A computable parametrized language $L$ has an FPT algorithm if and only if it has a kernalization algorithm.
]
#proof[
  Let there be a $O(f(x))$ (not necessarily polynomial) algorithm for the decision problem where $x$ is the size of problem.
  $(<==)$ From the definition of kernalization, we can find the kernel in $O("poly"(|x| + k))$ time and then the solution in time bounded by $O(f(|x| + k)) <= O(f(g(k)))$ which has no factor of $n$ and hence, is an FPT.

  $(==>)$ Suppose $cal(A)$ solves instance $(x,k)$ of $L$ in time $O(f(k) dot |x|^c)$.


  #algo[Run $cal(A)$ on $(x, k)$ for $|x|^(c+1)$ steps
    - If $cal(A)$ stops and returns an answer, return a trivial Yes or No instance
    - Else: return $(x,k)$
  ]

It is clear that Yes $<==>$ Yes. What about the "$|x'| + k' <= g(k)$ for some computable $g$"?

Well, as $cal(A)$ is an FPT with runtime $O(f(x) dot |x|^c)$, the fact the algorithm has not terminated tells us:
$
|x|^(c+1) = O(f(k) |x|^c)\
=> |x|^(c+1) <= c_2 f(k) |x|^c\
=> |x| <= c_2 f(k)\
=> |x| = O(f(k))
$

Thus, $|x| + k = O(f(k) + k)$.

Thus, we have a kernel of size $O(f(k) + k)$.
]

Notice, the FPT doesn't give a particularly useful kernalization. It is just a nice statement to say.

== Planar Independent Set
#definition(title : "Independent Set")[
  Input: Given a graph $G$ and $k in NN$
  
  Question: Does there exist $S subset.eq V$ such that $|S| >= k$ such that $u,v in S <==> u v in.not E$?
]

While in the classical setting, this and vertex cover are twins; The same doesn't track here. If we reduce to vertex cover, we have a $cal(O)^* (2^(n-k))$ algorithm which is not FPT.

Sadly, there is no FPT using the standard parametrization as the problem is $W[1]$ hard with respect to $k$.

However, if we restrict to the planar case, we can however have a kernel.

#definition(title : "Planar Independent Set")[
  Input: Given a planar graph $G$ and $k in NN$
  
  Question: Does there exist $S subset.eq V$ such that $|S| >= k$ such that $u,v in S <==> u v in.not E$?
]

While this NP Hard (even on bounded degree), we now have a linear kernel (and hence, FPT) on the standard parametrization: if $|V| >= 4 k$ then by 4 color theorem, return *Yes*. Otherwise, return $(G, k)$.

This is sometimes called a _cheat_ kernel as we don't really find out much about the problem.

= Feedback Vertex Set
#definition(title : "Feedback Vertex Set")[
  Input: Given an undirected graph $G$ on $n$ vertices, $k in NN$.

  Parameter: $k$

  Question: Does $G$ contain a set $S$ of size $<= k$ such that $G-S$ has no cycles.
]

We call $S subset.eq V(G)$ is a feedback vertex set of $G$ if and only if $G - S$ is acyclic.

The idea is similar to vertex cover. We first delete all degree 0 and 1 vertices.

Now that we have a graph with degree atleast 2, there must either be a 
#todo[]

#thm[
  If $n < (2 log_2 n)^k$ then:
    $
    (2 log_2 n)^k < (4 k log_2 n)^k
    $
    #todo[hain]
]
#proof[#todo[hain]]

= Feedback Arc Set
#definition(title: "Feedback Arc Set in Tournament")[
  Input: Given a tournament $T$ on $n$ vertices, $k in NN$

  Parameter: $k$

  Question: Does $T$ contain an arc set $F$ of size $<= k$, such that $T - F$ has no directed cycle?
]

Such a $F$ is called a feedback arc set of tournament $T$.

We could begin with getting rid of all the clear winners (out-degree 0) and clear losers (in-degree 0).

Now the tournament is guaranteed to have a cycle, we use the following claim:
#claim[
  An arc (and vertex) in a tournament is part of directed cycle if and only if it is part of a directed triangle.
]
#proof[
  FTSOC let the arc $u v$ be part of a the shortest cycle $c$ which is not a triangle.

  #todo[]
]

Similar to vertex cover, we would like to sort of have a rule to deal with arc's which are part of large number of triangle ($k$). But we can't delete it as otherwise the instance is no longer a tournament. So what do we do?

#definition[
  For a subset $F$ of arcs of $T$, let $T plus.o F$ be the tournament obtained from $T$ by reversing the arcs in $F$
]
#claim[
  If $T plus.o F$ is acyclic then $F$ is a feedback set of $T$
]
#claim[
  If $F$ is an inclusion minimal feedback arc set of $T$ then $T plus.o F$ is acyclic. 
]

#todo[proof is hw]

#cor[
  If $(T,k)$ is an Yes instance of FAST $<==>$ there is a set $F$ of arcs of $T$, $|F| <= k$, such that $T plus.o F$ is acyclic. 
]

These gives us clear reduction rules (which are very similar to vertex cover):
- #underline[*Reduction Rule 1*]: If $T$ has vertex $v$ which is not part of any triangle in $T$, return $(T - v, k)$
- #underline[*Reduction Rule 2*]: If $T$ has an arc $e$ that is part of $>= k+1$ triangles, then return $(T plus.o {e}, k-1)$

#todo[
  Prove Validity of rule 2!
]

But why is this a valid kernel?
#proof[
If both the reduction rules fail and we are in a non-trivial instance, notice that every arc is part of atmost $k$ triangles and every vertex is part of a triangle.

Hence, each arc covers atmost $k$ triangles. Thus, reversing an edge can 'destroy' atmost $k$ triangles which cover $k + 2$ vertices.

Thus, if the instance has $ >k(k+1)$ vertices, we can return a No instance.
]

This gives us a $k^2 + 2k + k = O(k^2)$ kernel.

#idea[
  The usual idea in coming up with kernalization algorithms is to come up with reduction rules based on 'simple' cases. 

  The way we come up with these rules is to find useful structures we can discover in polynomial time.

  Some common structures are:
  - Something that is definitely part of the solution
  - Something that is definitely not part of optimal solution
  - Something which we can replace with a smaller/simpler thing
]

Note, this same idea gives us a $cal(O)^*(3^k)$ FPT algorithm by branching on the triangles.

$cal(O)^*(2^(O(sqrt(k) log(k))))$ is the best known bound for FAST by Alon, Lokshtanov and Saurabh in 2009.

For FVS, the easy bound is $cal(O)^*(3^k)$. The iterated compression method gives $cal(O)^*(2^k)$ and the current best is $cal(O)^*(1.618^k)$ by Kumar#footnote[Another CMI person!] and Lokshtanov in 2016.

= Feedback Vertex Set Revisited
Once we make the reductions and have a graph $G$ left with degree atleast $3$, consider that if $X$ is a FVS and $G - X$ is a huge forest, then *every leaf in $G - X$ has to have a atleast 2 edges entering $X$.*

So we would like atleast some high degree vertices in the $X$. We could formalize this as:

#lem[
  Let $V(G) = {v_1, v_2, dots, v_n}$ in non-increasing order of degree. 

  Let $V_(3k)$ be the first $3k$ vertices in this order (with ties broken arbitrarily). Then, any FVS of $G$ of size $<= k$, must contain atleast one of the vertex of $V_(3k)$
]
#proof[
#claim[
  Let $X$ be any FVS of $G$. Then,
  $
  sum_(v in X) (deg(v) - 1) >= m - n + 1
  $
]

#proof[
  $\# "edges in" G-X <= n - |X| - 1$

  $\# "other kind of edges" <= sum_(v in X) deg(v)$

  Adding these, $m <= sum_(v in X) (deg(v) - 1) + n - 1 => sum_(v in X) (deg(v) - 1) >= m - n + 1$.
]

FTSOC, let $V_(3k) subset.eq V(G - X)$. Then,

$
sum_(v in V_(3k)) (deg(v) - 1)\
>= 3 (sum_(v in X) (deg(v) - 1))\
>= 3 (m - n +1)
$

Consider
$
sum_(v in.not V_(3k)) (deg(v) - 1) >= sum_(v in X) (deg(v) - 1)\
>= m - n + 1
$

$
sum_(v in V(G)) (deg(v) - 1) >= 4m - 4n + 4\
2m - n >= 4m - 4n + 4
$

#todo[Clarify?!]

Which is a contradiction.
]

This gives us a $cal(O)^*((3k)^k)$ algorithm.

We can also have a randomized $cal(O)^*(4^k)$ algorithm.

#todo[Photo from Image]

= Crown Decomposition
Notice, vertex cover was a high degree rule. It worked on high degree vertices. We might also note:
- Degree 0 rule $~~>$ min degree $1$ graph: \# vertices in the resulting kernel $<= k+k^2$ 
- Degree 1 rule $~~>$ min degree $2$ graph: \# vertices in the resulting kernel $<= k+k^2/2$ 
- Degree 2 rule $~~>$ min degree $3$ graph: \# vertices in the resulting kernel $<= k+k^2/3$
- $dots.v$ 


#definition(title: "Matching")[
  A Matching $M$ in Graph $G$ is a set of edges in $G$ of which no two share a common end-point.

  A vertex subset $X subset.eq V(G)$ is *saturated* by matching $M$ is every vertex in $X$ has an edge in $M$ incident to it.
]

There is a (very, very non-trivial) polynomial time algorithm to find a maximal matching in a graph.

#definition(title: "Crown Decomposition")[
  A *Crown Decomposition* of a graph $G$ is a  of its vertex set $V(G)$ into three parts: $V(G) = C union.plus H union.plus B$ where:
  + The *crown* C is non-empty independent set in $G$
  + The set $E'$ of edges between $C$ and the *head* H contains a matching that *saturates* $H$.
  + There are no edges with one end-point in $C$ nd the other in the *body* $B$.
]

#figure(image("pea-images/crown-decomposition.png", height: 30%))
#claim[
For vertex cover, if $langle C, H, B rangle$ is a crown decomposition of a graph $G$ then there is a smallest vertex cover of $G$ that contains *all* of $H$ and *none* of $C$.
]

#proof[
  As there is a matching, *not taking all* of $H$ and taking *none* of $C$ will leave some edge where both it's neighbors are not in the vertex cover.

  If we don't take all of $H$ and take *some* of $C$, we can have an equal or better instance by moving the 'guard' from a choosen $C$ to the $H$ it neighbors (can't happen that this doesn't occur as otherwise we have an edge that is not covered).
]

But to do any of that, we need to find the crown-decomposition which can't be polytime (unless $P = N P$). So what do we do?

#thm(title: "Konnig's Theorem")[
  There is a smallest vertex cover of a bipartite graph $B$, is equal to the size of a maximum matching of $B$. 
  
  There is a polynomial time algorithm that finds a largest matching, and a smallest vertex cover, on the input bipartite graph $B$
]

We now have an(other) algorithm for vertex cover.
#psudo(title: [A $cal(O)^*(3k)$ kernel for Vertex Cover])[
  + Find maximal matching $M$ of $G$. 
    + If $|M| > k$ then: return *No*
  + Let $V_m$ be the set of all vertices involved in $M$. Then $I = (V(G) backslash V_m)$ is an independent set.
    + If $|I| <= k$ then return $(G, k)$
  + So: $|I| > k$. Let $B$ be the bipartite graph induced by $V_m union.plus I$. Find a largest matching $tilde(M)$ and a smallest vertex cover $tilde(S)$ of $B$.
    + If $|tilde(M)| > k$ then return *No*
  + Let $C$ be the set of vertices in $I$ that are *not* in $tilde(S)$, $H$ be the set of vertices of $V_m$ that *are* in $tilde(S)$ and let $B = V(G) backslash (C union H)$ be the body.
    +  return $((G backslash C union H), k - |H|)$
]

Our penultimate step indeed choose a crown decomposition as:
+ $C$ is non-empty and independent (as subset of $I$)
+ $H$ is saturated by a matching from $C$ (otherwise, violates vertex cover property)
+ There are no edges with one end-point in $C$ and the other in *body* $B$ (otherwise, violates vertex cover or induced bipartite).

#remark[
  There is a linear programme to find a crown decomposition $langle C, H, B rangle$ such that $G backslash C union H$ has no crown decomposition.

  Furthermore, if $langle C_1, H_1, B_1 rangle, langle C_2, H_2, B_2 rangle, dots, langle C_k, H_k, B_k rangle$ are the crown decompositions of $G, G backslash C_1 union H_1, dots, G backslash (C_1 union C_2 union dots union C_(k-1)) union (B_1 union B_2 union dots union B_(k-1))$ respectively, then $langle union.big C_i, union.big B_i, G backslash (union.big C_i) union (union.big B_i)$ is a crown decomposition.
]

= An $cal(O)^*(2k)$ Kernel for Vertex Cover
This will be 'optimal' in some sense as Unique Game Conjecture would be violated by, $2 - epsilon$ approximation and thus, a kernel better than $(2 - epsilon)k$ is not possible.

We will proceed via ILP.
#definition(title: "ILP of Vertex Cover")[
  A variable $x_v$ for each vertex $v in V(G)$.

  For each $u v in E(G) : x_u + x_v >= 1$.

  For each $v in V(G)$, $x_v in {0,1}$

  Minimize $sum_(v in V(G)) x_v$ subject to above.
]

We can relax the integral constraint to get a linear programme
$
0 <= x_v <= 1 "for all" v in V(G)
$

As we shall see in sometime (and blackbox for now), vertex cover's LP has the half-integrability property.

#definition(title: "Half-Integrability")[
  If an ILP admits an optimal solution where every variable takes one of the values ${0, 1/2, 1}$.
]

#figure(image("pea-images/half-lp-vc.png", width: 50%))

This sort of looks like a crown decomposition already...

#claim[
  There is a matching saturating $V_1$ from $V_0$
]
#proof[
  FTSOC, let there be no such matching. Then, by Hall's marriage lemma, there exists a $X subset.eq V_1$ such that $|N(X)| < |X|$ but then, reassign all variables in $N(X) union X$ as $1/2$ and that reduces the objective function.

  This doesn't violate constraints as
  - $X <--> N(X)$ as $1/2 + 1/2 = 1$
  - $X <--> V_1/2$ as $1/2 + 1/2 = 1$
  - $N(X) <--> V_1 backslash X$ as the vertex from $V_1 backslash X$ was already $1$ and $1/2 + 1 > 0 + 1 >= 1$.

Thus, we have a contradiction as the solution was optimal.
]

Notice, $V_(1/2)$ has less than $2k$ vertices as otherwise the relaxed instance has objective greater than the ILP which implies the ILP doesn't admit a solution. Thus, we already have a $cal(O)^*(2k)$ kernel.

= Sunflower Lemma
Notice, crown decomposition is sort of a generalization of the degree one rule.
#figure(image("pea-images/1d-crown.png", width: 50%))

Similarly, the sunflower lemma is a generalization of the large degree rule.

#definition(title: "Sunflower")[
  Let $cal(U)$ be a finite universe and let $S_1, S_2, dots, S_t$ be subsets of $cal(U)$ when:
  + There is a (possibly empty) set $C$ such that $(S_1 inter S_2) = C$ holds for all $1 <= i <= j <= t$ and
  + $P_i = (S_i inter C)$ is non-empty for each $1 <= i <= t$.
then $S_1, S_2, dots, S_t$ is. sunflower with core $C$ and petals $P_1, P_2, dots, P_t$.
]

Erdos had asked Rado (who was a kid then, literally eating cereal): Fix positive integers $k$ and $d$. Does just taking a large enough collection of distinct $d$-sized subsets of $cal(U)$, guarantee a sunflower with $k$ petals?

Rado answered shortly after leading to the *Sunflower Lemma*.

#thm(title: "Theorem (Sunflower Lemma, Erdos & Rado 1960)")[
  Let $cal(A)$ be a family of $d$-sized sets (without duplicates) over a finite universe $cal(U)$. If $|A| > d! (k-1)^d$ then $cal(A)$ contains a sunflower with $k$ petals. Such a sunflower can be computed from $cal(A)$ in time polynomial $|cal(A)| + |cal(U)| + k$.
]

= Iterated Compression
#todo[
  Didn't go to class as sick and sleepy...
]

A $cal(O)^*(g(k))$ algorithm for the disjoint version $=>$ an $cal(O)^* (sum_(i=0)^k binom(k+i, i) g(k-i))$ algorithm for the original problem when $g(k) = alpha^k$. This gives $cal(O)^* ((alpha+1)^k)$.

= Tournament Feedback Vertex Set
#definition(title: "Tournament Vertex Set")[
  Input: Given a tournament $cal(T)$ on $n$ vertices.

  Parameter: $k$

  Question: Is there a set $S subset.eq V(cal(T)), |S| <= k$, such that $T - S$ is acyclic?
]

#todo[What?!]

= Randomized Algorithms
A randomized algorithm can be thought of as a classical algorithm with access to a stream of random bits. If to solve a problem, the algorithm reads $r$ random bits, then we measure it's success over the $2^r$ possible bit strings.

In the FPT world, most of the random algorithms we'll see will be *One Sided error Monte Carlo algorithm with false negatives*.

#definition(title: "One Sided error Monte Carlo algorithm with false negatives")[
  A random algorithm which always terminates in some bounded time and reports *NO* on all *NO* instances and *YES* on an *Yes* instance with probability $p in [0,1]$.
]

The reason we want one sided error is, say $p = 1/(f(k))$ for computable function $f$. Then if we repeat the algorithm $f(k)$ times.

Then the probability that the algorithm gives a wrong (*NO*) every time is $(1-p)^(1/p) <= 1/e$. Thus, we have a constant error odds at the end.

== Color Coding
#definition(title: "Hamiltonian Path")[
  Input: Given a graph $G$ on $n$ vertices

  Question: Does $G$ have a (simple) path on $n$ vertices
]

#definition(title: "Simple Path")[
  A (simple) path has no repeated vertices or edges.
]

This problem is known to be NP hard.

A weaker(?) version of this problem is
#definition(title: "c-Path")[
  Input: Given a graph $G$ on $n$ vertices and a constant $c$, independent of the graph.

  Question: Does $G$ have a path on $c$ vertices?
]

This can clearly be solved in $cal(O)(binom(n, c) c!) approx cal(O)(n^c c!)$ which is polytime. So at some point in between of constant and everything, we slip into NP.

#definition(title: "k-Path")[
  Input: Given a graph $G$ on $n$ vertices and a constant $k$, which could be dependent of the graph.

  Question: Does $G$ have a path on $k$ vertices?
]

Monien in 1985 showed that k-path can be solved in $cal(O)^*(k!)$ time and hence, $k = (log(n))(log(log(n)))$ in $P$.

Papedmirou and Yennakekku in 1993 conjectured that k-path is in $P$ for $k = o(log(n))$. This was proven by Alon, Yuster and Zwick in 1994 using this new technique called *Color Coding*.

The problem with long path finding is that you sort of need to look at the path to find it. If I tell you that a graph has a small vertex cover, there is some structural property (sparseness) we have implied. Same with feedback vertex set. The issue is that I can take any random graph and affix a long path to it. This is what Alon, Yuster and Zwick had to deal with...

To simplify this problem:
#definition(title: "Rooted k-Path")[
  Input: Given a graph $G$ on $n$ vertices, a specified starting vertex $s$ and a constant $k$, which could be dependent of the graph.

  Parameter: $k$

  Question: Does $G$ have a path of length $k$ that starts at $s$?
]

A naive algorithm could be to recurse on the neighbors of $s$ as: $
"SOL"(G, s, k) = or.big_(v in N(s)) "SOL"(G - {s}, v, k-1)
$

We can get slightly better by DP. Consider a DP table $D$ where $D$ has one row for each vertex $v$ in $G$ and one column for each possible length $1 <= i <= k$.

$D[v, i]$ stores all paths of length $i$ from $s$ to $v$ with $s$ and $v$ included.
#todo[?]

This leads to a $cal(O)(binom(n,k) n k)$ size table.

We make the following simplification: each vertex of $G$ has one of the $k$ colors $c_1, c_2, dots, c_k$.

Given this, look for a path that:
- starts at $s$
- has length $k$, and
- has all the $k$ different colors

We can solve this using the above DP by storing the subset of colors that has already been seen.

This solves our problem in $cal(O)(2^k n k ) = cal(O)^* (2^k)$ time.

But how do we do this coloring? Well, *randomly*!

#idea[
  If we randomly color the graph with the probability of vertex $v$ being colored $c_i$ being $1/k$ (uniformly).

  Then, the odds of a $k$ path having different colors is $k^k/k! >= e^(-k)$ as $e^k = 1 + k + k^2/2! + dots + k^k/k! + dots => e^k >= k^k/k!$.

  Thus, if we repeat the above with a random coloring, we get a constant probability random algorithm with runtime $cal(O)^*((2e)^k)$.
]

But these people didn't stop. We are using too much randomness as any subgraph of size $k$ in graph can be detected in this manner. Why be this general?

#definition(title: "Perfect Hash Family")[
  A set $cal(F)$ of functions from ${1, 2, dots, n}$ to ${1, 2, dots, k}$ is said to be a *$(n,k)$ perfect hash family* if, for any subset $S <= [n]$ of size $k$, there is a atleast one function $f in F$ such that $f$ is injective on $S$.
]

#thm(title: "Theorem (Alan et al)")[
  For ay $n, k >= 1$ one can construct an $(n,k)$ perfect hash family of size $e^k k^(O(log k)) dot log(n)$ in time $e^k k^(cal(O)(log k)) dot n log n$.
]

We could just make the family and run the colorful path algorithm on the colorings induced by this family. This would still give an (un-randomized) algorithm in $cal(O)^*((2 e)^k)$.

In the 1993 paper by Papedmirou and Yennakekku, all open problems have been solved; other than one.
#todo[Arvind and others have work on it to show if]

== Random Separation
Cyan et al came up with the idea to perhaps use only 2 colors: one for the object we are trying to find and the other to separate it.

#idea[
  If we want to find an object $X$ inside an input instance and we color the entire instance with $2$ colors (say #text(red)[red] and #text(green)[green]) uniformly at random, then the probability that "our" object gets colored with green is $1/(2^(|X|)).$ This is "fpt" is $|X| <= f(k)$
]

#definition(title: "Subgraph Isomorphism")[
  Input: Given graphs $G, H$ where $|V(H)| = k, |V(G)| = n$

  Parameter: k

  Question: Is $H$ a subgraph of $G$?
]
#definition(title: "Clique")[
  Input: Given a graph $G$ and integer $h$ where $|V(G)| = n$

  Parameter: h

  Question: Is there a $h$-clique as a subgraph of $G$?
]

Both of these are not expected to be in FPT as they are W[1] hard (Hardness of Clique $=>$ Hardness of Subgraph Isomorphism)

However, if the degree of $G$ is bounded, we can solve it using *random separation*!

#definition(title: "Subgraph Isomorphism with degree bounded")[
  Input: Given graphs $G, H$ where $|V(H)| = k, |V(G)| = n$ and $max_(v in V(G)) deg(v) = d$

  Parameter: k, d

  Question: Is $H$ a subgraph of $G$?
]

+ Color every edge of $G$ green or red, with probability $1/2$ each.
+ let $chi : E(G) -> {"red", "green"}$ be the resulting coloring
+ Let $H'$ be an (unknown) copy of $H$ inside $G$. Let $Y$ be the set of edges that are: incident on a vertex of $V(H')$ and are not in $E(H')$.

Can $Y$ have edges, both of whose end-points are in $V(H')$? Yes! These are the edges not in $V(H')$ as $H$ is not necessarily a clique.

Say $chi$ is a good if every edge of $E(H)$ is green and every edge in $Y$ is red.

#claim[
  If $H$ is connected, then $H'$ will be equal to one of the connected components of the 'green' subgraph defined by a good coloring $chi$.
]

So we can delete the red edges and then look at the $k$ sized connected components.

$
PP("a random coloring is good") = 1/(2^(|E(H')|) dot 2^(|Y|))
$

as we want all edges of $H'$ to be green and all edges in $Y$ to be red. As the degree is bounded and $E(H')$ and $Y$ are incident on $V(H')$. Thus, $E(H') + |Y| = k d$. Thus,

$
PP("a random coloring is good") >= 1/(2^(k d))
$

Thus, we can solve the problem (for connected $H$) by doing a uniform random coloring of edges to red or green, deleting red edges, checking connected components of size $k$ for isomorphism and repeating if failed.

Isomorphism takes $O(k! k)$ time (brute force) or $O(k^(O(d log d)))$ as bounded degree (from Luki 1982).

We can extend this to a disconnected $H = H_1 union H_2 union dots union H_m$. After deleting the red edges, look for a component to match to (is isomorphic to) $H_1$, then $H_2$ and so on.

#thm[
  There are Monte Carlo algorithms with false negatives that solve bounded degree subgraph isomorphism in $cal(O)^*(2^(d k) k!)$ and $cal(O)^*(2^(d k) k^(cal(O)(d log d)))$
]

 #todo[
  thank god for OCR (from photo on phone)
 ]

 We can also use this on graphs without bounded degree.

 #definition(title: [Cutting of $q$ Connect Vertices])[
  Input: Given a graph $G$ on $n$ vertices, $q, k in NN$

  Parameter: $q + k$

  Question: Is there a set $X subset.eq V(G)$ with $|X| <= k$ such that $G - X$ has a connected component with exactly $q$ vertices?
 ]

 The problem was introduced by Danial Marx in 2006 and is known to be W[1]-hard for $q$ or $k$ alone. Marx also gave a $cal(O)^*((q+k)^(cal(O)(q)))$ algorithm in 2006.

 Let $Y$ be a connected component of size $q$ in $G - X$.

Color all edges and a good coloring is such that all edges of $Y$ are green and all of $X$ to $Y$ are red (everything else is immaterial). This gives a $1/ (q^2 + k q)$ odds of good coloring and hence a $cal(O)^*(k^2 + k q)$ algorithm.

But we can be faster. Consider coloring all the vertices. A good coloring has the $Y$ vertices be green and $X$ be red. Then, we can delete the red-green edges and check for a connected component.

This gives the odds of a good coloring to be $1/(2^(q+k))$ and hence, an algorithm in $cal(O)^*(2^(q + k))$ time.

#remark[
  This would probably be publishable in 2006 or 2007 but Marx didn't know about random separation and now this is a classic exercise in the textbook (and has no other reference).
]

== Divide and Color
This idea tries to combine divide and conquer with color coding to get fast randomized Algorithms. We will consider it on the $k$-path problem with parameter $k$ (the length of path we are looking for).

Let $P$ be on $l$-path in $G$, with end points $u, v$.

Partition $V(G)$ into two parts $L, R$ uniformly at random.

We hope that the *first* $ceil(l/2)$ vertices of $P$ are in $L$ and the rest in $R$. This has probability $1/2^l$.

Now we recursively look for path of length $ceil(l/2)$ and $floor(l/2)$ in $G[L]$ and $G[R]$.

But how do we know they will patch together? By changing the question!

For $X subset.eq V(G), l in {1,2,dots, k}$ and $u, v in X$, let
$
D_(X, l)[u, v] := "True" <==> "there is an" l-"vertex path from" u "to" v "in" G[X]
$

This means, once we have $D_(V(G), k)$ then we can just iterate over all the pairs of vertices and if any is true, we are done.

However, that would be very slow... so instead we compute an approximate version $tilde(D)_(x, l)$ where
$
tilde(D)_(x, l)[u,v] = "True" => D_(x,l)[u,v] = "True"\
D_(x,l)[u,v] = "True" => tilde(D)_(x, l)[u,v] = "True" "with high probability"\
$

Let $(L, R)$ be a partition of $X$. Let $A$ be an $|L| times |L|$ matrix, $B$ be a $|R| times |R|$ matrix. We define $A join B$ to be the $|X| times |X|$ boolean matrix where $[u,v]$ entry is True if and only if $u in L$, $v in R$ and there is edge between $x, y in E(G)$ with $x in L, y in R$, $A[u,x] = B[y, v] = "True"$.

This means $(D_(L, ceil(L/2)) join D_(R, floor(L/2)))[u, v] = "True"$ if and only if $G[X]$ has an $l$ path from $u$ to $v$ where first $ceil(l/2)$ vertices are in $L$ and the rest are in $R$.

This implies (but not the other way) $D_(X, l)[u,v] = "True"$.

#psudo(title: "Simple Random Path")[
  + def SRP($X$, $l$):
    + If $l=1$: return $tilde(D)_(X, l)[v,v] = "True"$ for all $v in X$ and "False" otherwise.
    + Partition $X$ into $L, R$ uniformly at random
    + $tilde(D)_(L, ceil(L/2)) = "SRP"(L, ceil(L/2))$
    + $tilde(D)_(R, floor(L/2)) = "SRP"(R, floor(L/2))$
    + return $tilde(D)_(X, l) = tilde(D)_(L, ceil(L/2)) join tilde(D)_(R, floor(L/2))$
]

The recursion is $T(l) = 2 T(l/2) + n^c => T(l) = l dot n^c = cal(O)(n^(c+1))$.

Wait $P = "NP"$? Not really. Notice that our algorithm's success is not guaranteed. Looking at the tree, it is $(1/(2^l))^(log l) = 1/2^(l log l)$.

This gives an runtime of $cal(O)^*(2^(l log l)) = cal(O)^*(2^(k log k)) = cal(O)^*(k^k)$ which is a lot, lot worse than our original $cal(O)^*((2e)^k)$ color coding algorithm.

So what do we do? Our main issue is that the randomization keeps happening. Perhaps, let's front load the randomization.

#psudo(title: "Fast Random Path")[
+ def $"FRP"(X,l)$:
  + If $l = 1$: return $tilde(D)_(X, l)[v,v] = "True"$ for all $v in X$ and "False" otherwise.
  + Set $tilde(D)_(X, l)[u,v] = "False"$ for all $u, v in X$
  + Repeat $f(l,k)$ times:
    + partition $X$ into $L, R$ uniformly at random
    + $tilde(D)_(L, ceil(l/2)) = "FRP"(L, ceil(l/2))$
    + $tilde(D)_(R, floor(l/2)) = "FRP"(R, floor(l/2))$
    + $tilde(D')_(X, l) = tilde(D)_(L, ceil(l/2)) join tilde(D)_(R, floor(l/2))$
    + $tilde(D)_(X,l)[u,v] = tilde(D)_(X,l)[u,v] or tilde(D')_(X, l)[u,v]$ for all $u, v in X$
  + return $tilde(D)_(X, l)$
]

The idea is that (based on $f(l,k)$) that we have a massive tree but we only need one subtree to succeed.

Let's say success for a node is just partitioning well, rest of the work is the job of it's children.

The probability of success of an arbitrary node in one try is $1/2^l$. Thus, the probability of failure in $f(l,k)$ tries is $(1 - 1/2^l)^(f(l,k))$.

Choose $f(l,k) = 2^l log(4 k)$.

This mke the probability of failure to be $<= 1/(4 k)$.

Thus, probability that some node of the $k$-node skeleton fails is $1/4$ by the union bound.

This, probability that none of the skeleton fails, that is our algorithm finds the path is $3/4$.

Let's now look at the running time.

$
T(l,k) &<= 2^l log(4 k) 2 T(l/2, k) + n^c\
=> T(l,k) &= 4^(l + o(l+k)) n^d\
&< 4^(k + o(k)) n^d\
&< 4^(k + o(k)) n^d
$

This gives an $cal(O)^*(4^k)$ algorithm.

The state of the art is $cal(O)^*(1.618^k)$ where $1.618$ is the golden ratio.

== Chromatic Coding
We will be looking at a class of problems that is characterized as:
#defn[
  Let $cal(F)$ be some family of graph (for example, say chordal, d-cluster, interval etc)

  *Input:* Given a graph $G$ on $n$ vertices and $k in NN$

  *Parameter:* $k$

  *Question:* Is there a set $A subset.eq binom(V(G), 2)$ of atmost $k$ adjacencies of $G$ such that $G plus.o A in cal(F)$?

  where $G plus.o A = G'$ where if $e in A$ and $e in E(G)$ then $e in.not E(G')$ and if $e in A$ and $e in.not E(G)$ then $e in E(G')$ and the other edges remain as is.
]

The general algorithm involves: coloring $V(G)$ with $q$ colors at random, such that (with good probability) for every $u v in A$, $chi(u) != chi(v)$ for the coloring we get.

This partitions $V(G) = V_1 union V_2 union dots union V_q$ where $v in V_i <==> chi(v) = i$.

If $cal(F)$ is closed under taking induced subgraphs, then $G[V_i]$ is also in $cal(F)$. Note, this is true for our examples. We exploit this property to create our algorithm.

First we ask: how many colors do we need, to color $A$ 'properly'?
+ An arbitrary graph with $n$ vertices? $n$ because of $K_n$
+ A planar graph on $n$ vertices? $4$, by 4-color theorem
+ A graph on $n$ vertices and max degree $Delta$? $Delta + 1$ by simple greedy coloring.
+ A graph on $n$ vertices with min degree $d$? $n$ by simply a clique with one out branch (leading to $d = 1$)
  #definition(title:"Degeneracy")[
  Given a graph $G$, we say it has degeneracy $delta$ if there is a $v$ vertex with degree atmost $delta$ and $G minus v$ also has degeneracy $delta$.

  For example: A tree has $delta= 1$ as we can delete a leaf and still be left with a lead.
  ]
+ A graph on $n$ vertices with degeneracy $delta$? 
  #solution[
    We form a chain $v_1, v_2, dots, v_n$ where $v_i$ has degree $<= delta$ in $G - {v_1, v_2, dots, v_(i-1)}$.

    Color greedily in reverse order: $v_n, v_(n-1), dots, v_1$.

    This won't lead to a conflict as $v_k$ has atmost $delta$ neighbors in ${v_(k+1), v_(k+2), dots, v_n}$.
  ]

This motivates:
#lem[
  Any graph $G$ on $n$ vertices with $k$ edges has degeneracy $<= ceil(sqrt(2 k))$.
]
#proof[
  FTSOC, let the above not be true. It is clear that:
  $
  "Sum of degrees" <= 2k > delta n\
  => n < (2k)/delta\
  => k <= binom(n, 2) < binom((2k)/delta, 2) 
  $

  As $delta >= sqrt(2 k)$,
  $
  k < binom(sqrt(2k), 2) < k
  $

  which is absurd!

  Thus, our initial assumption must be false. Thus, any graph $G$ on $n$ vertices with $k$ edges has degeneracy $<= ceil(sqrt(2 k))$.
]

A lemma we'll prove a bit later is
#lem[
  If the vertices of a graph $H$ on $<= k$ edges are colored uniformly at random with $q = ceil(sqrt(8 k))$, then the probability that $H$ is properly colored is $>= 2^(- sqrt(k/2))$.
]

#definition(title: [$cal(l)$-cluster graph])[
  A graph with $<= cal(l)$ components with each being a clique is called a $cal(l)$-cluster graph.
]

#definition(title: "d-cluster")[
  *Input:* Given graph $G$ and $k in NN$

  *Parameter:* $k$

  *Question:* Does there exist $A subset.eq binom(V(G), 2)$ and $|A| <= k$ abd $G plus.o$ is a d-cluster?
]

After our coloring,
#figure(image("pea-images/2-clustering.png"))
For say 2-clustering, the two clusters are divided among our vertexes.

We have $<= 2q = ceil(2 sqrt(8k))$ cliques across the color sets. 

We can make a guess for the clusters position.

There are $2^(cal(O)(sqrt(k)))$ possible guesses and only $1$ is correct.

This gives us a $2^(cal(O)(sqrt(k)))$ aka sub-exponential algorithm.

We can extend this for d-clustering.

This was solved by Alon, Lokshtanov and Saurabh where Lokshtanov and Saurabh found the randomized algorithm while Alon de-randomized it (as they wrote to him).

= Graph Minors
#definition(title: "Contraction of an edge")[
  To contract an edge $u v$:
  - Delete $u$ and $v$
  - Add a new vertex $w$ adjacent to $(N(u) union N(v)) backslash {u, v}$

We denote this as $G backslash u v$
]

#definition(title: "Minor")[
  A graph $H$ is a minor of graph $G$ if $G ~> H$
  - Vertex deletions
  - Edge deletions
  - Edge contractions
in any order. We denote this by $H succ.eq_m G$.

Equivalently, $H$ is a contraction of a subgraph of $G$.
]

Notice, we can characterize forests as graphs that don't have a triangle as a minor (as we can't introduce cycles). Sort of, some properties are preserved under taking a minor.
#exercise[
Let $H succ.eq_m G$. If $G$ has the property $\_\_\_\_\_$ then $H$ as has it:
+ No Edges - TRUE
+ Forest - TRUE
+ Tree - FALSE (delete vertex to make forest)
+ Connected - FALSE (see above)
+ $Delta(G) <= 3$ - FALSE
+ Bipartite - FALSE (take an even cycle, now contract an edge)
+ Planar - TRUE
+ $|"dominating"(G)| <= 1$ - FALSE (delete the midpoint of the star)
]

#definition(title: "Minor Closed")[
   A family $cal(F)$ of graphs is *minor closed* if $G in cal(F)$ and $H succ.eq_m G => H in cal(F)$.
]
#definition(title: "Obstruction Set")[
  The obstruction set (also called "forbidden set") of a family $cal(F)$ of graphs is the set of  all graphs $H$ such that
  + $H not in cal(F)$
  + every proper minor of $H$ is in $cal(F)$

This is denoted $"Obstr"(cal(F))$
]

#lem[
  If $cal(F)$ is minor-closed, then $G in F$ if and only if no graph in $"Obstr"(cal(F))$ is a minor of $G$.
]
#proof[
  #todo[]
]

This implies that minor-closed families are characterized by the obstruction set.

#definition(title: "Quasi Ordering")[
  A binary relation which is reflexive and transitive is called a Quasi#footnote[Can't call it Qusai ordering sadly.] ordering.

  Ex: $A$ is a subgraph of $B$ or $A$ is a minor of $B$
]

#definition(title: "Well Quasi Ordering")[
  A Quasi ordering ofer a set $cal(U)$ is a well-quasi orderng (WQO) if *every infinite* sequence $chevron.l x_1, x_2, dots chevron.r$ of elements of $cal(U)$ contains atleast one pair $x_i$ and $x_j$ with:
  $
  i <  and $x_i succ.eq x_j$
  $
]
Notice, "is a subgraph of" is not a well-quasi ordering as in the sequence of cycles $C_1, C_2, dots$, no earlier graph is a subgraph of a latter graph.#footnote[How did none of us figure this out till Prof. Philip pointed it out?!]

Robertson and Seymour proved, what was previously called Wagner's conjucture:
#thm[
  Finite Graphs are well-quasi ordered by the graph minor relation.
]

This proofs were started in 1983 with the paper "Graph Minor I" and ended in 2004 with the paper "Graph Minor XX" (and expanded till "Graph Minor XXIII").

These papers used almost half the words of the English dictionary as terms and are a gold mine of ideas. It is belived that this was delayed due to the only qualified reviewer dying due to old age.

#cor[
  Every minor closed family of graphs has a finite obstruction set.
]

Note, given $G$ and $H$, checking if $H$ minor of $G$ is NP-Hard as we can check for $C_n$ in a $n$-vertex graph which is NP-Hard as it solves Hamiltonian Path.

But if we get to fix $H$, then Robertson and Seymour showed:
#thm[
  There is a computable function $f$ and an algorithm that, given graph $H$ and $G$, check's if $H succ.eq_m G$ in time $f(|H|) dot |V(G)|^3$
]

Sadly, this is not constructive. Also, the $f$ is a tower of power of $2$'s where the height is also a tower of power of $2$'s whose height depends on $|H|$. This makes their algorithm 'galactic' as the constant is massive even for small $H$.

Notice, as planar graphs are characterized by linkless embedding (some old paper), we can use the corollary to find the finite obstruction sets. We can then use Robertson and Seymour's algorithm. We didn't even know the obstruction sets (which we now know to be 7).

This sort of gave us the proof of an algorithm existing without explictly finding it. But it does tell us that the problem is in Polytime.

= I was home for like 2-3 classes
#todo[]

= DP over Subsets
#todo[]

== Set Cover

#definition(title: "Set Cover")[
  Given: A finite universe $cal(U)$, a family $cal(F)$ of subsets of $cal(U)$ and $k in NN$.

  Question: Does there exist a subfamilly $cal(F)' subset.eq cal(F)$ with $|cal(F)'| <= k$ and $union.big cal(F)' = cal(U)$?
]
This probalem is unlikely to be FPT with $k$ as it reduces to *Dominating Set* which is W[2]-hard (for parameter $k$).

#definition(title: "Dominating Set")[
  Given: Undirected graph $G$ on $n$ vertices and $k in NN$

  Parameter: $k$

  Question: Is there a subset $S subset.eq V(G)$ of vertices, $|S| <= k$ such that $N[S] = V(G)$?
]

We can reduce to set cover by $cal(U) = V(G)$ and $cal(F) = {N[v] | v <- V(G)}$.

But dominating set has an obvious FPT algorithm on $n$ (just check all subsets!).

Does set cover have someting on $|cal(U)| = n$? Yes. We can check all subsets of $cal(F)$ in $2^(|cal(F)|)$ time. As $|cal(F)|$ is bounded by $2^n$, we have a $O^*(2^(2^n))$ algorithm.

Can we do better?

Consider that the smallest set cover has $<= n$ subsets from $cal(F)$ (as each element is in atleast one subset). This means we only need to look at $<= n$ sized sub-families. That gives an $O^*(binom(2^n, n)) = O^*(2^(n^2))$ algorithm.

But can we do better?

Let $cal(F) = {F_1, F_2, dots, F_m}$ for $X subset.eq cal(U)$ and $0 <= j <= m$, let $"dp"[X,j]$ denote the smallest size of a sub-family of ${F_1, dots, F_j}$ that covers $X$ and $"dp"[X,j] = oo$ if there is no such family.

We have the base case $"dp"[emptyset, 0] = 0$ or $"dp"[X, 0] = oo$ if $X != emptyset$.

For $j >=1$:
$
"dp"[X,j] = min("dp"[X, j-1], "dp"[X backslash F_j, j-1] + 1)
$

We can output $T[cal(U), m]$.

This has space $O^*(2^n dot m)$ and time $O^*(2^n dot m)$ which are both bounded by $O^*(4^n)$.

== Steiner Tree
#definition(title: "Steiner Tree")[
  A Steiner Tree for $K subset.eq V(G)$ a connected subgraph $H$ of $G$ with $K subset.eq V(H)$.
]
#definition(title: "Steiner Tre Problem")[
  Given: Connected graph $G$ with edge weights $w : E(G) -> RR_(>= 0)$ and a set $K subset.eq V(G)$ of terminals.

  Question: Find a Steiner Tree of $K$ with minimum total weight.
]
For $|K| = 2$, this is just the shortest path. For $|K| = |V(G)|$, this is just the minimum spanning tree.

But for intermiddiate $K$, it is NP Hard. It is known to be NP-Hard for $|K| >= 3$ for even unweighted graphs!

Why is this named Steiner Tree and not graph? As if it had cycles, we could delete edges to reduce weight.

Also, the leaves have to be terminal (but not vice versa) as otherwise, we could lose the non terminals leaf and have a Steiner Tree with lower weight.

Can we now see a $O^*(n^(f(k)))$ algorithm?

Let $H$ be a Steiner Tree on $k$. Guess $X subset.eq K$ that are leaves in $H$.

#lem[
  If a tree has $k$ leaves, then it has atmost $k-2$ vertices of degree $>= 3$.
]
#proof[
  By Handshaking Lemma and let vertices of number of degree $1, 2, >= 3$ being $k_1 = k, k_2, k_3$:
  $
  k_1 + 2k_2 + 3 k_3 <= 2(k_1 + k_2 + k_3 - 1)\
  => k_1 + 2k_2 + 3 k_3 <= 2k_1 + 2k_2 + 2k_3 - 2\
  => k_3 <= k_1 - 2 = k - 2
  $

  Thus, if a tree has $k$ leaves, then it has atmost $k-2$ vertices of degree $>= 3$.
]

Thus, $H$ has $<= |X| - 2$ vertices of degree $>=3$.

We can hence, guess the large degree vertices in $n^k$ time as well.

#thm("Cayley's Theorem")[
  There are $<= t^t$ trees on $t$ vertices.
]

Using above, we can hence solve our problem in $O^*(n^(f(k)))$ time. Hence, problem in in XP.

Dreyphus-Wagner in 1971 gave an algorithm to solve this in $O^*(3^(|K|))$ time.

Neederlof showed that $O^*(2^(|K|))$ for unweighted graph via inclusion-exclusion.

=== An _Avent la lettre_ FPT Algorithms
We may assume
+ $|K| >= 2$ as otherwise, there is not much to do.
+ Every terminal has degree $= 1$ and it's unique neighbor is not a terminal. (just add a new leaf vertex attached to the terminal and make it the terminal!)

This implies we have been given a set of things that have to be leaves and want to find a minimum weight spanning tree.

Let $H$ be an (unknown) optimal Steiner tree for $k$. Pick an arbitrary edge $x y$ of $H$ and delete it. We get two trees $H_x$ and $H_y$ .

Note, both these must have non-zero terminal nodes. Let them be $D$ and $K backslash D$ respectively.

Notice, $H_x$ is an optimal Steiner tree for $D union {x}$ and $H_y$ is an optimal Steiner Tree for for $(K backslash D) union {y}$.

Thus, to find $H$, it is enough to find, for each $D subset.eq K$ and each $v in V(G) backslash K$ the optimal Steiner tree fr $D union {v}$. Save this as $T(D, v)$. We can now report:
$
min_(x y in G,\ x,y in.not K\ D subset.eq K) T(D,x) + T(D backslash K, y) + w(x,y)
$

Problem is that some $v$ could have degree one in optimal steiner tree for $D union {v}$ for some $D$. This can't be computed by the DP table as we refer to different cardinality subsets in the recursion and can't use the same...

So we guess the first vertex $u$ in the optimum Steiner Tree for $D union {v}$ where the tree branches. Do the 'tree splitting' at this vertex $u$ and not at $v$ (possibly $u = v$).

For each non-empty $D subset.eq K$ and each $v in V(G) backslash K$, let
$
T[D, v] = "the minimum weight Steiner Tree for" D union {v}
$
Base case:
$
T[{t}, v] = "dist"(t,v)
$

Reccurence:
$
T[D,v] = min_(u in V(G) backslash K,\ emptyset != D' subset D) T[D',u] + T[D backslash D', u] + "dist"(v,u)
$

Notice, we use $O^*(2^k n) = O^*(2^k)$ space.

To compute for $|D| = i$, we take atmost $n dot 2^i$ time. Thus, our time complexity is
$
&sum_(i = 0)^k (n dot binom(k,i) 2^i)\
=& n sum_(i = 0)^k binom(k,i) 2^i\
=& n (2+1)^k quad quad "by Binomial Theorem"\
=& n dot 3^k
$

Thus, we need $O^*(3^k)$ time.

= Fast Subset Convalution
#definition(title: "Subset Convalution")[
  Given $N := {1, 2, dots, n}$ and $f, g : 2^N -> RR$; we define $f convolve g$ as:
  $
  (f convolve g)(S) := sum_(T subset.eq S) f(T) g(S backslash T)
  $
]

Doing this naively would take $O^*(3^n)$ time.

Direct FFT gives $sum_(T subset.eq N) f(T)g(S backslash T)$ in $O^*(2^n)$ time.

#definition(title:"Mobius Transform")[
  Given $f : 2^N -> R$, the forward mobius transform (MT):
  $
  (f: S |-> f(s)) ->_("MT") (F : S |-> sum_(T subset.eq S) f(T))
  $

  and the inverset mobius transform is (IMT):
  $
  (f: S |-> f(s)) ->_("IMT") (F : S |-> sum_(T subset.eq S) (-1)^(|S backslash T|) f(T))
  $
]

#thm[
$f ->_"MT" F ->_"IMT" f$
]

The proof is in the #strike("pudding") computation.

Directly computing the mobius transform would take $O^*(3^n)$ time. 

But as it turns out, we can do it in $O(2^n dot n)$ time.

Consider $f = F_0, F_1, dots, F_n$ and
$
F_0 (S) = f(S)\
F_k (S) = cases(F_(k-1) (S) quad &"if" k in S, F_(k-1) (S) + F_(k-1) (S-{k}) quad &"if" k in S)
$

We can show by induction that
$
F_k (S) = sum_(T subset.eq S inter {1,2,dots,k}) f(T union (S inter {k+1, dots, n}))
$

This can be computed in $O(2^n dot n)$ time. A similar reccurence gives $O^*(2^n dot n)$. 

#definition(title: "Ranked Mobius Transform")[
  We define Ranked Mobius Transform (RMT) as:
  $
  (f : S |-> f(S)) -->_"RMT" (F: (S, k) |-> sum_(T subset.eq S\ |T| = k) f(T))
  $

  and the Inverse Ranked Mobius Transform which goes from $(2^N times N -> R) -> (2^N -> R)$ as:
  $
  (F : (S, k) |-> F(s,r)) -->_("IRMT") (sum_(T subset.eq S) (-1)^(S backslash T) F(T, |S|))
  $
]

Note, RMT and IRMT are inverse for obvious reasons as IRMT is 0 only when $T = S$.

#definition(title: "Adithya's Operator")[
  We define $F convolve.o G$ on ranked functions as:
  $
  (F convolve.o G) (S, k) = sum_(j = 0)^k F(S, j) F(S, k - j)
  $
]
We now are ready to compute $f convolve g$.

We first compute $f, g ->_"RMT" F, G$, then compute $F convolve.o G$ and finally compute $(f star g)(S) = "IRMT"(F convolve.o G) (S)$.

#thm[
  $(f convolve g)(S) = "IRMT"(F convolve.o G) (S)$
]
#proof[
  $
  "RHS" &= "IRMT"(F convolve.o G) (S)\
&= sum_(T subset.eq S) (-1)^(|S backslash T|) (F convolve.o G)(T, |S|)\
&= sum_(T subset.eq S) (-1)^(|S backslash T|) sum_(j = 0)^(|S|) F(T, j) G(T, |S| - j)\
&= sum_(T subset.eq S) (-1)^(|S backslash T|) sum_(j = 0)^(|S|) (sum_(U subset.eq T,\ |U| = j) f(U)) (sum_(V subset.eq T,\ |V| = |S| - j) f(V))\
&= sum_(T subset.eq S) (-1)^(|S backslash T|) sum_(U, V subset.eq T,\
|U| + |V| = |S|) f(U) g(V)\
&= sum_(T subset.eq S) (-1)^(|S backslash T|) sum_(U, V subset.eq S,\
|U| + |V| = |S|) f(U) g(V) delta_(U, V subset.eq T)\
&= sum_(U, V subset.eq S,\
|U| + |V| = |S|) f(U) g(V) sum_(T subset.eq S) (-1)^(|S backslash T|) delta_(U union V subset.eq T)\
  =& sum_(U, V subset.eq S,\
  |U| + |V| = S) sum_(U union V subset.eq T subset.eq S) (-1)^(|T|)
  $

  which by inclusion-exclusion is $f convolve g$.
]

We can use this now to solve some problems.

== Chormatic Number
Given $G = (V, E)$, we define $S subset.eq V$ as
$
f(S) = cases(1 quad &"if" S "is independent", 0 quad &"otherwise")
$

Notice, $f convolve f$ being non-zero indicates 2-colorablity. Similarly, $f convolve f convolve f$ being non-zero indicates 3-colorability and so on.

Thus, we want to check $f^(convolve k)(V)$ is non-zero which takes $O^*(2^n)$ time.

We can also use this to find the chromatic number in $O^*(2^n)$ time (which is something we didn't know about till 2010).

== Dreyphus-Wagner
Instead of doing convalution on the ring $(dot, +)$, we want to do it over the semi-ring $(+, max "or" min)$ that is:
$
(f convolve g) (S) = max_(T subset.eq S) (f(T) + g(S backslash T))
$

Let $beta = 2^n + 1$

Consider $f'(S) = beta^(f(S))$ and $g'(S)=  beta^(g(S))$.

Using Fast Subset Convalution, on $f'$ and $g'$, we have:
$
(f' convolve g')(S) = sum_(T subset.eq S) beta^(f(T) + g(S ))
$

This allows us to compute the max as in base $beta$, there is no carryovers. So we can find the max position that is non-zero and we are done.

And thus, we can find the convalution on $(+, max)$ in $O^*(2^n)$ time.

We will now use this to find the minimum steiner tree.

Let $G = (V, E)$ and $k subset.eq V$ is our target set

#todo[]

= Back to Steiner Tree!
We will now look at an algorithm that gives us steiner tree in $O^*(2^n)$ time.

This was found by Lindler and uses PIE to design an algorithm.

#idea[
Given a target object $cal(T)$ which is "hard" to locate.

Define a set $cal(U) >= cal(T)$ of 'relaxed' objects that are easier to count.

Define "requirements" $A_1, A_2, dots, A_n subset.eq cal(U)$ that satisfies $T != emptyset <==> inter A_i != emptyset$.

Use $|inter_(i in [n]) A_i| = sum_(x in [n]) (-1)^(|X|) |inter_(i in X) (cal(U) backslash A_i)$.
]
== Unweighted Steiner Tree
#definition(title: "Unweighted Steiner Tree")[
  *Input:* Connected graph $G$, $K subset.eq V(G)$ (terminals) with $|K| = k >= 2$, integer $l$.

  *Given:* $k = |K|$

  *Question:* Is there a subtree $H$ of $G$ with $K subset.eq V(H)$ and $|E(H)| <= l$?
]

The motivation is the way we relaxed the notion of a path to that of a walk, maybe a relaxation could help here.

#definition(title: "Graph Homomorphism")[
  A homomorphism from graph $H$ to a graph $G$ is any function $h : V(H) -> V(G)$ such that $x y in E(H) => h(x)h(y) in E(G)$.
]

Notice, a walk with $l$ edges in a $G$ is the image of homomorphism from a path with $l$ edges into $G$.

Notice, homomorphism is preserving a local property in case of path and hence, it's easy to count!
$
"number of walks in G that start at a and have l edges" \
= sum_(b in N(a))  "number of walks in G that start at b and have (l-1) edges"
$

Linlorf obtained a similar formula for trees (although a bit more involved).

#definition(title: "Ordered Trees")[
  An ordered tree is a rooted tree in which the children of each node are ordered (first child, second child, so on ...)
]

#definition(title: "Branching Walk")[
  A branchig walk in a graph $G$ is a pair $B = (H, h)$ where $H$ is an ordered rooted tree and $h: V(H) -> V(G)$ is a homomorphism
  - $B$ is a from vertex $s in V(G)$ if $h("root of H") = s$
  - The length of $B = |E(H)|$
  - $V(B) = h(V(H))$
]
#example[
#figure(image("pea-images/branching-path.png"))
#figure(image("pea-images/branching-path-II.png"))
]

Notice, the image is connected!

#claim[Let $k in K$. $G$ has $H$ with $K subset.eq V(H)$ and $E(H) <= l <==> G$ has a branching walk $B$ from $s$ with $K subset.eq V(B)$ and length of $B$ is exactly $l$. ]
#proof[
  ($==>$) Identity map!

  ($<==$) Just look at the image of the mapping and find the spanning tree. This exists as the image is connected and thes spanning tree has $<= l$ edges.
]

And now, we kill using PIE!

Fix a terminal $s in K$. Let $k' = K backslash {s}$.

Relexed objects $cal(U)$: All branching walks of length $l$ from $s$.

Requirements: For each $v in K', A_v = {B in cal(U), v in V(B)}$.

We need to check: is $inter_(v in K') A_v != emptyset$

$
|inter_(v in K') A_v|  = sum_(X subset.eq K') (-1)^(|X|) |{B in cal(U); V(B) inter X = emptyset}|
$

Fix $X subset.eq K'$. Let $G' = G - X$. 

For $a in V(G')$ and $0 <= j <=l$:
  $
  c_j (a) := "the number of branching walks of length j from a in G'"
  $

  We now use the fact we had numbered the children!
  $
  &c_0 (a) = 1\

  j>=1: &c_j (0) = sum_(t in N_G' (a)) sum_(j_1 + j_2 = j-1) c_(j_1) (a) times c_(j_2) (t)
  $

Putting this together, we have steiner tree in $O^*(2^n)$ time and polynomial space.

= Tree Width
This was one of the notions introduced in the 25 papers proving graph minor relation is well-quasi ordered. Although, similar ideas were already present in graph theory. It is roughly 'how close a graph is to a tree'.

We are interested in it as a lot of NP Hard problems are FPT on graphs with bounded tree-width. For example: (weighted) vertex cover is solvable in $O^*(2^("tw"(G)))$ and $"tw"(G) <= "VC"(G) + 1$ and is in practice a lot smaller.

Hans Badleender used to publish papers with like 20-30 problems solved with tree-width in one paper. One could use 'tree-width' as his middle name.

At some point Bruno Courcelle got pissed off and decided to shut down this pipeline by proving
#thm[
  Every graph problem that can be expressed in $"MSO"_2$ as a formula $phi$ can be solvd in time $f("tw"(G), |phi|) dot O(n)$ on graph $G$ with $n$ vertices.
]

While powerful, this is a meta theorem and hence, gives really crude bounds ($2^2^2^dots$ where height is the tree-width), so quite a lot of papers first put a problem in FPT using Courcelle's theorem and then find better bounds.

Also, tree-width allows us to get sub-exponential algorithm on planar graphs. By some meta theorem, we can show that there is $O^*(2^(O(sqrt(k))))$ algorithm for planar vertex cover. This was later lifted to genus $G$.

So why is this useful? There is a library LIGAND that is 9712 organic compounds that turn up a lot in chemistry. The tree width of anything on that database was $<= 4$ with only one molecule having it be $4$. As nature, in some sense is simple and is not addversarially trying to screw our algorithms.

For a C programme, Thorup proved that the control flow graph (directed graph where the vertices correspond to the lines and there is an (directed) edge between 2 vertices $(i,j)$ if there exists some invocation of the programme where $i -> j$).

#definition(title : "Weighted Vertex Cover")[
  *Input:* Undirected graph $G$, weights $w: V(G) -> NN$

  *Output:* The least weight $W(S) = sum_(s in S) w(s)$ of a vertex cover $S$ of $G$
]

We can solve this trees in polytime. Choose a root $r$ and let $"dp"[v][p], "dp"[v][d]$ be the min weight vertex cover on the subtree rooted at $v$ where $v$ is *picked* in the vertex cover and $v$ is *dropped* in the vertex cover respectively.
$
"dp"[v][p] = sum_(c in "children of" v) (min "dp"[c][p], "dp"[c][d])\
"dp"[v][d] = sum_(c in "children of" v) "dp"[c][p]
$

And we report the answer as $min("dp"[r][p], "dp"[r][d])$.

Let's now consider this problem on a grid $k times N$ where $k < N$.

Can we solve this in $O^*(2^k)$ time?

#figure(image("pea-images/grid.png", height: 35%))

For each subset $S$ of $C_i$ store: the least weight of a vertex cover of $G[C_1 union C_2 union dots union C_(i)]$ that intersects $C_i$ exactly as $S$.

This immidietly gives us a $O^*(2^k dot 2^k) = O^*(4^k)$ algorithm.

Basically, if we have a small seperator, then we can use a DP style approach.

#definition(title: "Path Decomposition and Path Width")[
A *path decomposition* of a graph $G$ is a sequence $langle B_1, B_2, dots, B_r rangle$ of subtree of $V(G)$, each bag $B_i$ such that:
  1. Vertex coverage: every vertex is in some bag
  2. Edge coverage: for each edge $(u, v)$ there is a bag that contains both $u$ and $v$.
  3. Connectivity: For each vertex $v$, the set of bags that contain $v$ appear consecutivly in the sequence.

The *width* of this path decomposition is $max_i |B_i| - 1$.

The *pathwidth* of a graph $G$ is the least width of a path decomposition of $G$.
]

Finding the pathwidth is NP Hard. Although, there are some polynomial time approximation algorithms.

#cor[
The path width of a path is $1$.
]
#proof[
  Consider a path $v_1 - v_2 - dots - v_n$. Now, we can path decompose as $(v_1, v_2) - (v_2, v_3) - dots - (v_(n-1), v_n)$.

  This gives a path width of $1$. 
  
  Note, we can't have lower as every edge needs to be in a bag so atleast one bag needs to have $2$ vertices, that is size $2$.
]

For grids, we can have a path decomposition of width $2k - 1$ by sliding window and $k$ by slithering a snake across column + 1 vertice in the next column.

What is the algorithmic use? We can do a DP over the subsets of the bags (the exact intersection of the solution of everything before it).

In tree width, we will just do it with trees. Notice, trees can have massive path widths (consider a binary search tree).

#remark[
  Note, a plannar graph can have a tree width $tilde sqrt(n)$ as we can always find a seperator of that size.

  But this is not that small...(in some way, grids are the worst as they meet $sqrt k$).
]

#todo[Missed a class :sad]

#definition(title: "Tree Decomposition")[
  A tree decomposition of a graph $G$; $cal(T) = (T, cal(B))$ where $T$ is some tree and $cal(B)$ is a collection of bags $B_i subset.eq V(G)$, with one bag per node $t$ of $T$. These satisfy
  - vertex coverage
  - edge coverage
  - connectivity (alll the bags that contain any one vertex $v$ hang from a subtree of $T$)
]

Note that tree-width is preserved under taking minors (can be explictly checked). This implies ${G, "tw"(G) <= k}$ for any fixed $k$ is a minor closed family.

#thm[
$
"tw"(K_(n)) = n-1
$]
#proof[
  #defn[
  We say a set system has Helly property if in universe $cal(U)$, the set system $S_i subset.eq 2^(cal(U))$.

  If for every $i != j$, $S_i inter S_j != emptyset$ then $inter.big_(i=1)^n S_i != emptyset$.
  ]

  Consider a tree $T$. We claim the vertex set of the subtree of the tree have the Helly Property.

  Now if we set up $S_i = {"bags in tree decomposition containing" v_i}$. By edge coverage, the intersection is non-empty between any two and hence, we can find an intersection which has to have all the vertices. Thus, tree-width is $n-1$.

  Alternatevly, consider that we have $2$ or more nodes in the tree decomposition. Then, let a parent $p$ have a leaf $l$. If $B_p supset.eq B_l$, delete $l$.

  If not, then $exists v "s.t." v in B_l, v in.not B_p$, then all neighbors of $v$ have to be in $B_l$ by connectivity. Thus, $B_l$ has width $n-1$.
]

A grid of $k times k$ can be show to have treewidth $k$. Hence, in some way, cliques and grids obstruct small treewidths.

#definition(title: "Seperation")[
  A sepearation of a graph $G$ is a pair $(Y, Z)$ of vertex subsets with:
  - $Y union Z = V(G)$
  - no edge in $G$ between $Y backslash Z$ and $Z backslash Y$.

Then $Y inter Z$ is the corresponding seperator.
]

Let $(T, {B_t}_(t in V(T)))$ be a tree decomposition of $G$ and let $a b$ be an edge of $T$. $T - a b$ is $2$ trees. $T_a in.rev a$ and $T_b in.rev b$.

Let $V_a$ be the union of bags of $T_a$, $V_b$ that of $T_b$.

Then: 
#thm[$(V_a, V_b)$ is a seperation of $G$ with seperator $B_a inter B_b$.]
#proof[
Notice, $V_a union V_b = V(G)$ by vertex coverage.

If $u in V_a backslash V_b$ and $v in V_b backslash V_a$. Note, $u$ must have it's entire subtree in $T_a$ as otherwise $u in V_a backslash V_b$ would be false. Similarly for $v$.

Thus, $u, v$ can't share a bag. Thus, $u v in.not E(G)$.

Thus, $(V_a, V_b)$ is a seperation of $G$ with seperator $B_a inter B_b$.
]

Let $t$ be a node of $T$ and let $T_1, T_2, dots, T_l$ be the components of $T - t$. For every $i != j$, every path in $G$ from vertex in that apprears only in the bags of $T_i$, to a vertex $v$ that appears only in the bags of $T_j$, passes through $B_i$.

#thm[If $"tw"(G) <= k$ then $G$ has a vertex of degree $<= k$.]
#proof[
  #todo[easy-peasy!]
]

#cor[
  Graphs of tree-width $<= k$ are $<= k$ degenerate, $k+1$-colorable and have atmost $k n$ edges.
]

Note, this tells that even if our algorithm has edges in runtime, we can still talk about it in terms of vertices (as number of edges is linear in $n$) given bounded tree-width.

Note, this doesn't go the other way. A simple counter example is the grid graph which is $2$-degenerate but doesn't have bounded tree-width.

Finding the tree decomposition is NP complete. Formally, we define this problem as given $G$ and $k$, we have an algorithm that finds the tree decomposition of width $<= k$ (or a bit more) or report $"tw"(G)>k$.

In 1991, it was solved $<= k$ in $O^*(2^(O(k^3)))$. This would crash on $k = 3$(!)

In 2016, it was solved for $<= 5k + 4$ in $O^*(2^(O(k)))$.

In 2021, it was solved for $<= 2k+1$ in $O^*(2^(O(k)))$.

And in 2023, it was solved for $<= k$ in $O^*(2^(O(k^2)))$.

Open problems: We don't know if Planar tree-width is NP hard..

#todo[
  Vertex cover parametrized by Tree Width.
]

== Courcelle's Theorem


#example(title: "First Order Logic")[
   Given an underlying set be the vertices of graph $G$. $"adj"(u,v) = "True"$ if $u v in E$ and $"false"$ otherwise.

   $forall u exists v "adj"(u,v)$ is first order form of 'there is no isolated vertex'.
]

#example(title: "3 Colorability in Prop Logic")[
  Given graph $G$, set up the variables for vertex $v in V$ and color $i in {1,2,3}$; let $x_(v,i) = "true" <==>$ $v$ gets color $i$.

  Then $G$ is 3-colorable $<==>$ the following is satifiable:
  $
  (and.big_(v in V(G)) (x_(v,1) or x_(v,2) or x_(v,3))) and and.big_(u v in E(G)) (and.big_(i=1)^3 (not x_(u,i) or not x_(v, i)))
  $
]

#definition(title: "Second Order Logic")[
  Variables can now refer to relation over the domain.
]

#definition(title: "Monadic Second Order Logic")[
  It restircts Second Order Logic by restraining us to only talk about unery (aka subsets) relation.
]

#example(title: "MSO")[
  Given a graph $G$ and predicate $"adj"(u,v) = u v in G$.

  $
  "reach"(u,v) = forall_X [(u in X and and.big_x and.big_y ((x in X and "adj"(x,y)) => y in X)) => v in X]
  $
  where $X$ rages over subsets of $V(G)$ and $u,v,x,y$ over the elements of $V(G)$.

  $
  "connected"(G) : forall_(x, y) "reach"(x,y)
  $
]

$"MSO"_2$ allows us to quantify only over edges, vertices, set of vertices and edges.

#example[
  $X subset.eq V(G)$
  $
  "indSet"(X) = or.big_(u, v in X) not "adj"(u,v)
  $
  
  $
  "3-Col"(X) = "kabhi toh likh hi dunga :|"
  $
]

#thm[
  Every graph problem that can be expressed in $"MSO"_2$ as a formula $phi$ can be solved in time $f("tw"(G), |phi|) dot O(n)$ on graph $G$ with $n$ vertices.
]

Sadly, $f$ is non-elemntary and fast growing so this is not practical, other than putting problems into FPT. Here non-elementary means that no tower of exponential bounds $f$. So it is really not practical and it is a classification tool.

== Diameter
Let $G$ be connected graph with diameter $D$ ($"diameter" = max_((x,y) in V times V) "dist"(x,y)$).

#lem[
If $G$ has a vertex cover of size $<= k$ then $D <= 2k + 1$
]
#proof[
#todo[]
]

#lem[
  If $G$ has a dominating set of size $<= k$, then $D <= 3k + 1$
]
#proof[
  #figure(image("pea-images/dominating-diameter.png"))

  Note, no member of the dominating set may dominate more than $3$ vertices of the path $u ~> v$ (otherwise, we can short circuit).

  Thus, $D <= 3k + 1$.
]

If $"tw"(G) = t$, we can solve vertex cover of $(G, k)$ in time $O^*(2^t)$.

Can we combine this result to find a vertex cover?

We would like a result along the lines: If diameter $<= D$ then $"tw"(G) <= f(D)$.

Sadly this doesn't hold in general graph. A clique has diameter $1$ but $"tw" = n - 1$.

But, the story is different on planar graphs.

#thm(title: "The Diameter-Treewidth property of Planer Graphs")[
  A connected planar graph $G$ of diameter $D$, has tree width at most $3 D$, and a tree decomposition of $G$ with width $<= 3D$ can be computed in polynomial time. 
]

#definition(title: "Planar Dominating Set")[
  *Input:* Connected planar graph $G$, $k in NN$.

  *Parameter:* $k$

  *Question:* Is there a set $S subset.eq V(G)$, $|S| <= k$, such that $N[S] = V(G)$?
]

#psudo(title: "Planar Dominating Set")[
  + Find the diameter $D$ of $G$.
    + If $D >= 3k + 1$ return No
  + $D <= 3k +1$, find a tree decomposition of width $<= 9k + 3$
  + Solve using $O^*(3^t)$ DP
]

This is $O^*((3^9)^k)$ solution. Clearly, this just gives the classification (and is not practical).

The diameter is sort of a linear object. Would maybe looking at a 2-D object help more?

+ A $t times t$ grid has tree width exactly $t$.
+ If $G$ has a $t times t$ grid as a minor, then $"tw"(G) >= t$

#thm(title: "Robertson, Seymour, Chekuvi, Chuzey, Tom")[
  There is a polynomial function $g$ such that every graph of treewidth $> g(t)$ contains the $t times t$ grid as a minor.
  - Robertson, Seymour: astronomically large $g$
  - R, S and Thomas: $g = 2^(O(t^5))$
  - CRT: $g(t) = O(t^9 "polylog"(t))$
  - $g(t) = Omega(t^2 log t)$
]

The last is 'tight' in the sense we can show some graphs need $t^2 log t$.

#thm[
R,S,T, Gu, Fomok showed that for every planar grph with treewidth $>= 9t/2$, has the $t times t$ grid as a minor.

For every $epsilon > 0$, there is an $O(n^2)$ algorithm that given planar $G$ finds a tree decomposition of $G$ with width $<= (9/2 + epsilon) t$ or a $t times t$ grid minor.
]

#cor[
Let $G$ be a planar graph on $n$ vertices, then $"tw"(G) <= 9/2 ceil(sqrt(n))$.
]


This gives us sub-exponential algorithms wrt $n$ for anything that was exponential wrt treewidth.

Planar Vertex cover:
+ Every vertex cover of the $t times t$ grid has size $>= floor(t^2/2)$.
+ We can solve vertex cover in $O^*(2^t)$ time given a tree decomposition of width $t$.
+ If $H$ is a minor of $G$, then $|"VC"(H)| <= |"VC"(G)|$.

So putting $1$ and $3$ together, If$|"VC"(G)| <= k$ then $G$ has no $t times t$ grid minot with $floor(t^2/2) > k$.

How do we combine this to form an algorithm?
#psudo[
  + Let $t = sqrt(2k) + 1$
  + Look for large grid minor of $G$
  + If $G$ has a $t times t$ grid minor, return No
  + Else: tree decomposition of width $O(t) = O(sqrt(k))$
  + Tree Width DP: $O^*(2^(O(sqrt(k))))$.
]

= Hardness
#table(
  columns: 3,
  [*What we show*], [*What it rules out*], [*Assuming*],
  [Para NP Hard], [even an XP algorithm], [P $!=$ NP],
  [W[1], W[2], W[t] hard], [FPT, kernals], [FPT $!=$ W[1]],
  [FPT, no polynomial kernals], [polynomial kernels], [NP $subset.eq.not$ coNP/Poly ($equiv$ CoNP $subset.eq.not$ NP/Poly)],
  [Polynomial kernals at best $O(k^c)$], [kernals of size $O(k^(c - epsilon))$], [NP $subset.eq.not$ coNP/Poly ($equiv$ CoNP $subset.eq.not$ NP/Poly)],
  [linear kernals, size $<= alpha k$], [Kernals of size $(alpha - epsilon) k$], [P $!=$ NP]
)
#example[
  Consider $k$ path problem with instances $(G_1, k), dots, (G_t, k)$ can be reduced in polytime to $(G, k')$ where $G$ is union of $G_i$ and $k' <= k$.

  If $(G,k')$ is YES $<==>$ at least one of $(G_i, k)$ is YES.

  This implies $k$-Path has no poly kernals unless CoNP $subset.eq$ NP/Poly.

  The argument is not obvious and took a paper but the idea given is or combining and allows us to show hardness of kernalization. Will look at it in more detail later.
]

#definition(title: "Parametrized Reduction")[
  A _parametrized reduction_ from A to B is an algorithm that maps each instance of $(x,k)$ of A to an instance $(x',k')$ of B, such that:
  - the reduction algorithm runs in $O^*(f(k))$ for some computable $f$.
  - $|x'| <= "poly"(|x|) f(k)$ for some computable $f$.
  - $k' <= g(k)$ for some computable $g$.
  - $(x,k)$, YES in A $<==>$ $(x',k')$, YES in B
]
\
#conj(title: "The W Hierarchy")[
  $
  "FPT" subset.eq W[1] subset.eq W[2] dots subset.eq "XP"
  $
]
We know $"FPT" != "XP"$ as a corollary of Time Hierarchy Theorem. We just don't know where the seperation happens. The current assumption is:  $"FPT" subset.neq W[1] subset.neq W[2] dots subset.neq "XP"$.

#remark[
  W stands for 'Weft' which are the horizontal threads in loom. The verticle threads are stationary and the horizontal ones move.

  We get this term from *boolean circuits*.

  A boolean circuit#footnote["Arvind will chase me out of this place if he hears me introduce boolean circuits like this" - Prof. Philip] is a directed acyclic graph where every node is labeled with $and$ or $or$.

  There is also one output node and all the leaves are the input nodes.

  The depth is max distance from leaf to output.

  The fan in of a node is indegree/number of inputs. We call nodes with unbounded fan-in 'large' and others 'small'.

  Now, weft is the minimum number of large nodes on any path.
]

#definition(title: "Weighted Circuit Satisfiability (WCS)")[
  Given a circuit $C$, $k in NN$, does $C$ have a satisfying assingment of weight $k$ (that is with exactly $k$ input gates set to $1$)?

  Parameter: $k$
]

For $t in NN$, $W[t]$ is the set of all parametrized reduction to WCS, where the reduced instance has weft atmost $t$ and depth at most some constant.

Sort of: weight $k$ is equivalent to choose $k$ things from the input and weft is how many 'unbounded checks' do we need to check is choice?

#example(title: "Independent Set")[
  One input $x_v$ per vertex. $x_v = 1$ means $v$ is chosen in the independent set.

  We can check this as:
  $
  and.big_(u v in E(G)) (not x_u or not x_v)
  $

  #todo[draw]

  Notice, there is only one unbounded node in this circuit. Thus, any path has weft $1$. Thus, Independent Set $in W[1]$.

  We can also show independent set is $W[1]$-Hard (that is any weft 1 circuit can be reduced to independent set).
]

#example(title: "Dominating Set")[
  $x_v = 1 <==>$ $v$ is in the dominating set.

  We can check this as:
  $
  and.big_(v in V) or.big_(u in N[v]) x_u
  $

  #todo[draw]

  This clearly has weft 2.

  And as it turns out, Dominating Set is $W[2]$-hard as well.
]

While most of the evidence for why $W[1]$ is not in FPT is just 'smart' people have tried and failed, there is 1 piece of better evidence.

In 1997, it was shown that Turing Machine Quick Acceptence (given a turing machine $T$, $k in NN$ and input $i$; does $T$ accept $i$ in $k$ steps?) is $W[1]$ hard. As the turing machine could be non-deterministic, we sort of belive it is not in FPT.

Finally, till a few weeks ago, ETH implies $"FPT" subset.neq W[1]$ but now that ETH is false, we don't know much.

== Kernalization Hardness
If both a primal problem with parameter $k$ and duel problem with parameter $n-k$ are in FPT (say planar vertex cover and planar independent set), then we can say some things about kernal sizes.

#thm[
  Let $pi, pi'$ be dual problems on graphs in the following sense: $(G,k) in pi <==> (G, n - k) in pi'$ when $n = |V(G)|$ and $pi, pi'$ are NP hard.

  If $pi$ has a kernel with alpha k vertices and $pi'$ has a kernel with $alpha' k'$ vertices where $(alpha - 1) (alpha' - 1) < 1$ then P = NP.
]

#cor[
  Planar independent set has a kernel with $4k$ vertices, so planar vertex cover has no kernel with $(4/3 - epsilon) k$ vertices.

  Planar vertex cover has a kernal with $2k$ vertices, so planar independent set has no kernel with $(2 - epsilon) k$ vertices.
]

However, this is a rare sight as there are very few problems where we are interested in both it's primal and duel.

But, the star problem is $k$-path. We had a FPT but nobody was able to find a 'good' kernel.Nobody was able to prove that it doesn't exist.

The following assumption gave us machinary to do so: $"coNP" subset.eq.not "NP" slash "Poly"$ (where the latter is a turin machine that accpets a NP language with help of one advice string of length polynomial in the input) or $"PH" = Sigma_P^3$.

How does this have anything to do with Kernalization?

Consider $t$ many instances of the same problem $I_1, I_2, dots,I_t$ and $|I_j| << t$.

Say we have a polytime algorithm that in $n + t$ time reduces to $I^*$ where:
$
I^* in pi <==> or.big_(j=1)^t (I_j in pi)
$

This seems unlikely. And people were able to show that inverting this, if it were possible, we could solve coSAT with polynomial advice.


#definition(title: "OR-Composistion")[
  An OR-Composistion of a parametrized problem $Q$ is an algorithm that given instances $(x_1,k), (x_2, k), dots, (x_t, k)$ of $Q$, takes time polynomial in $O((sum_i |x_i|) + k)$ and outputs one instance $(x^*, k^*)$ of $Q$ such that :
    1. $(x^*, k^*) in Q <==>$ at least one $(x_i, k_i) in Q$.
    2. $k^* <= "poly"(k)$ 
]

#thm[
  If the unparameterized version of $Q$ is NP-hard, and $Q$ has an OR-composition then $Q$ has no polynomial kernel unless $"coNP" subset.eq "NP" slash "Poly"$.
]

#todo[k-path ka or-Composistion]

In 2012, people showed that AND-composition also works.

And once, all this is established, we can work by reduction where the size of kernals don't blow up beyond polytime.

== Finer Bounds on Kernerls
Say two players *Alice* and *Bob* are playing a game.

They want to together determine if $x in L$.

- Alice has the input $x$ and can do $"poly"(x)$ work. Needs to know the answer at the end.
- Bob is all powerful and can compute anything.

What could be a simple strategy? Send full $x$!

We define the cost of the language to be the number of bits Alice needs to send to Bob to get the answer.

#thm[
  Vertex cover has no protocol of cost $O(n^(2 - epsilon))$ unless $"coNP" subset.eq "NP" slash "Poly"$
]

And why does this tell about kernel? Cause Alice could pre-process the kernelization.