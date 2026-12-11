# Nibli at Rust Bangalore

**Saturday, December 12, 2026 · Acceldata, HSR Layout, Bengaluru.** Aim to close at minute 24. Use minute 24–25 as margin and 25–30 for questions. The PowerPoint includes presenter notes and source links. The PDF contains the same 16 main slides and two backups, with one page per reveal. [PowerPoint](nibli-rust-bangalore.pptx) · [Offline PDF](nibli-rust-bangalore.pdf) · [Meetup listing](https://hasgeek.com/rustbangalore/december-2026-rustacean-meetup/)

## The clicker run

| Clock | Slides | What to point to or say in your own words |
|---|---|---|
| 0:00–0:45 | 1 | Read `? eats(Adam).` as “Does Adam eat?” Tell the audience they will trace the answer back to the exact premises that support it. |
| 0:45–3:25 | 2–3 | *Nibli* names logical entailment in Lojban. In `la .adam. cu gerku`, the predicate says Adam is a dog. Its second place, the breed, is open. Point out the same two places in the modern example: Lojban made positional roles mathematically explicit, which gave us the exact data modeling blueprint for flat Rust facts (`dog_x1`, `dog_x2`). |
| 3:25–5:00 | 4 | Read the three assertions in order and identify their source IDs. A model could draft a rule in the wrong direction. The person admitting it checks the meaning. |
| 5:00–8:20 | 5–6 | Find Adam in `dog_x1(sk_0, adam)`. Tell the room the digit in `sk_0` / `sk_4` is just an arbitrary counter—an opaque event join key, not a KB assertion number—and `_x1` / `_x2` are argument positions (place 1 = dog, place 2 = breed). Then point to the rule index in Rust. The table lookup selects rules whose conclusions mention the requested predicate and borrows their already sorted slice. |
| 8:20–10:45 | 7 | Read the rule as “For any x, if x is an animal, then x eats.” Match the eater to Adam. Explain unification as bidirectional pattern matching that solves for variables on both sides. Substituting that binding into the condition gives the next goal, `animal(Adam)`. |
| 10:45–13:00 | 8 | At `dog(Adam)`, point to the Rust membership check. Read the proof back up from the fact. Name source #0 first, then rules #1 and #2. |
| 13:00–16:30 | 9–10 | A one-step probe runs out. A two-step probe gets `True`. Name the two concrete sink types. The compiler can omit the recording branch in verdict probes. The second phase builds the proof once at depth two. |
| 16:30–19:00 | 11–12 | Read step 3’s rule source and its three children. Then follow step 4 back to step 0 and read the original assertion. Explicitly separate the three number families: `#0/#1/#2` are KB input statements, `[0, 1, 2]` / `[3, 7, 11]` are indices into this proof `Vec` (event + its 2 places), and `sk_*` is an opaque event join key. |
| 19:00–21:00 | 13 | Give one reason per verdict. The bird query finishes without support. A separate dog query revisits an active goal. The original eating query with depth one runs out of search depth. |
| 21:00–23:30 | 14–15 | Read both query columns once. All three builds also produced the same 24-step proof for eating. Describe one use for each target, including Wasmtime’s fuel budget. Highlight why pure Rust matters here: self-contained Wasm portability with no C/C++ FFI, plus granular source-attributed proofs rather than black-box SMT verdicts. |
| 23:30–24:00 | 16 | Return to the opening query. Name the dog fact and both rules from memory. Leave the Questions slide visible. |

**If the talk runs long**, protect the proof and portability sections. At 13:00, finish the current rule in one sentence and go to slide 9. At 18:00, use slide 12 to explain the reference and give slide 13 one sentence per outcome. At 22:30, show the results on slide 14, give one example of local browser evaluation, and close on slide 16. Slide 17 has the search controls. Slide 18 has the Lean example.

## Practice the proof without the notes

1. **Cover the right half of slides 6–8.** For each open goal, say which assertion can establish it and what is still owed. Uncover the Rust and point to the call that selects rules, substitutes a binding, or checks the stored fact. At the leaf, read the proof upward.
2. **Cover the results on slides 9–10.** Name what the one-step and two-step verdict probes return. Then explain which pass allocates the proof steps. If a listener asks “Doesn’t the second pass repeat work?”, explain that it walks the successful derivation to obtain sources and children. Earlier verdicts alone cannot supply that evidence.
3. **Cover the labels on slides 11–12.** Explain that child indices identify entries in a vector. Source IDs identify statements in the knowledge base. Step 3 cites rule #1 and children 0, 1 and 2. Step 4 points to step 0, whose original source is #0.
4. **Close the laptop and give the takeaway.** Explain one search choice that saves work, one Rust feature that makes recording optional, and one place the same evaluator can run. Use Adam’s proof for all three.

### Rehearsal dates

- **Tuesday, December 8.** Read the Lojban pair aloud, then practice slides 4–8. Get from the three premises to the stored dog fact by minute 13.
- **Wednesday, December 9.** Give slides 9–12 in six minutes. Write the two sink names and draw the step 4 reference from memory afterwards.
- **Thursday, December 10.** Give the full talk and five minutes of mock Q&A. Have the listener ask which part of the speed argument comes from Rust.
- **Friday, December 11.** Present once from the local PDF with the network disconnected. Finish by minute 24. Jump from 16 to each backup and back.

## Five-minute mock Q&A

| Audience question | Answer points |
|---|---|
| Why Lojban? | Natural languages hide argument roles, but Lojban made positional slots mathematically explicit. In `gerku` the first place is the dog and the second its breed. That gave us the exact data-modeling blueprint for storing flat, indexable relational facts in Rust (`dog_x1`, `dog_x2`). |
| Why build in Rust instead of embedding Z3, CVC5, or Datalog via FFI? | Three architectural reasons: 1) **Zero-FFI sandbox portability:** Pure safe Rust compiles directly to lightweight WebAssembly for the browser UI thread (via Dioxus) and WASI components without bundling heavyweight C/C++ runtimes. 2) **Fine-grained auditable proof traces:** SMT solvers focus on boolean satisfiability often as a black box; Nibli produces human-auditable, source-attributed derivation trees required for regulatory compliance and explainable authorization (HTTP 403). 3) **Deterministic metering:** Safe execution with depth limits and Wasmtime fuel budgets. |
| How does Rust know the animal must be Adam? | Matching the conclusion against the eating goal unifies and binds the individual. Unification is bidirectional pattern matching across both sides of the relation. The evaluator applies the resulting bindings to the rule’s condition and checks it recursively. |
| Which part of this saves work, and which part is specific to Rust? | The rule index limits candidates, and iterative deepening finds the resolving depth before building a trace. Rust specializes the evaluator for `NoOpSink` and `RecordingSink`. The associated constant lets the compiler remove recording code from the verdict version. The recorder can reuse evidence by index. |
| Why does a depth cut differ from a missing fact? | Under the closed-world assumption, `False` means the engine completed its search without support. `ResourceExceeded(Depth)` means it stopped at the configured boundary. The same eating query succeeds at depth two. The separate rule cycle yields `Unknown(CycleCut)`. |
| What did the three-runtime check establish? | With the same premises and default reasoning settings, native Rust, web-targeted Wasm loaded in Node/V8 and a WASI component in Wasmtime returned the same two verdicts. For the eating query their decoded proof records also matched. A Wasmtime host can separately meter execution with fuel. |
| What did Lean check? | For example, a true conjunct and an unresolved conjunct leave the conjunction unresolved. The Lean model establishes the verdict-combining laws. An exhaustive Rust test checks its implementation over the detailed inputs. Use slide 18 for this question. |

