# Paper Revision Rules

Follow every rule below when revising the paper. After revising, check the paper against each rule and report any you could not satisfy.

## Structure
1. Put body text directly under every heading. Never follow a heading immediately with `\textbf{}` or `\paragraph{}`.
2. Remove back-and-forth cross-references between sections.

## Introduction and Method
3. Keep experimental results out of the introduction.
4. Keep experimental parameter values out of the method section; move them to the experiments.
5. Remove any symbol that is defined but never used.

## Figures and Tables
6. Reference all figures and tables with `\cref`.
7. Use consistent units across tables.
8. Cite and discuss every figure and table that appears in the main text.
9. Keep captions short: state what the figure or table shows and define its symbols. Do not analyze results in captions.

## Experiments
10. Write each experiment subsection in this order, and never just list numbers:
    1. State what the table or figure evaluates.
    2. Analyze the key results and explain why they occur.
    3. Close with the takeaway.
