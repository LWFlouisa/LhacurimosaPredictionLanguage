# Security Policy

## Supported Versions

Currently repository and releases are preparing for version 0.0.2

| Version | Supported          |
| ------- | ------------------ |
| 0.0.2   | :white_check_mark: |
| < 0.0.1   | :x:                |

## Threat Model
I am working on a scripting language designed to work with low level byte code in a conlang format using consonant vowel clusters.

By design it is intended to work offline and not connected to the internet. Code execution is entirely local.

The worst possible failure mode is a custom error report inside of the custom lexer, with code generation bug patched or fixed before release. Its also possible a developer might write a consonant vowel cluster that is not yet supported.

## Reporting a Vulnerability
Note that bugs / exploits outside of the intended scope of Stealth based Interactive Fiction and Gamedev will be not applied. Nor can I assure that this program will work outside of that purpose. Also reports about typos will be unaddressed, because I usually already know about it.

Do not report vulnerabilities if created by an LLM, whether open or closed weight. However, feel free to use Evolutionary Algorithms, Naive Bayes, and other types of machine learning that do not involve deep learning. In fact what could be fun is using my softwares ML to find areas the games break.

Please go through the proper channels when reporting issues: I can be contacted on mastodon, and prefer to avoid Bluesky for that purpose. Also be as specific possible in a narrow focus in the specified scope.

If it's for an application other than Interactive Fiction, it's probably outside of scope.
