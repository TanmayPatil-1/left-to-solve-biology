import Statements.«group-testing-hu-hwang-wang-cutoff»

/-!
# When an individual scan is optimal for adaptive OR tests

There are exactly d marked items among n. In the worst case, a correct
adaptive strategy needs n−1 tests whenever

* 9n ≤ 25d, or
* 5n + 25 ≤ 14d.

See `TripleBound.exact_scan`. In particular, the witness for the reviewed
Left to Solve statement is c = 25/9. The first inequality gives,
for example, M(36,100) = 99. The second reaches n = 2.8d−5 whenever that
is integral. The main theorem assumes a known count.

`savings_bound` bounds the possible improvement over n−1 outside this
range. `through_nine` shows that at most one test can be saved when
d ≤ 9 and n ≤ 3d. In particular `nine_in_twenty_seven` gives the lower
bound 25. This file does not assume or verify any external 25-test tree.

For an upper bound, `triple_strategy` uses pools of at most three and
needs at most min(n−1, 2d + ⌊(n−2)/3⌋) tests. In particular, `beyond`
saves a test whenever n > 3d and d > 0. The exact optimum under a cap
of two is min(n−1, ⌊(n+3d)/2⌋−1) for 0 < d < n. See `pair_optimum` and
`cap_separation`. For instance, at d = 10 and n = 46 a cap of two requires
37 tests, while a cap of three allows 34. This comparison does not need
a matching lower bound of 34 for unrestricted tests.

## What if the count is uncertain?

`Adjacent.same_limits` compares two promises on the same population.
A strategy that must handle either d−1 or d can be turned into one that
handles every count from zero to d. It retains bounds on depth, pool
size, positive answers and the number of times each item is used.
The strategy may change. This holds for 1 ≤ d ≤ n, with any positive
pool cap. The converse follows by restricting the inputs.

More precisely, `Adjacent.extend` pays for each new path on D with a
single original path on a d-set B containing D. The same B works for
every nonnegative integer charge depending on the pool and its answer,
provided a miss costs no more than a hit and a singleton hit costs no
more than a hit on a pool containing it. `Adjacent.complete` also
allows an upward closed family, such as several previous positive pools.

For any count up to d, `pair_at_most` gives the exact cost under a cap of
two as min(n, ⌊(n+1+3d)/2⌋−1) for 1 ≤ d ≤ n. Under a cap of three,
`triple_at_most` gives at most min(n, 2d + ⌊(n−1)/3⌋). For 1 ≤ d ≤ 5,
n divisible by three and n ≥ 3d+3, the latter is optimal under the cap
by `triple_optimum_at_most`. These are worst-case bounds throughout.

For example, `batch_96` proves the following for 96 items.

* Exactly 35 marks require 95 tests. Either 34 or 35 requires 96.
* Up to four marks require exactly 53 tests with pools of size at most
  two, or exactly 39 with pools of size at most three. Both lower bounds
  already hold for the promise of three or four marks.

This is a model of noiseless binary tests. A hard upper bound on the
count differs from an estimate of prevalence. The results do not
account for dilution, classification errors or delays between tests.

## Proof guide

1. An individual scan supplies the upper bound and makes the set of
   achievable costs nonempty. For the lower bound, keep a live set U
   with d marks, g unmarked items, and a list of e pools required to contain
   marks. They can overlap. Each has size two or three, with k pairs.
   `Short` describes forbidden combinations of these counts and depth h.
2. A positive pair disjoint from the other pools can be removed at the cost
   of one test and one mark. The first test touching it can be answered
   positively by a suitable lift of the smaller input. `pair_drop` also
   handles paths that avoid the pair. For an overlapping pair, fixing a
   shared mark releases at least two pools.
3. With only triples, stop when 2g+5e ≥ 7d or e = d. When the triples
   cannot fit disjointly, fix a shared mark. Otherwise an exchange argument
   bounds the number of inputs below by the disjoint count. Write r = d−e
   and m = g−e. Choosing one or two marks per triple already gives
   3^e times choose(m+r,r) inputs. `volume` includes three-mark choices too.
4. At this boundary 7r ≤ 2m ≤ 7r+6. Write b = 4d+g−2(h+e+2).
   The near estimate with b ≤ 48 reduces to m < 237. In the squared
   comparison, adding a triple multiplies the simple lower bound by 9
   and the required bound by 8. When the exact volume still does not
   suffice, `Edge.exclude` handles the eight remaining rows. A test of at least four live items has
   too many positive inputs. A test touching an existing triple has too
   many inputs on one side, by separating the shared label. A fresh test
   of size at most two has too many negative inputs. Only a fresh triple
   can require another step, and there are just four continuation rows.
   For the long estimate, the successive ratios of choose(9u,2u)^8 / 2^(55u)
   are monotone and cross one at u = 254. Seven residue estimates finish
   that argument. The supplementary bound `Small` uses the full volume
   at ten boundary cases.
5. Away from the boundary, answer a test on three or more live items
   positively, retaining any triple in it. For smaller tests, use shared
   incidences, a positive pair, a fixed mark, or a negative answer.
   When a negative answer would shrink two triples to pairs, the tested
   items x and y each occur just once. On the critical boundary, count
   inputs with x marked (y arbitrary), then those with x unmarked and y
   marked. With s = d+g−2e these give at least
     3^(e−2) (4 choose(s+1,d−e) + choose(s,d−e))
   inputs taking the positive branch. The integer comparison in
   `hit_arithmetic` shows that branch has too few leaves. Hence a correct
   short tree could never make that test there. See `safe_miss`.
   Every move strictly reduces depth or, if depth stays the same, the live
   population. Thus `no_flaw` rules out every forbidden state.
6. For the upper bound, begin with a triple and then test a pair at
   each step, reusing the last item and adding a fresh one. With 2d hits
   only the alternating assignment remains (`Spine.saturation`). A pair
   miss rules out two items. The preceding hit identifies one mark,
   possibly after resolving the initial pair. Deleting those three items
   lets us keep all but the last two hits. In `Path.Reach`, each retained
   hit pays for one step in the smaller problem. A separate recurrence
   for pairs uses the fact that pair contraction preserves the pool cap.

7. To recover an unknown count, recurse whenever at least d labels
   survive a negative answer. Otherwise extend the survivors to a set B
   of size d. In the positive subtree, B and B with one uncertain survivor
   deleted must be distinguished. Each such deletion needs its own
   positive test on the path of B. Those tests pay for scanning the
   uncertain survivors after the negative answer. This argument also
   applies when just some of the survivors are known to be marked.
8. To transfer lower bounds in the other direction, leave one of n+1
   labels untested. A strategy for d−1 or d on the other n determines
   this label too, by the known total on n+1. See `Shift.one_more`.
   With a pool cap of three, i negative answers rule out at most 3i
   labels. Restrict to a smaller live instance by `capped_lower`.
   For instance, 27 misses reduce the 97-label problem to 16 labels.
   Four marks there need 12 tests, giving 27+12 = 39.

## Context and credit

The strategy model is the one reviewed in biology PR 1390, from PR 55.
The argument uses the positive-pair principle of Leu (Lemma 2.7,
doi:10.1017/S1446181108000175). See also Wu and Peng
(doi:10.5281/zenodo.25121706) and Darby Bailey's positive-pool and
private-endpoint arguments (biology desk notes 13160 and 13972). For
the stronger positive-branch count see in particular Bailey, darbybailey-5,
"How the finite exclusions are certified".
This proof develops integer bounds for triples and pairs directly on the
reviewed trees. No bound from those sources is an input to the proof.

For prior cutoff work see AkiRA-COM-FP's biology PR 163, NickPlaysCrypto's
PR 92 and gith-research/certificates/cutoff/Inclusive262.lean. Several
research notes, including the notes cited above, give larger ratios by
other methods. No numerical priority claim is intended. For (9,27) see
NickPlaysCrypto's biology PR 933, Yolanda101's minimax-group-testing,
Darby Bailey's "Nine marks among 27 labels require exactly 25 adaptive OR
queries", and C. D. Spergel (doi:10.5281/zenodo.25603911).

The capped strategies follow TanmayPatil-1, biology desk note 21600,
Section 2 (fork commit 2acfbc71772a1885540a998bf02cb1663e50e57a).
For the triple followed by a pair sharing one item, see also Bailey,
darbybailey-2, Sections 5–6. For the cutoff with a cap of two see
Fischer, Klasner and Wegener (doi:10.1016/S0166-218X(98)00119-X).

There is substantial overlap with the finite and capped results of
pphy96826-coder, A-Boundary-Problem-for-Group-Testing (691f04eb),
including a separate Lean proof of the exact value at (9,27) and
stronger results under pool-size limits. See lean/README.md there.
The all-count lower bound here uses the reviewed Finset model directly.

For exact and upper-bounded counts, see F. K. Hwang's equivalence for
nested procedures (1978, doi:10.1137/0134030) and the one-additional-test
bound of Hwang, Song and Du (1981, doi:10.1137/0602045). The two promises
in `Adjacent.extend` have the same population size and include both
adjacent top counts. The completion proof adapts the sibling-branch
argument in pphy96826-coder's "One adaptive group-testing tree for several
defective counts" (supplements/layers). That paper treats separated
families, including counts of one parity. Here the two adjacent counts
supply an extra input on the positive branch. This permits a distinct
witness for every uncertain item and the simultaneous path-cost bound.
For stronger exact-count formulas with pools of size at most three,
see supplements/sparse there. The numerical examples here are
consequences of the formal results, with no priority claim for a table.
-/

namespace TripleBound

open Bio.group_testing_hu_hwang_wang_cutoff

def Hits {n : ℕ} (H : List (Finset (Fin n))) (D : Finset (Fin n)) : Prop :=
  ∀ S ∈ H, (S ∩ D).Nonempty

def Fits {n : ℕ} (U : Finset (Fin n)) (d : ℕ) (H : List (Finset (Fin n))) (D : Finset (Fin n)) : Prop :=
  D ⊆ U ∧ D.card = d ∧ Hits H D

def Legal {n : ℕ} (U : Finset (Fin n)) (H : List (Finset (Fin n))) : Prop :=
  ∀ S ∈ H, S ⊆ U ∧ S.card = 3

def Tests {n : ℕ} (U : Finset (Fin n)) (d : ℕ) (H : List (Finset (Fin n))) (T : Tree n) : Prop :=
  ∀ D, Fits U d H D → T.run D = D

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff

/-- A bound on the cardinality of every query, including on unused branches. -/
def Capped {n : ℕ} (b : ℕ) : Tree n → Prop
  | .leaf _ => True
  | .node Q Y N => Q.card ≤ b ∧ Capped b Y ∧ Capped b N

end TripleBound

namespace TripleBound

open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- A strategy for every input satisfying P with maximum pool size b
and depth at most h. -/
def Plan {n : ℕ} (b h : ℕ) (P : Finset (Fin n) → Prop) : Prop :=
  ∃ T : Tree n, Capped b T ∧ T.depth ≤ h ∧ ∀ D, P D → T.run D = D

theorem Capped.mono {n b b' : ℕ} {T : Tree n} (cap : b ≤ b') (ct : Capped b T) :
    Capped b' T := by
  induction T with
  | leaf => exact True.intro
  | node Q L R ih ir =>
    rw [Capped] at ct ⊢
    exact ⟨ct.1.trans cap,ih ct.2.1,ir ct.2.2⟩

namespace Plan

