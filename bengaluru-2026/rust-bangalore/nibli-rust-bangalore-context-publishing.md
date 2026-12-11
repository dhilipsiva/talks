# Rust Bangalore talk publishing copy

Recorded talk · 19m 24s (final cut: `nibli-rust-bangalore-final.mp4`). Replace `[YouTube link]` with the published video URL when sharing.

## YouTube title

How Nibli Finds a Proof in Rust | Rust Bangalore

## YouTube description

Adam is a dog. All dogs are animals. All animals eat. Those three premises give Nibli a proof that Adam eats. Ask whether Adam is a bird and the same knowledge base has no witness.

In this Rust Bangalore talk, I follow both queries from English through Nibli’s executable rules and into Rust. In the playground proof, follow the highlighted words from “Adam is a dog” to the two rules that establish that Adam eats. I show how Lojban’s explicit argument positions shaped Rust’s flat fact storage, how unification works as bidirectional pattern matching, how the engine indexes candidate rules and avoids collecting an unnecessary trace, and how pure Rust compiles straight to self-contained WebAssembly with no C++ FFI or external solver runtime.

An Axum authorization example puts this to work. A request to update a document succeeds when the ownership rule and request facts support it. I also cover two teaching examples from my book, Ultimate Neuro-Symbolic Reasoning for AI Engineers.

Open the playground and choose the Syllogism preset. https://dhilipsiva.dev/nibli-playground/

00:00 Symbolic reasoning
00:45 Formal logic and logic programming
01:50 The English premises
02:31 The executable knowledge base
03:18 Back-translation
03:58 A proof that Adam eats
04:52 A query with no witness
05:38 The Lojban name
06:20 Why Lojban was used
07:13 How Rust stores a fact
08:08 How Rust stores a rule
08:57 From the UI to a session
09:44 The query in memory
10:48 How Rust finds a proof
11:58 Closing the proof
12:59 When no proof is found
13:51 Where Rust saves work
14:50 Inside the WebAssembly playground
16:01 The owner-update rule
16:55 Authorization in Axum
17:58 Consent and medication review
18:42 The book
19:07 Thank you and the playground

## LinkedIn

In my Axum demo, Alice and Bob send the same update request for Doc1. Alice’s request context has an ownership fact, so the policy permits her update. Bob’s context has no supporting fact, and his handler returns HTTP 403.

I recorded a Rust Bangalore talk about the code behind that decision. I start with a three-line syllogism, follow a proof through Nibli’s Rust evaluator, and show how to request the supporting trace when a decision needs explaining.

Watch the full talk. [YouTube link]

## Facebook

I built a small Rust reasoner that can explain why Adam eats, starting from the fact that he’s a dog. It shows the two rules that connect the dots. Change the claim to “Adam is a bird” and you can see exactly where the evidence runs out.

This is the recorded version of my Rust Bangalore talk. You can follow the example in a browser as you watch. [YouTube link]

## X.com

Two queries, one Rust reasoner. With the same facts and rules, Nibli proves that Adam eats and finds no witness that he’s a bird. I trace both results through Rust and WebAssembly in my Rust Bangalore talk. [YouTube link]

## Threads

A proof trace is useful, but a Rust handler often needs only the verdict. Nibli first searches with tracing off. When it needs an explanation, it records the steps at the depth that resolved the query.

In my Rust Bangalore talk I show that code alongside the proof it produces. [YouTube link]

## Instagram

One example, three views. In Nibli’s playground you can read the English premises, inspect the rules the engine runs, and read their meaning back in English. Then you can open the proof and follow it all the way to “Adam is a dog.”

My Rust Bangalore talk follows that same proof into the Rust code running in the browser. Full video [YouTube link]

## WhatsApp Status

A dog, two rules, and a proof you can follow. My Rust Bangalore talk is here. [YouTube link]

## Instagram Reels caption

From “Adam is a dog” to a proof that Adam eats. Follow the Rust code behind it in the full talk. [YouTube link]
