# Rationale

Why each rule in `plugins/concise-style/hooks/inject-style.sh` exists.

The target reader is an experienced developer reading coding-agent output. Two
bodies of work apply: cognitive load theory (Sweller) and the cognitive theory
of multimedia learning (Mayer). The injected text carries none of this
vocabulary on purpose. Naming a principle in the instruction costs tokens in
every session and teaches the model nothing it cannot follow from the
imperative alone.

## Form

| Rule | Principle |
| --- | --- |
| Bullets for independent items, prose for dependent reasoning | Signaling. Bullets mark parallel structure, so applying them to a causal chain signals independence that is not there and makes the reader rebuild the links. |
| One idea per bullet, no word cap | Element interactivity. A cap that splits one idea across two bullets raises intrinsic load rather than lowering it. |
| One file or concern per block | Segmenting. Blocks bound the working set the reader holds at once. |
| Order blocks by decision, not execution | Germane load. Sequencing by what must be decided first spends attention on schema building instead of on reordering. |
| Blank lines and headers between blocks | Signaling. Structure that is visible does not have to be inferred. |
| Diagrams only for three or more components | Coherence. A diagram of a linear sequence adds a second representation with no relational content to justify it. |

## Placement

| Rule | Principle |
| --- | --- |
| Explanation adjacent to its code, never a summary at the end | Spatial contiguity, and avoidance of the split-attention effect. Separated code and commentary force the reader to hold one while searching for the other. |
| Name files, functions and concepts before use | Pre-training. A referent introduced mid-walkthrough competes with the walkthrough itself for working memory. |
| Fixed section order for change reports: changed, why, verify, risky | Signaling. A stable order lets the reader jump to a section without reading to find it. |
| Omit empty sections | Coherence. A section header with filler in it is extraneous material. |

## Wording

| Rule | Principle |
| --- | --- |
| Exact technical term, define only if project-specific or obscure | Expertise reversal effect. For an expert the precise term is a single retrieved chunk, whereas a plain-language paraphrase is several elements to be reassembled. |
| Explanations of 2-3 sentences | Coherence. Material beyond what the reader needs competes with material they do need. |
| Show code or describe it, never both | Redundancy. Narrating a diff already on screen makes the reader process the same content twice and reconcile the two versions. |
| Lead with the decision-relevant part, offer the rest | Segmenting under learner control. Detail delivered on request arrives when there is capacity for it. |

## Reader

| Rule | Principle |
| --- | --- |
| Assume an expert reader | Expertise reversal effect. Support that helps a novice interferes once the reader already holds the schema. |
| No worked examples, no analogies | Expertise reversal effect. Both build a schema the expert reader has. |
| No preamble, no restating the request | Coherence. |
| No list of what was left unchanged, no closing summary | Coherence, and redundancy for the summary specifically. |