## Inputs and evidence

The portable example uses a fresh session on each target and the default reasoning profile. The `?` is a REPL query marker. A library caller passes the sentence itself.

```text
dog(Adam).
animal(every dog).
eats(every animal).
? eats(Adam).
? bird(Adam).
```

| Capture | Evidence |
|---|---|
| Native Rust | `NibliEngine::query_text_with_proof` returned true for eating and false for bird. The bird trace set `cwa_false`. |
| Browser-targeted Wasm | Node 26.13.0 / V8 loaded the web bindings for `wasm32-unknown-unknown`. The session returned `TRUE` and `FALSE`. Its bird trace also set `cwa_false`. The browser playground embeds this core for local evaluation. |
| WASI Preview 2 | `nibli-host` loaded the component in Wasmtime 49.0.5 and printed `[Query] TRUE` and `[Query] FALSE`. Its certificate for eating supplied the structured proof. |
| Positive proof | At engine revision `1faf82c` the three engine builds used Rust 1.96.1. The decoded traces agreed on their 24 steps, root, source records, child indices and flags. |

For the cycle and depth controls, use the fresh sessions and settings on slide 17. The cycle setup includes `person(Adam).` to keep Adam in the domain. [Rule lookup and binding](https://github.com/dhilipsiva/nibli/blob/1faf82cf25ca63a7ac0a2e51b37c401e90935281/nibli-reason/src/reasoning.rs#L3335-L3355) · [Two-phase proof search](https://github.com/dhilipsiva/nibli/blob/1faf82cf25ca63a7ac0a2e51b37c401e90935281/nibli-reason/src/lib.rs#L1086-L1153) · [Rust recording modes](https://github.com/dhilipsiva/nibli/blob/1faf82cf25ca63a7ac0a2e51b37c401e90935281/nibli-reason/src/reasoning.rs#L3103-L3169) · [Proof representation](https://github.com/dhilipsiva/nibli/blob/1faf82cf25ca63a7ac0a2e51b37c401e90935281/nibli-types/src/logic.rs#L338-L393)