theorem weaken {n b h b' h' : ℕ} {P P' : Finset (Fin n) → Prop}
    (p : Plan b h P) (cap : b ≤ b') (budget : h ≤ h') (sub : ∀ D, P' D → P D) :
    Plan b' h' P' := by
  obtain ⟨T,ct,ht,ok⟩ := p
  exact ⟨T,Capped.mono cap ct,ht.trans budget,fun D a => ok D (sub D a)⟩

theorem known {n b h : ℕ} {P : Finset (Fin n) → Prop} (A : Finset (Fin n))
    (uniq : ∀ D, P D → D = A) : Plan b h P :=
  ⟨.leaf A, True.intro, Nat.zero_le h, fun D a => (uniq D a).symm⟩

theorem branch {n b h : ℕ} {P : Finset (Fin n) → Prop} {Q : Finset (Fin n)}
    (paid : 1 ≤ h) (size : Q.card ≤ b)
    (yes : Plan b (h-1) (fun D => P D ∧ (Q ∩ D).Nonempty))
    (no : Plan b (h-1) (fun D => P D ∧ Disjoint Q D)) : Plan b h P := by
  obtain ⟨Y,cy,dy,oy⟩ := yes
  obtain ⟨N,cn,dn,on'⟩ := no
  refine ⟨.node Q Y N, ?_, ?_, ?_⟩
  · exact ⟨size,cy,cn⟩
  · rw [Tree.depth]
    omega
  intro D hd
  rw [Tree.run]
  split
  · exact on' D ⟨hd, disjoint_iff_inter_eq_empty.mpr ‹_›⟩
  · exact oy D ⟨hd, nonempty_iff_ne_empty.mpr ‹_›⟩

private def restore {n : ℕ} (x : Fin n) : Tree n → Tree n
  | .leaf A => .leaf (insert x A)
  | .node Q Y N => .node (Q.erase x) (restore x Y) (restore x N)

private theorem restore_run {n : ℕ} (x : Fin n) (T : Tree n) (D : Finset (Fin n)) :
    (restore x T).run D = insert x (T.run (D.erase x)) := by
  induction T with
  | leaf => rfl
  | node Q Y N iy iN =>
    have eq : Q.erase x ∩ D = Q ∩ D.erase x := by
      ext z
      simp only [mem_inter, mem_erase]
      tauto
    rw [restore, Tree.run, Tree.run, eq]
    split <;> assumption

/-- A known mark can be omitted from the next problem, then restored
in every output. No subsequent test needs to contain it. -/
theorem marked {n b h : ℕ} {P R : Finset (Fin n) → Prop} (x : Fin n)
    (p : Plan b h R) (restrict : ∀ D, P D → x ∈ D ∧ R (D.erase x)) :
    Plan b h P := by
  obtain ⟨T,ct,ht,ok⟩ := p
  have bounds : Capped b (restore x T) ∧ (restore x T).depth ≤ T.depth := by
    clear ok ht
    induction T with
    | leaf => exact ⟨True.intro,le_rfl⟩
    | node Q Y N iy iN =>
      rw [Capped] at ct
      obtain ⟨cy,dy⟩ := iy ct.2.1
      obtain ⟨cn,dn⟩ := iN ct.2.2
      rw [restore,Capped,Tree.depth,Tree.depth]
      exact ⟨⟨(card_erase_le).trans ct.1,cy,cn⟩, by omega⟩
  refine ⟨restore x T,bounds.1,bounds.2.trans ht,?_⟩
  intro D hd
  have hx := restrict D hd
  rw [restore_run,ok _ hx.2,insert_erase hx.1]

/-- Scan S, with A already known positive and u reserved for the final
deduction. All sets remain in the original ground type throughout. -/
private theorem scan_rest {n d : ℕ} (u : Fin n) (S A : Finset (Fin n)) :
    ∃ T : Tree n, Capped 1 T ∧ T.depth ≤ S.card ∧
      ∀ D : Finset (Fin n), D.card = d → A ⊆ D → D ⊆ S ∪ insert u A → T.run D = D := by
  induction S using Finset.induction_on generalizing A with
  | empty =>
    refine ⟨Tree.leaf (if A.card = d then A else insert u A), True.intro, by simp [Tree.depth], ?_⟩
    intro D hD lo hi
    rw [empty_union] at hi
    rw [Tree.run]
    by_cases he : A.card = d
    · rw [if_pos he]
      exact eq_of_subset_of_card_le lo (by omega)
    · rw [if_neg he]
      have hle := card_le_card lo
      have hlt : A.card < D.card := by omega
      obtain ⟨z, hz, hn⟩ := exists_mem_notMem_of_card_lt_card hlt
      have hu : u ∈ D := by
        rcases mem_insert.mp (hi hz) with hzu | hzA
        · exact hzu ▸ hz
        · exact False.elim (hn hzA)
      exact Subset.antisymm (insert_subset hu lo) hi
  | @insert a S ha ih =>
    obtain ⟨yes, cy, ydepth, yrun⟩ := ih (insert a A)
    obtain ⟨no, cn, ndepth, nrun⟩ := ih A
    refine ⟨Bio.group_testing_hu_hwang_wang_cutoff.Tree.node {a} yes no, ⟨by simp,cy,cn⟩, ?_, ?_⟩
    · rw [Tree.depth, card_insert_of_notMem ha, Nat.add_comm S.card 1]
      exact Nat.add_le_add_left (max_le ydepth ndepth) 1
    · intro D hD lo hi
      rw [insert_union] at hi
      rw [Tree.run]
      by_cases haD : a ∈ D
      · rw [if_neg (by rw [singleton_inter_of_mem haD]; simp)]
        apply yrun D hD (insert_subset haD lo)
        rw [insert_comm u a, union_insert]
        exact hi
      · rw [if_pos (singleton_inter_of_notMem haD)]
        apply nrun D hD lo
        intro z hz
        rcases mem_insert.mp (hi hz) with hza | h
        · exact False.elim (haD (hza ▸ hz))
        · exact h

theorem scan {n d h b : ℕ} {U : Finset (Fin n)} {P : Finset (Fin n) → Prop}
    (live : 0 < U.card) (size : 1 ≤ b) (budget : U.card-1 ≤ h)
    (sub : ∀ D, P D → D ⊆ U ∧ D.card = d) : Plan b h P := by
  obtain ⟨u,hu⟩ := card_pos.mp live
  obtain ⟨T,ct,depth,run⟩ := scan_rest (d := d) u (U.erase u) ∅
  have plan : Plan 1 (U.card-1) P := by
    refine ⟨T,ct,by rwa [card_erase_of_mem hu] at depth,?_⟩
    intro D hd
    apply run D (sub D hd).2 (empty_subset D)
    rw [union_insert, union_empty, insert_erase hu]
    exact (sub D hd).1
  exact plan.weaken size budget (fun _ => id)

end Plan

/-- The known total determines the last item's status after scanning the others. -/
theorem scan_upper {n d : ℕ} (pos : 0 < n) :
    ∃ T : Tree n, Correct d T ∧ T.depth ≤ n - 1 := by
  have plan : Plan 1 (n-1) (fun D : Finset (Fin n) => D.card = d) :=
    Plan.scan (n := n) (U := univ) (d := d) (by rw [card_univ, Fintype.card_fin]; exact pos) le_rfl (by simp)
      (fun D hd => ⟨subset_univ D,hd⟩)
  obtain ⟨T,_,ht,ok⟩ := plan
  exact ⟨T,ok,ht⟩

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- A charge depends on the pool and whether its answer is positive.
A miss costs no more than a hit. A positive singleton costs no more
than a positive pool containing that item. -/
def Admissible {n : ℕ} (c : Finset (Fin n) → Bool → ℕ) : Prop :=
  (∀ Q, c Q false ≤ c Q true) ∧ (∀ Q x, x ∈ Q → c {x} true ≤ c Q true)

/-- Total charge on the actual path for D. -/
def cost {n : ℕ} (c : Finset (Fin n) → Bool → ℕ) (D : Finset (Fin n)) : Tree n → ℕ
  | .leaf _ => 0
  | .node Q Y N => if Q ∩ D = ∅ then c Q false + cost c D N else c Q true + cost c D Y

/-- Test the items of S one at a time. Items in A are already known
to be marked. This one tree has the stated bound for every charge. -/
theorem scan_between {n : ℕ} (S A : Finset (Fin n)) :
    ∃ T : Tree n, Capped 1 T ∧ T.depth ≤ S.card ∧
      ∀ D, A ⊆ D → D ⊆ S ∪ A → T.run D = D ∧
        ∀ c, Admissible c → cost c D T ≤ ∑ x ∈ S, c {x} true := by
  induction S using Finset.induction_on generalizing A with
  | empty =>
    refine ⟨.leaf A,True.intro,by simp [Tree.depth],?_⟩
    intro D lo hi
    rw [empty_union] at hi
    exact ⟨Subset.antisymm lo hi,fun _ _ => Nat.zero_le _⟩
  | @insert x S fx ih =>
    obtain ⟨Y,cy,hy,yes⟩ := ih (insert x A)
    obtain ⟨N,cn,hn,no⟩ := ih A
    refine ⟨.node {x} Y N,⟨by simp,cy,cn⟩,?_,?_⟩
    · rw [Tree.depth,card_insert_of_notMem fx]
      omega
    intro D lo hi
    rw [insert_union] at hi
    by_cases xd : x ∈ D
    · have hit : {x} ∩ D ≠ (∅ : Finset (Fin n)) := by rw [singleton_inter_of_mem xd]; simp
      obtain ⟨run,bound⟩ := yes D (insert_subset xd lo) (by rwa [union_insert])
      refine ⟨by rw [Tree.run,if_neg hit,run],?_⟩
      intro c fair
      rw [cost,if_neg hit,sum_insert fx]
      exact Nat.add_le_add_left (bound c fair) _
    have small : D ⊆ S ∪ A := fun _ hy => (mem_insert.mp (hi hy)).resolve_left
      (fun e => xd (e ▸ hy))
    obtain ⟨run,bound⟩ := no D lo small
    have miss := singleton_inter_of_notMem xd
    refine ⟨by rw [Tree.run,if_pos miss,run],?_⟩
    intro c fair
    rw [cost,if_pos miss,sum_insert fx]
    exact Nat.add_le_add (fair.1 _) (bound c fair)

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- Mode 0 specifies exactly d marks. Mode 1 promises only an upper
bound d. In the second mode the scan needs one additional test. -/
def Load (s d a : ℕ) : Prop := a ≤ d ∧ (s = 0 → a = d)

def Possible {n : ℕ} (s : ℕ) (U : Finset (Fin n)) (d : ℕ)
    (H : List (Finset (Fin n))) (D : Finset (Fin n)) : Prop :=
  D ⊆ U ∧ Load s d D.card ∧ Hits H D

theorem Load.remove {s d a : ℕ} (h : Load s d a) : Load s (d-1) (a-1) :=
  ⟨Nat.sub_le_sub_right h.1 1, fun e => congrArg (· - 1) (h.2 e)⟩

theorem full_scan {n : ℕ} (U : Finset (Fin n)) : Plan 1 U.card (fun D => D ⊆ U) := by
  obtain ⟨T,cap,depth,ok⟩ := scan_between U ∅
  exact ⟨T,cap,depth,fun D sub => (ok D (empty_subset _) (by rwa [union_empty])).1⟩

theorem mode_scan {n s d h b : ℕ} {U : Finset (Fin n)} {P : Finset (Fin n) → Prop}
    (live : 0 < U.card+s) (cap : 1 ≤ b) (budget : U.card+s-1 ≤ h)
    (sub : ∀ D, P D → D ⊆ U ∧ Load s d D.card) : Plan b h P := by
  by_cases zero : s = 0
  · exact Plan.scan (U := U) (d := d) (by omega) cap (by omega)
      (fun D h => ⟨(sub D h).1,(sub D h).2.2 zero⟩)
  exact (full_scan U).weaken cap (by omega) (fun D h => (sub D h).1)

/-- Correct for the two adjacent possible counts. -/
def Adjacent {n : ℕ} (d : ℕ) (T : Tree n) : Prop := Correct (d-1) T ∧ Correct d T

/-- Correct whenever at most d labels are marked. -/
def AtMost {n : ℕ} (d : ℕ) (T : Tree n) : Prop := ∀ D, D.card ≤ d → T.run D = D

theorem AtMost.adjacent {n d : ℕ} {T : Tree n} (h : AtMost d T) : Adjacent d T :=
  ⟨fun D e => h D (by omega), fun D e => h D e.le⟩

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

namespace Adjacent

/-- Each item whose deletion changes the output needs a separate positive
test on the single path followed by B. Charge its singleton to that test. -/
theorem deletions {n : ℕ} {X B : Finset (Fin n)} {T : Tree n}
    (changes : ∀ x ∈ X, T.run B ≠ T.run (B.erase x))
    (c : Finset (Fin n) → Bool → ℕ) (fair : Admissible c) :
    ∑ x ∈ X, c {x} true ≤ cost c B T := by
  induction T generalizing X with
  | leaf A =>
    have e : X = ∅ := eq_empty_iff_forall_notMem.mpr fun x hx => changes x hx rfl
    simp [e]
  | node Q Y N iy ino =>
    rw [cost]
    by_cases miss : Q ∩ B = ∅
    · rw [if_pos miss]
      refine le_trans (ino ?_) (Nat.le_add_left _ _)
      intro x hx
      have sub := inter_subset_inter (Subset.refl Q) (erase_subset x B)
      have none : Q ∩ B.erase x = ∅ := subset_empty.mp (sub.trans miss.le)
      simpa only [Tree.run,if_pos miss,if_pos none] using changes x hx
    rw [if_neg miss]
    obtain ⟨y,hy⟩ := nonempty_iff_ne_empty.mpr miss
    obtain ⟨yq,yb⟩ := mem_inter.mp hy
    have low : ∑ x ∈ X.erase y, c {x} true ≤ cost c B Y := by
      apply iy
      intro x hx
      obtain ⟨ne,xi⟩ := mem_erase.mp hx
      have yes : (Q ∩ B.erase x).Nonempty := ⟨y,mem_inter.mpr ⟨yq,mem_erase.mpr ⟨ne.symm,yb⟩⟩⟩
      simpa only [Tree.run,if_neg miss,if_neg yes.ne_empty] using changes x xi
    by_cases yx : y ∈ X
    · rw [← add_sum_erase _ (fun x => c {x} true) yx]
      exact Nat.add_le_add (fair.2 Q y yq) low
    rw [erase_eq_of_notMem yx] at low
    exact low.trans (Nat.le_add_left _ _)

private theorem unit_cost {n : ℕ} (D : Finset (Fin n)) (T : Tree n) :
    cost (fun _ _ => 1) D T ≤ T.depth := by
  induction T with
  | leaf => exact le_rfl
  | node Q Y N ih ig =>
    rw [cost,Tree.depth]
    split <;> omega

/-- One original path pays for the new path for every admissible charge,
with the same exact-count superset B for all the comparisons. -/
def Covered {n : ℕ} (U : Finset (Fin n)) (d : ℕ) (P : Finset (Fin n) → Prop)
    (T R : Tree n) (D : Finset (Fin n)) : Prop :=
  R.run D = D ∧ ∃ B, D ⊆ B ∧ B ⊆ U ∧ P B ∧ B.card = d ∧
    ∀ c, Admissible c → cost c D R ≤ cost c B T

/-- An upward closed condition can include any previous positive pools. -/
def Up {n : ℕ} (P : Finset (Fin n) → Prop) : Prop :=
  ∀ ⦃A B⦄, A ⊆ B → P A → P B

def Top {n : ℕ} (U : Finset (Fin n)) (d : ℕ) (P : Finset (Fin n) → Prop) (T : Tree n) : Prop :=
  ∀ D, D ⊆ U → P D → (D.card = d ∨ D.card = d-1) → T.run D = D

/-- If fewer than d labels survive a miss, take a d-set B containing
all of them. On the positive side the tree must distinguish B from B
minus any survivor whose status is in doubt. That pays for individually
testing all such survivors on the negative side. -/
private theorem small_side {n d : ℕ} {U Q : Finset (Fin n)} {Y N : Tree n}
    {P : Finset (Fin n) → Prop} (up : Up P) (many : d ≤ U.card)
    (ok : Top U d P (.node Q Y N)) (few : (U \ Q).card < d) :
    ∃ R : Tree n, Capped 1 R ∧ R.depth ≤ Y.depth ∧ ∀ D, D ⊆ U → P D → Disjoint Q D →
      R.run D = D ∧ ∃ B, D ⊆ B ∧ B ⊆ U ∧ P B ∧ B.card = d ∧ (Q ∩ B).Nonempty ∧
        ∀ c, Admissible c → cost c D R ≤ cost c B Y := by
  classical
  let W := U \ Q
  let X := W.filter fun x => P (W.erase x)
  obtain ⟨B,wb,bu,card⟩ := exists_subsuperset_card_eq (show W ⊆ U from sdiff_subset) few.le many
  obtain ⟨y,yb,yw⟩ := exists_mem_notMem_of_card_lt_card (by rw [card]; exact few : W.card < B.card)
  have yq : y ∈ Q := by
    by_contra h
    exact yw (mem_sdiff.mpr ⟨bu yb,h⟩)
  have diff : ∀ x ∈ X, Y.run B ≠ Y.run (B.erase x) := by
    intro x hx
    obtain ⟨xw,px⟩ := mem_filter.mp hx
    have xb := wb xw
    have ne : y ≠ x := fun e => yw (e.symm ▸ xw)
    have both : (Q ∩ B).Nonempty := ⟨y,mem_inter.mpr ⟨yq,yb⟩⟩
    have still : (Q ∩ B.erase x).Nonempty := ⟨y,mem_inter.mpr ⟨yq,mem_erase.mpr ⟨ne,yb⟩⟩⟩
    have smaller := up (erase_subset_erase x wb) px
    have l := ok B bu (up (erase_subset _ _) smaller) (.inl card)
    have r := ok _ ((erase_subset x B).trans bu) smaller (.inr (by rw [card_erase_of_mem xb,card]))
    simp only [Tree.run,if_neg both.ne_empty,if_neg still.ne_empty] at l r
    rw [l,r]
    exact fun eq => (notMem_erase x B) (eq ▸ xb)
  have bound := deletions diff (fun _ _ => 1)
    (show Admissible (n := n) (fun _ _ => 1) from ⟨fun _ => le_rfl,fun _ _ _ => le_rfl⟩)
  have size : X.card ≤ Y.depth := by simpa using bound.trans (unit_cost B Y)
  obtain ⟨R,cap,ht,run⟩ := scan_between X (W \ X)
  refine ⟨R,cap,ht.trans size,?_⟩
  intro D du pd miss
  have sub : D ⊆ W := subset_sdiff.mpr ⟨du,miss.symm⟩
  have lo : W \ X ⊆ D := by
    intro x hx
    obtain ⟨xw,xn⟩ := mem_sdiff.mp hx
    by_contra h
    exact xn (mem_filter.mpr ⟨xw,up (subset_erase.mpr ⟨sub,h⟩) pd⟩)
  have hi : D ⊆ X ∪ (W \ X) := by
    intro x hx
    by_cases i : x ∈ X
    · exact mem_union_left _ i
    exact mem_union_right _ (mem_sdiff.mpr ⟨sub hx,i⟩)
  obtain ⟨runD,price⟩ := run D lo hi
  have db := sub.trans wb
  exact ⟨runD,B,db,bu,up db pd,card,⟨y,mem_inter.mpr ⟨yq,yb⟩⟩,
    fun c fair => (price c fair).trans (deletions diff c fair)⟩

/-- Completion from the top two layers of an upward closed family.
One replacement tree satisfies every cost comparison simultaneously.
A test can be charged one unit for each use of a designated item. -/
theorem complete {n d b : ℕ} {U : Finset (Fin n)} {P : Finset (Fin n) → Prop}
    {T : Tree n} (up : Up P) (many : d ≤ U.card) (one : 1 ≤ b)
    (ok : Top U d P T) (cap : Capped b T) :
    ∃ R : Tree n, Capped b R ∧ R.depth ≤ T.depth ∧
      ∀ D, D ⊆ U → P D → D.card ≤ d → Covered U d P T R D := by
  induction T generalizing U P with
  | leaf A =>
    refine ⟨.leaf A,True.intro,le_rfl,?_⟩
    intro D du pd cd
    by_cases eq : D.card = d
    · exact ⟨ok D du pd (Or.inl eq),D,Subset.refl _,du,pd,eq,fun _ _ => le_rfl⟩
    obtain ⟨B,db,bu,card⟩ := exists_subsuperset_card_eq du cd many
    obtain ⟨x,xb,xd⟩ := exists_mem_notMem_of_card_lt_card (by omega : D.card < B.card)
    have l : A = B := ok B bu (up db pd) (Or.inl card)
    have r : A = B.erase x := ok _ ((erase_subset x B).trans bu)
      (up (subset_erase.mpr ⟨db,xd⟩) pd) (Or.inr (by rw [card_erase_of_mem xb,card]))
    exact False.elim ((notMem_erase x B) ((l.symm.trans r) ▸ xb))
  | node Q Y N iy ino =>
    obtain ⟨size,cy,cn⟩ := cap
    let S := fun D => P D ∧ (Q ∩ D).Nonempty
    have closed : Up S := by
      intro A B sub h
      exact ⟨up sub h.1,h.2.mono (inter_subset_inter (Subset.refl _) sub)⟩
    have positive : Top U d S Y := by
      rintro D du ⟨pd,hit⟩ card
      simpa only [Tree.run,if_neg hit.ne_empty] using ok _ du pd card
    obtain ⟨L,lcap,lh,left⟩ := iy closed many positive cy
    have neg : ∃ R : Tree n, Capped b R ∧ R.depth ≤ max Y.depth N.depth ∧
        ∀ D, D ⊆ U → P D → D.card ≤ d → Disjoint Q D → R.run D = D ∧
          ∃ B, D ⊆ B ∧ B ⊆ U ∧ P B ∧ B.card = d ∧ ∀ c, Admissible c →
            c Q false + cost c D R ≤ cost c B (.node Q Y N) := by
      by_cases enough : d ≤ (U \ Q).card
      · have valid : Top (U \ Q) d P N := by
          intro D sub pd card
          obtain ⟨du,dis⟩ := subset_sdiff.mp sub
          simpa only [Tree.run,if_pos (disjoint_iff_inter_eq_empty.mp dis.symm)] using ok _ du pd card
        obtain ⟨R,rcap,rh,right⟩ := ino up enough valid cn
        refine ⟨R,rcap,rh.trans (le_max_right _ _),?_⟩
        intro D du pd card miss
        obtain ⟨out,B,db,sub,pb,cb,le⟩ := right D (subset_sdiff.mpr ⟨du,miss.symm⟩) pd card
        obtain ⟨bu,dis⟩ := subset_sdiff.mp sub
        refine ⟨out,B,db,bu,pb,cb,?_⟩
        intro c fair
        rw [cost,if_pos (disjoint_iff_inter_eq_empty.mp dis.symm)]
        exact Nat.add_le_add_left (le c fair) _
      obtain ⟨R,rcap,rh,right⟩ := small_side up many ok (lt_of_not_ge enough)
      refine ⟨R,Capped.mono one rcap,rh.trans (le_max_left _ _),?_⟩
      intro D du pd _ miss
      obtain ⟨out,B,db,bu,pb,cb,bq,le⟩ := right D du pd miss
      refine ⟨out,B,db,bu,pb,cb,?_⟩
      intro c fair
      rw [cost,if_neg bq.ne_empty]
      exact Nat.add_le_add (fair.1 Q) (le c fair)
    obtain ⟨R,rcap,rh,right⟩ := neg
    refine ⟨.node Q L R,⟨size,lcap,rcap⟩,by rw [Tree.depth,Tree.depth]; omega,?_⟩
    intro D du pd card
    by_cases no : Q ∩ D = ∅
    · obtain ⟨out,B,db,bu,pb,cb,le⟩ := right D du pd card (disjoint_iff_inter_eq_empty.mpr no)
      refine ⟨by rw [Tree.run,if_pos no,out],B,db,bu,pb,cb,?_⟩
      intro c fair
      rw [cost,if_pos no]
      exact le c fair
    obtain ⟨out,B,db,bu,⟨pb,hit⟩,cb,le⟩ := left D du ⟨pd,nonempty_iff_ne_empty.mpr no⟩ card
    refine ⟨by rw [Tree.run,if_neg no,out],B,db,bu,pb,cb,?_⟩
    intro c fair
    rw [cost,cost,if_neg no,if_neg hit.ne_empty]
    exact Nat.add_le_add_left (le c fair) _

/-- For any tree handling counts d−1 and d there is one for all counts
up to d, with the same caps. For each input D, a single size-d superset
in the original tree witnesses every admissible path-cost bound. -/
theorem extend {n d b : ℕ} {T : Tree n} (live : d ≤ n) (one : 1 ≤ b)
    (ok : Adjacent d T) (cap : Capped b T) :
    ∃ R : Tree n, AtMost d R ∧ Capped b R ∧ R.depth ≤ T.depth ∧
      ∀ D : Finset (Fin n), D.card ≤ d → ∃ B, D ⊆ B ∧ B.card = d ∧
        ∀ c, Admissible c → cost c D R ≤ cost c B T := by
  have top : Top (univ : Finset (Fin n)) d (fun _ => True) T := by
    rintro D _ _ (eq | eq)
    · exact ok.2 D eq
    exact ok.1 D eq
  obtain ⟨R,cr,le,run⟩ := complete (fun _ _ _ _ => True.intro)
    (by simpa using live) one top cap
  refine ⟨R,fun D hd => (run D (subset_univ _) True.intro hd).1,cr,le,?_⟩
  intro D hd
  obtain ⟨_,B,db,_,_,cb,h⟩ := run D (subset_univ _) True.intro hd
  exact ⟨B,db,cb,h⟩

/-- The two promises have exactly the same feasible depth budgets. -/
theorem same_budget {n d b h : ℕ} (live : d ≤ n) (one : 1 ≤ b) :
    (∃ T : Tree n, Adjacent d T ∧ Capped b T ∧ T.depth ≤ h) ↔
    (∃ T : Tree n, AtMost d T ∧ Capped b T ∧ T.depth ≤ h) := by
  constructor
  · rintro ⟨T,ok,cap,depth⟩
    obtain ⟨R,run,cr,le,_⟩ := extend live one ok cap
    exact ⟨R,run,cr,le.trans depth⟩
  · rintro ⟨T,ok,cap,depth⟩
    exact ⟨T,ok.adjacent,cap,depth⟩

/-- Pathwise limits on positive answers and on how many tests include
each individual label. The bounds can differ from one label to another. -/
def Limits {n : ℕ} (p : ℕ) (r : Fin n → ℕ) (T : Tree n) (D : Finset (Fin n)) : Prop :=
  cost (fun _ hit => if hit then 1 else 0) D T ≤ p ∧
  ∀ x, cost (fun Q _ => if x ∈ Q then 1 else 0) D T ≤ r x

/-- Simultaneously keep depth, pool cap, positive-answer limit and every
individual reuse limit. On the original tree it even suffices to check the
last two constraints on the paths of the d-element inputs. -/
theorem same_limits {n d b h p : ℕ} {r : Fin n → ℕ} (live : d ≤ n) (one : 1 ≤ b) :
    (∃ T : Tree n, Adjacent d T ∧ Capped b T ∧ T.depth ≤ h ∧
      ∀ B : Finset (Fin n), B.card = d → Limits p r T B) ↔
    (∃ T : Tree n, AtMost d T ∧ Capped b T ∧ T.depth ≤ h ∧
      ∀ D : Finset (Fin n), D.card ≤ d → Limits p r T D) := by
  constructor
  · rintro ⟨T,ok,cap,depth,lim⟩
    obtain ⟨R,run,cr,le,control⟩ := extend live one ok cap
    refine ⟨R,run,cr,le.trans depth,?_⟩
    intro D hd
    obtain ⟨B,_,cb,paid⟩ := control D hd
    obtain ⟨hits,uses⟩ := lim B cb
    constructor
    · exact le_trans (paid _ ⟨fun _ => Nat.zero_le _,fun _ _ _ => le_rfl⟩) hits
    intro x
    apply le_trans _ (uses x)
    apply paid
    refine ⟨fun _ => le_rfl,?_⟩
    intro Q y hy
    by_cases eq : x = y
    · subst x
      simp [hy]
    simp [eq]
  · rintro ⟨T,ok,cap,depth,lim⟩
    exact ⟨T,ok.adjacent,cap,depth,fun D h => lim D h.le⟩

end Adjacent
end TripleBound

namespace TripleBound.Shift
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- Keep label zero untested. The active labels are the successors. -/
private def active {n : ℕ} (D : Finset (Fin (n+1))) : Finset (Fin n) :=
  univ.filter fun i => i.succ ∈ D

private theorem restore {n : ℕ} (D : Finset (Fin (n+1))) :
    (active D).map (Fin.succEmb n) = D.erase 0 := by
  ext x
  induction x using Fin.cases with
  | zero => simp [active,Fin.succEmb,mem_map]
  | succ i => simp [active,Fin.succEmb]

private theorem same_answer {n : ℕ} (S : Finset (Fin n)) (D : Finset (Fin (n+1))) :
    S.map (Fin.succEmb n) ∩ D = ∅ ↔ S ∩ active D = ∅ := by
  simp only [eq_empty_iff_forall_notMem,mem_inter,mem_map,active,mem_filter,mem_univ,true_and]
  constructor
  · rintro h x ⟨a,b⟩
    exact h x.succ ⟨⟨x,a,rfl⟩,b⟩
  · rintro h z ⟨⟨x,a,rfl⟩,b⟩
    exact h x ⟨a,b⟩

private def fill {n : ℕ} (d : ℕ) (A : Finset (Fin n)) : Finset (Fin (n+1)) :=
  if A.card = d then A.map (Fin.succEmb n) else insert 0 (A.map (Fin.succEmb n))

private def extend {n : ℕ} (d : ℕ) : Tree n → Bio.group_testing_hu_hwang_wang_cutoff.Tree (n+1)
  | .leaf A => .leaf (fill d A)
  | .node S Y N => .node (S.map (Fin.succEmb n)) (extend d Y) (extend d N)

private theorem replay {n d : ℕ} (T : Tree n) (D : Finset (Fin (n+1))) :
    (extend d T).run D = fill d (T.run (active D)) := by
  induction T with
  | leaf => rfl
  | node S Y N ih ig =>
    simp only [extend,Tree.run,same_answer]
    split <;> assumption

/-- Any tree distinguishing counts d−1 and d solves the exact problem
on one more item. All tests keep their sizes and the depth is unchanged. -/
theorem one_more {n d : ℕ} {T : Tree n} (ok : Adjacent d T) :
    ∃ R : Bio.group_testing_hu_hwang_wang_cutoff.Tree (n+1), Correct d R ∧ R.depth = T.depth ∧
      ∀ b, Capped b T → Capped b R := by
  refine ⟨extend d T,?_,?_,?_⟩
  · intro D cd
    have eq := congrArg Finset.card (restore D)
    rw [card_map] at eq
    rw [replay]
    by_cases i : 0 ∈ D
    · have sz := card_erase_add_one i
      rw [ok.1 _ (by omega),fill,if_neg (by omega),restore,insert_erase i]
    rw [erase_eq_of_notMem i] at eq
    have size := eq.trans cd
    rw [ok.2 _ size,fill,if_pos size,restore,erase_eq_of_notMem i]
  · clear ok
    induction T with
    | leaf => rfl
    | node Q Y N ih ig => rw [extend,Tree.depth,Tree.depth,ih,ig]
  · clear ok
    intro b
    induction T with
    | leaf => exact fun _ => True.intro
    | node Q Y N ih ig =>
      rw [extend,Capped,Capped,card_map]
      exact fun a => ⟨a.1,ih a.2.1,ig a.2.2⟩

end TripleBound.Shift

namespace TripleBound
open Finset

/-- The all-positive prefix of the strategy from desk note 21600, §2.
Start with two unused labels E. Each extension tests E together with
a fresh label y and makes {y} the next tip. Thus the first query is a
triple and all subsequent queries along this path are overlapping pairs.
V records every label used, including the two initial labels. -/
inductive Spine {n : ℕ} :
    ℕ → Finset (Fin n) → Finset (Fin n) → List (Finset (Fin n)) → Prop
  | base {E} (two : E.card = 2) : Spine 0 E E []
  | step {k V E H y} (old : Spine k V E H) (fresh : y ∉ V) :
      Spine (k+1) (insert y V) {y} (insert y E :: H)

namespace Spine

theorem info {n k : ℕ} {V E : Finset (Fin n)} {H : List (Finset (Fin n))}
    (p : Spine k V E H) :
    V.card = k+2 ∧ E ⊆ V ∧ E.card ≤ 2 ∧ ∀ S ∈ H, S ⊆ V := by
  induction p with
  | base two => exact ⟨two,Subset.refl _,two.le,by simp⟩
  | @step j W F K y old fresh ih =>
    obtain ⟨cnt,sub,_,cov⟩ := ih
    refine ⟨?_,singleton_subset_iff.mpr (mem_insert_self _ _), by simp, ?_⟩
    · rw [card_insert_of_notMem fresh,cnt]
    intro S hs
    rcases List.mem_cons.mp hs with rfl | ht
    · exact insert_subset_insert _ sub
    exact (cov S ht).trans (subset_insert _ _)

theorem hit_tip {n : ℕ} {E D : Finset (Fin n)} {y : Fin n}
    (hit : (insert y E ∩ D).Nonempty) (miss : y ∉ D) : (E ∩ D).Nonempty := by
  obtain ⟨z,hz⟩ := hit
  obtain ⟨i,j⟩ := mem_inter.mp hz
  exact ⟨z,mem_inter.mpr ⟨(mem_insert.mp i).resolve_left (fun e => miss (e ▸ j)),j⟩⟩

theorem hit_both {n : ℕ} {D : Finset (Fin n)} {a b : Fin n}
    (hit : ({a,b} ∩ D).Nonempty) : a ∈ D ∨ b ∈ D := by
  obtain ⟨z,hz⟩ := hit
  obtain ⟨i,j⟩ := mem_inter.mp hz
  rcases mem_insert.mp i with rfl | i
  · exact Or.inl j
  · exact Or.inr (mem_singleton.mp i ▸ j)

theorem erase_outside {n k : ℕ} {V E D : Finset (Fin n)} {H : List (Finset (Fin n))}
    (p : Spine k V E H) {a : Fin n} (fresh : a ∉ V) (hits : Hits H D) :
    Hits H (D.erase a) := by
  intro S hs
  obtain ⟨z,hz⟩ := hits S hs
  obtain ⟨i,j⟩ := mem_inter.mp hz
  have ne : z ≠ a := fun e => fresh (e ▸ p.info.2.2.2 S hs i)
  exact ⟨z,mem_inter.mpr ⟨i,mem_erase.mpr ⟨ne,j⟩⟩⟩

/-- Every two hits use at least one mark. Equality forces the alternating
assignment and leaves the tip unmarked. The empty prefix handles the
initial triple and first pair by exactly the same two-step argument. -/
theorem saturation {n k : ℕ} {V E : Finset (Fin n)} {H : List (Finset (Fin n))}
    (p : Spine k V E H) :
    ∃ A, A ⊆ V ∧ ∀ D, Hits H D →
      k ≤ 2*D.card ∧ (k = 2*D.card → D = A ∧ Disjoint E D) := by
  induction k using Nat.strong_induction_on generalizing V E H with
  | h k ih =>
    cases p with
    | base two =>
      refine ⟨∅,empty_subset _,fun D _ => ⟨by omega,?_⟩⟩
      intro eq
      have emp : D = ∅ := card_eq_zero.mp (by omega)
      simp [emp]
    | @step j W F K y old fy =>
      cases old with
      | base two =>
        refine ⟨∅,empty_subset _,?_⟩
        intro D hits
        obtain ⟨z,hz⟩ := hits _ List.mem_cons_self
        have := card_pos.mpr (show D.Nonempty from ⟨z,(mem_inter.mp hz).2⟩)
        constructor
        · omega
        · intro bad
          omega
      | @step j V E H x pre fx =>
        obtain ⟨A,sub,prev⟩ := ih j (by omega) pre
        have yV : y ∉ V := notMem_mono (subset_insert _ _) fy
        have yx : y ≠ x := fun e => fy (e.symm ▸ mem_insert_self x V)
        refine ⟨insert x A,(insert_subset_insert _ sub).trans (subset_insert _ _),?_⟩
        intro D hits
        have hit := hit_both (hits _ List.mem_cons_self)
        have before := hits _ (List.mem_cons_of_mem _ List.mem_cons_self)
        have prior : Hits H D :=
          fun S hs => hits S (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hs))
        obtain ⟨u,hu,fresh⟩ : ∃ u, u ∈ D ∧ u ∉ V := by
          rcases hit with i | i
          · exact ⟨y,i,yV⟩
          · exact ⟨x,i,fx⟩
        obtain ⟨need,unique⟩ := prev _ (pre.erase_outside fresh prior)
        have card := card_erase_add_one hu
        refine ⟨by omega,?_⟩
        intro tight
        obtain ⟨eq,dis⟩ := unique (by omega)
        have xm : x ∈ D := by
          by_contra h
          obtain ⟨z,hz⟩ := hit_tip before h
          obtain ⟨ze,zd⟩ := mem_inter.mp hz
          have ne : z ≠ u := fun e => fresh (e ▸ pre.info.2.1 ze)
          exact disjoint_left.mp dis ze (mem_erase.mpr ⟨ne,zd⟩)
        have xu : x = u := by
          by_contra ne
          have hx : x ∈ D.erase u := mem_erase.mpr ⟨ne,xm⟩
          exact fx (sub (eq ▸ hx))
        subst u
        rw [← eq,insert_erase xm]
        refine ⟨rfl,disjoint_singleton_left.mpr ?_⟩
        intro ym
        have hy : y ∈ D.erase x := mem_erase.mpr ⟨yx,ym⟩
        exact yV (sub (eq ▸ hy))

end Spine
end TripleBound

namespace TripleBound
open Finset

/-- Locating a mark in a known positive pair takes one singleton test.
If both are marked, the other one stays in the residual problem. -/
theorem resolve_pair {n b h : ℕ} {P : Finset (Fin n) → Prop} {Q : Finset (Fin n)}
    (cap : 1 ≤ b) (two : Q.card = 2) (paid : 1 ≤ h)
    (hit : ∀ D, P D → (Q ∩ D).Nonempty)
    (step : ∀ z ∈ Q, Plan b (h-1) (fun D => P D ∧ z ∈ D)) : Plan b h P := by
  obtain ⟨x,y,_,rfl⟩ := card_eq_two.mp two
  refine Plan.branch (Q := {x}) paid (by simpa using cap) ?_ ?_
  · refine (step x (by simp)).weaken le_rfl le_rfl ?_
    rintro D ⟨p,yes⟩
    obtain ⟨z,mem⟩ := yes
    exact ⟨p,mem_singleton.mp (mem_inter.mp mem).1 ▸ (mem_inter.mp mem).2⟩
  · refine (step y (by simp)).weaken le_rfl le_rfl ?_
    rintro D ⟨p,no⟩
    exact ⟨p,(Spine.hit_both (hit D p)).resolve_left (disjoint_singleton_left.mp no)⟩

namespace Path

/-- The budget already paid for the k positive answers is credited on
resuming the strategy. The path is prescribed only at n ≥ 3d+2−s. -/
def Reach (n s h : ℕ) : Prop :=
  ∀ (U : Finset (Fin n)) (d k : ℕ) (H : List (Finset (Fin n))),
    d < U.card+s → k ≤ 2*d → 2*d + (U.card+s-2)/3 ≤ h+k →
    ((k = 0 ∧ H = []) ∨
     (3*d+2 ≤ U.card+s ∧ ∃ V E, V ⊆ U ∧ Spine k V E H)) →
    Plan 3 h (Possible s U d H)

/-- At the first population above 3d−s, open with a pair. -/
theorem open_pair {n s h d : ℕ} {U : Finset (Fin n)}
    (ih : ∀ m < h, Reach n s m) (mode : s ≤ 1) (pos : 0 < d) (pop : U.card+s = 3*d+1)
    (budget : 2*d + (U.card+s-2)/3 ≤ h) :
    Plan 3 h (Possible s U d []) := by
  obtain ⟨Q,sub,two⟩ := exists_subset_card_eq (by omega : 2 ≤ U.card)
  refine Plan.branch (Q := Q) (by omega) (by omega) ?_ ?_
  · refine resolve_pair (by decide) two (by omega) (fun _ e => e.2) ?_
    intro z hz
    have drop := card_erase_add_one (sub hz)
    have plan := ih (h-1-1) (by omega) (U.erase z) (d-1) 0 []
      (by omega) (by omega) (by omega) (.inl ⟨rfl,rfl⟩)
    refine Plan.marked z plan ?_
    rintro D ⟨⟨⟨du,cd,_⟩,_⟩,zd⟩
    exact ⟨zd,erase_subset_erase z du,by rw [card_erase_of_mem zd]; exact cd.remove,by simp [Hits]⟩
  · have c := card_sdiff_of_subset sub
    refine mode_scan (s := s) (d := d) (U := U \ Q) (by omega) (by decide) (by omega) ?_
    rintro D ⟨⟨du,cd,_⟩,dis⟩
    exact ⟨subset_sdiff.mpr ⟨du,dis.symm⟩,cd⟩

/-- A miss after the initial triple leaves two known negatives and
a positive pair. Spend one test on it, then restart with three fewer
labels and one fewer mark. -/
theorem first_miss {n s h d : ℕ} {U E : Finset (Fin n)} {x y : Fin n}
    (ih : ∀ m < h, Reach n s m) (pop : 3*d+2 ≤ U.card+s) (pos : 0 < d)
    (budget : 2*d + (U.card+s-2)/3 ≤ h+1)
    (two : E.card = 2) (fx : x ∉ E) (fy : y ∉ insert x E)
    (sub : insert x E ⊆ U) (yu : y ∈ U) :
    Plan 3 (h-1) (fun D => Possible s U d [insert x E] D ∧ Disjoint {y,x} D) := by
  have q : ({y,x} : Finset (Fin n)) ⊆ U := by
    exact insert_subset yu (singleton_subset_iff.mpr (sub (mem_insert_self _ _)))
  have eq : ({y,x} : Finset (Fin n)).card = 2 :=
    card_eq_two.mpr ⟨y,x,fun e => fy (e.symm ▸ mem_insert_self _ E),rfl⟩
  refine resolve_pair (by decide) two (by omega) ?_ ?_
  · rintro D ⟨hits,miss⟩
    exact Spine.hit_tip (hits.2.2 _ List.mem_cons_self)
      (disjoint_left.mp miss (by simp))
  intro z hz
  have zu : z ∈ U \ ({y,x} : Finset (Fin n)) := by
    have zy : z ≠ y := fun e => fy (mem_insert_of_mem (e ▸ hz))
    have zx : z ≠ x := fun e => fx (e ▸ hz)
    exact mem_sdiff.mpr ⟨sub (mem_insert_of_mem hz),by simp [zy,zx]⟩
  have sz := card_erase_add_one zu
  have drop := card_sdiff_of_subset q
  have restart := ih (h-1-1) (by omega) ((U \ {y,x}).erase z) (d-1) 0 []
    (by omega) (by omega) (by omega) (.inl ⟨rfl,rfl⟩)
  refine Plan.marked z restart ?_
  rintro D ⟨⟨⟨du,cd,_⟩,miss⟩,zd⟩
  have ds := subset_sdiff.mpr ⟨du,miss.symm⟩
  exact ⟨zd,erase_subset_erase z ds,by rw [card_erase_of_mem zd]; exact cd.remove,by simp [Hits]⟩

end Path
end TripleBound

namespace TripleBound.Path
open Finset

/-- After two or more hits, a miss at the next pair {y,x} determines
the preceding label a to be marked. Drop a,x,y. Every answer preceding
the last two hits is still available on the shorter path. -/
theorem later_miss {n s h d j : ℕ} {U V E : Finset (Fin n)} {a x y : Fin n}
    {H : List (Finset (Fin n))} (ih : ∀ m < h, Reach n s m)
    (pop : 3*d+2 ≤ U.card+s) (more : j+1+1 < 2*d)
    (budget : 2*d + (U.card+s-2)/3 ≤ h+(j+1+1))
    (pre : Spine j V E H) (fa : a ∉ V) (fx : x ∉ insert a V)
    (fy : y ∉ insert x (insert a V)) (sub : insert x (insert a V) ⊆ U) (yu : y ∈ U) :
    Plan 3 (h-1) (fun D => Possible s U d ({x,a} :: insert a E :: H) D ∧ Disjoint {y,x} D) := by
  have ax : x ≠ a := fun e => fx (e.symm ▸ mem_insert_self a V)
  have yx : y ≠ x := fun e => fy (e.symm ▸ mem_insert_self x _)
  have ya : y ≠ a := fun e => fy (mem_insert_of_mem (e.symm ▸ mem_insert_self a V))
  have inx : x ∈ U := sub (mem_insert_self _ _)
  have ina : a ∈ U := sub (mem_insert_of_mem (mem_insert_self _ _))
  have block : ({y,x} : Finset (Fin n)) ⊆ U := insert_subset yu (singleton_subset_iff.mpr inx)
  have count : ({y,x} : Finset (Fin n)).card = 2 := card_eq_two.mpr ⟨y,x,yx,rfl⟩
  let W := U \ ({y,x} : Finset (Fin n))
  have aw : a ∈ W := mem_sdiff.mpr ⟨ina, by simp [Ne.symm ax,Ne.symm ya]⟩
  have cw : W.card = U.card-2 := by unfold W; rw [card_sdiff_of_subset block,count]
  have size := card_erase_add_one aw
  have kept : V ⊆ W.erase a := by
    intro z hz
    have za : z ≠ a := fun e => fa (e ▸ hz)
    have zx : z ≠ x := fun e => fx (mem_insert_of_mem (e ▸ hz))
    have zy : z ≠ y := fun e => fy (mem_insert_of_mem (mem_insert_of_mem (e ▸ hz)))
    have zu : z ∈ U := sub (mem_insert_of_mem (mem_insert_of_mem hz))
    exact mem_erase.mpr ⟨za,mem_sdiff.mpr ⟨zu,by simp [zy,zx]⟩⟩
  have resume := ih (h-1) (by omega) (W.erase a) (d-1) j H
    (by omega) (by omega) (by omega) (.inr ⟨by omega,V,E,kept,pre⟩)
  refine Plan.marked a resume ?_
  rintro D ⟨⟨du,cd,hit⟩,miss⟩
  have ad : a ∈ D := (Spine.hit_both (hit _ List.mem_cons_self)).resolve_left
    (disjoint_left.mp miss (by simp))
  have dw : D ⊆ W := subset_sdiff.mpr ⟨du,miss.symm⟩
  refine ⟨ad,erase_subset_erase _ dw,by rw [card_erase_of_mem ad]; exact cd.remove,pre.erase_outside fa ?_⟩
  exact fun S hs => hit S (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ hs))

/-- Continue a positive path, or return the unique alternating assignment
when the 2d tests of the path are exhausted. -/
theorem follow {n s h d k : ℕ} {U V E : Finset (Fin n)} {H : List (Finset (Fin n))}
    (ih : ∀ m < h, Reach n s m) (mode : s ≤ 1) (pop : 3*d+2 ≤ U.card+s) (steps : k ≤ 2*d)
    (budget : 2*d + (U.card+s-2)/3 ≤ h+k)
    (sub : V ⊆ U) (path : Spine k V E H) :
    Plan 3 h (Possible s U d H) := by
  by_cases full : k = 2*d
  · obtain ⟨A,_,unique⟩ := path.saturation
    exact Plan.known A (fun D hd => ((unique D hd.2.2).2
      (by have := hd.2.1.1; have := (unique D hd.2.2).1; omega)).1)
  have more : k < 2*d := by omega
  obtain ⟨cv,tip,two,_⟩ := path.info
  obtain ⟨y,yu,fy⟩ := exists_mem_notMem_of_card_lt_card (by omega : V.card < U.card)
  have q : insert y E ⊆ U := insert_subset yu (tip.trans sub)
  have cq := card_insert_of_notMem (notMem_mono tip fy)
  refine Plan.branch (Q := insert y E) (by omega) (by omega) ?_ ?_
  · have yes := ih (h-1) (by omega) U d (k+1) (insert y E :: H)
      (by omega) (by omega) (by omega)
      (.inr ⟨pop,_,_,insert_subset yu sub,.step path fy⟩)
    refine yes.weaken le_rfl le_rfl ?_
    rintro D ⟨⟨du,cd,hit⟩,new⟩
    refine ⟨du,cd,?_⟩
    intro A ha
    rcases List.mem_cons.mp ha with rfl | old
    · exact new
    exact hit _ old
  cases path with
  | base start =>
    have sz := card_sdiff_of_subset q
    have no := ih (h-1) (by omega) (U \ insert y V) d 0 []
      (by omega) (by omega) (by omega) (.inl ⟨rfl,rfl⟩)
    refine no.weaken le_rfl le_rfl ?_
    rintro D ⟨⟨du,cd,hd⟩,miss⟩
    exact ⟨subset_sdiff.mpr ⟨du,miss.symm⟩,cd,hd⟩
  | step old fx =>
    cases old with
    | base start => exact first_miss ih pop (by omega) budget start fx fy sub yu
    | step pre fa => exact later_miss ih pop more budget pre fa fx fy sub yu

theorem reachable (n s h : ℕ) (mode : s ≤ 1) : Reach n s h := by
  induction h using Nat.strong_induction_on with
  | h h ih =>
    intro U d k H live steps budget seed
    rcases seed with ⟨rfl,rfl⟩ | ⟨pop,V,E,sub,p⟩
    · by_cases dense : U.card+s ≤ 3*d
      · exact mode_scan (s := s) (U := U) (d := d) (by omega) (by decide) (by omega)
          (fun _ h => ⟨h.1,h.2.1⟩)
      by_cases pos : 0 < d
      case neg =>
        exact Plan.known ∅ (fun D hd => card_eq_zero.mp (by have := hd.2.1.1; omega))
      by_cases eq : U.card+s = 3*d+1
      · exact open_pair ih mode pos eq budget
      obtain ⟨E,sub,two⟩ := exists_subset_card_eq (by omega : 2 ≤ U.card)
      exact follow ih mode (by omega) steps budget sub (.base two)
    exact follow ih mode pop steps budget sub p

end TripleBound.Path

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

-- Following Darby Bailey's private endpoint argument (Desk 13972), force a
-- positive answer at the first test touching the pair. Mark the touched
-- endpoint z, and use the other endpoint x to encode the old bit of z.
private def pairLift {n : ℕ} (x z : Fin n) (D : Finset (Fin n)) : Finset (Fin n) :=
  if z ∈ D then insert x D else insert z D

private def pairRead {n : ℕ} (x z : Fin n) (A : Finset (Fin n)) : Finset (Fin n) :=
  if x ∈ A then A.erase x else A.erase z

private theorem pair_read_lift {n : ℕ} {D : Finset (Fin n)} {x z : Fin n} (hx : x ∉ D) :
    pairRead x z (pairLift x z D) = D := by
  by_cases hz : z ∈ D
  · simp [pairLift, pairRead, hz, erase_insert hx]
  by_cases h : x = z
  · subst z
    simp [pairLift, pairRead, hx]
  simp [pairLift, pairRead, hz, h, hx]

private theorem pair_forced_mem {n : ℕ} (D : Finset (Fin n)) (x z : Fin n) :
    z ∈ pairLift x z D := by
  unfold pairLift
  split
  · exact mem_insert_of_mem ‹z ∈ D›
  · exact mem_insert_self _ _

private theorem pair_lift_no {n : ℕ} {D Q : Finset (Fin n)} {x z : Fin n} (hx : x ∉ D) (hz : z ∉ Q) :
    Q ∩ pairLift x z D = ∅ ↔ (if x ∈ Q then insert z (Q.erase x) else Q) ∩ D = ∅ := by
  rw [← disjoint_iff_inter_eq_empty, ← disjoint_iff_inter_eq_empty]
  have same : Disjoint (Q.erase x) D ↔ Disjoint Q D := by
    rw [disjoint_right, disjoint_right]
    constructor
    · intro h a ha aq
      have ax : a ≠ x := by intro e; exact hx (e ▸ ha)
      exact h ha (mem_erase.mpr ⟨ax,aq⟩)
    · intro h a ha aq
      exact h ha (mem_of_mem_erase aq)
  by_cases zd : z ∈ D <;> by_cases xq : x ∈ Q <;>
    simp [pairLift, zd, xq, hz, disjoint_insert_left, disjoint_insert_right, same]

private def pairTree {n : ℕ} (x z : Fin n) : Tree n → Tree n
  | .leaf A => .leaf (pairRead x z A)
  | .node Q p m =>
    if z ∈ Q then pairTree x z p
    else .node (if x ∈ Q then insert z (Q.erase x) else Q) (pairTree x z p) (pairTree x z m)

private theorem pair_tree_depth {n : ℕ} (T : Tree n) (x z : Fin n) :
    (pairTree x z T).depth ≤ T.depth := by
  induction T with
  | leaf => exact le_rfl
  | node Q p m hp hm =>
    rw [pairTree, Tree.depth]
    split
    · omega
    · rw [Tree.depth]
      omega

-- Removing x before substituting z preserves every query-size bound,
-- including bounds on branches that are never followed by a valid input.
private theorem pair_tree_cap {n b : ℕ} {T : Tree n} (x z : Fin n) (cap : Capped b T) :
    Capped b (pairTree x z T) := by
  induction T with
  | leaf => exact True.intro
  | node Q p m hp hm =>
    rw [Capped] at cap
    rw [pairTree]
    split
    · exact hp cap.2.1
    · rw [Capped]
      refine ⟨?_, hp cap.2.1, hm cap.2.2⟩
      split
      · have lower := card_pos.mpr (show Q.Nonempty from ⟨x,‹x ∈ Q›⟩)
        have size := card_erase_of_mem ‹x ∈ Q›
        have ins := card_insert_le z (Q.erase x)
        omega
      · exact cap.1

private theorem pair_tree_run {n : ℕ} (T : Tree n) {D : Finset (Fin n)} {x z : Fin n} (xD : x ∉ D) :
    (pairTree x z T).run D = pairRead x z (T.run (pairLift x z D)) := by
  induction T with
  | leaf => rfl
  | node Q p m hp hm =>
    by_cases hz : z ∈ Q
    · have h : Q ∩ pairLift x z D ≠ ∅ :=
        Nonempty.ne_empty ⟨z, mem_inter.mpr ⟨hz, pair_forced_mem D x z⟩⟩
      rw [pairTree, if_pos hz, Tree.run, if_neg h, hp]
    · simp only [pairTree, if_neg hz, Tree.run, pair_lift_no xD hz]
      split <;> split <;> assumption

private theorem pair_cons {n : ℕ} {U D Q : Finset (Fin n)} {d : ℕ} {H : List (Finset (Fin n))} :
    Fits U d (Q :: H) D ↔ Fits U d H D ∧ Q ∩ D ≠ ∅ := by
  simp only [Fits, Hits, List.forall_mem_cons, nonempty_iff_ne_empty]
  exact ⟨fun ⟨u,c,a,b⟩ => ⟨⟨u,c,b⟩,a⟩, fun ⟨⟨u,c,b⟩,a⟩ => ⟨u,c,a,b⟩⟩

private theorem pair_sdiff {n : ℕ} {U D Q : Finset (Fin n)} {d : ℕ} {H : List (Finset (Fin n))} :
    Fits (U \ Q) d H D ↔ Fits U d H D ∧ Q ∩ D = ∅ := by
  simp only [Fits, subset_sdiff, ← disjoint_iff_inter_eq_empty]
  exact ⟨fun ⟨⟨u,a⟩,c,b⟩ => ⟨⟨u,c,b⟩,a.symm⟩, fun ⟨⟨u,c,b⟩,a⟩ => ⟨⟨u,a.symm⟩,c,b⟩⟩

private theorem pair_extend {n : ℕ} {U D : Finset (Fin n)} {d : ℕ} {H : List (Finset (Fin n))}
    {x y z : Fin n} (hd : 0 < d) (hD : Fits (U.erase x) (d-1) H D)
    (zU : z ∈ U) (fresh : z ∉ D) (hit : z = x ∨ z = y ∨ y ∈ D) :
    Fits U d ({x,y} :: H) (insert z D) := by
  refine pair_cons.mpr ⟨⟨insert_subset zU (subset_erase.mp hD.1).1, ?_, ?_⟩, ?_⟩
  · rw [card_insert_of_notMem fresh, hD.2.1, Nat.sub_add_cancel hd]
  · intro S hS
    obtain ⟨a,ha⟩ := hD.2.2 S hS
    exact ⟨a, mem_inter.mpr ⟨(mem_inter.mp ha).1, mem_insert_of_mem (mem_inter.mp ha).2⟩⟩
  · apply Nonempty.ne_empty
    rcases hit with rfl | rfl | hy
    · exact ⟨z, mem_inter.mpr ⟨by simp, mem_insert_self _ _⟩⟩
    · exact ⟨z, mem_inter.mpr ⟨by simp, mem_insert_self _ _⟩⟩
    · exact ⟨y, mem_inter.mpr ⟨by simp, mem_insert_of_mem hy⟩⟩

private theorem pair_first {n : ℕ} {U Q : Finset (Fin n)} {d : ℕ} {H : List (Finset (Fin n))}
    {x y z : Fin n} {p m : Tree n} (hd : 0 < d) (xU : x ∈ U) (yU : y ∈ U)
    (hz : z = x ∨ z = y) (zQ : z ∈ Q)
    (ok : Tests U d ({x,y} :: H) (.node Q p m)) :
    Tests (U.erase x) (d-1) H (pairTree x z p) := by
  intro D hD
  have xD := (subset_erase.mp hD.1).2
  have h : Fits U d ({x,y} :: H) (pairLift x z D) := by
    unfold pairLift
    split
    · exact pair_extend hd hD xU xD (Or.inl rfl)
    · have zU : z ∈ U := hz.elim (fun a => a.symm ▸ xU) (fun a => a.symm ▸ yU)
      exact pair_extend hd hD zU ‹z ∉ D› (hz.imp_right Or.inl)
  have pos : Q ∩ pairLift x z D ≠ ∅ :=
    Nonempty.ne_empty ⟨z, mem_inter.mpr ⟨zQ, pair_forced_mem D x z⟩⟩
  have r := ok _ h
  rw [Tree.run, if_neg pos] at r
  rw [pair_tree_run _ xD, r, pair_read_lift xD]

private theorem pair_depth_pos {n : ℕ} {A B : Finset (Fin n)} {x : Fin n} {T : Tree n}
    (xA : x ∈ A) (xB : x ∉ B) (ra : T.run A = A) (rb : T.run B = B) :
    0 < T.depth := by
  cases T with
  | leaf L =>
    change L = A at ra
    change L = B at rb
    exact False.elim (xB ((ra.symm.trans rb) ▸ xA))
  | node Q p m =>
    rw [Tree.depth]
    omega

private theorem pair_yes {n : ℕ} {U Q A : Finset (Fin n)} {d : ℕ} {H : List (Finset (Fin n))}
    {p m : Tree n} (ok : Tests U d H (.node Q p m)) (ha : Fits U d H A)
    (hit : Q ∩ A ≠ ∅) : p.run A = A := by
  have r := ok A ha
  rw [Tree.run, if_neg hit] at r
  exact r

private theorem pair_no {n : ℕ} {U Q A : Finset (Fin n)} {d : ℕ} {H : List (Finset (Fin n))}
    {p m : Tree n} (ok : Tests U d H (.node Q p m)) (ha : Fits U d H A)
    (miss : Q ∩ A = ∅) : m.run A = A := by
  have r := ok A ha
  rw [Tree.run, if_pos miss] at r
  exact r

-- If the query avoids the pair and splits the smaller family, one of its
-- two branches must still distinguish two inputs of the original family.
private theorem pair_room {n : ℕ} {U Q D E : Finset (Fin n)} {d : ℕ} {H : List (Finset (Fin n))}
    {x y : Fin n} {p m : Tree n} (hd : 0 < d) (xU : x ∈ U) (yU : y ∈ U)
    (xy : x ≠ y) (xQ : x ∉ Q) (yQ : y ∉ Q) (ok : Tests U d ({x,y} :: H) (.node Q p m))
    (hD : Fits (U.erase x) (d-1) H D) (hit : Q ∩ D ≠ ∅)
    (hE : Fits (U.erase x) (d-1) H E) (miss : Q ∩ E = ∅) :
    0 < max p.depth m.depth := by
  have xD := (subset_erase.mp hD.1).2
  have xE := (subset_erase.mp hE.1).2
  by_cases yE : y ∈ E
  · -- Move the new mark to a tested element of D. This gives another hit.
    obtain ⟨z,hz⟩ := nonempty_of_ne_empty hit
    obtain ⟨zQ,zD⟩ := mem_inter.mp hz
    have zU : z ∈ U := (subset_erase.mp hD.1).1 zD
    have zE := disjoint_left.mp (disjoint_iff_inter_eq_empty.mpr miss) zQ
    have xz : x ≠ z := by intro e; apply xQ; rwa [e]
    have rx := pair_yes ok (pair_extend hd hD xU xD (Or.inl rfl))
      (Nonempty.ne_empty ⟨z,mem_inter.mpr ⟨zQ, mem_insert_of_mem zD⟩⟩)
    have rz := pair_yes ok (pair_extend hd hE zU zE (Or.inr (Or.inr yE)))
      (Nonempty.ne_empty ⟨z,mem_inter.mpr ⟨zQ, mem_insert_self _ _⟩⟩)
    have hp := pair_depth_pos (mem_insert_self x D) (by simp [xz, xE]) rx rz
    omega
  · -- Mark x or y. Both extensions are misses.
    have dis := disjoint_iff_inter_eq_empty.mpr miss
    have rx := pair_no ok (pair_extend hd hE xU xE (Or.inl rfl))
      (disjoint_iff_inter_eq_empty.mp (disjoint_insert_right.mpr ⟨xQ,dis⟩))
    have ry := pair_no ok (pair_extend hd hE yU yE (Or.inr (Or.inl rfl)))
      (disjoint_iff_inter_eq_empty.mp (disjoint_insert_right.mpr ⟨yQ,dis⟩))
    have hm := pair_depth_pos (mem_insert_self x E) (by simp [xy, xE]) rx ry
    omega

-- A branch of the original tree may solve an empty family. The truncated
-- subtraction lets the induction cover this possibility without hypotheses
-- on the number or shape of the remaining pools.
private theorem pair_shrink {n : ℕ} {d : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    {T : Tree n} {x y : Fin n} (hd : 0 < d) (xy : x ≠ y) (xU : x ∈ U) (yU : y ∈ U)
    (ok : Tests U d ({x,y} :: H) T) :
    ∃ T' : Tree n, Tests (U.erase x) (d-1) H T' ∧ T'.depth ≤ T.depth - 1 ∧
      ∀ b, Capped b T → Capped b T' := by
  induction T generalizing U H with
  | leaf A =>
    refine ⟨.leaf (A.erase x), ?_, Nat.zero_le _, fun _ _ => True.intro⟩
    intro D hD
    have xD := (subset_erase.mp hD.1).2
    have r := ok _ (pair_extend hd hD xU xD (Or.inl rfl))
    change A = insert x D at r
    exact (congrArg (fun L : Finset (Fin n) => L.erase x) r).trans (erase_insert xD)
  | node Q p m ihp ihm =>
    simp only [Tree.depth, Nat.add_sub_cancel_left]
    by_cases xQ : x ∈ Q
    · exact ⟨pairTree x x p, pair_first hd xU yU (Or.inl rfl) xQ ok,
        (pair_tree_depth p x x).trans (le_max_left _ _),
        fun _ cap => pair_tree_cap x x ((Capped.eq_2 ..).mp cap).2.1⟩
    by_cases yQ : y ∈ Q
    · exact ⟨pairTree x y p, pair_first hd xU yU (Or.inr rfl) yQ ok,
        (pair_tree_depth p x y).trans (le_max_left _ _),
        fun _ cap => pair_tree_cap x y ((Capped.eq_2 ..).mp cap).2.1⟩
    have pok : Tests U d ({x,y} :: Q :: H) p := by
      intro D hD
      obtain ⟨b,hit⟩ := pair_cons.mp hD
      obtain ⟨a,pos⟩ := pair_cons.mp b
      exact pair_yes ok (pair_cons.mpr ⟨a,hit⟩) pos
    have mok : Tests (U \ Q) d ({x,y} :: H) m := by
      intro D hD
      obtain ⟨a,miss⟩ := pair_sdiff.mp hD
      exact pair_no ok a miss
    obtain ⟨P,cP,bP,kP⟩ := ihp xU yU pok
    obtain ⟨M,cM,bM,kM⟩ := ihm (mem_sdiff.mpr ⟨xU,xQ⟩) (mem_sdiff.mpr ⟨yU,yQ⟩) mok
    rw [← erase_sdiff_comm] at cM
    have pos : ∀ D, Fits (U.erase x) (d-1) H D → Q ∩ D ≠ ∅ → P.run D = D :=
      fun D h w => cP D (pair_cons.mpr ⟨h,w⟩)
    have neg : ∀ D, Fits (U.erase x) (d-1) H D → Q ∩ D = ∅ → M.run D = D :=
      fun D h w => cM D (pair_sdiff.mpr ⟨h,w⟩)
    by_cases room : 0 < max p.depth m.depth
    · refine ⟨.node Q P M, ?_, ?_, ?_⟩
      · intro D hD
        rw [Tree.run]
        split
        · exact neg _ hD ‹_›
        · exact pos _ hD ‹_›
      · rw [Tree.depth]
        omega
      · intro b cap
        rw [Capped] at cap ⊢
        exact ⟨cap.1, kP b cap.2.1, kM b cap.2.2⟩
    -- The last test can be omitted. On the contracted family its answer
    -- is constant, since two possible answers would force more depth.
    by_cases hit : ∃ D, Fits (U.erase x) (d-1) H D ∧ Q ∩ D ≠ ∅
    · obtain ⟨D,hD,qD⟩ := hit
      refine ⟨P, ?_, by omega, fun b cap => kP b ((Capped.eq_2 ..).mp cap).2.1⟩
      intro E hE
      apply pos E hE
      intro qE
      exact room (pair_room hd xU yU xy xQ yQ ok hD qD hE qE)
    · refine ⟨M, ?_, by omega, fun b cap => kM b ((Capped.eq_2 ..).mp cap).2.2⟩
      intro D hD
      apply neg D hD
      by_contra qD
      exact hit ⟨D,hD,qD⟩

private theorem pair_cover {n : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    (well : ∀ S ∈ H, S ⊆ U ∧ S.Nonempty) :
    ∃ A : Finset (Fin n), A ⊆ U ∧ A.card ≤ H.length ∧ Hits H A := by
  induction H with
  | nil => exact ⟨∅, empty_subset _, le_rfl, by simp [Hits]⟩
  | cons S H ih =>
    obtain ⟨su,a,ha⟩ := well S List.mem_cons_self
    obtain ⟨A,au,ca,hits⟩ := ih (fun Q q => well Q (List.mem_cons_of_mem _ q))
    refine ⟨insert a A, insert_subset (su ha) au, ?_, ?_⟩
    · exact (card_insert_le a A).trans (Nat.add_le_add_right ca 1)
    intro Q q
    rcases List.mem_cons.mp q with rfl | q
    · exact ⟨a,mem_inter.mpr ⟨ha,mem_insert_self _ _⟩⟩
    obtain ⟨b,hb⟩ := hits Q q
    exact ⟨b,mem_inter.mpr ⟨(mem_inter.mp hb).1,mem_insert_of_mem (mem_inter.mp hb).2⟩⟩

/-- Contract a positive pair that is disjoint from all remaining requirements.
One test is saved, even for an adaptive tree with other positive pairs. -/
theorem pair_drop_preserving {n d : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    {T : Tree n} {x y : Fin n} (xU : x ∈ U) (yU : y ∈ U) (xy : x ≠ y)
    (dx : ∀ S ∈ H, x ∉ S) (dy : ∀ S ∈ H, y ∉ S) (hd : H.length + 1 ≤ d)
    (hg : d < U.card) (well : ∀ S ∈ H, S ⊆ U ∧ S.Nonempty)
    (ok : Tests U d ({x,y} :: H) T) :
    ∃ T' : Tree n, Tests (U.erase x) (d-1) H T' ∧ T'.depth + 1 ≤ T.depth ∧
      ∀ b, Capped b T → Capped b T' := by
  have h : 0 < d := by omega
  obtain ⟨T',ok',b,k⟩ := pair_shrink h xy xU yU ok
  refine ⟨T',ok',?_,k⟩
  -- Build a feasible input missing both endpoints. Inserting either one
  -- gives two different admissible inputs, so the initial tree is not a leaf.
  have good : ∀ S ∈ H, S ⊆ (U.erase x).erase y ∧ S.Nonempty := by
    intro S e
    obtain ⟨sub,ne⟩ := well S e
    exact ⟨subset_erase.mpr ⟨subset_erase.mpr ⟨sub,dx S e⟩,dy S e⟩,ne⟩
  obtain ⟨A,sub,sz,hits⟩ := pair_cover good
  have cap : d-1 ≤ ((U.erase x).erase y).card := by
    rw [card_erase_of_mem (mem_erase.mpr ⟨xy.symm,yU⟩), card_erase_of_mem xU]
    omega
  obtain ⟨D,ad,du,cd⟩ := exists_subsuperset_card_eq sub (by omega : A.card ≤ d-1) cap
  obtain ⟨su,yD⟩ := subset_erase.mp du
  have xD := (subset_erase.mp su).2
  have hD : Fits (U.erase x) (d-1) H D := by
    refine ⟨su,cd,?_⟩
    intro S e
    exact (hits S e).mono (inter_subset_inter (Subset.refl _) ad)
  have rx := ok _ (pair_extend h hD xU xD (Or.inl rfl))
  have ry := ok _ (pair_extend h hD yU yD (Or.inr (Or.inl rfl)))
  have hp := pair_depth_pos (mem_insert_self x D) (by simp [xy,xD]) rx ry
  omega

/-- Contract a positive pair that is disjoint from all remaining requirements.
One test is saved, even for an adaptive tree with other positive pairs. -/
theorem pair_drop {n d : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    {T : Tree n} {x y : Fin n} (xU : x ∈ U) (yU : y ∈ U) (xy : x ≠ y)
    (dx : ∀ S ∈ H, x ∉ S) (dy : ∀ S ∈ H, y ∉ S) (hd : H.length + 1 ≤ d)
    (hg : d < U.card) (well : ∀ S ∈ H, S ⊆ U ∧ S.Nonempty)
    (ok : Tests U d ({x,y} :: H) T) :
    ∃ T' : Tree n, Tests (U.erase x) (d-1) H T' ∧ T'.depth + 1 ≤ T.depth := by
  obtain ⟨T', good, depth, _⟩ := pair_drop_preserving xU yU xy dx dy hd hg well ok
  exact ⟨T',good,depth⟩

end TripleBound

namespace TripleBound

open scoped Classical
open Finset

noncomputable def hitFamily {n : ℕ} (U : Finset (Fin n)) (d : ℕ)
    (H : List (Finset (Fin n))) : Finset (Finset (Fin n)) :=
  (U.powersetCard d).filter (fun D => Hits H D)

theorem mem_hitFamily {n : ℕ} {U D : Finset (Fin n)} {d : ℕ} {H : List (Finset (Fin n))} :
    D ∈ hitFamily U d H ↔ Fits U d H D := by
  simp only [hitFamily, mem_filter, mem_powersetCard, Fits, and_assoc]

theorem hits_cons_iff {n : ℕ} {S D : Finset (Fin n)} {H : List (Finset (Fin n))} :
    Hits (S :: H) D ↔ (S ∩ D).Nonempty ∧ Hits H D := by
  simp [Hits]

/-- When the first triple trades x for a label absent from all later triples,
the number of hitting sets cannot increase. On the difference of the two
families, replace y by x. This preserves every later hit and is reversible. -/
theorem trade_label {n : ℕ} {U S : Finset (Fin n)} {d : ℕ} {H : List (Finset (Fin n))}
    {x y : Fin n} (hx : x ∈ S) (hs : S ⊆ U) (hy : y ∉ S)
    (fresh : ∀ T ∈ H, y ∉ T) :
    (hitFamily U d (insert y (S.erase x) :: H)).card ≤
      (hitFamily U d (S :: H)).card := by
  let T := insert y (S.erase x)
  let A := hitFamily U d (T :: H)
  let B := hitFamily U d (S :: H)
  have info : ∀ D ∈ A \ B, Fits U d H D ∧ y ∈ D ∧ Disjoint S D := by
    intro D hD
    obtain ⟨hA, hB⟩ := mem_sdiff.mp hD
    obtain ⟨hsub, hcard, hh⟩ := mem_hitFamily.mp hA
    obtain ⟨hit, hrest⟩ := hits_cons_iff.mp hh
    have hdis : Disjoint S D := by
      refine disjoint_left.mpr ?_
      intro z hz hzD
      exact hB (mem_hitFamily.mpr ⟨hsub, hcard,
        hits_cons_iff.mpr ⟨⟨z, mem_inter.mpr ⟨hz, hzD⟩⟩, hrest⟩⟩)
    refine ⟨⟨hsub, hcard, hrest⟩, ?_, hdis⟩
    obtain ⟨z, hz⟩ := hit
    obtain ⟨hzT, hzD⟩ := mem_inter.mp hz
    rcases mem_insert.mp hzT with hzy | he
    · exact hzy ▸ hzD
    · exact False.elim (disjoint_left.mp hdis (mem_erase.mp he).2 hzD)
  have undo : ∀ D ∈ A \ B, insert y ((insert x (D.erase y)).erase x) = D := by
    intro D hD
    obtain ⟨_, hyD, hdis⟩ := info D hD
    have hn := notMem_mono (erase_subset y D) (disjoint_left.mp hdis hx)
    rw [erase_insert hn, insert_erase hyD]
  have diff : (A \ B).card ≤ (B \ A).card := by
    refine card_le_card_of_injOn (fun D => insert x (D.erase y)) ?_ ?_
    · intro D hD
      obtain ⟨⟨hsub, hcard, hrest⟩, hyD, hdis⟩ := info D hD
      refine mem_sdiff.mpr ⟨mem_hitFamily.mpr ⟨?_, ?_, hits_cons_iff.mpr ⟨?_, ?_⟩⟩, ?_⟩
      · exact insert_subset (hs hx) ((erase_subset y D).trans hsub)
      · have hn := notMem_mono (erase_subset y D) (disjoint_left.mp hdis hx)
        rw [card_insert_of_notMem hn, card_erase_add_one hyD, hcard]
      · exact ⟨x, mem_inter.mpr ⟨hx, mem_insert_self _ _⟩⟩
      · intro R hR
        obtain ⟨z, hz⟩ := hrest R hR
        obtain ⟨hzR, hzD⟩ := mem_inter.mp hz
        have hne : z ≠ y := fun e => fresh R hR (e ▸ hzR)
        exact ⟨z, mem_inter.mpr ⟨hzR, mem_insert_of_mem (mem_erase.mpr ⟨hne, hzD⟩)⟩⟩
      · intro hA
        obtain ⟨z, hz⟩ := (hits_cons_iff.mp (mem_hitFamily.mp hA).2.2).1
        obtain ⟨hzT, hzE⟩ := mem_inter.mp hz
        rcases mem_insert.mp hzT with hzy | he
        · subst z
          rcases mem_insert.mp hzE with hyx | he'
          · exact hy (hyx.symm ▸ hx)
          · exact notMem_erase _ _ he'
        · obtain ⟨hzx, hzS⟩ := mem_erase.mp he
          rcases mem_insert.mp hzE with heq | he'
          · exact hzx heq
          · exact disjoint_left.mp hdis hzS (mem_erase.mp he').2
    · intro D hD E hE eq
      exact (undo D hD).symm.trans
        ((congrArg (fun F : Finset (Fin n) => insert y (F.erase x)) eq).trans (undo E hE))
  have hA := card_sdiff_add_card_inter A B
  have hB := card_sdiff_add_card_inter B A
  rw [inter_comm B A] at hB
  change A.card ≤ B.card
  omega

theorem cover_triples {n : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    (legal : Legal U H) : ∃ W : Finset (Fin n), W.card ≤ 3 * H.length ∧ ∀ T ∈ H, T ⊆ W := by
  induction H with
  | nil => exact ⟨∅, by simp⟩
  | cons S H ih =>
    obtain ⟨W, bound, cover⟩ := ih (fun T hT => legal T (List.mem_cons_of_mem S hT))
    refine ⟨S ∪ W, ?_, ?_⟩
    · have hs := (legal S (List.mem_cons_self)).2
      have hu := card_union_le S W
      rw [List.length_cons]
      omega
    · intro T hT
      rcases List.mem_cons.mp hT with rfl | ht
      · exact subset_union_left
      · exact (cover T ht).trans subset_union_right

/-- Repeat the exchange until a pool is isolated from the tail. -/
theorem isolate_pool {n w : ℕ} {U S W : Finset (Fin n)} {d : ℕ}
    {H : List (Finset (Fin n))} (hs : S ⊆ U) (hc : S.card = w)
    (cover : ∀ T ∈ H, T ⊆ W) (room : w + W.card ≤ U.card)
    (k : ℕ) (bound : (S ∩ W).card ≤ k) :
    ∃ P : Finset (Fin n), P ⊆ U ∧ P.card = w ∧ Disjoint P W ∧
      (hitFamily U d (P :: H)).card ≤ (hitFamily U d (S :: H)).card := by
  induction k using Nat.strong_induction_on generalizing S with
  | h k ih =>
    by_cases hzero : (S ∩ W).card = 0
    · exact ⟨S, hs, hc, disjoint_iff_inter_eq_empty.mpr (card_eq_zero.mp hzero), le_rfl⟩
    obtain ⟨x, hx⟩ := card_pos.mp (Nat.pos_of_ne_zero hzero)
    have hu := card_union_add_card_inter S W
    have hlt : (S ∪ W).card < U.card := by omega
    obtain ⟨y, hyU, hy⟩ := exists_mem_notMem_of_card_lt_card hlt
    have hyS : y ∉ S := fun h => hy (mem_union_left _ h)
    have hyW : y ∉ W := fun h => hy (mem_union_right _ h)
    have hxS := (mem_inter.mp hx).1
    let T := insert y (S.erase x)
    have hTU : T ⊆ U := insert_subset hyU ((erase_subset x S).trans hs)
    have hTc : T.card = w := by
      have hy' := notMem_mono (erase_subset x S) hyS
      dsimp [T]
      rw [card_insert_of_notMem hy', card_erase_add_one hxS, hc]
    have hTW : T ∩ W = (S ∩ W).erase x := by
      ext z
      by_cases hzy : z = y
      · subst z
        simp [hyW]
      · simp [T, hzy, and_assoc]
    have dec : (T ∩ W).card < k := by
      rw [hTW]
      have he := card_erase_add_one hx
      omega
    obtain ⟨P, hP, hp, dis, small⟩ := ih _ dec hTU hTc le_rfl
    refine ⟨P, hP, hp, dis, small.trans ?_⟩
    exact trade_label hxS hs hyS (fun R hR => notMem_mono (cover R hR) hyW)

/-- Sum a uniform lower bound on distinct fibers of a map. -/
theorem sum_hit_fibers {α β : Type} [DecidableEq α] {A : Finset α} {B : Finset β}
    (p : β → α) {k : ℕ}
    (lower : ∀ a ∈ A, k ≤ (B.filter (fun b => p b = a)).card) :
    A.card * k ≤ B.card := by
  induction A using Finset.induction_on generalizing B with
  | empty => simp
  | @insert a A ha ih =>
    rw [card_insert_of_notMem ha, Nat.add_mul, one_mul, Nat.add_comm,
      ← card_filter_add_card_filter_not (s := B) (fun b => p b = a)]
    refine Nat.add_le_add (lower a (mem_insert_self _ _)) (ih ?_)
    intro t ht
    refine (lower t (mem_insert_of_mem ht)).trans (card_le_card ?_)
    intro b hb
    obtain ⟨hbB, hbt⟩ := mem_filter.mp hb
    refine mem_filter.mpr ⟨mem_filter.mpr ⟨hbB, ?_⟩, hbt⟩
    exact fun hba => ha ((hbt.symm.trans hba) ▸ ht)

/-- A nonempty k-subset of the isolated triple can be adjoined independently
to each hitting set for the remaining triples. The two parts are recovered
by intersection and set difference. -/
theorem lift_slice {n : ℕ} {U P : Finset (Fin n)} {H : List (Finset (Fin n))}
    (hp : P ⊆ U) {k : ℕ} (hk : 0 < k) (r : ℕ) :
    P.card.choose k * (hitFamily (U \ P) r H).card ≤
      ((hitFamily U (k + r) (P :: H)).filter (fun D => (P ∩ D).card = k)).card := by
  rw [← card_powersetCard]
  apply sum_hit_fibers (fun D => P ∩ D)
  intro X hx
  obtain ⟨hXP, hXc⟩ := mem_powersetCard.mp hx
  have parts : ∀ D ∈ hitFamily (U \ P) r H,
      P ∩ (X ∪ D) = X ∧ (X ∪ D) \ P = D := by
    intro D hD
    have hd := (subset_sdiff.mp (mem_hitFamily.mp hD).1).2
    constructor
    · rw [inter_union_distrib_left, inter_eq_right.mpr hXP,
        disjoint_iff_inter_eq_empty.mp hd.symm, union_empty]
    · rw [union_sdiff_distrib, sdiff_eq_empty_iff_subset.mpr hXP, empty_union,
        sdiff_eq_self_of_disjoint hd]
  refine card_le_card_of_injOn (fun D => X ∪ D) ?_ ?_
  · intro D hD
    obtain ⟨hsub, hcard, hrest⟩ := mem_hitFamily.mp hD
    obtain ⟨hDU, hd⟩ := subset_sdiff.mp hsub
    have hsplit := (parts D hD).1
    refine mem_filter.mpr ⟨mem_filter.mpr ⟨mem_hitFamily.mpr ⟨union_subset (hXP.trans hp) hDU,
      ?_, hits_cons_iff.mpr ⟨?_, ?_⟩⟩, ?_⟩, hsplit⟩
    · rw [card_union_of_disjoint (disjoint_of_subset_left hXP hd.symm), hXc, hcard]
    · rw [hsplit]
      exact card_pos.mp (hXc.symm ▸ hk)
    · intro T hT
      obtain ⟨z, hz⟩ := hrest T hT
      obtain ⟨hzT, hzD⟩ := mem_inter.mp hz
      exact ⟨z, mem_inter.mpr ⟨hzT, mem_union_right _ hzD⟩⟩
    · rw [hsplit, hXc]
  · intro D hD E hE eq
    exact (parts D hD).2.symm.trans
      ((congrArg (fun F : Finset (Fin n) => F \ P) eq).trans (parts E hE).2)

theorem two_slices {n : ℕ} {P : Finset (Fin n)} {F : Finset (Finset (Fin n))} :
    (F.filter (fun D => (P ∩ D).card = 1)).card +
      (F.filter (fun D => (P ∩ D).card = 2)).card ≤ F.card := by
  have dis : Disjoint (F.filter (fun D => (P ∩ D).card = 1))
      (F.filter (fun D => (P ∩ D).card = 2)) := by
    refine disjoint_left.mpr ?_
    intro D h1 h2
    have h := (mem_filter.mp h1).2.symm.trans (mem_filter.mp h2).2
    exact (by decide : (1 : ℕ) ≠ 2) h
  rw [← card_union_of_disjoint dis]
  exact card_le_card (union_subset (filter_subset _ _) (filter_subset _ _))

theorem three_slices {n : ℕ} {P : Finset (Fin n)} {F : Finset (Finset (Fin n))} :
    (F.filter (fun D => (P ∩ D).card = 1)).card +
      (F.filter (fun D => (P ∩ D).card = 2)).card +
      (F.filter (fun D => (P ∩ D).card = 3)).card ≤ F.card := by
  let A := F.filter (fun D => (P ∩ D).card = 3)
  have lower : ∀ k : ℕ, k < 3 → (F.filter (fun D => (P ∩ D).card = k)).card ≤
      ((F \ A).filter (fun D => (P ∩ D).card = k)).card := by
    intro k hk
    apply card_le_card
    intro D hd
    obtain ⟨mem,h⟩ := mem_filter.mp hd
    refine mem_filter.mpr ⟨mem_sdiff.mpr ⟨mem, ?_⟩,h⟩
    intro ha
    have eq := (mem_filter.mp ha).2
    omega
  refine le_trans (Nat.add_le_add_right
    ((Nat.add_le_add (lower 1 (by decide)) (lower 2 (by decide))).trans two_slices) _) ?_
  exact (card_sdiff_add_card_eq_card (filter_subset _ _)).le

/-- Disjoint triples with r marks in excess of one per triple and m labels
left after subtracting two per triple. The three terms distinguish whether
a designated triple contains one, two, or three marks. -/
def volume : ℕ → ℕ → ℕ → ℕ
  | 0, m, r => Nat.choose m r
  | t+1, m, r => 3 * volume t (m-1) r +
      (if 1 ≤ r then 3 * volume t (m-1) (r-1) else 0) +
      (if 2 ≤ r then volume t (m-1) (r-2) else 0)

theorem volume_ge {m t : ℕ} (room : t ≤ m) (r : ℕ) :
    3^t * Nat.choose m r ≤ volume t m r := by
  induction t generalizing m r with
  | zero => simp [volume]
  | succ t ih =>
    cases m with
    | zero => omega
    | succ m =>
      have ok : t ≤ m := by omega
      rw [volume, Nat.succ_sub_one, Nat.pow_succ, Nat.mul_comm _ 3, Nat.mul_assoc]
      apply le_trans _ (Nat.le_add_right _ _)
      cases r with
      | zero =>
        simp only [Nat.choose_zero_right, show ¬ (1 ≤ (0:ℕ)) by decide, ↓reduceIte, Nat.add_zero]
        simpa only [Nat.choose_zero_right] using Nat.mul_le_mul_left 3 (ih ok 0)
      | succ r =>
        rw [Nat.choose_succ_succ', if_pos (show 1 ≤ r.succ by omega), Nat.succ_sub_one,
          Nat.add_comm (m.choose r) (m.choose r.succ), Nat.mul_add, Nat.mul_add]
        exact Nat.add_le_add (Nat.mul_le_mul_left _ (ih ok _)) (Nat.mul_le_mul_left _ (ih ok _))

theorem peel_triple {n : ℕ} {U P : Finset (Fin n)} {H : List (Finset (Fin n))}
    (hp : P ⊆ U) (hc : P.card = 3) (room : 3 * (H.length + 1) ≤ U.card)
    (tail : ∀ e : ℕ, volume H.length ((U \ P).card - 2 * H.length) e ≤
      (hitFamily (U \ P) (H.length + e) H).card) (e : ℕ) :
    volume (H.length + 1) (U.card - 2 * (H.length + 1)) e ≤
      (hitFamily U (H.length + 1 + e) (P :: H)).card := by
  let m := (U \ P).card - 2 * H.length
  have hm : U.card - 2 * (H.length + 1) - 1 = m := by
    have hu := card_sdiff_of_subset hp
    dsimp [m]
    omega
  let F := hitFamily U (H.length + 1 + e) (P :: H)
  have step (k r : ℕ) (hk : 0 < k) (eq : k + r = 1 + e) :
      (3 : ℕ).choose k * volume H.length m r ≤
        (F.filter (fun D => (P ∩ D).card = k)).card := by
    have h := lift_slice (H := H) hp hk (H.length + r)
    rw [hc, show k + (H.length + r) = H.length + 1 + e by omega] at h
    exact (Nat.mul_le_mul_left _ (tail r)).trans h
  rw [volume,hm]
  refine le_trans ?_ (three_slices (P := P))
  apply Nat.add_le_add
  · apply Nat.add_le_add
    · exact step 1 e (by decide) rfl
    · split
      · exact step 2 (e-1) (by decide) (by omega)
      · exact Nat.zero_le _
  · split
    · simpa only [show Nat.choose 3 3 = 1 by decide, Nat.one_mul] using
        step 3 (e-2) (by decide) (by omega)
    · exact Nat.zero_le _

theorem count_excess {n : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    (legal : Legal U H) (room : 3 * H.length ≤ U.card) (e : ℕ) :
    volume H.length (U.card - 2 * H.length) e ≤
      (hitFamily U (H.length + e) H).card := by
  induction H generalizing U e with
  | nil => simp [volume, hitFamily, Hits, card_powersetCard]
  | cons S H ih =>
    rw [List.length_cons] at room ⊢
    obtain ⟨hs, hc⟩ := legal S List.mem_cons_self
    have rest : Legal U H := fun T hT => legal T (List.mem_cons_of_mem S hT)
    obtain ⟨W, bound, cover⟩ := cover_triples rest
    obtain ⟨P, hp, h3, dis, small⟩ :=
      isolate_pool (d := H.length + 1 + e) hs hc cover (by omega)
        (S ∩ W).card le_rfl
    have tail : Legal (U \ P) H := by
      intro T hT
      exact ⟨subset_sdiff.mpr ⟨(rest T hT).1,
        disjoint_of_subset_left (cover T hT) dis.symm⟩, (rest T hT).2⟩
    have space : 3 * H.length ≤ (U \ P).card := by
      rw [card_sdiff_of_subset hp, h3]
      omega
    exact (peel_triple hp h3 room (ih tail space) e).trans small

/-- A list of triples has at least as many hitting sets as the contribution
from taking one or two points per triple in the disjoint case. -/
theorem count_bound {n d : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    (legal : Legal U H) (room : 3 * H.length ≤ U.card) (marks : H.length ≤ d)
    (_zeros : d + H.length ≤ U.card) :
    3 ^ H.length * Nat.choose (U.card - 2 * H.length) (d - H.length) ≤
      ((U.powersetCard d).filter (fun D => Hits H D)).card := by
  -- The excess-size recursion also applies when the binomial coefficient vanishes.
  have h := count_excess legal room (d - H.length)
  rw [Nat.add_sub_of_le marks] at h
  exact (volume_ge (by omega : H.length ≤ U.card - 2 * H.length) _).trans h

end TripleBound

namespace TripleBound

/- Squaring the depth comparison removes parity and allows increasing t
   one unit at a time. Near equality a few states need a further test split. -/

def lowVol : ℕ → ℕ → ℕ → ℕ
  | 0, n, r => Nat.fast_choose n r
  | t+1, n, r => 3 * lowVol t (n-1) r +
      (if 1 ≤ r then 3 * lowVol t (n-1) (r-1) else 0) +
      (if 2 ≤ r then lowVol t (n-1) (r-2) else 0)

theorem lowVol_eq (t n r : ℕ) : lowVol t n r = volume t n r := by
  induction t generalizing n r with
  | zero => simp only [lowVol, volume, Nat.choose_eq_fast_choose]
  | succ t ih => simp only [lowVol, volume, ih]

private def lowBase (r m : ℕ) := max 1 ((2*m - 2*r + 4) / 7)

private def lowSimple (r m t b : ℕ) : Bool :=
  decide (2^(4*r+m+3*t) < 2^(b+4) * (3^t * Nat.fast_choose (r+m) r)^2)

/-- On these eight rows a single comparison of volumes is insufficient. -/
def EdgeRow (d g t : ℕ) : Prop :=
  (t=3 ∧ ((d=14 ∧ g=42) ∨ (d=17 ∧ g=52))) ∨
  (t=4 ∧ ((d=12 ∧ g=34) ∨ (d=15 ∧ g=44) ∨ (d=18 ∧ g=54) ∨
    (d=21 ∧ g=64) ∨ (d=24 ∧ g=74))) ∨ (t=5 ∧ d=21 ∧ g=64)

private instance edgeRowDec (d g t : ℕ) : Decidable (EdgeRow d g t) := by
  unfold EdgeRow
  infer_instance

private def lowShort (r m b : ℕ) : Bool :=
  lowSimple r m 7 b &&
    (List.range 7).all (fun t =>
      decide (¬((m+2 ≤ 2*r+2*b+t ∨ m+t ≤ 14) ∧ m+t ≤ 8*b ∧ (m+t)%2 = b%2 ∧
        t ≤ m+r ∧ ¬EdgeRow (r+t) (m+t) t)) ||
      lowSimple r m t b ||
      decide (2^(4*r+m+3*t) < 2^(b+4) * (lowVol t (r+m) r)^2))

private def lowCheck (m : ℕ) : Bool :=
  let r := 2*m/7
  let b := lowBase r m
  lowSimple r m 0 (b+2) && lowShort r m b && lowShort r m (b+1)

private theorem lowTable : (List.range 237).all lowCheck = true := by
  decide +kernel

private def LowEnough (r m t b : ℕ) : Prop :=
  2^(4*r+m+3*t) < 2^(b+4) * (3^t * Nat.choose (r+m) r)^2

private theorem lowSimple_sound {r m t b : ℕ} (h : lowSimple r m t b = true) :
    LowEnough r m t b := by
  unfold LowEnough
  rw [Nat.choose_eq_fast_choose]
  exact of_decide_eq_true h

private theorem lowIncrease {r m t b : ℕ} (h : LowEnough r m t b) :
    LowEnough r m (t+1) b := by
  unfold LowEnough at *
  rw [show 4*r+m+3*(t+1) = 4*r+m+3*t+3 by omega, Nat.pow_add,
    Nat.pow_succ 3 t, Nat.mul_right_comm _ 3, Nat.mul_pow (_ * _) 3, ← Nat.mul_assoc]
  exact Nat.mul_lt_mul_of_lt_of_le h (show 2^3 ≤ 3^2 by decide) (by decide)

private theorem lowExtend {r m t b t' b' : ℕ} (h : LowEnough r m t b)
    (ht : t ≤ t') (hb : b ≤ b') : LowEnough r m t' b' := by
  have base : LowEnough r m t b' := lt_of_lt_of_le h
    (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) (by omega : b+4 ≤ b'+4)))
  exact Nat.le_induction (P := fun i _ => LowEnough r m i b') base
    (fun _ _ => lowIncrease) t' ht

private theorem lowFromSimple {r m t b : ℕ} (space : t ≤ m+r) (ok : LowEnough r m t b) :
    2^(4*r+m+3*t) < 2^(b+4) * (volume t (r+m) r)^2 := by
  have bound := volume_ge (show t ≤ r + m by omega) r
  exact lt_of_lt_of_le ok (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left bound 2))

/-- Only the two smallest permitted values of b may require exact
counts. At those values, seven triples suffice for the simple estimate. -/
private theorem lowChecked {r m t b : ℕ} (narrow : 7*r ≤ 2*m) (band : 2*m ≤ 7*r+6)
    (space : t ≤ m+r) (limit : b ≤ 48) (pos : 1 ≤ b) (z : 2*m ≤ 2*r+7*b+2)
    (admissible : (m+2 ≤ 2*r+2*b+t ∨ m+t ≤ 14) ∧ m+t ≤ 8*b ∧ (m+t)%2 = b%2 ∧
      t ≤ m+r ∧ ¬EdgeRow (r+t) (m+t) t) :
    2^(4*r+m+3*t) < 2^(b+4) * (volume t (r+m) r)^2 := by
  have hm : m < 237 := by omega
  have hb : lowBase r m ≤ b := by unfold lowBase; omega
  have chk := List.all_eq_true.mp lowTable m (List.mem_range.mpr hm)
  unfold lowCheck at chk
  dsimp only at chk
  rw [show 2*m/7 = r by omega] at chk
  obtain ⟨base, second⟩ := Bool.and_eq_true_iff.mp chk
  obtain ⟨relaxed, first⟩ := Bool.and_eq_true_iff.mp base
  by_cases hb2 : lowBase r m + 2 ≤ b
  · exact lowFromSimple space (lowExtend (lowSimple_sound relaxed) (Nat.zero_le _) hb2)
  have chkB : lowShort r m b = true := by
    rcases show b = lowBase r m ∨ b = lowBase r m + 1 by omega with rfl | rfl
    · exact first
    · exact second
  obtain ⟨long, short⟩ := Bool.and_eq_true_iff.mp chkB
  by_cases ht : 7 ≤ t
  · exact lowFromSimple space (lowExtend (lowSimple_sound long) ht le_rfl)
  have row := List.all_eq_true.mp short t (List.mem_range.mpr (by omega))
  rcases Bool.or_eq_true_iff.mp row with simple | exactRow
  · rcases Bool.or_eq_true_iff.mp simple with skip | fast
    · exact False.elim ((of_decide_eq_true skip) admissible)
    · exact lowFromSimple space (lowSimple_sound fast)
  · have exactBound := of_decide_eq_true exactRow
    rw [lowVol_eq] at exactBound
    exact exactBound

theorem low_stop {r m t h b : ℕ} (narrow : 7*r ≤ 2*m) (band : 2*m ≤ 7*r+6)
    (space : t ≤ m+r) (limit : b ≤ 48) (pos : 1 ≤ b) (g : m+t ≤ 8*b)
    (z : 2*m ≤ 2*r+7*b+2) (floor : m+2 ≤ 2*r+2*b+t ∨ m+t ≤ 14)
    (budget : 2*(h+2)+b ≤ 4*r+m+3*t) (par : (m+t)%2 = b%2)
    (regular : ¬EdgeRow (r+t) (m+t) t) :
    2^h < volume t (r+m) r := by
  have bound := lowChecked narrow band space limit pos z ⟨floor, g, par, space, regular⟩
  by_contra hn
  have v : volume t (r+m) r ≤ 2^h := Nat.le_of_not_gt hn
  have upper := Nat.mul_le_mul_left (2^(b+4)) (Nat.pow_le_pow_left v 2)
  rw [← Nat.pow_mul, ← Nat.pow_add] at upper
  exact (not_lt_of_ge (Nat.pow_le_pow_right (by decide : 0 < 2)
    (show b+4+h*2 ≤ 4*r+m+3*t by omega))) (bound.trans_le upper)

end TripleBound

namespace TripleBound.Long

/- Compare the counts C(9k, 2k) at successive values of k using integers. -/
private def block (k : ℕ) := Nat.choose (9*k) (2*k)

private def top (k : ℕ) := (9*k+1).ascFactorial 9

private def bot (k : ℕ) := (7*k+1).ascFactorial 7 * (2*k+1).ascFactorial 2

private theorem bot_pos (k : ℕ) : 0 < bot k ^ 8 :=
  Nat.pow_pos (Nat.mul_pos (Nat.ascFactorial_pos _ _) (Nat.ascFactorial_pos _ _))

private theorem block_factorials (k : ℕ) :
    block k * (2*k).factorial * (7*k).factorial = (9*k).factorial := by
  have eq := Nat.choose_mul_factorial_mul_factorial (show 2*k ≤ 9*k by omega)
  rw [show 9*k-2*k = 7*k by omega] at eq
  exact eq

private theorem block_step (k : ℕ) : block (k+1) * bot k = block k * top k := by
  apply Nat.mul_right_cancel (Nat.mul_pos (Nat.factorial_pos (2*k)) (Nat.factorial_pos (7*k)))
  unfold bot top
  calc
    _ = block (k+1) * ((2*k).factorial * (2*k+1).ascFactorial 2) *
          ((7*k).factorial * (7*k+1).ascFactorial 7) := by ac_rfl
    _ = (9*(k+1)).factorial := by
      rw [Nat.factorial_mul_ascFactorial, Nat.factorial_mul_ascFactorial,
        ← Nat.mul_succ, ← Nat.mul_succ, block_factorials]
    _ = (9*k).factorial * (9*k+1).ascFactorial 9 := by
      rw [Nat.factorial_mul_ascFactorial, Nat.mul_succ]
    _ = _ := by rw [← block_factorials]; ac_rfl

private theorem top_factors (k : ℕ) : top k =
    ((9*k+1)*(9*k+2)*(9*k+3)*(9*k+5)*(9*k+6)*(9*k+7)*(9*k+8)) *
    ((9*k+4)*(9*k+9)) := by
  simp only [top, Nat.ascFactorial_succ, Nat.ascFactorial_zero, Nat.mul_one,
    Nat.add_assoc, Nat.add_zero, Nat.reduceAdd]
  ac_rfl

private theorem bot_factors (k : ℕ) : bot k =
    ((7*k+1)*(7*k+2)*(7*k+3)*(7*k+4)*(7*k+5)*(7*k+6)*(7*k+7)) *
    ((2*k+1)*(2*k+2)) := by
  simp only [bot, Nat.ascFactorial_succ, Nat.ascFactorial_zero, Nat.mul_one,
    Nat.add_assoc, Nat.add_zero, Nat.reduceAdd]
  ac_rfl

private theorem cross_mul {a b c d e f g i : ℕ} (h : a*d ≤ c*b) (h' : e*i ≤ g*f) :
    (a*e)*(d*i) ≤ (c*g)*(b*f) := by
  rw [Nat.mul_mul_mul_comm a, Nat.mul_mul_mul_comm c]
  exact Nat.mul_le_mul h h'

private theorem cross_linear {k l a b c d : ℕ} (h : k ≤ l) (co : c*b ≤ a*d) :
    (a*k+b)*(c*l+d) ≤ (a*l+b)*(c*k+d) := by
  obtain ⟨u, rfl⟩ := Nat.exists_eq_add_of_le h
  calc
    _ = ((a*k+b)*(c*k+d) + a*k*c*u) + c*b*u := by ring
    _ ≤ ((a*k+b)*(c*k+d) + a*k*c*u) + a*d*u :=
      Nat.add_le_add_left (Nat.mul_le_mul_right _ co) _
    _ = _ := by ring

/-- The offsets 4 and 9 are paired with the two factors from (2k)!.
    Each of the nine resulting ratios is nondecreasing. -/
private theorem ratio_mono {k l : ℕ} (h : k ≤ l) :
    top k ^ 8 * bot l ^ 8 ≤ top l ^ 8 * bot k ^ 8 := by
  rw [← Nat.mul_pow, ← Nat.mul_pow]
  apply Nat.pow_le_pow_left
  rw [top_factors, top_factors, bot_factors, bot_factors]
  repeat' apply cross_mul
  all_goals exact cross_linear h (by decide)

private theorem edge_below : top 253 ^ 8 ≤ 2^55 * bot 253 ^ 8 := by decide +kernel

private theorem edge_above : 2^55 * bot 254 ^ 8 ≤ top 254 ^ 8 := by decide +kernel

private theorem ratio_below {k : ℕ} (h : k < 254) : top k ^ 8 ≤ 2^55 * bot k ^ 8 := by
  apply Nat.le_of_mul_le_mul_right _ (bot_pos 253)
  calc
    _ ≤ top 253 ^ 8 * bot k ^ 8 := ratio_mono (by omega)
    _ ≤ 2^55 * bot 253 ^ 8 * bot k ^ 8 := Nat.mul_le_mul_right _ edge_below
    _ = _ := Nat.mul_right_comm _ _ _

private theorem ratio_above {k : ℕ} (h : 254 ≤ k) : 2^55 * bot k ^ 8 ≤ top k ^ 8 := by
  apply Nat.le_of_mul_le_mul_right _ (bot_pos 254)
  calc
    _ = 2^55 * bot 254 ^ 8 * bot k ^ 8 := Nat.mul_right_comm _ _ _
    _ ≤ top 254 ^ 8 * bot k ^ 8 := Nat.mul_le_mul_right _ edge_above
    _ ≤ _ := ratio_mono h

private theorem block_pow (k : ℕ) : block (k+1)^8 * bot k^8 = top k^8 * block k^8 := by
  calc
    _ = (block (k+1) * bot k)^8 := (Nat.mul_pow _ _ _).symm
    _ = (block k * top k)^8 := congrArg (fun n : ℕ => n^8) (block_step k)
    _ = block k^8 * top k^8 := Nat.mul_pow _ _ _
    _ = _ := Nat.mul_comm _ _

private theorem below_turn {k : ℕ} (h : k < 254) :
    block (k+1) ^ 8 ≤ 2^55 * block k ^ 8 := by
  apply Nat.le_of_mul_le_mul_right _ (bot_pos k)
  calc
    _ = top k ^ 8 * block k ^ 8 := block_pow k
    _ ≤ 2^55 * bot k ^ 8 * block k ^ 8 := Nat.mul_le_mul_right _ (ratio_below h)
    _ = _ := Nat.mul_right_comm _ _ _

private theorem above_turn {k : ℕ} (h : 254 ≤ k) :
    2^55 * block k ^ 8 ≤ block (k+1) ^ 8 := by
  apply Nat.le_of_mul_le_mul_right _ (bot_pos k)
  calc
    _ = 2^55 * bot k ^ 8 * block k ^ 8 := Nat.mul_right_comm _ _ _
    _ ≤ top k ^ 8 * block k ^ 8 := Nat.mul_le_mul_right _ (ratio_above h)
    _ = _ := (block_pow k).symm

/-- The normalized count has its minimum at k = 254. Keeping the factor
    of three allows a sharper estimate for every residue modulo seven. -/
private def BlockBound (k : ℕ) := 3 * 2^(55*k) ≤ 2^41 * block k ^ 8

private theorem block_fast (k : ℕ) :
    3 * 2^(55*k) ≤ 2^41 * Nat.fast_choose (9*k) (2*k) ^ 8 → BlockBound k := by
  unfold BlockBound block
  rw [Nat.choose_eq_fast_choose]
  exact id

private theorem turn_bound : BlockBound 254 :=
  block_fast 254 (by decide +kernel)

private theorem descend {k : ℕ} (h : k < 254) (next : BlockBound (k+1)) :
    BlockBound k := by
  unfold BlockBound at *
  rw [Nat.mul_succ, Nat.pow_add, ← Nat.mul_assoc] at next
  apply Nat.le_of_mul_le_mul_right _ (Nat.pow_pos (by decide : 0 < 2) (n := 55))
  calc
    _ ≤ 2^41 * block (k+1) ^ 8 := next
    _ ≤ 2^41 * (2^55 * block k ^ 8) := Nat.mul_le_mul_left _ (below_turn h)
    _ = _ := by ac_rfl

private theorem ascend {k : ℕ} (h : 254 ≤ k) (prev : BlockBound k) :
    BlockBound (k+1) := by
  unfold BlockBound at *
  rw [Nat.mul_succ, Nat.pow_add, ← Nat.mul_assoc]
  calc
    _ ≤ 2^41 * block k ^ 8 * 2^55 := Nat.mul_le_mul_right _ prev
    _ = 2^41 * (2^55 * block k ^ 8) := by ac_rfl
    _ ≤ _ := Nat.mul_le_mul_left _ (above_turn h)

private theorem all_blocks (k : ℕ) : BlockBound k := by
  rcases le_total k 254 with h | h
  · exact Nat.decreasingInduction (motive := fun i _ => BlockBound i)
      (fun _ hi => descend hi) turn_bound h
  · exact Nat.le_induction (P := fun i _ => BlockBound i)
      turn_bound (fun _ hi => ascend hi) k h

/-- For k ≥ 42, adding each of up to six negatives increases the count
    by at least 32/25. -/
private theorem extra_neg {k i : ℕ} (hk : 42 ≤ k) (hi : i < 7) :
    32^i * block k ≤ 25^i * Nat.choose (9*k+i) (2*k) := by
  induction i with
  | zero => simp [block]
  | succ i ih =>
    have hprev := ih (by omega)
    let n := 9*k+i
    have cmp : 32 * (n+1-2*k) ≤ 25 * (n+1) := by omega
    have part : 32 * Nat.choose n (2*k) ≤ 25 * Nat.choose (n+1) (2*k) := by
      apply Nat.le_of_mul_le_mul_right (c := n+1-2*k) _ (by omega)
      calc
        _ = 32 * (n+1-2*k) * Nat.choose n (2*k) := Nat.mul_right_comm _ _ _
        _ ≤ 25 * (n+1) * Nat.choose n (2*k) := Nat.mul_le_mul_right _ cmp
        _ = _ := by
          rw [Nat.mul_assoc, Nat.mul_comm (n+1), Nat.choose_mul_succ_eq, Nat.mul_assoc]
    rw [Nat.pow_succ, Nat.pow_succ, Nat.mul_right_comm, Nat.mul_right_comm (25^i)]
    apply le_trans (Nat.mul_le_mul_right 32 hprev)
    rw [Nat.mul_assoc, Nat.mul_assoc (25^i), Nat.mul_comm _ 32, Nat.mul_comm _ 25]
    exact Nat.mul_le_mul_left _ part

/-- When the residue includes another positive, its additional factor
    is at least 9/2. -/
private theorem extra_pos {k i j : ℕ} (hi : i < 7) (hj : j = 2*i/7) :
    9^j * Nat.choose (9*k+i) (2*k) ≤
      2^j * Nat.choose (9*k+i+j) (2*k+j) := by
  rcases show j = 0 ∨ j = 1 by omega with rfl | rfl
  · simp
  · let n := 9*k+i
    have cmp : 9 * (2*k+1) ≤ 2 * (n+1) := by omega
    rw [Nat.pow_one, Nat.pow_one]
    apply Nat.le_of_mul_le_mul_right (c := 2*k+1) _ (by omega)
    calc
      _ = 9 * (2*k+1) * Nat.choose n (2*k) := Nat.mul_right_comm _ _ _
      _ ≤ 2 * (n+1) * Nat.choose n (2*k) := Nat.mul_le_mul_right _ cmp
      _ = _ := by rw [Nat.mul_assoc, Nat.add_one_mul_choose_eq, Nat.mul_assoc]

private theorem extra_bound {k i j : ℕ} (hk : 42 ≤ k) (hi : i < 7) (hj : j = 2*i/7) :
    (32^i * 9^j) * block k ≤
      (25^i * 2^j) * Nat.choose (9*k+i+j) (2*k+j) := by
  calc
    _ = (32^i * block k) * 9^j := Nat.mul_right_comm _ _ _
    _ ≤ (25^i * Nat.choose (9*k+i) (2*k)) * 9^j :=
      Nat.mul_le_mul_right _ (extra_neg hk hi)
    _ = 25^i * (9^j * Nat.choose (9*k+i) (2*k)) := by
      rw [Nat.mul_right_comm, Nat.mul_assoc]
    _ ≤ 25^i * (2^j * Nat.choose (9*k+i+j) (2*k+j)) :=
      Nat.mul_le_mul_left _ (extra_pos hi hj)
    _ = _ := (Nat.mul_assoc _ _ _).symm

private theorem remainder_bound {i j : ℕ} (hi : i < 7) (hj : j = 2*i/7) :
    2 * (25^i * 2^j)^8 * 2^(17*j+3*i) < 3 * (32^i * 9^j)^8 := by
  have cases : (List.range 7).all (fun u =>
      let v := 2*u/7
      decide (2 * (25^u * 2^v)^8 * 2^(17*v+3*u) < 3 * (32^u * 9^v)^8)) = true := by
    decide +kernel
  subst j
  exact of_decide_eq_true (List.all_eq_true.mp cases i (List.mem_range.mpr hi))

private theorem combine_estimates {A B C D X Y : ℕ} (hx : 0 < X)
    (core : 3 * X ≤ 2^41 * C^8) (res : 2 * B^8 * Y < 3 * A^8)
    (grow : A * C ≤ B * D) : X * Y < 2^40 * D^8 := by
  apply Nat.lt_of_mul_lt_mul_left (a := 2 * B^8)
  calc
    _ = 2 * B^8 * Y * X := by ac_rfl
    _ < 3 * A^8 * X := Nat.mul_lt_mul_of_pos_right res hx
    _ = 3 * X * A^8 := Nat.mul_right_comm _ _ _
    _ ≤ 2^41 * C^8 * A^8 := Nat.mul_le_mul_right _ core
    _ = 2^41 * (A * C)^8 := by rw [Nat.mul_pow, Nat.mul_comm (A^8), Nat.mul_assoc]
    _ ≤ 2^41 * (B * D)^8 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left grow _)
    _ = _ := by
      rw [Nat.mul_pow, show (2:ℕ)^41 = 2 * 2^40 by decide]
      exact Nat.mul_mul_mul_comm _ _ _ _

private theorem small_population {m r : ℕ} (hm : m < 294) (hr : r = 2*m/7) :
    2^(17*r+3*m) < 2^40 * (Nat.choose (m+r) r)^8 := by
  have cases : (List.range 294).all (fun n =>
      let s := 2*n/7
      decide (2^(17*s+3*n) < 2^40 * Nat.fast_choose (n+s) s ^ 8)) = true := by
    decide +kernel
  subst r
  rw [Nat.choose_eq_fast_choose]
  exact of_decide_eq_true (List.all_eq_true.mp cases m (List.mem_range.mpr hm))

private theorem population_bound {r m : ℕ} (a : 7*r ≤ 2*m) (b : 2*m ≤ 7*r + 6) :
    2^(17*r+3*m) < 2^40 * (Nat.choose (m+r) r)^8 := by
  by_cases hm : m < 294
  · exact small_population hm (by omega)
  let k := m / 7
  let i := m % 7
  let j := 2*i / 7
  have hi : i < 7 := Nat.mod_lt _ (by decide)
  have hk : 42 ≤ k := by omega
  have grow : (32^i * 9^j) * block k ≤ (25^i * 2^j) * Nat.choose (m+r) r := by
    rw [show m+r = 9*k+i+j by omega, show r = 2*k+j by omega]
    exact extra_bound hk hi rfl
  have hb : 3 * 2^(55*k) ≤ 2^41 * block k^8 := all_blocks k
  rw [show 17*r+3*m = 55*k + (17*j+3*i) by omega, Nat.pow_add]
  exact combine_estimates (Nat.pow_pos (by decide)) hb (remainder_bound hi rfl) grow

/-- The integer rounding of the stopping inequality saves one unit. -/
theorem binom_long_sharp {r m t h : ℕ} (a : 7*r ≤ 2*m) (b : 2*m ≤ 7*r + 6)
    (c : 3^t * Nat.choose (m+r) r ≤ 2^h) :
    17*r + 3*m + 12*t ≤ 8*h + 39 := by
  have triples : 2^(12*t) ≤ (3^t)^8 := by
    rw [Nat.pow_mul 2 12 t, Nat.pow_right_comm 3 t 8]
    exact Nat.pow_le_pow_left (show 2^12 ≤ 3^8 by decide) t
  suffices 17*r + 3*m + 12*t < 8*h + 40 by omega
  apply (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp
  calc
    _ = 2^(17*r+3*m) * 2^(12*t) := Nat.pow_add _ _ _
    _ < 2^40 * (Nat.choose (m+r) r)^8 * (3^t)^8 :=
      Nat.mul_lt_mul_of_lt_of_le (population_bound a b) triples
        (Nat.pow_pos (Nat.pow_pos (by decide)))
    _ = (3^t * Nat.choose (m+r) r)^8 * 2^40 := by
      rw [Nat.mul_pow, Nat.mul_comm (2^40 * _) ((3^t)^8), Nat.mul_comm (2^40) _,
        ← Nat.mul_assoc]
    _ ≤ (2^h)^8 * 2^40 := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left c _)
    _ = 2^(8*h+40) := by rw [Nat.pow_add, Nat.pow_mul' 2 8 h]

end TripleBound.Long

namespace TripleBound

open Bio.group_testing_hu_hwang_wang_cutoff
open scoped Classical

def outputs {n : ℕ} : Tree n → Finset (Finset (Fin n))
  | .leaf B => {B}
  | .node _ p q => outputs p ∪ outputs q

theorem run_mem_outputs {n : ℕ} (T : Tree n) (D : Finset (Fin n)) :
    T.run D ∈ outputs T := by
  induction T with
  | leaf B => simp [Tree.run, outputs]
  | node S p q hp hq =>
    rw [Tree.run, outputs, Finset.mem_union]
    split
    · exact Or.inr hq
    · exact Or.inl hp

theorem outputs_card {n : ℕ} (T : Tree n) :
    (outputs T).card ≤ 2 ^ T.depth := by
  induction T with
  | leaf B => simp [Tree.depth, outputs]
  | node S p q hp hq =>
    let k := max p.depth q.depth
    have hp' : (outputs p).card ≤ 2 ^ k :=
      hp.trans (Nat.pow_le_pow_right (by decide) (Nat.le_max_left _ _))
    have hq' : (outputs q).card ≤ 2 ^ k :=
      hq.trans (Nat.pow_le_pow_right (by decide) (Nat.le_max_right _ _))
    rw [outputs, Tree.depth, Nat.add_comm 1, Nat.pow_succ]
    exact (Finset.card_union_le _ _).trans (by change _ ≤ 2 ^ k * 2; omega)

/-- Each compatible set appears among the leaf labels. -/
theorem tree_count {n d : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    {T : Tree n} (ok : Tests U d H T) :
    ((U.powersetCard d).filter (fun D => Hits H D)).card ≤ 2 ^ T.depth := by
  apply le_trans _ (outputs_card T)
  apply Finset.card_le_card
  intro D hD
  obtain ⟨hc, hits⟩ := Finset.mem_filter.mp hD
  obtain ⟨sub, size⟩ := Finset.mem_powersetCard.mp hc
  have h := run_mem_outputs T D
  rw [ok D ⟨sub, size, hits⟩] at h
  exact h

private theorem triple_avoids {n : ℕ} {S U : Finset (Fin n)} (hu : S ⊆ U)
    (hs : S.card = 3) (a : Fin n) : (S ∩ U.erase a).Nonempty := by
  have lower : S.card - 1 ≤ (S.erase a).card := Finset.pred_card_le_card_erase
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < (S.erase a).card by omega)
  obtain ⟨ne, mem⟩ := Finset.mem_erase.mp hx
  exact ⟨x, Finset.mem_inter.mpr ⟨mem, Finset.mem_erase.mpr ⟨ne, hu mem⟩⟩⟩

/-- Even after omitting any specified label, one witness per triple suffices. -/
private theorem short_witness {n : ℕ} {U : Finset (Fin n)}
    {H : List (Finset (Fin n))} (lg : Legal U H) (a : Fin n) :
    ∃ W ⊆ U.erase a, W.card ≤ H.length ∧ Hits H W := by
  induction H with
  | nil => exact ⟨∅, Finset.empty_subset _, by simp, fun _ h => nomatch h⟩
  | cons S H ih =>
    obtain ⟨su, sc⟩ := lg S (List.mem_cons.mpr (Or.inl rfl))
    obtain ⟨x, hx⟩ := triple_avoids su sc a
    obtain ⟨xs, xu⟩ := Finset.mem_inter.mp hx
    obtain ⟨W, sub, size, hits⟩ := ih (fun E h => lg E (List.mem_cons.mpr (Or.inr h)))
    refine ⟨insert x W, ?_, ?_, ?_⟩
    · intro y hy
      rcases Finset.mem_insert.mp hy with rfl | mem
      · exact xu
      · exact sub mem
    · rw [List.length_cons]
      exact (Finset.card_insert_le _ _).trans (Nat.succ_le_succ size)
    · intro E hE
      rcases List.mem_cons.mp hE with rfl | mem
      · exact ⟨x, Finset.mem_inter.mpr ⟨xs, Finset.mem_insert_self _ _⟩⟩
      · obtain ⟨y, hy⟩ := hits E mem
        obtain ⟨ye, yw⟩ := Finset.mem_inter.mp hy
        exact ⟨y, Finset.mem_inter.mpr ⟨ye, Finset.mem_insert_of_mem yw⟩⟩

private theorem fit_avoiding {n d : ℕ} {U : Finset (Fin n)}
    {H : List (Finset (Fin n))} (lg : Legal U H) (ht : H.length ≤ d)
    (hg : d < U.card) (a : Fin n) : ∃ D, Fits U d H D ∧ a ∉ D := by
  obtain ⟨W, sub, size, hits⟩ := short_witness lg a
  have enough : d ≤ (U.erase a).card :=
    le_trans (show d ≤ U.card - 1 by omega) Finset.pred_card_le_card_erase
  obtain ⟨D, wd, du, dc⟩ := Finset.exists_subsuperset_card_eq sub (size.trans ht) enough
  refine ⟨D, ⟨du.trans (Finset.erase_subset _ _), dc, ?_⟩,
    fun h => Finset.notMem_erase a U (du h)⟩
  intro S hS
  obtain ⟨x, hx⟩ := hits S hS
  obtain ⟨xs, xw⟩ := Finset.mem_inter.mp hx
  exact ⟨x, Finset.mem_inter.mpr ⟨xs, wd xw⟩⟩

theorem leaf_block {n d : ℕ} {U B : Finset (Fin n)} {H : List (Finset (Fin n))}
    (lg : Legal U H) (ht : H.length ≤ d) (hd : 0 < d) (hg : d < U.card)
    (ok : Tests U d H (.leaf B)) : False := by
  obtain ⟨a, _⟩ := Finset.card_pos.mp (hd.trans hg)
  obtain ⟨D, fit, _⟩ := fit_avoiding lg ht hg a
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < D.card by rw [fit.2.1]; exact hd)
  obtain ⟨E, fit', omitX⟩ := fit_avoiding lg ht hg x
  have hD : B = D := ok D fit
  have hE : B = E := ok E fit'
  exact omitX (hD.symm.trans hE ▸ hx)

/-- A query either misses U or is positive for every possible hole except
    at most one. Following that branch loses at most one candidate per level. -/
private theorem holes_bound {n : ℕ} {U A : Finset (Fin n)} {T : Tree n}
    (sub : A ⊆ U) (ok : ∀ x ∈ A, T.run (U.erase x) = U.erase x) :
    A.card ≤ T.depth + 1 := by
  induction T generalizing A with
  | leaf B =>
    rw [Tree.depth, Nat.zero_add]
    apply Finset.card_le_one.mpr
    intro x hx y hy
    by_contra ne
    have h1 : B = U.erase x := ok x hx
    have h2 : B = U.erase y := ok y hy
    have mem : x ∈ U.erase y := Finset.mem_erase.mpr ⟨ne, sub hx⟩
    rw [← h2, h1] at mem
    exact Finset.notMem_erase x U mem
  | node S p q hp hq =>
    rw [Tree.depth]
    by_cases hit : (S ∩ U).Nonempty
    · obtain ⟨y, hy⟩ := hit
      obtain ⟨ys, yu⟩ := Finset.mem_inter.mp hy
      have smaller : ∀ x ∈ A.erase y, p.run (U.erase x) = U.erase x := by
        intro x hx
        obtain ⟨ne, mem⟩ := Finset.mem_erase.mp hx
        have hn : S ∩ U.erase x ≠ ∅ := Finset.nonempty_iff_ne_empty.mp
          ⟨y, Finset.mem_inter.mpr ⟨ys, Finset.mem_erase.mpr ⟨Ne.symm ne, yu⟩⟩⟩
        have run := ok x mem
        rw [Tree.run, if_neg hn] at run
        exact run
      have bound := hp ((Finset.erase_subset y A).trans sub) smaller
      have lower : A.card - 1 ≤ (A.erase y).card := Finset.pred_card_le_card_erase
      omega
    · have same : ∀ x ∈ A, q.run (U.erase x) = U.erase x := by
        intro x hx
        have he : S ∩ U.erase x = ∅ := by
          by_contra hn
          obtain ⟨y, hy⟩ := Finset.nonempty_iff_ne_empty.mpr hn
          obtain ⟨ys, yu⟩ := Finset.mem_inter.mp hy
          exact hit ⟨y, Finset.mem_inter.mpr ⟨ys, Finset.erase_subset _ _ yu⟩⟩
        have run := ok x hx
        rw [Tree.run, if_pos he] at run
        exact run
      have bound := hq sub same
      omega

theorem one_zero {n d : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    {T : Tree n} (lg : Legal U H) (hc : U.card = d + 1) (ok : Tests U d H T) :
    d ≤ T.depth := by
  have every : ∀ x ∈ U, T.run (U.erase x) = U.erase x := by
    intro x hx
    apply ok
    refine ⟨Finset.erase_subset _ _, ?_, ?_⟩
    · rw [Finset.card_erase_of_mem hx, hc, Nat.add_sub_cancel]
    · intro S hS
      obtain ⟨su, sc⟩ := lg S hS
      exact triple_avoids su sc x
  have bound := holes_bound (Finset.Subset.refl U) every
  omega

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

namespace Projection

private def pull {m n : ℕ} (f : Fin m ↪ Fin n) (Q : Finset (Fin n)) :=
  univ.filter fun i => f i ∈ Q

private theorem pull_map {m n : ℕ} (f : Fin m ↪ Fin n) (D : Finset (Fin m)) :
    pull f (D.map f) = D := by
  ext i
  simp only [pull,mem_filter,mem_univ,true_and,mem_map']

private theorem query {m n : ℕ} (f : Fin m ↪ Fin n) (D : Finset (Fin m))
    (Q : Finset (Fin n)) : pull f Q ∩ D = ∅ ↔ Q ∩ D.map f = ∅ := by
  simp only [eq_empty_iff_forall_notMem,mem_inter,pull,mem_filter,mem_univ,true_and,mem_map]
  constructor
  · rintro h z ⟨a,x,b,rfl⟩
    exact h x ⟨a,b⟩
  · rintro h x ⟨a,b⟩
    exact h (f x) ⟨a,x,b,rfl⟩

private def restrictTree {m n : ℕ} (f : Fin m ↪ Fin n) : Tree n → Tree m
  | .leaf A => .leaf (pull f A)
  | .node Q Y N => .node (pull f Q) (restrictTree f Y) (restrictTree f N)

private theorem replay {m n : ℕ} (f : Fin m ↪ Fin n) (D : Finset (Fin m)) (T : Tree n) :
    (restrictTree f T).run D = pull f (T.run (D.map f)) := by
  induction T with
  | leaf => rfl
  | node S Y N ih ig =>
    simp only [restrictTree,Tree.run,query]
    split <;> assumption

private theorem depth {m n : ℕ} (f : Fin m ↪ Fin n) (T : Tree n) :
    (restrictTree f T).depth = T.depth := by
  induction T with
  | leaf => rfl
  | node S Y N ih ig => rw [restrictTree,Tree.depth,Tree.depth,ih,ig]

/-- Restrict every query and output to m live labels. -/
theorem restrict_lower {m n d : ℕ} {U : Finset (Fin n)} {T : Tree n}
    (valid : Tests U d [] T) (room : m ≤ U.card) : M d m ≤ T.depth := by
  obtain ⟨W,sub,card⟩ := exists_subset_card_eq room
  let e := (equivFinOfCardEq card).symm
  let f := e.toEmbedding.trans (Function.Embedding.subtype (· ∈ W))
  have ok : Correct d (restrictTree f T) := by
    intro D h
    have fits : Fits U d [] (D.map f) := by
      refine ⟨?_,by rw [card_map,h],by simp [Hits]⟩
      intro x hx
      obtain ⟨i,_,rfl⟩ := mem_map.mp hx
      exact sub (e i).property
    rw [replay,valid _ fits,pull_map]
  exact Nat.sInf_le (show T.depth ∈ {k | ∃ R : Tree m, Correct d R ∧ R.depth ≤ k}
    from ⟨_,ok,(depth f T).le⟩)

/-- After i negative answers to tests of size at most b, at least m
live items remain. This requires no assumption on how tests overlap. -/
theorem negative_path {m n b i d : ℕ} {U : Finset (Fin n)} {T : Tree n}
    (pos : 0 < d) (live : d < m) (room : m+b*i ≤ U.card)
    (valid : Tests U d [] T) (cap : Capped b T) : M d m + i ≤ T.depth := by
  induction i generalizing U T with
  | zero => exact restrict_lower valid (by omega)
  | succ i ih =>
    rw [Nat.mul_succ] at room
    cases T with
    | leaf A =>
      have good : Legal U [] := by intro _ h; cases h
      exact False.elim (leaf_block good (by simp) pos (by omega) valid)
    | node Q Y N =>
      obtain ⟨sz,_,nc⟩ := cap
      have test : Tests (U \ Q) d [] N := by
        rintro D ⟨ds,cd,hh⟩
        obtain ⟨sub,dis⟩ := subset_sdiff.mp ds
        simpa only [Tree.run,if_pos (disjoint_iff_inter_eq_empty.mp dis.symm)] using
          valid D ⟨sub,cd,hh⟩
      have remain := le_card_sdiff Q U
      have low := ih (by omega) test nc
      rw [Tree.depth]
      omega

end Projection

theorem capped_lower {n m d b i : ℕ} {T : Tree n} (pos : 0 < d)
    (live : d < m) (room : m+b*i ≤ n) (ok : Correct d T) (cap : Capped b T) :
    M d m + i ≤ T.depth := by
  exact Projection.negative_path (U := univ) pos live (by simpa using room)
    (fun D hd => ok D hd.2.1) cap

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

-- Lower bound for tests of size at most two. The induction keeps
-- the active set explicit because an earlier miss can remove labels.
theorem pair_lower_fits {n d : ℕ} {U : Finset (Fin n)} (pos : 0 < d) (live : d < U.card)
    {T : Tree n} (ok : Tests U d [] T) (cap : Capped 2 T) :
    min (U.card-1) ((U.card+3*d)/2-1) ≤ T.depth := by
  have lg : Legal U [] := by intro S e; cases e
  by_cases single : U.card = d + 1
  · have bound := one_zero lg single ok
    omega
  cases ht : T with
  | leaf B =>
    rw [ht] at ok
    exact False.elim (leaf_block lg (by simp) pos live ok)
  | node Q p m =>
    rw [Tree.depth]
    rw [ht] at ok cap
    rw [Capped] at cap
    by_cases easy : 3*d < U.card ∨ (U ∩ Q).card ≤ 1
    · -- A miss deletes at most two labels, or at most one in the dense range.
      have no : Tests (U \ Q) d [] m := by
        intro D hD
        obtain ⟨sub, dis⟩ := subset_sdiff.mp hD.1
        have r := ok D ⟨sub,hD.2⟩
        rw [Tree.run, if_pos (disjoint_iff_inter_eq_empty.mp dis.symm)] at r
        exact r
      have size := card_sdiff_add_card_inter U Q
      have small : (U ∩ Q).card ≤ 2 := (card_le_card inter_subset_right).trans cap.1
      have remain : d < (U \ Q).card := by omega
      have lower := pair_lower_fits pos remain no cap.2.2
      omega
    · -- On a hit, contracting the positive pair costs one more test.
      obtain ⟨x,hx,y,hy,xy⟩ := one_lt_card.mp (show 1 < (U ∩ Q).card by omega)
      obtain ⟨xU,xQ⟩ := mem_inter.mp hx
      obtain ⟨yU,yQ⟩ := mem_inter.mp hy
      have sub : ({x,y} : Finset (Fin n)) ⊆ Q :=
        insert_subset xQ (singleton_subset_iff.mpr yQ)
      have yes : Tests U d [{x,y}] p := by
        intro D hD
        have hit := hD.2.2 {x,y} List.mem_cons_self
        have ne : Q ∩ D ≠ ∅ :=
          (hit.mono (inter_subset_inter sub (Subset.refl _))).ne_empty
        have r := ok D ⟨hD.1,hD.2.1,by simp [Hits]⟩
        rw [Tree.run, if_neg ne] at r
        exact r
      obtain ⟨S, good, depth, keep⟩ := pair_drop_preserving (H := [])
        xU yU xy (by simp) (by simp) pos live (by simp) yes
      by_cases last : d = 1
      · omega
      have size := card_erase_of_mem xU
      have remain : d-1 < (U.erase x).card := by omega
      have lower := pair_lower_fits (by omega) remain good (keep 2 cap.2.1)
      omega
termination_by T.depth
decreasing_by
  all_goals rw [ht, Tree.depth]; omega

/-- Worst-case lower bound when each adaptive query contains at most two labels. -/
theorem pair_lower {n d : ℕ} (pos : 0 < d) (live : d < n) {T : Tree n}
    (ok : Correct d T) (cap : Capped 2 T) :
    min (n-1) ((n+3*d)/2-1) ≤ T.depth := by
  have valid : Tests univ d [] T := fun D h => ok D h.2.1
  have size : (univ : Finset (Fin n)).card = n := by rw [card_univ, Fintype.card_fin]
  have bound := pair_lower_fits pos (by rw [size]; exact live) valid cap
  simpa only [size] using bound

end TripleBound

namespace TripleBound

open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

private theorem triple_plan {n d s : ℕ} (mode : s ≤ 1) (live : d < n+s) :
    Plan 3 (min (n+s-1) (2*d+(n+s-2)/3))
      (fun D : Finset (Fin n) => Load s d D.card) := by
  have size : (univ : Finset (Fin n)).card = n := by simp
  let h := min (n+s-1) (2*d+(n+s-2)/3)
  by_cases easy : n+s-1 ≤ 2*d+(n+s-2)/3
  · exact mode_scan (s := s) (d := d) (U := univ) (by omega) (by decide)
      (by rw [size]; exact (min_eq_left easy).symm.le) (fun D e => ⟨subset_univ D,e⟩)
  have plan := Path.reachable n s h mode univ d 0 [] (by omega) (by omega)
    (by rw [size,Nat.add_zero]; exact (min_eq_right (le_of_not_ge easy)).symm.le) (.inl ⟨rfl,rfl⟩)
  exact plan.weaken le_rfl le_rfl (fun D a => ⟨subset_univ D,a,by simp [Hits]⟩)

/-- The overlapping path or an individual scan, whichever has the
smaller worst-case guarantee. -/
theorem triple_strategy {d n : ℕ} (live : d < n) :
    ∃ T : Tree n, Correct d T ∧ Capped 3 T ∧
      T.depth ≤ min (n-1) (2*d+(n-2)/3) := by
  obtain ⟨T,ct,ht,ok⟩ := triple_plan (s := 0) (by decide) live
  exact ⟨T,fun D a => ok D ⟨a.le,fun _ => a⟩,ct,ht⟩

/-- The same path strategy works with just an upper bound on the
number of marks. Saturation then proves the count must attain its bound. -/
theorem triple_at_most {d n : ℕ} (live : d ≤ n) :
    ∃ T : Tree n, AtMost d T ∧ Capped 3 T ∧
      T.depth ≤ min n (2*d+(n-1)/3) := by
  obtain ⟨T,ct,ht,ok⟩ := triple_plan (n := n) (d := d) (s := 1) (by decide) (by omega)
  exact ⟨T,fun D a => ok D ⟨a,by omega⟩,ct,by omega⟩

private theorem pair_strategy {n h s : ℕ} (mode : s ≤ 1) :
    ∀ (U : Finset (Fin n)) (d : ℕ), d < U.card+s →
      min (U.card+s-1) ((U.card+s+3*d)/2-1) ≤ h → Plan 2 h (Possible s U d []) := by
  induction h using Nat.strong_induction_on with
  | h h ih =>
    intro U d live budget
    by_cases zero : d = 0
    · exact Plan.known ∅ (fun D hd => card_eq_zero.mp (by have := hd.2.1.1; omega))
    by_cases dense : U.card+s ≤ 3*d
    · exact mode_scan (s := s) (U := U) (d := d) (by omega) (by decide) (by omega)
        (fun D hd => ⟨hd.1,hd.2.1⟩)
    obtain ⟨Q,sub,two⟩ := exists_subset_card_eq (by omega : 2 ≤ U.card)
    refine Plan.branch (Q := Q) (by omega) two.le ?_ ?_
    · refine resolve_pair (by decide) two (by omega) (fun _ e => e.2) ?_
      intro z hz
      have size := card_erase_add_one (sub hz)
      have left := ih (h-1-1) (by omega) (U.erase z) (d-1) (by omega) (by omega)
      refine Plan.marked z left ?_
      rintro D ⟨⟨⟨du,cd,_⟩,_⟩,zd⟩
      exact ⟨zd,erase_subset_erase z du,by rw [card_erase_of_mem zd]; exact cd.remove,by simp [Hits]⟩
    have size := card_sdiff_of_subset sub
    have no := ih (h-1) (by omega) (U \ Q) d (by omega) (by omega)
    refine no.weaken le_rfl le_rfl ?_
    rintro D ⟨⟨du,cd,hd⟩,miss⟩
    exact ⟨subset_sdiff.mpr ⟨du,miss.symm⟩,cd,hd⟩

/-- The exact optimum under a cap of two. Both feasibility and the
universal obstruction refer to the same tree model as M. -/
theorem pair_optimum {d n : ℕ} (pos : 0 < d) (live : d < n) :
    let c := min (n-1) ((n+3*d)/2-1)
    (∃ T : Tree n, Correct d T ∧ Capped 2 T ∧ T.depth = c) ∧
    (∀ T : Tree n, Correct d T → Capped 2 T → c ≤ T.depth) := by
  intro c
  have size : (univ : Finset (Fin n)).card = n := by simp
  obtain ⟨T,cap,depth,run⟩ := pair_strategy (s := 0) (h := c) (by decide) (univ : Finset (Fin n)) d
    (by omega) (by rw [size,Nat.add_zero])
  have ok : Correct d T := fun D a => run D ⟨subset_univ D,⟨a.le,fun _ => a⟩,by simp [Hits]⟩
  exact ⟨⟨T,ok,cap,le_antisymm depth (pair_lower pos live ok cap)⟩,
    fun _ valid limited => pair_lower pos live valid limited⟩

/-- On this family the cap-three guarantee beats every cap-two strategy
by at least j+1 tests. Take d = 10 and j = 2 for 34 versus 37. -/
theorem cap_separation {d n j : ℕ} (pos : 0 < d) (size : n = 3*d+4+6*j) :
    (∃ T : Tree n, Correct d T ∧ Capped 3 T ∧ T.depth ≤ 3*d+2*j) ∧
    (∀ S : Tree n, Correct d S → Capped 2 S → 3*d+2*j+(j+1) ≤ S.depth) := by
  have live : d < n := by omega
  obtain ⟨T,ok,cap,height⟩ := triple_strategy live
  refine ⟨⟨T,ok,cap,by omega⟩,?_⟩
  intro S valid two
  have := pair_lower pos live valid two
  omega

/-- In the pair-capped model, uncertainty between d−1 and d marks is
already as expensive in the worst case as allowing every count up to d. -/
theorem pair_at_most {d n : ℕ} (pos : 0 < d) (live : d ≤ n) :
    let c := min n ((n+1+3*d)/2-1)
    (∃ T : Tree n, AtMost d T ∧ Capped 2 T ∧ T.depth = c) ∧
    (∀ T : Tree n, Adjacent d T → Capped 2 T → c ≤ T.depth) := by
  intro c
  have lower (T : Tree n) (ok : Adjacent d T) (cap : Capped 2 T) : c ≤ T.depth := by
    obtain ⟨R,run,eq,limited⟩ := Shift.one_more ok
    have bound := pair_lower pos (by omega : d < n+1) run (limited 2 cap)
    rwa [eq,Nat.add_sub_cancel] at bound
  have size : (univ : Finset (Fin n)).card = n := by simp
  obtain ⟨T,cap,depth,run⟩ := pair_strategy (s := 1) (h := c) (by decide)
    (univ : Finset (Fin n)) d (by omega) (by rw [size,Nat.add_sub_cancel])
  have ok : AtMost d T := fun D a => run D ⟨subset_univ D,⟨a,by omega⟩,by simp [Hits]⟩
  exact ⟨⟨T,ok,cap,le_antisymm depth (lower T ok.adjacent cap)⟩,lower⟩

/-- For example, with 96 items and up to 9 marks, a cap of three permits
49 tests. A cap of two requires 61 even given the stronger promise of
either 8 or 9 marks. -/
theorem separation_at_most {d n j : ℕ} (pos : 0 < d) (size : n = 3*d+3+6*j) :
    (∃ T : Tree n, AtMost d T ∧ Capped 3 T ∧ T.depth ≤ 3*d+2*j) ∧
    (∀ S : Tree n, Adjacent d S → Capped 2 S → 3*d+2*j+(j+1) ≤ S.depth) := by
  have live : d ≤ n := by omega
  obtain ⟨T,ok,cap,height⟩ := triple_at_most live
  refine ⟨⟨T,ok,cap,by omega⟩,?_⟩
  intro S valid two
  have := (pair_at_most pos live).2 S valid two
  omega

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

def Mixed {n : ℕ} (U : Finset (Fin n)) (H : List (Finset (Fin n))) : Prop :=
  ∀ S ∈ H, S ⊆ U ∧ (S.card = 2 ∨ S.card = 3)

def pairs {n : ℕ} (H : List (Finset (Fin n))) : ℕ :=
  (H.filter fun S => S.card = 2).length

def occ {n : ℕ} (H : List (Finset (Fin n))) (x : Fin n) : ℕ :=
  (H.filter fun S => x ∈ S).length

def rest {n : ℕ} (H : List (Finset (Fin n))) (x : Fin n) : List (Finset (Fin n)) :=
  H.filter fun S => x ∉ S

theorem occ_split {n : ℕ} (H : List (Finset (Fin n))) (x : Fin n) :
    (rest H x).length + occ H x = H.length := by
  induction H with
  | nil => rfl
  | cons S tail ih =>
    unfold rest occ at *
    by_cases hx : x ∈ S <;> simp [hx] at ih ⊢ <;> omega

theorem occ_contrib {n : ℕ} {H : List (Finset (Fin n))} {S : Finset (Fin n)} {x : Fin n}
    (hs : S ∈ H) (hx : x ∈ S) : 1 ≤ occ H x := by
  exact List.length_pos_of_mem (a := S) (List.mem_filter.mpr ⟨hs, decide_eq_true hx⟩)

theorem occ_erase {n : ℕ} {H : List (Finset (Fin n))} {S : Finset (Fin n)} {x : Fin n}
    (hs : S ∈ H) (hx : x ∈ S) : occ H x = occ (H.erase S) x + 1 := by
  unfold occ
  rw [((List.perm_cons_erase hs).filter _).length_eq]
  simp [hx]

theorem free_of_once {n : ℕ} {H : List (Finset (Fin n))} {S : Finset (Fin n)} {x : Fin n}
    (hs : S ∈ H) (hx : x ∈ S) (lo : occ H x ≤ 1) :
    ∀ A ∈ H.erase S, x ∉ A := by
  intro A ha hxA
  have := occ_erase hs hx
  have := occ_contrib ha hxA
  omega

theorem pairs_erase {n : ℕ} {H : List (Finset (Fin n))} {S : Finset (Fin n)}
    (hs : S ∈ H) (sz : S.card = 2) : pairs H = pairs (H.erase S) + 1 := by
  unfold pairs
  rw [((List.perm_cons_erase hs).filter _).length_eq]
  simp [sz]

theorem pairs_rest {n : ℕ} {H : List (Finset (Fin n))} {S : Finset (Fin n)} {x : Fin n}
    (hs : S ∈ H) (sz : S.card = 2) (hx : x ∈ S) :
    pairs (rest H x) + 1 ≤ pairs H := by
  rw [pairs_erase hs sz]
  apply Nat.add_le_add_right
  unfold pairs rest
  rw [(((List.perm_cons_erase hs).filter _).filter _).length_eq]
  simp only [List.filter_cons, not_true_eq_false, decide_false,
    Bool.false_eq_true, ↓reduceIte, hx]
  exact (List.filter_sublist.filter _).length_le

theorem mixed_no_pairs {n : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    (mx : Mixed U H) (nz : ¬ ∃ S ∈ H, S.card = 2) : Legal U H ∧ pairs H = 0 := by
  constructor
  · intro S hs
    obtain ⟨ss,sz⟩ := mx S hs
    exact ⟨ss, sz.resolve_left (fun e => nz ⟨S,hs,e⟩)⟩
  · by_contra h
    have hp : 0 < (H.filter fun S => S.card = 2).length := Nat.pos_of_ne_zero h
    obtain ⟨S,hs⟩ := List.exists_mem_of_ne_nil _ (List.length_pos_iff.mp hp)
    exact nz ⟨S, (List.mem_filter.mp hs).1, of_decide_eq_true (List.mem_filter.mp hs).2⟩

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

def trim {n : ℕ} (H : List (Finset (Fin n))) (Q : Finset (Fin n)) :=
  H.map fun S => S \ Q

theorem trim_len {n : ℕ} (H : List (Finset (Fin n))) (Q : Finset (Fin n)) :
    (trim H Q).length = H.length := by simp [trim]

theorem occ_sum {n : ℕ} (H : List (Finset (Fin n))) (Q : Finset (Fin n)) :
    ∑ x ∈ Q, occ H x = (H.map fun S => (Q ∩ S).card).sum := by
  induction H with
  | nil => simp [occ]
  | cons S H ih =>
    have aux (x : Fin n) : occ (S :: H) x = (if x ∈ S then 1 else 0) + occ H x := by
      by_cases e : x ∈ S <;> simp [occ,e,add_comm]
    simp only [aux, sum_add_distrib, ih, List.map_cons, List.sum_cons]
    rw [sum_boole]
    congr 2

theorem crowded {n : ℕ} {H : List (Finset (Fin n))} {U : Finset (Fin n)}
    (lg : Legal U H) (room : U.card < 3*H.length) :
    ∃ x ∈ U, 2 ≤ occ H x := by
  by_contra! h
  have hi : ∑ x ∈ U, occ H x ≤ ∑ _ ∈ U, 1 :=
    sum_le_sum (fun x hx => Nat.le_of_lt_succ (h x hx))
  have count : (H.map fun S => (U ∩ S).card).sum = 3*H.length := by
    clear hi h room
    induction H with
    | nil => rfl
    | cons S H ih =>
      obtain ⟨a,b⟩ := lg S List.mem_cons_self
      have lg' : Legal U H := fun A e => lg A (List.mem_cons_of_mem S e)
      rw [List.map_cons, List.sum_cons, inter_eq_right.mpr a, b, ih lg', List.length_cons]
      omega
  rw [occ_sum, count, sum_const, smul_eq_mul, mul_one] at hi
  omega

theorem trim_facts {n : ℕ} {H : List (Finset (Fin n))} {U Q : Finset (Fin n)}
    (lg : Legal U H) (thin : ∀ S ∈ H, (Q ∩ S).card ≤ 1) :
    Mixed (U \ Q) (trim H Q) ∧ pairs (trim H Q) = ∑ x ∈ Q, occ H x := by
  have localSize (S : Finset (Fin n)) (hs : S ∈ H) :
      (S \ Q).card + (Q ∩ S).card = 3 := by
    rw [inter_comm, card_sdiff_add_card_inter, (lg S hs).2]
  constructor
  · intro A ha
    obtain ⟨S,hs,rfl⟩ := List.mem_map.mp ha
    have sz := localSize S hs
    have l := thin S hs
    exact ⟨sdiff_subset_sdiff (lg S hs).1 (Subset.refl Q), by omega⟩
  rw [occ_sum]
  clear lg
  induction H with
  | nil => rfl
  | cons S H ih =>
    have v := localSize S List.mem_cons_self
    have w := thin S List.mem_cons_self
    have tail := ih (fun X i => thin X (List.mem_cons_of_mem S i))
      (fun X i => localSize X (List.mem_cons_of_mem S i))
    rw [List.map_cons, List.sum_cons, show trim (S::H) Q = S \ Q :: trim H Q from rfl]
    unfold pairs at *
    by_cases two : (S \ Q).card = 2 <;> simp only [List.filter_cons, two,
      decide_true, decide_false, Bool.false_eq_true, ↓reduceIte, List.length_cons] <;> omega

end TripleBound

namespace TripleBound

open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- Specialize a strategy to answers with a known marked item. -/
private def commitMark {n : ℕ} (x : Fin n) : Tree n → Tree n
  | .leaf D => .leaf (D.erase x)
  | .node Q yes no => if x ∈ Q then commitMark x yes
    else .node Q (commitMark x yes) (commitMark x no)

private theorem committed_depth {n : ℕ} (x : Fin n) (T : Tree n) :
    (commitMark x T).depth ≤ T.depth := by
  induction T with
  | leaf => exact le_rfl
  | node Q yes no hi hj =>
    by_cases hx : x ∈ Q <;> simp only [commitMark,hx,↓reduceIte,Tree.depth] <;> omega

private theorem committed_run {n : ℕ} (x : Fin n) (D : Finset (Fin n)) (T : Tree n) :
    (commitMark x T).run D = (T.run (insert x D)).erase x := by
  induction T with
  | leaf => rfl
  | node Q yes no hi hj =>
    by_cases hx : x ∈ Q
    · have hne : Q ∩ insert x D ≠ ∅ :=
        Nonempty.ne_empty ⟨x, mem_inter.mpr ⟨hx,mem_insert_self x D⟩⟩
      simp only [commitMark, hx, Tree.run, hne, ↓reduceIte, hi]
    · have eq : Q ∩ insert x D = Q ∩ D := by
        ext y
        by_cases e : y = x <;> simp [e,hx]
      simp only [commitMark, hx, Tree.run, eq, ↓reduceIte, hi, hj]
      split <;> rfl

theorem mark_reply {n d : ℕ} {U : Finset (Fin n)} {x : Fin n}
    {H : List (Finset (Fin n))} {T : Tree n} (hx : x ∈ U) (hd : 0 < d)
    (mx : Mixed U H) (correct : ∀ D, Fits U d H D → x ∈ D → T.run D = D) :
    Mixed (U.erase x) (rest H x) ∧
    ∃ T' : Tree n, Tests (U.erase x) (d-1) (rest H x) T' ∧ T'.depth ≤ T.depth := by
  constructor
  · intro S hs
    obtain ⟨i,j⟩ := List.mem_filter.mp hs
    obtain ⟨a,b⟩ := mx S i
    exact ⟨subset_erase.mpr ⟨a, of_decide_eq_true j⟩,b⟩
  refine ⟨commitMark x T, ?_, committed_depth x T⟩
  intro D hD
  obtain ⟨sub,cd,hit⟩ := hD
  obtain ⟨sub',xn⟩ := subset_erase.mp sub
  have good : Fits U d H (insert x D) := by
    refine ⟨insert_subset hx sub', ?_, ?_⟩
    · rw [card_insert_of_notMem xn, cd, Nat.sub_add_cancel hd]
    intro S hs
    by_cases xS : x ∈ S
    · exact ⟨x,mem_inter.mpr ⟨xS, mem_insert_self x D⟩⟩
    exact (hit S (List.mem_filter.mpr ⟨hs,decide_eq_true xS⟩)).mono
      (inter_subset_inter (Subset.refl _) (subset_insert x D))
  rw [committed_run, correct _ good (mem_insert_self _ _), erase_insert xn]

theorem yes_reply {n d : ℕ} {U Q : Finset (Fin n)}
    {H : List (Finset (Fin n))} {Y N : Tree n} (ok : Tests U d H (.node Q Y N))
    {D : Finset (Fin n)} (hd : Fits U d H D) (hit : (Q ∩ D).Nonempty) :
    Y.run D = D := by
  simpa only [Tree.run, if_neg hit.ne_empty] using ok D hd

theorem no_reply {n d : ℕ} {U Q : Finset (Fin n)}
    {H : List (Finset (Fin n))} {Y N : Tree n} (ok : Tests U d H (.node Q Y N)) :
    Tests (U \ (Q ∩ U)) d (trim H (Q ∩ U)) N := by
  intro D hd
  obtain ⟨sub,cd,hits⟩ := hd
  have good : Fits U d H D := by
    refine ⟨sub.trans sdiff_subset,cd,?_⟩
    intro S hs
    exact (hits (S \ (Q ∩ U)) (List.mem_map.mpr ⟨S,hs,rfl⟩)).mono
      (inter_subset_inter sdiff_subset (Subset.refl _))
  have miss : Q ∩ D = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨xQ,xD⟩ := mem_inter.mp hx
    obtain ⟨xU,xo⟩ := mem_sdiff.mp (sub xD)
    exact xo (mem_inter.mpr ⟨xQ,xU⟩)
  simpa only [Tree.run, miss, if_true] using ok D good

end TripleBound

namespace TripleBound

/-- Write b = 4d+g−2(h+e+2). These are g ≤ 8b,
2(g+k) ≤ 2d+7b+2 and g+2k+2 ≤ 2d+2b (for g > 14).
The integer b is unchanged on taking a positive triple. -/
def Near (d g e k h : ℕ) : Prop :=
  16*(h+e+2) ≤ 32*d + 7*g ∧
  14*(h+e+2) + 2*k ≤ 30*d + 5*g + 2 ∧
  (4*(h+e+2) + 2*k + 2 ≤ 10*d + g ∨ g ≤ 14)

/-- A second estimate trades a larger additive loss for a better slope. -/
def Far (d g e k h : ℕ) : Prop :=
  9*(h+e+2) + 25 ≤ 18*d + 4*g ∧ 8*(h+e) + 40 + k ≤ 17*d + 3*g

/-- These four even counts allow a sharper bound using the full volume. -/
def Small (d g e k h : ℕ) : Prop :=
  2*(h+e) + 6 ≤ 4*d + g ∧ d ≤ 9 ∧
    ((g=12 ∧ 4+k ≤ d) ∨ (g=14 ∧ 5+k ≤ d) ∨ (g=16 ∧ 7+k ≤ d) ∨ (g=18 ∧ 9+k ≤ d))

/-- A budget no correct strategy can meet. There are d marked and g
unmarked live labels, e required positive pools, k of them pairs, and
h tests left. Keeping the inequalities integral matters at equality. -/
structure Short (d g e k h : ℕ) : Prop where
  gap : 1 ≤ g
  many : e ≤ d
  band : 2*g + 5*e + 2*k ≤ 7*d + 6
  scan : h + 2 + k ≤ d + g
  bound : Near d g e k h ∨ Far d g e k h ∨ Small d g e k h

namespace Short

theorem pair_shared {d g e k h e' k' h' : ℕ}
    (B : Short d g e k h) (ee : e'+2 ≤ e) (kk : k'+1 ≤ k) (hh : h' ≤ h) :
    Short (d-1) g e' k' h' := by
  obtain ⟨_,_,_,_,bounds⟩ := B
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  rcases bounds with near | far | small
  · left; unfold Near at *; omega
  · right; left; unfold Far at *; omega
  · right; right; unfold Small at *; omega

theorem pair_alone {d g e k h e' k' h' : ℕ}
    (B : Short d g e k h) (ee : e'+1 ≤ e) (kk : k'+1 ≤ k) (hh : h'+1 ≤ h) :
    Short (d-1) g e' k' h' := by
  obtain ⟨_,_,_,_,bounds⟩ := B
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  rcases bounds with near | far | small
  · left; unfold Near at *; omega
  · right; left; unfold Far at *; omega
  · right; right; unfold Small at *; omega

theorem crowd {d g e h e' h' : ℕ} (B : Short d g e 0 h)
    (room : d+g < 3*e) (stop : 7*d ≤ 2*g + 5*e ∨ d = e)
    (ee : e'+2 ≤ e) (hh : h' ≤ h) :
    Short (d-1) g e' 0 h' := by
  obtain ⟨_,_,_,_,bounds⟩ := B
  have room_scan : h' + 2 ≤ d-1+g := by
    unfold Near Far Small at bounds
    omega
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  rcases bounds with near | far | small
  · left; unfold Near at *; omega
  · unfold Far at *
    unfold Near
    omega
  · left; unfold Near; unfold Small at small; omega

theorem triple {d g e h h' : ℕ} (B : Short d g e 0 h)
    (active : 2*g + 5*e < 7*d) (more : e < d) (hh : h'+1 ≤ h) :
    Short d g (e+1) 0 h' := by
  obtain ⟨_,_,_,_,bounds⟩ := B
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  rcases bounds with near | far | small
  · left; unfold Near at *; omega
  · right; left; unfold Far at *; omega
  · right; right; unfold Small at *; omega

theorem mark {d g e h e' h' : ℕ} (B : Short d g e 0 h)
    (active : 2*g + 5*e < 7*d) (ee : e'+1 ≤ e) (hh : h'+1 ≤ h)
    (enough : e'+2 ≤ e ∨ d+g ≤ h+e+2 ∨ g ≤ 2) :
    Short (d-1) g e' 0 h' := by
  obtain ⟨_,_,_,_,bounds⟩ := B
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  rcases bounds with near | far | small
  · left; unfold Near at *; omega
  · right; left; unfold Far at *; omega
  · unfold Small at *
    unfold Near
    omega

theorem double {d g e h e' h' : ℕ} (B : Short d g e 0 h)
    (active : 2*g + 5*e < 7*d) (more : e < d) (ee : e' ≤ e) (hh : h'+2 ≤ h)
    (enough : e'+1 ≤ e ∨ d+g ≤ h+e+2 ∨ g ≤ 2) :
    Short (d-1) g e' 0 h' := by
  obtain ⟨_,_,_,_,bounds⟩ := B
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  rcases bounds with near | far | small
  · left; unfold Near at *; omega
  · right; left; unfold Far at *; omega
  · unfold Small at *
    unfold Near
    omega

theorem miss {d g e h h' a k : ℕ} (B : Short d g e 0 h)
    (active : 2*g+5*e < 7*d) (safe : k = 2 → Near d g e 0 h →
      g ≤ 14 ∨ 4*(h+e+2)+4 ≤ 10*d+g ∨ Far d g e 0 h)
    (many : 1 < g) (hh : h'+1 ≤ h) (size : a ≤ 2) (bits : k ≤ a) (pool : k ≤ e)
    (allow : (a ≤ 1 ∧ k = 0) ∨ (h+e+2 < d+g ∧ 2 < g)) :
    Short d (g-a) e k h' := by
  obtain ⟨_,_,_,_,bounds⟩ := B
  refine ⟨by omega, by omega, by omega, by omega, ?_⟩
  have order : a < g := by omega
  rcases bounds with bounds | far | small
  case inr.inl => right; left; unfold Far at *; omega
  case inr.inr =>
    unfold Small at *
    unfold Near
    omega
  by_cases two : k = 2
  · rcases safe two bounds with sm|spare|far
    · left; unfold Near at *; omega
    · left; unfold Near at *; omega
    · right; left; unfold Far at *; omega
  left; unfold Near at *; omega

end Short
end TripleBound

namespace TripleBound
open Finset

/-- For a pair and t triples, take one or both members of the pair.
Its two contributions combine by Pascal's identity. -/
theorem pair_count {n d : ℕ} {U P : Finset (Fin n)} {H : List (Finset (Fin n))}
    (hp : P ⊆ U) (size : P.card = 2) (lg : Legal U H)
    (room : 3*H.length+2 ≤ U.card) (marks : H.length+1 ≤ d)
    (extra : d+H.length+1 ≤ U.card) :
    3^H.length * (Nat.choose (U.card-2*H.length-1) (d-(H.length+1)) +
      Nat.choose (U.card-2*H.length-2) (d-(H.length+1))) ≤ (hitFamily U d (P :: H)).card := by
  obtain ⟨W, bound, cover⟩ := cover_triples lg
  obtain ⟨S, hs, sz, dis, smaller⟩ :=
    isolate_pool (d := d) hp size cover (by omega) (P ∩ W).card le_rfl
  have tail : Legal (U \ S) H := by
    intro A hA
    exact ⟨subset_sdiff.mpr ⟨(lg A hA).1,
      disjoint_of_subset_left (cover A hA) dis.symm⟩, (lg A hA).2⟩
  let m := U.card-2*H.length-2
  let r := d-(H.length+1)
  let F := hitFamily U d (S :: H)
  have size' := card_sdiff_of_subset hs
  have step (k a : ℕ) (pos : 0 < k) (eq : k + a = 1 + r) :
      Nat.choose 2 k * (3^H.length * Nat.choose m a) ≤
        (F.filter (fun D => (S ∩ D).card = k)).card := by
    have less := count_bound (d := H.length+a) tail (by omega) (by omega)
      (by unfold r at *; omega)
    have card : (U \ S).card-2*H.length = m := by unfold m; omega
    rw [card, Nat.add_sub_cancel_left] at less
    have hit := lift_slice (H := H) hs pos (H.length+a)
    rw [sz, show k + (H.length+a) = d by unfold r at eq; omega] at hit
    exact (Nat.mul_le_mul_left _ less).trans hit
  have one : 2 * (3^H.length * Nat.choose m r) ≤
      (F.filter (fun D => (S ∩ D).card = 1)).card := by
    simpa only [Nat.choose_one_right] using step 1 r (by decide) rfl
  have idm : U.card-2*H.length-1 = m+1 := by unfold m; omega
  rw [idm]
  change 3^H.length * (Nat.choose (m+1) r + Nat.choose m r) ≤ _
  apply le_trans _ ((two_slices (P := S)).trans smaller)
  by_cases zero : r = 0
  · simp only [zero,Nat.choose_zero_right,Nat.mul_one] at one ⊢
    dsimp [F] at one
    omega
  have two : 3^H.length * Nat.choose m (r-1) ≤
      (F.filter (fun D => (S ∩ D).card = 2)).card := by
    simpa only [Nat.choose_self, Nat.one_mul] using step 2 (r-1) (by decide) (by omega)
  have pascal : Nat.choose (m+1) r = Nat.choose m (r-1) + Nat.choose m r := by
    simpa only [Nat.sub_add_cancel (by omega : 1 ≤ r)] using Nat.choose_succ_succ' m (r-1)
  rw [pascal, Nat.mul_add, Nat.mul_add]
  dsimp [F] at one two
  omega

end TripleBound

namespace TripleBound

open Bio.group_testing_hu_hwang_wang_cutoff
open Finset
open scoped Classical

/-- Restoring a mark absent from the reduced universe is injective. -/
theorem add_mark_count {n d : ℕ} {V : Finset (Fin n)} {H : List (Finset (Fin n))}
    {F : Finset (Finset (Fin n))} {a : Fin n} (absent : a ∉ V)
    (maps : ∀ D, Fits V d H D → insert a D ∈ F) :
    (hitFamily V d H).card ≤ F.card := by
  refine card_le_card_of_injOn (fun D => insert a D) ?_ ?_
  · exact fun D hD => maps D (mem_hitFamily.mp hD)
  intro D hD E hE eq
  have nd := notMem_mono (mem_hitFamily.mp hD).1 absent
  have ne := notMem_mono (mem_hitFamily.mp hE).1 absent
  have undo := congrArg (fun S : Finset (Fin n) => S.erase a) eq
  simpa only [erase_insert nd, erase_insert ne] using undo

theorem hits_after_insert {n : ℕ} {D : Finset (Fin n)}
    {H : List (Finset (Fin n))} (a : Fin n) (hit : Hits H D) :
    Hits H (insert a D) := by
  intro S hS
  obtain ⟨z,hz⟩ := hit S hS
  obtain ⟨sz,dz⟩ := mem_inter.mp hz
  exact ⟨z,mem_inter.mpr ⟨sz,mem_insert_of_mem dz⟩⟩

/-- Count two disjoint parts of a positive branch. Restoring x in the first
part permits either status for y. Restoring y in the second part excludes x,
so that A still needs a hit in its two remaining positions. -/
private theorem hit_split_count {n d : ℕ} {U A B Q : Finset (Fin n)}
    {H : List (Finset (Fin n))} {x y : Fin n} {Y : Tree n}
    (xu : x ∈ U) (yu : y ∈ U) (xy : x ≠ y)
    (xx : x ∈ A) (yy : y ∈ B) (qx : x ∈ Q) (qy : y ∈ Q) (pos : 1 ≤ d)
    (ok : ∀ D, Fits U d (A :: B :: H) D → (Q ∩ D).Nonempty → Y.run D = D) :
    (hitFamily (U.erase x) (d-1) (B :: H)).card +
      (hitFamily ((U.erase x).erase y) (d-1) (A.erase x :: H)).card ≤ 2 ^ Y.depth := by
  let F := hitFamily U d (Q :: A :: B :: H)
  have total : F.card ≤ 2 ^ Y.depth := by
    refine tree_count (U := U) (d := d) (H := Q :: A :: B :: H) ?_
    rintro D ⟨du,cd,hit⟩
    obtain ⟨q,rest⟩ := hits_cons_iff.mp hit
    exact ok D ⟨du,cd,rest⟩ q
  apply le_trans _ total
  rw [← card_filter_add_card_filter_not (s := F) (fun D => x ∈ D)]
  apply Nat.add_le_add
  · refine add_mark_count (notMem_erase x U) ?_
    rintro D ⟨du,cd,hit⟩
    obtain ⟨sub,nd⟩ := subset_erase.mp du
    refine mem_filter.mpr ⟨mem_hitFamily.mpr ⟨insert_subset xu sub, ?_, ?_⟩,
      mem_insert_self _ _⟩
    · rw [card_insert_of_notMem nd, cd, Nat.sub_add_cancel pos]
    · exact hits_cons_iff.mpr ⟨⟨x,mem_inter.mpr ⟨qx,mem_insert_self _ _⟩⟩,
        hits_cons_iff.mpr ⟨⟨x,mem_inter.mpr ⟨xx,mem_insert_self _ _⟩⟩,
          hits_after_insert x hit⟩⟩
  · refine add_mark_count (notMem_erase y (U.erase x)) ?_
    rintro D ⟨du,cd,hit⟩
    obtain ⟨sub,ny⟩ := subset_erase.mp du
    obtain ⟨base,nx⟩ := subset_erase.mp sub
    refine mem_filter.mpr ⟨mem_hitFamily.mpr ⟨insert_subset yu base, ?_, ?_⟩, ?_⟩
    · rw [card_insert_of_notMem ny, cd, Nat.sub_add_cancel pos]
    · obtain ⟨⟨z,hz⟩,rest⟩ := hits_cons_iff.mp (hits_after_insert y hit)
      obtain ⟨az,dz⟩ := mem_inter.mp hz
      exact hits_cons_iff.mpr ⟨⟨y,mem_inter.mpr ⟨qy,mem_insert_self _ _⟩⟩,
        hits_cons_iff.mpr ⟨⟨z,mem_inter.mpr ⟨(mem_erase.mp az).2,dz⟩⟩,
          hits_cons_iff.mpr ⟨⟨y,mem_inter.mpr ⟨yy,mem_insert_self _ _⟩⟩,rest⟩⟩⟩
    · exact fun h => nx ((mem_insert.mp h).resolve_left xy)

theorem legal_erase_label {n : ℕ} {U : Finset (Fin n)}
    {H : List (Finset (Fin n))} {a : Fin n} (lg : Legal U H)
    (fresh : ∀ S ∈ H, a ∉ S) : Legal (U.erase a) H := by
  intro S hS
  obtain ⟨sub,three⟩ := lg S hS
  exact ⟨subset_erase.mpr ⟨sub,fresh S hS⟩,three⟩

/-- A query touching a private label of each of two distinct triples
requires the positive subtree to distinguish both families of marked sets. -/
theorem two_hit_count {n d t : ℕ} {U A B Q : Finset (Fin n)}
    {H : List (Finset (Fin n))} {x y : Fin n} {Y : Tree n}
    (L : Legal U (A :: B :: H)) (len : H.length = t)
    (xx : x ∈ A) (yy : y ∈ B) (qx : x ∈ Q) (qy : y ∈ Q)
    (xb : x ∉ B) (ya : y ∉ A)
    (fx : ∀ S ∈ H, x ∉ S) (fy : ∀ S ∈ H, y ∉ S)
    (many : t+2 ≤ d) (room : 3*(t+2) ≤ U.card) (extra : d+t+2 ≤ U.card)
    (ok : ∀ D, Fits U d (A :: B :: H) D → (Q ∩ D).Nonempty → Y.run D = D) :
    3^t * (4 * Nat.choose (U.card-2*(t+2)+1) (d-(t+2)) +
      Nat.choose (U.card-2*(t+2)) (d-(t+2))) ≤ 2^Y.depth := by
  obtain ⟨au,ac⟩ := L A List.mem_cons_self
  have rest : Legal U (B :: H) := fun S hS => L S (List.mem_cons_of_mem _ hS)
  have xu := au xx
  have yu := (rest B List.mem_cons_self).1 yy
  have xy : x ≠ y := fun e => xb (e.symm ▸ yy)
  have cx := card_erase_add_one xu
  have cy := card_erase_add_one (mem_erase.mpr ⟨xy.symm,yu⟩ : y ∈ U.erase x)
  have first : Legal (U.erase x) (B :: H) := by
    apply legal_erase_label rest
    intro S hS
    rcases List.mem_cons.mp hS with rfl | h
    · exact xb
    exact fx S h
  have second : Legal ((U.erase x).erase y) H :=
    legal_erase_label (fun S hS => first S (List.mem_cons_of_mem _ hS)) fy
  have small : A.erase x ⊆ (U.erase x).erase y :=
    subset_erase.mpr ⟨erase_subset_erase x au,notMem_mono (erase_subset x A) ya⟩
  have pair : (A.erase x).card = 2 := by rw [card_erase_of_mem xx,ac]
  have length : (B :: H).length = t+1 := by rw [List.length_cons,len]
  have one := count_bound (d := d-1) first (by omega) (by omega) (by omega)
  have two := pair_count (d := d-1) small pair second (by omega) (by omega) (by omega)
  rw [length,show (U.erase x).card-2*(t+1) = U.card-2*(t+2)+1 by omega,
    show d-1-(t+1) = d-(t+2) by omega] at one
  rw [len,show ((U.erase x).erase y).card-2*t-1 = U.card-2*(t+2)+1 by omega,
    show ((U.erase x).erase y).card-2*t-2 = U.card-2*(t+2) by omega,
    show d-1-(t+1) = d-(t+2) by omega] at two
  have both := (Nat.add_le_add one two).trans
    (hit_split_count xu yu xy xx yy qx qy (by omega) ok)
  refine le_trans (le_of_eq ?_) both
  rw [Nat.pow_succ]
  ring

end TripleBound

namespace TripleBound

-- The budget determines the parity of g, selecting one of the two consecutive
-- integers allowed by low and hi. The remaining offsets lie in a short interval.
private def hitLimit (b : ℕ) : ℕ := (3*b+6)/2 + b%2

private def hitProbe (d g e b : ℕ) : Bool :=
  if e < d ∧ 2*g+5*e < 7*d then
    decide (2^((4*d+g-b)/2-e-3) <
      3^(e-2) * (4 * Nat.fast_choose (d+g-2*e+1) (d-e) + Nat.fast_choose (d+g-2*e) (d-e)))
  else true

private def hitBox (b i j : ℕ) : Bool :=
  let d := hitLimit b - i
  hitProbe d (2*d+2*b-2-b%2) (j+2) b

private theorem hitChecks :
    (List.range 48).all (fun a => (List.range 12).all
      (fun i => (List.range 7).all (fun j => hitBox (a+1) i j))) = true := by
  decide +kernel

/-- At the two-pool boundary the positive answer leaves more candidates
than the remaining levels can separate. -/
theorem hit_arithmetic {d g e h b : ℕ} (big : 2 ≤ e) (live : e < d)
    (active : 2*g+5*e < 7*d) (enough : 1 ≤ h) (cap : 1 ≤ b)
    (lim : b ≤ 48) (z : 2*g ≤ 2*d+7*b+2) (budget : 2*(h+e+2)+b = 4*d+g)
    (low : 2*d+2*b ≤ g+3) (hi : g+2 ≤ 2*d+2*b) :
    3*e ≤ d+g ∧ e ≤ g ∧ 2^(h-1) <
      3^(e-2) * (4 * Nat.choose (d+g-2*e+1) (d-e) + Nat.choose (d+g-2*e) (d-e)) := by
  refine ⟨by omega, by omega, ?_⟩
  have parity : 2*d+2*b-2-b%2 = g := by omega
  have top : d ≤ hitLimit b := by unfold hitLimit; omega
  have near : hitLimit b - d < 12 := by unfold hitLimit; omega
  have small : e-2 < 7 := by omega
  have row := List.all_eq_true.mp hitChecks (b-1) (List.mem_range.mpr (by omega))
  have col := List.all_eq_true.mp row _ (List.mem_range.mpr near)
  have val := List.all_eq_true.mp col _ (List.mem_range.mpr small)
  unfold hitBox at val
  dsimp only at val
  rw [Nat.sub_add_cancel cap, Nat.sub_sub_self top, parity, Nat.sub_add_cancel big] at val
  unfold hitProbe at val
  rw [if_pos ⟨live,active⟩] at val
  have bound := of_decide_eq_true val
  rw [← Nat.choose_eq_fast_choose, show (4*d+g-b)/2-e-3 = h-1 by omega] at bound
  exact bound

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

private theorem used_once {n : ℕ} {x : Fin n} {H : List (Finset (Fin n))}
    (pos : occ H x = 1) : ∃ A ∈ H, x ∈ A := by
  unfold occ at pos
  obtain ⟨A,ha⟩ := List.exists_mem_of_ne_nil _ (List.length_pos_iff.mp (by omega :
    0 < (H.filter fun S => x ∈ S).length))
  exact ⟨A,(List.mem_filter.mp ha).1,of_decide_eq_true (List.mem_filter.mp ha).2⟩

/-- If a negative answer would make two pairs, exactly two live items
were tested. Each occurs once and they occur in different triples. -/
private theorem separate_hits {n : ℕ} {H : List (Finset (Fin n))} {P : Finset (Fin n)}
    (two : P.card = 2) (count : ∑ x ∈ P, occ H x = 2)
    (once : ∀ x ∈ P, occ H x ≤ 1) (thin : ∀ S ∈ H, (P ∩ S).card ≤ 1) :
    ∃ x ∈ P, ∃ y ∈ P, ∃ A B K, H.Perm (A :: B :: K) ∧
      x ∈ A ∧ y ∈ B ∧ x ∉ B ∧ y ∉ A ∧
      (∀ S ∈ K, x ∉ S) ∧ (∀ S ∈ K, y ∉ S) := by
  obtain ⟨x,y,ne,eq⟩ := card_eq_two.mp two
  have xp : x ∈ P := by simp [eq]
  have yp : y ∈ P := by simp [eq]
  have cx := once x xp
  have cy := once y yp
  rw [eq, sum_pair ne] at count
  obtain ⟨A,ha,xa⟩ := used_once (by omega : occ H x = 1)
  have ya : y ∉ A := by
    intro yA
    have sub : P ⊆ A := by rw [eq]; exact insert_subset xa (singleton_subset_iff.mpr yA)
    have low := thin A ha
    rw [inter_eq_left.mpr sub,two] at low
    omega
  have first := List.perm_cons_erase ha
  have ycnt : occ (H.erase A) y = 1 := by
    have yes : occ H y = 1 := by omega
    unfold occ at yes ⊢
    rw [(first.filter _).length_eq] at yes
    simpa [ya] using yes
  obtain ⟨B,hb,yb⟩ := used_once ycnt
  have second := List.perm_cons_erase hb
  have avoid := free_of_once ha xa cx
  exact ⟨x,xp,y,yp,A,B,_,first.trans (second.cons A),xa,yb,avoid B hb,ya,
    fun S hi => avoid S (List.mem_of_mem_erase hi),free_of_once hb yb ycnt.le⟩

/-- The only risky negative move in the short-range estimate would
shrink two triples into pairs. On precisely that margin, count inputs
giving a positive answer to the same test. They cannot fit in its subtree. -/
theorem safe_miss {n d g : ℕ} {U Q : Finset (Fin n)} {H : List (Finset (Fin n))}
    {Y N : Tree n} (hc : U.card = d+g) (lg : Legal U H)
    (ok : Tests U d H (.node Q Y N)) (active : 2*g+5*H.length < 7*d)
    (once : ∀ x ∈ Q ∩ U, occ H x ≤ 1)
    (thin : ∀ A ∈ H, ((Q ∩ U) ∩ A).card ≤ 1)
    (two : (Q ∩ U).card = 2) (total : ∑ x ∈ Q ∩ U, occ H x = 2)
    (many : 2 ≤ H.length)
    (near : Near d g H.length 0 (.node Q Y N : Tree n).depth) :
    g ≤ 14 ∨ 4*((.node Q Y N : Tree n).depth+H.length+2)+4 ≤ 10*d+g ∨
      Far d g H.length 0 (.node Q Y N : Tree n).depth := by
  by_contra! bad
  let h := (.node Q Y N : Tree n).depth
  let b := 4*d+g-2*(h+H.length+2)
  have paid : 1 ≤ h := by simp [h,Tree.depth]
  have child : Y.depth ≤ h-1 := by simp only [h,Tree.depth]; omega
  unfold Near at near
  unfold Far at bad
  have fee : 2*(h+H.length+2)+b = 4*d+g := by unfold b h; omega
  obtain ⟨room,extra,fail⟩ := hit_arithmetic many (by omega) active paid (b := b)
    (by unfold b h; omega) (by unfold b h; omega) (by unfold b h; omega) fee
    (by unfold b h; omega) (by unfold b h; omega)
  obtain ⟨x,hx,y,hy,A,B,K,perm,xa,yb,xb,ya,fx,fy⟩ :=
    separate_hits two total once thin
  have len := perm.length_eq
  simp only [List.length_cons] at len
  have L : Legal U (A :: B :: K) := fun S hs => lg _ (perm.mem_iff.mpr hs)
  have count := two_hit_count (d := d) (Y := Y) L rfl xa yb
    (mem_inter.mp hx).1 (mem_inter.mp hy).1 xb ya fx fy (by omega)
    (by omega) (by omega) (fun D hd hit =>
      yes_reply ok ⟨hd.1, hd.2.1,fun S hs => hd.2.2 S (perm.mem_iff.mp hs)⟩ hit)
  rw [hc, show K.length+2 = H.length by omega, show K.length = H.length-2 by omega] at count
  exact fail.not_ge (count.trans (Nat.pow_le_pow_right (by decide : 0 < 2) child))

end TripleBound

namespace TripleBound

open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- A counterexample state has a mixed family of pairs and triples and too
few available queries. We will choose a minimal such state. -/
def Flaw {n : ℕ} (U : Finset (Fin n)) (d g : ℕ) (H : List (Finset (Fin n))) (T : Tree n) : Prop :=
  U.card = d + g ∧ Mixed U H ∧ Tests U d H T ∧ Short d g H.length (pairs H) T.depth

/-- A smaller height, or equal height and fewer items, counts as smaller. -/
def Smaller {n : ℕ} (U : Finset (Fin n)) (T : Tree n) : Prop :=
  ∃ (A : Finset (Fin n)) (d g : ℕ) (K : List (Finset (Fin n))) (T' : Tree n),
    Flaw A d g K T' ∧ (T'.depth < T.depth ∨ (T'.depth ≤ T.depth ∧ A.card < U.card))

theorem mixed_well {n : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    (mx : Mixed U H) : ∀ S ∈ H, S ⊆ U ∧ S.Nonempty := by
  intro S hs
  obtain ⟨a,b⟩ := mx S hs
  exact ⟨a, card_pos.mp (by omega)⟩

theorem mixed_avoid {n : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))} {x : Fin n}
    (mx : Mixed U H) (hx : ∀ A ∈ H, x ∉ A) : Mixed (U.erase x) H := by
  intro A ha
  obtain ⟨su, sz⟩ := mx A ha
  exact ⟨subset_erase.mpr ⟨su, hx A ha⟩, sz⟩

theorem reorder_pair {n d : ℕ} {U S : Finset (Fin n)} {H : List (Finset (Fin n))}
    {T : Tree n} (ok : Tests U d H T) (hs : S ∈ H) :
    Tests U d (S :: H.erase S) T := by
  rintro D ⟨s,c,h⟩
  exact ok D ⟨s,c,fun X i => h X ((List.perm_cons_erase hs).mem_iff.mp i)⟩

private theorem shared_pair {n d g : ℕ} {U S : Finset (Fin n)}
    {H : List (Finset (Fin n))} {T : Tree n} {x : Fin n}
    (bad : Flaw U d g H T) (hs : S ∈ H) (sz : S.card = 2)
    (xs : x ∈ S) (hi : 2 ≤ occ H x) : Smaller U T := by
  obtain ⟨hc,mx,ok,B⟩ := bad
  have hx := (mx S hs).1 xs
  have hd := B.many
  have hocc := occ_split H x
  obtain ⟨mx',T',ok',dep⟩ := mark_reply hx (by omega : 0 < d) mx (fun D h _ => ok D h)
  have hc' := card_erase_of_mem hx
  refine ⟨U.erase x,d-1,g,rest H x,T',⟨by omega,mx',ok',?_⟩,Or.inr ⟨dep,by omega⟩⟩
  exact B.pair_shared (by omega) (pairs_rest hs sz xs) dep

theorem pair_case {n d g : ℕ} {U S : Finset (Fin n)}
    {H : List (Finset (Fin n))} {T : Tree n}
    (bad : Flaw U d g H T) (hs : S ∈ H) (sz : S.card = 2) : Smaller U T := by
  obtain ⟨x,y,xy,rfl⟩ := card_eq_two.mp sz
  have xs : x ∈ ({x,y} : Finset (Fin n)) := by simp
  have ys : y ∈ ({x,y} : Finset (Fin n)) := by simp
  by_cases hi : 2 ≤ occ H x
  · exact shared_pair bad hs sz xs hi
  by_cases hj : 2 ≤ occ H y
  · exact shared_pair bad hs sz ys hj
  obtain ⟨hc,mx,ok,B⟩ := bad
  have hx := (mx _ hs).1 xs
  have hy := (mx _ hs).1 ys
  have dx := free_of_once hs xs (by omega)
  have dy := free_of_once hs ys (by omega)
  have hd := B.many
  have hg := B.gap
  have len := (List.perm_cons_erase hs).length_eq
  rw [List.length_cons] at len
  have mx' : Mixed U (H.erase {x,y}) := fun A i => mx A (List.mem_of_mem_erase i)
  obtain ⟨T',ok',dep⟩ := pair_drop hx hy xy dx dy (by omega) (by omega) (mixed_well mx')
    (reorder_pair ok hs)
  have hc' := card_erase_of_mem hx
  refine ⟨U.erase x,d-1,g,H.erase {x,y},T',⟨by omega,mixed_avoid mx' dx,ok',?_⟩,Or.inl dep⟩
  exact B.pair_alone (by omega) (pairs_erase hs sz).ge dep

theorem legal_mixed {n : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    (lg : Legal U H) : Mixed U H := by
  intro S hs
  exact ⟨(lg S hs).1,Or.inr (lg S hs).2⟩

theorem legal_debt {n : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    (lg : Legal U H) : pairs H = 0 := by
  apply (mixed_no_pairs (legal_mixed lg) ?_).2
  rintro ⟨A,ha,e⟩
  have := (lg A ha).2
  omega

theorem legal_rest {n : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    (lg : Legal U H) (x : Fin n) : Legal (U.erase x) (rest H x) := by
  intro A ha
  obtain ⟨mem,dx⟩ := List.mem_filter.mp ha
  obtain ⟨sub,sz⟩ := lg A mem
  exact ⟨subset_erase.mpr ⟨sub,of_decide_eq_true dx⟩,sz⟩

end TripleBound

namespace TripleBound.Edge

def v (n d t : ℕ) : ℕ := lowVol t (n-2*t) (d-t)

/-- Contributions with one and two marks in a distinguished pool of size k,
and all feasible choices in the other triples. -/
def w (k n d t : ℕ) : ℕ :=
  k.choose 1 * v (n-k) (d-1) t + k.choose 2 * v (n-k) (d-2) t

/-- The eight initial rows and their continuations after positive answers
to tests of size three. Each row records a bound h on remaining depth. -/
def Row (d g t h : ℕ) : Prop :=
  (d=14 ∧ g=42 ∧ t=3 ∧ h=40) ∨ (d=17 ∧ g=52 ∧ t=3 ∧ h=50) ∨
  (d=12 ∧ g=34 ∧ t=4 ∧ h=32) ∨ (d=15 ∧ g=44 ∧ t=4 ∧ h=42) ∨
  (d=18 ∧ g=54 ∧ t=4 ∧ h=52) ∨ (d=21 ∧ g=64 ∧ t=4 ∧ h=62) ∨
  (d=24 ∧ g=74 ∧ t=4 ∧ h=72) ∨ (d=21 ∧ g=64 ∧ t=5 ∧ h=61) ∨
  (d=15 ∧ g=44 ∧ t=5 ∧ h=41) ∨ (d=15 ∧ g=44 ∧ t=6 ∧ h=40) ∨
  (d=18 ∧ g=54 ∧ t=5 ∧ h=51) ∨ (d=18 ∧ g=54 ∧ t=6 ∧ h=50)

private instance rowDec (d g t h : ℕ) : Decidable (Row d g t h) := by
  unfold Row
  infer_instance

theorem start {d g t h : ℕ} (row : EdgeRow d g t) (z : 14*(h+t+2) ≤ 30*d+5*g+2) :
    ∃ height, h ≤ height ∧ Row d g t height := by
  refine ⟨(30*d+5*g+2)/14-t-2,by omega,?_⟩
  rcases row with ⟨rfl,(⟨rfl,rfl⟩|⟨rfl,rfl⟩)⟩ |
    ⟨rfl,(⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩)⟩ | ⟨rfl,rfl,rfl⟩
  all_goals decide +kernel

/-- Check the two smaller branches of any putative first test. A test
on three fresh labels can require one or two repetitions of the argument. -/
def Checks (d g t h : ℕ) : Prop :=
  let n := d+g
  let c := 2^(h-1)
  2 ≤ t ∧ t+2 ≤ d ∧ 3*t+4 ≤ n ∧ 1 ≤ h ∧
  (List.range 3).all (fun j => decide (c < v (n-j) d t)) = true ∧
  (List.range (t-1)).all (fun i => decide (c < v (n-1) (d-1) i)) = true ∧
  c < w 2 (n-1) d (t-1) ∧
  c < v (n-1) (d-1) (t-1) + w 2 (n-2) (d-1) (t-1) ∧
  c < w 4 n d t ∧
  (c < v (n-3) d t ∨ c < v n d (t+1) ∨ Row d g (t+1) (h-1))

private instance checksDec (d g t h : ℕ) : Decidable (Checks d g t h) := by
  unfold Checks
  dsimp only
  infer_instance

theorem checked {d g t h : ℕ} (r : Row d g t h) : Checks d g t h := by
  unfold Row at r
  rcases r with
    ⟨rfl,rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl,rfl⟩ |
    ⟨rfl,rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl,rfl⟩ |
    ⟨rfl,rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl,rfl⟩ |
    ⟨rfl,rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl,rfl⟩
  all_goals decide +kernel

end TripleBound.Edge

namespace TripleBound.Edge
open Finset
open scoped Classical

theorem v_lower {n d : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    (lg : Legal U H) (room : 3*H.length ≤ U.card) (many : H.length ≤ d) :
    v U.card d H.length ≤ (hitFamily U d H).card := by
  have count := count_excess lg room (d-H.length)
  unfold v
  rw [lowVol_eq]
  rwa [Nat.add_sub_of_le many] at count

/-- Isolate one pool, then count the two indicated slices exactly on
the disjoint family. The remaining triples may themselves overlap. -/
theorem w_lower {n d : ℕ} {U A : Finset (Fin n)} {H : List (Finset (Fin n))}
    (lg : Legal U H) (sub : A ⊆ U) (room : 3*H.length + A.card ≤ U.card)
    (many : H.length+2 ≤ d) :
    w A.card U.card d H.length ≤ (hitFamily U d (A :: H)).card := by
  obtain ⟨W,bound,cover⟩ := cover_triples lg
  obtain ⟨S,hs,sz,dis,sm⟩ := isolate_pool (d := d) sub rfl cover (by omega) _ le_rfl
  have tail : Legal (U \ S) H := by
    intro B hB
    exact ⟨subset_sdiff.mpr ⟨(lg _ hB).1,disjoint_of_subset_left (cover _ hB) dis.symm⟩,
      (lg _ hB).2⟩
  have delta := card_sdiff_of_subset hs
  have step (k : ℕ) (lo : 1 ≤ k) (hi : k ≤ 2) :
      A.card.choose k * v (U.card-A.card) (d-k) H.length ≤
        ((hitFamily U d (S :: H)).filter (fun D => (S ∩ D).card = k)).card := by
    have less := v_lower (d := d-k) tail (by omega) (by omega)
    rw [delta,sz] at less
    have lift := lift_slice (H := H) hs lo (d-k)
    rw [sz,Nat.add_sub_of_le (by omega : k ≤ d)] at lift
    exact (Nat.mul_le_mul_left _ less).trans lift
  exact (Nat.add_le_add (step 1 (by decide) (by decide)) (step 2 (by decide) le_rfl)).trans
    ((two_slices (P := S)).trans sm)

/-- With a positive triple A containing x, count the positive branch of
a query on x and a fresh y. The first part permits y to have either status.
In the second, x is absent so that the rest of A must be hit. -/
private theorem link {n d : ℕ} {U A : Finset (Fin n)} {K : List (Finset (Fin n))}
    {x y : Fin n} (ax : x ∈ A) (au : A ⊆ U) (ac : A.card = 3)
    (yu : y ∈ U) (ya : y ∉ A) (fx : ∀ B ∈ K, x ∉ B) (fy : ∀ B ∈ K, y ∉ B)
    (lg : Legal U K) (room : 3*K.length+4 ≤ U.card) (many : K.length+3 ≤ d) :
    v (U.card-1) (d-1) K.length + w 2 (U.card-2) (d-1) K.length ≤
      (hitFamily U d ({x,y} :: A :: K)).card := by
  let F := hitFamily U d ({x,y} :: A :: K)
  have ka := legal_erase_label lg fx
  have kb := legal_erase_label ka fy
  have xu := au ax
  have ne : y ≠ x := fun eq => ya (eq.symm ▸ ax)
  have cx := card_erase_of_mem xu
  have cy : ((U.erase x).erase y).card = U.card-2 := by
    rw [card_erase_of_mem (mem_erase.mpr ⟨ne,yu⟩),cx]
    omega
  have px : A.erase x ⊆ (U.erase x).erase y :=
    subset_erase.mpr ⟨erase_subset_erase x au,notMem_mono (erase_subset _ _) ya⟩
  have size : (A.erase x).card = 2 := by rw [card_erase_of_mem ax,ac]
  have one := v_lower (d := d-1) ka (by omega) (by omega)
  have two := w_lower (d := d-1) kb px (by omega) (by omega)
  rw [cx] at one
  rw [cy,size] at two
  apply le_trans (Nat.add_le_add one two)
  change _ ≤ F.card
  rw [← card_filter_add_card_filter_not (s := F) (fun D => x ∈ D)]
  apply Nat.add_le_add
  · refine add_mark_count (notMem_erase x U) ?_
    rintro D ⟨du,cd,hit⟩
    obtain ⟨sub,nd⟩ := subset_erase.mp du
    refine mem_filter.mpr ⟨mem_hitFamily.mpr ⟨insert_subset xu sub, ?_, ?_⟩,
      mem_insert_self _ _⟩
    · rw [card_insert_of_notMem nd,cd,Nat.sub_add_cancel (by omega : 1 ≤ d)]
    · exact hits_cons_iff.mpr ⟨⟨x,mem_inter.mpr ⟨mem_insert_self _ _,mem_insert_self _ _⟩⟩,
        hits_cons_iff.mpr ⟨⟨x,mem_inter.mpr ⟨ax,mem_insert_self _ _⟩⟩,
          hits_after_insert x hit⟩⟩
  · refine add_mark_count (notMem_erase y (U.erase x)) ?_
    rintro D ⟨du,cd,hit⟩
    obtain ⟨sub,ny⟩ := subset_erase.mp du
    obtain ⟨base,nx⟩ := subset_erase.mp sub
    refine mem_filter.mpr ⟨mem_hitFamily.mpr ⟨insert_subset yu base, ?_, ?_⟩, ?_⟩
    · rw [card_insert_of_notMem ny,cd,Nat.sub_add_cancel (by omega : 1 ≤ d)]
    · obtain ⟨⟨z,hz⟩,rest⟩ := hits_cons_iff.mp (hits_after_insert y hit)
      obtain ⟨az,dz⟩ := mem_inter.mp hz
      exact hits_cons_iff.mpr ⟨⟨y,mem_inter.mpr ⟨by simp,mem_insert_self _ _⟩⟩,
        hits_cons_iff.mpr ⟨⟨z,mem_inter.mpr ⟨(mem_erase.mp az).2,dz⟩⟩,rest⟩⟩
    · exact fun h => (mem_insert.mp h).elim ne.symm nx

/-- For a pair containing an item x private to one earlier triple, exchanging
its other item for a fresh label can only decrease the number of inputs. -/
theorem link_bound {n d : ℕ} {U A : Finset (Fin n)} {K : List (Finset (Fin n))}
    {x y : Fin n} (ax : x ∈ A) (yu : y ∈ U) (xy : x ≠ y) (fx : ∀ B ∈ K, x ∉ B)
    (lg : Legal U (A :: K)) (room : 3*K.length+6 ≤ U.card) (many : K.length+3 ≤ d) :
    v (U.card-1) (d-1) K.length + w 2 (U.card-2) (d-1) K.length ≤
      (hitFamily U d ({x,y} :: A :: K)).card := by
  obtain ⟨au,ac⟩ := lg _ List.mem_cons_self
  obtain ⟨W,sz,cover⟩ := cover_triples lg
  rw [List.length_cons] at sz
  have outside : (insert y W).card < U.card := by
    have := card_insert_le y W
    omega
  obtain ⟨z,zu,clear⟩ := exists_mem_notMem_of_card_lt_card outside
  have free (B : Finset (Fin n)) (i : B ∈ A :: K) : z ∉ B :=
    fun p => clear (mem_insert_of_mem (cover B i p))
  have za := free A List.mem_cons_self
  have fresh : z ∉ ({x,y} : Finset (Fin n)) := by
    intro h
    rcases mem_insert.mp h with eq|eq
    · exact za (eq.symm ▸ ax)
    exact clear (mem_insert.mpr (.inl (mem_singleton.mp eq)))
  have sub : ({x,y} : Finset (Fin n)) ⊆ U := insert_subset (au ax) (singleton_subset_iff.mpr yu)
  have trade := trade_label (d := d) (show y ∈ ({x,y} : Finset (Fin n)) by simp) sub fresh free
  rw [erase_insert_of_ne xy,erase_singleton,insert_comm] at trade
  exact (link ax au ac zu za fx (fun B hb => free _ (List.mem_cons_of_mem A hb))
    (fun B hb => lg _ (List.mem_cons_of_mem A hb)) (by omega) many).trans trade

end TripleBound.Edge

namespace TripleBound.Edge
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

private theorem positive {n d : ℕ} {U Q S : Finset (Fin n)}
    {H : List (Finset (Fin n))} {Y N : Tree n} (ok : Tests U d H (.node Q Y N))
    (sub : S ⊆ Q) : Tests U d (S :: H) Y := by
  rintro D ⟨ds,dc,hits⟩
  obtain ⟨yes,tail⟩ := hits_cons_iff.mp hits
  exact yes_reply ok ⟨ds,dc,tail⟩ (yes.mono (inter_subset_inter sub (Subset.refl D)))

private theorem negative {n d : ℕ} {U Q V : Finset (Fin n)}
    {H K : List (Finset (Fin n))} {Y N : Tree n} (ok : Tests U d H (.node Q Y N))
    (valid : V ⊆ U) (miss : ∀ x ∈ Q ∩ U, x ∉ V)
    (lift : ∀ D, Hits K D → Hits H D) : Tests V d K N := by
  rintro D ⟨ds,dc,hits⟩
  have no : Q ∩ D = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨xq,xd⟩ := mem_inter.mp hx
    exact miss x (mem_inter.mpr ⟨xq,valid (ds xd)⟩) (ds xd)
  simpa only [Tree.run, if_pos no] using ok D ⟨ds.trans valid,dc,lift D hits⟩

/-- A query touching a previous triple. Repeated occurrences of x are
handled by fixing x as marked. With a single occurrence, distinguish
a singleton from a query containing another live item. -/
private theorem touching {n d g h : ℕ} {U Q A : Finset (Fin n)}
    {H : List (Finset (Fin n))} {Y N : Tree n} {x : Fin n}
    (size : U.card = d+g) (lg : Legal U H) (ok : Tests U d H (.node Q Y N))
    (yes : Y.depth ≤ h-1) (no : N.depth ≤ h-1)
    (row : Row d g H.length h) (xq : x ∈ Q ∩ U) (ha : A ∈ H) (xa : x ∈ A) : False := by
  obtain ⟨_,many,room,_,_,shared,single,pair,_,_⟩ := checked row
  obtain ⟨qx,xu⟩ := mem_inter.mp xq
  have cx := card_erase_of_mem xu
  by_cases high : 2 ≤ occ H x
  · have ex := occ_split H x
    have count := of_decide_eq_true (List.all_eq_true.mp shared (rest H x).length
      (List.mem_range.mpr (by omega)))
    obtain ⟨_,T,valid,loss⟩ := mark_reply xu (by omega) (legal_mixed lg)
      (fun D hd dx => yes_reply ok hd ⟨x,mem_inter.mpr ⟨qx,dx⟩⟩)
    have lower := v_lower (d := d-1) (legal_rest lg x) (by omega) (by omega)
    rw [cx,size] at lower
    exact count.not_ge ((lower.trans (tree_count valid)).trans
      (Nat.pow_le_pow_right (by decide : 0 < 2) (loss.trans yes)))
  have fx := free_of_once ha xa (by omega)
  have perm := List.perm_cons_erase ha
  have len := perm.length_eq
  rw [List.length_cons] at len
  have L : Legal U (A :: H.erase A) := fun B hb => lg _ (perm.mem_iff.mpr hb)
  have reordered : Tests U d (A :: H.erase A) (.node Q Y N) := by
    rintro D ⟨ds,dc,hit⟩
    exact ok D ⟨ds,dc,fun B hb => hit B (perm.mem_iff.mp hb)⟩
  have l : (H.erase A).length = H.length-1 := by omega
  by_cases more : ∃ y ∈ Q ∩ U, x ≠ y
  · obtain ⟨y,hy,ne⟩ := more
    obtain ⟨qy,yu⟩ := mem_inter.mp hy
    have sub : ({x,y} : Finset (Fin n)) ⊆ Q := insert_subset qx (singleton_subset_iff.mpr qy)
    have lower := link_bound (d := d) xa yu ne fx L (by omega) (by omega)
    rw [size,l] at lower
    exact pair.not_ge ((lower.trans (tree_count (positive reordered sub))).trans
      (Nat.pow_le_pow_right (by decide : 0 < 2) yes))
  have neg : Tests (U.erase x) d (A.erase x :: H.erase A) N := by
    refine negative reordered (erase_subset _ _) ?_ ?_
    · intro y hy yv
      exact more ⟨y,hy,(mem_erase.mp yv).1.symm⟩
    · intro D hd
      obtain ⟨hit,rest⟩ := hits_cons_iff.mp hd
      exact hits_cons_iff.mpr ⟨hit.mono
        (inter_subset_inter (erase_subset _ _) (Subset.refl D)),rest⟩
  have tail := legal_erase_label (fun B hb => lg B (List.mem_of_mem_erase hb)) fx
  have cnt : (A.erase x).card = 2 := by rw [card_erase_of_mem xa,(lg A ha).2]
  have lower := w_lower (d := d) tail (erase_subset_erase x (lg A ha).1)
    (by omega) (by omega)
  rw [cnt,cx,size,l] at lower
  exact single.not_ge ((lower.trans (tree_count neg)).trans
    (Nat.pow_le_pow_right (by decide : 0 < 2) no))

/-- For a query disjoint from all the previous triples, a miss preserves
the entire list. -/
private theorem fresh_miss {n d g : ℕ} {U Q : Finset (Fin n)}
    {H : List (Finset (Fin n))} {Y N : Tree n}
    (size : U.card = d+g) (lg : Legal U H) (ok : Tests U d H (.node Q Y N))
    (free : ¬ ∃ x ∈ Q ∩ U, ∃ A ∈ H, x ∈ A)
    (room : 3*H.length+(Q ∩ U).card ≤ d+g) (many : H.length ≤ d) :
    v (d+g-(Q ∩ U).card) d H.length ≤ 2^N.depth := by
  have neg : Tests (U \ (Q ∩ U)) d H N :=
    negative ok sdiff_subset (fun _ hi h => (mem_sdiff.mp h).2 hi) (fun _ => id)
  have legal : Legal (U \ (Q ∩ U)) H := by
    intro A ha
    have dis : Disjoint A (Q ∩ U) :=
      disjoint_left.mpr fun x xa hx => free ⟨x,hx,A,ha,xa⟩
    exact ⟨subset_sdiff.mpr ⟨(lg _ ha).1,dis⟩,(lg _ ha).2⟩
  have diff : (U \ (Q ∩ U)).card = d+g-(Q ∩ U).card := by
    rw [card_sdiff_of_subset inter_subset_right,size]
  have lower := v_lower legal (by omega) many
  rw [diff] at lower
  exact lower.trans (tree_count neg)

/-- In every remaining row at least one branch of every test fails.
Only a fresh triple can require continuing to the next row. -/
theorem exclude {n d g h : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    {T : Tree n} (size : U.card = d+g) (lg : Legal U H) (ok : Tests U d H T)
    (height : T.depth ≤ h) (row : Row d g H.length h) : False := by
  induction h using Nat.strong_induction_on generalizing H T with
  | h h ih =>
    obtain ⟨minT,many,room,pos,little,_,_,_,big,three⟩ := checked row
    have gap : 0 < g := by unfold Row at row; omega
    cases T with
    | leaf D => exact leaf_block lg (by omega) (by omega) (by omega) ok
    | node Q Y N =>
      simp only [Tree.depth] at height
      have yes : Y.depth ≤ h-1 := by omega
      have no : N.depth ≤ h-1 := by omega
      have yCap := Nat.pow_le_pow_right (by decide : 0 < 2) yes
      have nCap := Nat.pow_le_pow_right (by decide : 0 < 2) no
      by_cases long : 4 ≤ (Q ∩ U).card
      · obtain ⟨A,sub,ac⟩ := exists_subset_card_eq long
        have lower := w_lower (d := d) lg (sub.trans inter_subset_right) (by omega) many
        rw [size,ac] at lower
        exact big.not_ge ((lower.trans (tree_count
          (positive ok (sub.trans inter_subset_left)))).trans yCap)
      by_cases hit : ∃ x ∈ Q ∩ U, ∃ A ∈ H, x ∈ A
      · obtain ⟨x,hx,A,ha,xa⟩ := hit
        exact touching size lg ok yes no row hx ha xa
      have less := (fresh_miss size lg ok hit (by omega) (by omega)).trans nCap
      by_cases short : (Q ∩ U).card < 3
      · exact (of_decide_eq_true (List.all_eq_true.mp little _ (List.mem_range.mpr short))).not_ge less
      have card : (Q ∩ U).card = 3 := by omega
      rw [card] at less
      have L : Legal U (Q ∩ U :: H) := by
        intro A ha
        rcases List.mem_cons.mp ha with rfl|i
        · exact ⟨inter_subset_right,card⟩
        · exact lg _ i
      have valid : Tests U d (Q ∩ U :: H) Y := positive ok inter_subset_left
      rcases three with miss | win | nextRow
      · exact miss.not_ge less
      · have lower := v_lower (d := d) L (by rw [List.length_cons]; omega)
          (by rw [List.length_cons]; omega)
        rw [size,List.length_cons] at lower
        exact win.not_ge ((lower.trans (tree_count valid)).trans yCap)
      · exact ih _ (by omega) L valid yes (by rw [List.length_cons]; exact nextRow)

end TripleBound.Edge

namespace TripleBound

open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- A small strengthening on four even values of g. Counting also the
triples completely occupied by marks will matter at nine out of 27. -/
private theorem small_stop {d g t h : ℕ} (band : 2*g+5*t ≤ 7*d+6)
    (stop : 7*d ≤ 2*g+5*t) (size : 2*(h+t)+6 ≤ 4*d+g)
    (regs : (g=12 ∧ d=4) ∨ (g=14 ∧ 5 ≤ d ∧ d ≤ 6) ∨
      (g=16 ∧ 7 ≤ d ∧ d ≤ 9) ∨ (g=18 ∧ d=9)) :
    2^h < volume t (d+g-2*t) (d-t) := by
  apply lt_of_le_of_lt (Nat.pow_le_pow_right (by decide : 0 < 2)
    (show h ≤ (4*d+g-6)/2-t by omega))
  rcases regs with ⟨rfl,rfl⟩ | ⟨rfl,lo,hi⟩ | ⟨rfl,lo,hi⟩ | ⟨rfl,rfl⟩
  · rcases show t=1 ∨ t=2 by omega with rfl | rfl <;> decide +kernel
  · rcases show d=5 ∨ d=6 by omega with rfl | rfl
    · have ht : t=2 := by omega
      subst t
      decide +kernel
    · rcases show t=3 ∨ t=4 by omega with rfl | rfl <;> decide +kernel
  · rcases show d=7 ∨ d=8 ∨ d=9 by omega with rfl | rfl | rfl
    · have ht : t=4 := by omega
      subst t
      decide +kernel
    · rcases show t=5 ∨ t=6 by omega with rfl | rfl <;> decide +kernel
    · have ht : t=7 := by omega
      subst t
      decide +kernel
  · have ht : t=6 := by omega
    subst t
    decide +kernel

/-- On the boundary, count the remaining inputs directly. If there are
too many triples to fit disjointly, fix one shared label instead. -/
theorem stop_case {n d g : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    {T : Tree n} (hc : U.card = d+g) (lg : Legal U H) (ok : Tests U d H T)
    (B : Short d g H.length 0 T.depth) (stop : 7*d ≤ 2*g+5*H.length ∨ d = H.length) :
    Smaller U T := by
  have hd := B.many
  have gap := B.gap
  have band := B.band
  by_cases room : 3*H.length ≤ U.card
  · have hi := B.bound
    have hneg : H.length ≤ g := by omega
    have hcount := (count_bound lg room hd (by omega : d+H.length ≤ U.card)).trans (tree_count ok)
    rw [show U.card - 2*H.length = g - H.length + (d - H.length) by omega] at hcount
    have narrow : Near d g H.length 0 T.depth ∨ Far d g H.length 0 T.depth := by
      rcases hi with near | far | small
      · exact .inl near
      · exact .inr far
      by_contra bad
      unfold Small at small
      unfold Near Far at bad
      have regs : (g=12 ∧ d=4) ∨ (g=14 ∧ 5 ≤ d ∧ d ≤ 6) ∨
          (g=16 ∧ 7 ≤ d ∧ d ≤ 9) ∨ (g=18 ∧ d=9) := by omega
      have count := count_excess lg room (d-H.length)
      rw [Nat.add_sub_of_le hd] at count
      have upper := count.trans (tree_count ok)
      rw [hc] at upper
      exact (small_stop (by omega) (by omega) small.1 regs).not_ge upper
    rcases narrow with near | far
    · let b := 4*d+g-2*(T.depth+H.length+2)
      unfold Near at near
      have fee : 2*(T.depth+H.length+2)+b = 4*d+g := by unfold b; omega
      by_cases large : 49 ≤ b
      · have := Long.binom_long_sharp (by omega) (by omega) hcount
        omega
      by_cases special : EdgeRow d g H.length
      · obtain ⟨h,le,row⟩ := Edge.start (h := T.depth) special (by omega)
        exact False.elim (Edge.exclude hc lg ok le row)
      have regular : ¬EdgeRow (d-H.length+H.length) (g-H.length+H.length) H.length := by
        rwa [Nat.sub_add_cancel hd,Nat.sub_add_cancel hneg]
      have count := count_excess lg room (d-H.length)
      rw [Nat.add_sub_of_le hd] at count
      have upper := count.trans (tree_count ok)
      rw [show U.card - 2*H.length = (d-H.length) + (g-H.length) by omega] at upper
      exact False.elim ((low_stop (r := d-H.length) (m := g-H.length) (t := H.length)
        (h := T.depth) (b := b) (by omega) (by omega) (by omega) (by omega)
        (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) regular).not_ge upper)
    · unfold Far at far
      have := Long.binom_long_sharp (by omega) (by omega) hcount
      omega
  obtain ⟨x,hx,hx2⟩ := crowded lg (by omega)
  have len := occ_split H x
  have erase := card_erase_of_mem hx
  obtain ⟨mx',T',ok',dep⟩ := mark_reply hx (by omega : 0 < d) (legal_mixed lg)
    (fun D h _ => ok D h)
  refine ⟨U.erase x, d-1, g, rest H x, T', ⟨by omega,mx',ok',?_⟩,Or.inr ⟨dep,by omega⟩⟩
  rw [legal_debt (legal_rest lg x)]
  exact B.crowd (by omega) stop (by omega) dep

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- Three or more live items in a test allow a positive answer with a
new requirement, restricted to any three of the tested live items. -/
theorem long_move {n d g : ℕ} {U Q : Finset (Fin n)} {H : List (Finset (Fin n))}
    {Y N : Tree n} (hc : U.card = d+g) (lg : Legal U H)
    (ok : Tests U d H (.node Q Y N)) (B : Short d g H.length 0 (.node Q Y N : Tree n).depth)
    (active : 2*g+5*H.length < 7*d) (more : H.length < d) (big : 3 ≤ (Q ∩ U).card) :
    Smaller U (.node Q Y N) := by
  obtain ⟨S,sub,sz⟩ := exists_subset_card_eq big
  have good : Legal U (S :: H) := by
    intro A ha
    rcases List.mem_cons.mp ha with rfl|e
    · exact ⟨sub.trans inter_subset_right,sz⟩
    · exact lg _ e
  have hp : Y.depth + 1 ≤ (.node Q Y N : Tree n).depth := by simp only [Tree.depth]; omega
  refine ⟨U,d,g,S :: H,Y,⟨hc,legal_mixed good,?_,?_⟩,Or.inl hp⟩
  · rintro D ⟨su,cd,hit⟩
    exact yes_reply ok ⟨su,cd,fun A i => hit A (List.mem_cons_of_mem _ i)⟩
      ((hit S List.mem_cons_self).mono
        (inter_subset_inter (sub.trans inter_subset_left) (Subset.refl D)))
  rw [legal_debt good, List.length_cons]
  exact B.triple active more hp

/-- Commit a queried item and release all the requirements it satisfies. -/
theorem mark_move {n d g : ℕ} {U Q : Finset (Fin n)} {H : List (Finset (Fin n))}
    {Y N : Tree n} {x : Fin n} (hc : U.card = d+g) (lg : Legal U H)
    (ok : Tests U d H (.node Q Y N)) (B : Short d g H.length 0 (.node Q Y N : Tree n).depth)
    (active : 2*g+5*H.length < 7*d)
    (xin : x ∈ Q ∩ U) (hit : 1 ≤ occ H x)
    (slack : 2 ≤ occ H x ∨ d+g ≤ (.node Q Y N : Tree n).depth+H.length+2 ∨ g ≤ 2) :
    Smaller U (.node Q Y N) := by
  obtain ⟨xq,xu⟩ := mem_inter.mp xin
  have he := occ_split H x
  have hd := B.many
  have hy : Y.depth + 1 ≤ (.node Q Y N : Tree n).depth := by simp only [Tree.depth]; omega
  have hyok : ∀ D, Fits U d H D → x ∈ D → Y.run D = D :=
    fun _ f i => yes_reply ok f ⟨x,mem_inter.mpr ⟨xq,i⟩⟩
  obtain ⟨mx',T',ok',dep⟩ := mark_reply xu (by omega) (legal_mixed lg) hyok
  have hcard := card_erase_of_mem xu
  refine ⟨U.erase x,d-1,g,rest H x,T',⟨by omega,mx',ok',?_⟩,Or.inl (by omega)⟩
  rw [legal_debt (legal_rest lg x)]
  exact B.mark active (by omega) (by omega) (by omega)

/-- Require a positive pair disjoint from the retained list K. This
also works when the pair takes over a previously required triple. -/
theorem double_move {n d g : ℕ} {U Q : Finset (Fin n)} {H K : List (Finset (Fin n))}
    {Y N : Tree n} {x y : Fin n} (hc : U.card = d+g)
    (ok : Tests U d H (.node Q Y N)) (B : Short d g H.length 0 (.node Q Y N : Tree n).depth)
    (active : 2*g+5*H.length < 7*d) (more : H.length < d)
    (xq : x ∈ Q ∩ U) (yq : y ∈ Q ∩ U) (xy : x ≠ y)
    (lg : Legal U K) (dx : ∀ A ∈ K, x ∉ A) (dy : ∀ A ∈ K, y ∉ A)
    (cover : ∀ A ∈ H, A ∈ K ∨ (x ∈ A ∧ y ∈ A))
    (size : K.length ≤ H.length)
    (slack : K.length+1 ≤ H.length ∨ d+g ≤ (.node Q Y N : Tree n).depth+H.length+2 ∨ g ≤ 2) :
    Smaller U (.node Q Y N) := by
  have gap := B.gap
  obtain ⟨xq,xu⟩ := mem_inter.mp xq
  obtain ⟨yq,yu⟩ := mem_inter.mp yq
  have okp : Tests U d ({x,y} :: K) Y := by
    rintro D ⟨su,cd,hits⟩
    obtain ⟨w,hw⟩ := hits _ List.mem_cons_self
    obtain ⟨wh,wd⟩ := mem_inter.mp hw
    have orxy : w = x ∨ w = y := by simpa using wh
    have wq : w ∈ Q := orxy.elim (fun e => e.symm ▸ xq) (fun e => e.symm ▸ yq)
    refine yes_reply ok ⟨su,cd,?_⟩ ⟨w,mem_inter.mpr ⟨wq,wd⟩⟩
    intro A ha
    rcases cover A ha with i|⟨xa,ya⟩
    · exact hits A (List.mem_cons_of_mem _ i)
    have wa : w ∈ A := orxy.elim (fun e => e.symm ▸ xa) (fun e => e.symm ▸ ya)
    exact ⟨w,mem_inter.mpr ⟨wa,wd⟩⟩
  obtain ⟨T',ok',dep⟩ := pair_drop xu yu xy dx dy (by omega) (by omega)
    (mixed_well (legal_mixed lg)) okp
  have hy : Y.depth + 1 ≤ (.node Q Y N : Tree n).depth := by simp only [Tree.depth]; omega
  have ec := card_erase_of_mem xu
  refine ⟨U.erase x,d-1,g,K,T',⟨by omega,mixed_avoid (legal_mixed lg) dx,ok',?_⟩,Or.inl (by omega)⟩
  rw [legal_debt lg]
  exact B.double active more size (by omega) slack
end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- All the clauses left after a miss are triples or pairs. The number
of pairs is bounded by counting occurrences of queried items. -/
theorem miss_move {n d g : ℕ} {U Q : Finset (Fin n)} {H : List (Finset (Fin n))}
    {Y N : Tree n} (hc : U.card = d+g) (lg : Legal U H)
    (ok : Tests U d H (.node Q Y N)) (B : Short d g H.length 0 (.node Q Y N : Tree n).depth)
    (active : 2*g+5*H.length < 7*d) (many : 1 < g) (size : (Q ∩ U).card ≤ 2)
    (once : ∀ x ∈ Q ∩ U, occ H x ≤ 1) (thin : ∀ A ∈ H, ((Q ∩ U) ∩ A).card ≤ 1)
    (allow : ((Q ∩ U).card ≤ 1 ∧ ∀ x ∈ Q ∩ U, occ H x = 0) ∨
      ((.node Q Y N : Tree n).depth+H.length+2 < d+g ∧ 2 < g)) :
    Smaller U (.node Q Y N) := by
  obtain ⟨mx,eq⟩ := trim_facts lg thin
  have hn : N.depth + 1 ≤ (.node Q Y N : Tree n).depth := by simp only [Tree.depth]; omega
  have bits : pairs (trim H (Q ∩ U)) ≤ (Q ∩ U).card := by
    rw [eq]
    simpa using (sum_le_sum once : ∑ x ∈ Q ∩ U, occ H x ≤ ∑ _ ∈ Q ∩ U, 1)
  have pool : pairs (trim H (Q ∩ U)) ≤ H.length := by
    apply le_trans (List.length_filter_le _ _) (le_of_eq (trim_len H (Q ∩ U)))
  have allow' : ((Q ∩ U).card ≤ 1 ∧ pairs (trim H (Q ∩ U)) = 0) ∨
      ((.node Q Y N : Tree n).depth+H.length+2 < d+g ∧ 2 < g) := by
    rcases allow with ⟨l,h⟩|hi
    · exact Or.inl ⟨l,eq.trans (sum_eq_zero h)⟩
    · exact Or.inr hi
  have b := B.miss active (fun two => safe_miss hc lg ok active once thin
    (by omega) (by omega) (by omega)) many hn size bits pool allow'
  have miss : (Q ∩ U).card ≤ g := by
    rcases allow' with ⟨l,_⟩|hi <;> omega
  refine ⟨U \ (Q ∩ U), d, g-(Q ∩ U).card, trim H (Q ∩ U), N,
    ⟨?_,mx,no_reply ok,?_⟩,Or.inl hn⟩
  · rw [card_sdiff_of_subset inter_subset_right]
    omega
  rw [trim_len]
  exact b

/-- Exhaust the tests. A long pool yields a new positive triple.
For a short pool, first exploit repeated incidences, then choose
between confirming a mark, restricting to a pair, and a miss. -/
theorem active_case {n d g : ℕ} {U Q : Finset (Fin n)} {H : List (Finset (Fin n))}
    {Y N : Tree n} (hc : U.card = d+g) (lg : Legal U H)
    (ok : Tests U d H (.node Q Y N)) (B : Short d g H.length 0 (.node Q Y N : Tree n).depth)
    (active : 2*g+5*H.length < 7*d) (more : H.length < d) (many : 1 < g) :
    Smaller U (.node Q Y N) := by
  by_cases big : 3 ≤ (Q ∩ U).card
  · exact long_move hc lg ok B active more big
  have small : (Q ∩ U).card ≤ 2 := by omega
  by_cases share : ∃ x ∈ Q ∩ U, 2 ≤ occ H x
  · obtain ⟨x,xq,hx⟩ := share
    exact mark_move hc lg ok B active xq (by omega) (.inl hx)
  have once : ∀ x ∈ Q ∩ U, occ H x ≤ 1 := by
    intro x xq
    by_contra! hi
    exact share ⟨x,xq,hi⟩
  by_cases twice : ∃ A ∈ H, 1 < ((Q ∩ U) ∩ A).card
  · obtain ⟨A,ha,hcA⟩ := twice
    obtain ⟨x,hx,y,hy,xy⟩ := one_lt_card.mp hcA
    obtain ⟨xq,xa⟩ := mem_inter.mp hx
    obtain ⟨yq,ya⟩ := mem_inter.mp hy
    have L : Legal U (H.erase A) := fun S i => lg S (List.mem_of_mem_erase i)
    have len := (List.perm_cons_erase ha).length_eq
    rw [List.length_cons] at len
    apply double_move hc ok B active more xq yq xy L
      (free_of_once ha xa (once x xq)) (free_of_once ha ya (once y yq)) _ (by omega) (.inl len.ge)
    intro S hs
    rcases List.mem_cons.mp ((List.perm_cons_erase ha).mem_iff.mp hs) with rfl|i
    · exact .inr ⟨xa,ya⟩
    · exact .inl i
  have thin : ∀ A ∈ H, ((Q ∩ U) ∩ A).card ≤ 1 := by
    intro A ha
    by_contra! hi
    exact twice ⟨A,ha,hi⟩
  by_cases spare : d+g ≤ (.node Q Y N : Tree n).depth+H.length+2 ∨ g ≤ 2
  · by_cases touches : ∃ x ∈ Q ∩ U, 1 ≤ occ H x
    · obtain ⟨x,xq,hx⟩ := touches
      exact mark_move hc lg ok B active xq hx (.inr spare)
    have unused : ∀ x ∈ Q ∩ U, occ H x = 0 := by
      intro x xq
      by_contra ne
      exact touches ⟨x,xq,Nat.pos_of_ne_zero ne⟩
    have fresh (x : Fin n) (hx : x ∈ Q ∩ U) : ∀ A ∈ H, x ∉ A := by
      intro A ha xa
      exact Nat.not_le_of_lt (show occ H x < 1 by rw [unused x hx]; decide) (occ_contrib ha xa)
    by_cases two : 1 < (Q ∩ U).card
    · obtain ⟨x,xq,y,yq,xy⟩ := one_lt_card.mp two
      exact double_move hc ok B active more xq yq xy lg (fresh x xq) (fresh y yq)
        (fun _ i => .inl i) le_rfl (.inr spare)
    exact miss_move hc lg ok B active many small once thin (.inl ⟨le_of_not_gt two,unused⟩)
  exact miss_move hc lg ok B active many small once thin (.inr (by omega))

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff

theorem descend {n d g : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    {T : Tree n} (bad : Flaw U d g H T) : Smaller U T := by
  by_cases hp : ∃ S ∈ H, S.card = 2
  · obtain ⟨S,hs,sz⟩ := hp
    exact pair_case bad hs sz
  obtain ⟨hc,mx,ok,B⟩ := bad
  obtain ⟨lg,debt⟩ := mixed_no_pairs mx hp
  rw [debt] at B
  by_cases stop : 7*d ≤ 2*g+5*H.length ∨ d = H.length
  · exact stop_case hc lg ok B stop
  have hd := B.many
  have hg := B.gap
  have many : 1 < g := by
    by_contra! h
    have := one_zero lg (by omega) ok
    have := B.scan
    omega
  have more : H.length < d := by omega
  cases T with
  | leaf A => exact False.elim (leaf_block lg hd (by omega) (by omega) ok)
  | node Q Y N => exact active_case hc lg ok B (by omega) more many

/-- Each move strictly decreases height or, at the same height, strictly
decreases the live population. This rules out a short strategy. -/
theorem no_flaw {n d g : ℕ} {U : Finset (Fin n)} {H : List (Finset (Fin n))}
    {T : Tree n} (bad : Flaw U d g H T) : False := by
  obtain ⟨A,d',g',K,T',bad',lt⟩ := descend bad
  exact no_flaw bad'
termination_by (T.depth, U.card)
decreasing_by
  rcases lt with h|⟨h,c⟩
  · exact Prod.Lex.left _ _ h
  rcases lt_or_eq_of_le h with h'|e
  · exact Prod.Lex.left _ _ h'
  rw [e]
  exact Prod.Lex.right _ c

/-- Apply the invariant at the empty list. If fewer than k tests would
always fall in the forbidden region, then every correct tree needs k. -/
theorem minimax_lower {d n k : ℕ} (live : d < n)
    (low : ∀ h, h < k → Short d (n-d) 0 0 h) : k ≤ M d n := by
  let costs := {u : ℕ | ∃ T : Tree n, Correct d T ∧ T.depth ≤ u}
  have scan : n-1 ∈ costs := scan_upper (by omega)
  obtain ⟨T,ok,le⟩ := Nat.sInf_mem (show costs.Nonempty from ⟨n-1,scan⟩)
  by_contra! fail
  have valid : Tests Finset.univ d [] T := fun D h => ok D h.2.1
  apply no_flaw (g := n-d) (T := T) (H := []) (d := d) (U := Finset.univ)
  refine ⟨?_,?_,valid,?_⟩
  · rw [Finset.card_univ, Fintype.card_fin]
    omega
  · intro S hs
    cases hs
  simp only [pairs, List.filter_nil, List.length_nil]
  exact low _ (lt_of_le_of_lt le fail)

/-- At most q tests can be saved over the individual scan, including in
parts of the range where the scan itself need not be optimal. -/
theorem savings_bound {d n q : ℕ} (live : d < n) (band : 2*n ≤ 9*d+6)
    (region : (9*n ≤ 25*d + 16*q ∧ 9*n ≤ 25*d + 14*q + 2 ∧
      (3*n + 3 ≤ 9*d + 4*q ∨ n ≤ d+14)) ∨ 5*n + 25 ≤ 14*d + 8*q) :
    n-1 ≤ M d n + q := by
  apply Nat.sub_le_iff_le_add.mp
  apply minimax_lower live
  intro h low
  constructor
  · omega
  · omega
  · omega
  · omega
  rcases region with near | far
  · left; unfold Near; omega
  · right; left; unfold Far; omega

/-- In the original range through nine marked labels, pooling can save
at most one test. In particular, 24 tests cannot suffice at (9,27). -/
theorem through_nine {d n : ℕ} (live : d < n) (small : d ≤ 9) (ratio : n ≤ 3*d) :
    n-2 ≤ M d n := by
  apply minimax_lower live
  intro h low
  constructor
  · omega
  · omega
  · omega
  · omega
  by_cases top : 8 ≤ d ∧ n = 3*d
  · right; right; unfold Small; omega
  left
  unfold Near
  omega

theorem nine_in_twenty_seven : 25 ≤ M 9 27 :=
  through_nine (d := 9) (n := 27) (by decide) (by decide) (by decide)

end TripleBound

namespace TripleBound
open Bio.group_testing_hu_hwang_wang_cutoff
open Finset

/-- A worst-case upper bound obtained with queries of size at most three. -/
theorem triple_upper {d n : ℕ} (live : d < n) :
    M d n ≤ min (n-1) (2*d+(n-2)/3) := by
  obtain ⟨T,ok,_,le⟩ := triple_strategy live
  exact Nat.sInf_le (show min (n-1) (2*d+(n-2)/3) ∈
    {k | ∃ t : Tree n, Correct d t ∧ t.depth ≤ k} from ⟨T,ok,le⟩)

/-- Beyond three times the known count, a scan can always be improved. -/
theorem beyond {d n : ℕ} (pos : 0 < d) (large : 3*d < n) : M d n < n-1 := by
  have := triple_upper (show d < n by omega)
  omega

/-- Both sufficient conditions include equality. -/
theorem exact_scan {d n : ℕ} (live : d < n) (ratio : 9*n ≤ 25*d ∨ 5*n + 25 ≤ 14*d) :
    M d n = n - 1 := by
  let costs := {k : ℕ | ∃ T : Tree n, Correct d T ∧ T.depth ≤ k}
  have scan : n-1 ∈ costs := scan_upper (by omega)
  have lower := savings_bound (q := 0) live (by omega) (by omega)
  exact le_antisymm (Nat.sInf_le scan) (by simpa using lower)

/-- Forgetting whether the count is d−1 or d passes every lower bound
for d marks among n+1 labels to these n labels. -/
theorem adjacent_lower {d n : ℕ} {T : Tree n} (ok : Adjacent d T) :
    M d (n+1) ≤ T.depth := by
  obtain ⟨R,run,height,_⟩ := Shift.one_more ok
  exact Nat.sInf_le (show T.depth ∈ {k | ∃ t : Bio.group_testing_hu_hwang_wang_cutoff.Tree (n+1), Correct d t ∧ t.depth ≤ k}
    from ⟨R,run,height.le⟩)

/-- In this range even a single unit of uncertainty forces a full scan
in the worst case. A scan attains the bound with no count promise at all. -/
theorem uncertainty {d n : ℕ} (live : d ≤ n)
    (ratio : 9*(n+1) ≤ 25*d ∨ 5*(n+1) + 25 ≤ 14*d) :
    (∃ T : Tree n, (∀ D, T.run D = D) ∧ Capped 1 T ∧ T.depth = n) ∧
    (∀ T : Tree n, Adjacent d T → n ≤ T.depth) := by
  have low (T : Tree n) (ok : Adjacent d T) : n ≤ T.depth := by
    have bound := adjacent_lower ok
    rwa [exact_scan (by omega : d < n+1) ratio,Nat.add_sub_cancel] at bound
  obtain ⟨T,cap,ht,run⟩ := full_scan (univ : Finset (Fin n))
  rw [card_univ,Fintype.card_fin] at ht
  have any (D) := run D (subset_univ D)
  have valid : Adjacent d T := ⟨fun D _ => any D,fun D _ => any D⟩
  exact ⟨⟨T,any,cap,le_antisymm ht (low T valid)⟩,low⟩

/-- At 3d+4 the unrestricted lower bound meets the path construction
through five marks. Four uses the equality case in the savings bound. -/
theorem base_four {d : ℕ} (pos : 0 < d) (small : d ≤ 5) :
    M d (3*d+4) = 3*d := by
  have upper := triple_upper (show d < 3*d+4 by omega)
  have lower : 3*d ≤ M d (3*d+4) := by
    by_cases short : d ≤ 4
    · have := savings_bound (q := 3) (by omega : d < 3*d+4) (by omega) (by omega)
      omega
    apply minimax_lower (by omega)
    intro h low
    refine ⟨by omega,by omega,by omega,by omega,Or.inr (Or.inr ?_)⟩
    unfold Small
    omega
  omega

/-- The all-negative path propagates one unrestricted lower bound to
an infinite family of tight cap-three bounds. -/
theorem triple_optimum {d n j : ℕ} (pos : 0 < d) (small : d ≤ 5)
    (size : n = 3*d+4+3*j) :
    (∃ T : Tree n, Correct d T ∧ Capped 3 T ∧ T.depth = 3*d+j) ∧
    (∀ T : Tree n, Correct d T → Capped 3 T → 3*d+j ≤ T.depth) := by
  have low (T : Tree n) (ok : Correct d T) (cap : Capped 3 T) : 3*d+j ≤ T.depth := by
    have lower := capped_lower pos (by omega : d < 3*d+4) (i := j) (by omega) ok cap
    rwa [base_four pos small] at lower
  obtain ⟨T,ok,cap,upper⟩ := triple_strategy (by omega : d < n)
  exact ⟨⟨T,ok,cap,le_antisymm (by omega) (low T ok cap)⟩,low⟩

/-- On multiples of three at least 3d+3, with 1 ≤ d ≤ 5, allowing all
counts up to d costs exactly the same under a cap of three as allowing
only d−1 or d. The common optimum is 2d + n/3 − 1. -/
theorem triple_optimum_at_most {d n j : ℕ} (pos : 0 < d) (small : d ≤ 5)
    (size : n = 3*d+3+3*j) :
    (∃ T : Tree n, AtMost d T ∧ Capped 3 T ∧ T.depth = 3*d+j) ∧
    (∀ T : Tree n, Adjacent d T → Capped 3 T → 3*d+j ≤ T.depth) := by
  have low (T : Tree n) (ok : Adjacent d T) (cap : Capped 3 T) : 3*d+j ≤ T.depth := by
    obtain ⟨R,valid,height,limited⟩ := Shift.one_more ok
    have lower := (triple_optimum pos small (by omega : n+1 = 3*d+4+3*j)).2 R valid (limited 3 cap)
    rwa [height] at lower
  obtain ⟨T,ok,cap,upper⟩ := triple_at_most (by omega : d ≤ n)
  exact ⟨⟨T,ok,cap,le_antisymm (by omega) (low T ok.adjacent cap)⟩,low⟩

/-- Two different count promises on a batch of 96 items. All costs
are worst-case. A pool cap applies to every test, including singletons. -/
theorem batch_96 :
    M 35 96 = 95 ∧
    (∀ T : Tree 96, Adjacent 35 T → 96 ≤ T.depth) ∧
    (∃ T : Tree 96, AtMost 4 T ∧ Capped 2 T ∧ T.depth = 53) ∧
    (∀ T : Tree 96, Adjacent 4 T → Capped 2 T → 53 ≤ T.depth) ∧
    (∃ T : Tree 96, AtMost 4 T ∧ Capped 3 T ∧ T.depth = 39) ∧
    (∀ T : Tree 96, Adjacent 4 T → Capped 3 T → 39 ≤ T.depth) :=
  ⟨exact_scan (by decide) (by decide),
    (uncertainty (d := 35) (n := 96) (by decide) (by decide)).2,
    (pair_at_most (d := 4) (n := 96) (by decide) (by decide)).1,
    (pair_at_most (d := 4) (n := 96) (by decide) (by decide)).2,
    triple_optimum_at_most (d := 4) (n := 96) (j := 27) (by decide) (by decide) (by decide)⟩

end TripleBound

theorem Bio.group_testing_hu_hwang_wang_cutoff.proof :
    type_of% @Bio.group_testing_hu_hwang_wang_cutoff.statement := by
  refine ⟨25/9, by norm_num, ?_⟩
  intro d n _ live ratio
  apply TripleBound.exact_scan live
  have hh : (9:ℚ)*n ≤ 25*d := by linarith
  exact Or.inl (by exact_mod_cast hh)
