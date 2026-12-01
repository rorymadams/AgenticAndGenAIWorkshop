%[text] # Agentic AI Workflows with MATLAB: Make It Fast
%[text] In this exercise, we will ask an agent to find performance bottlenecks, optimize MATLAB code, and measure the improvement while checking that the outputs are preserved.
%[text:tableOfContents]{"heading":"Workshop Contents"}
%%
%[text] ## Problem Statement
%[text] `slowAnalysis.m` computes statistics over 50-sample trailing windows and flags anomalies in a signal. It works correctly, but runs slowly. Our goal is equivalent outputs and a measured speedup of at least 5× on a 200,000-sample signal.
%%
%[text] ## Prerequisites
%[text] MATLAB R2023a or later, a working MATLAB MCP Server, the MATLAB Agentic Toolkit, and your preferred agent. No additional toolboxes are required.
%%
%[text] ## Setup
%[text] Run this section, then open your agent in the displayed working folder. Keep these instructions open in MATLAB.
InstructionsFile = matlab.desktop.editor.getActiveFilename;
scriptDir = fileparts(InstructionsFile);
workingDirectory = fullfile(scriptDir, 'WorkingFolder_Ex2');
cd(workingDirectory)
disp(workingDirectory)
% Open new terminal and launch Codex
terminal.closeAll
myTerminal = terminal(Place="matlab",StartupCommand="codex");
%[text] The folder contains the working `slowAnalysis.m` and an untouched copy in `baseline/` for timing and output comparisons.
%%
%[text] ## Exercise
%[text] ### Step 1: Measure and Profile
%[text] Start by measuring the original function and identifying where it spends its time.
%[text] **Prompt:**
%[text] ```
%[text] Use rng(0) and x = randn(200000,1) to create a reproducible signal.
%[text] Measure slowAnalysis(x) with timeit, then profile a run to identify
%[text] the main bottlenecks. Report the runtime and profiler findings.
%[text] Leave all files unchanged.
%[text] ```
myTerminal.run("Use rng(0) and x = randn(200000,1) to create a reproducible signal. " + ... %[text:anchor:TMP_4850]
    "Measure slowAnalysis(x) with timeit, then profile a run to identify " + ... %[text:anchor:TMP_4850]
    "the main bottlenecks. Report the runtime and profiler findings. " + ... %[text:anchor:TMP_4850]
    "Leave all files unchanged."); %[text:anchor:TMP_4850]
pause(1) %[text:anchor:TMP_4850]
myTerminal.run(""); %[text:anchor:TMP_4850]
%%
%[text] ### Step 2: Optimize the Function
%[text] Use the profiler findings to guide the changes.
%[text] **Prompt:**
%[text] ```
%[text] Use the profiling results to optimize the working slowAnalysis.m
%[text] without changing its outputs. Only edit the working function; leave baseline/ unchanged.
%[text] ```
myTerminal.run("Use the profiling results to optimize the working slowAnalysis.m " + ... %[text:anchor:TMP_3729]
    "without changing its outputs. Only edit the working function; leave baseline/ unchanged."); %[text:anchor:TMP_3729]
pause(1) %[text:anchor:TMP_3729]
myTerminal.run(""); %[text:anchor:TMP_3729]
%%
%[text] ### Step 3: Verify Outputs and Measure the Speedup
%[text] Ask the agent to compare the optimized function with the baseline on the same signal. Timing should use `timeit` with profiling off.
%[text] **Prompt:**
%[text] ```
%[text] With profiling off, measure the baseline and optimized slowAnalysis.m
%[text] using timeit on the same x. Confirm the calls use two distinct files.
%[text] Compare all output sizes and values. Use a small, justified floating-point
%[text] tolerance for mean and std, and require exact matching anomaly indices.
%[text] Report both runtime, baseline time divided by optimized time,
%[text] and the output comparison results.
%[text] ```
myTerminal.run("With profiling off, measure the baseline and optimized slowAnalysis.m " + ...
    "using timeit on the same x. Confirm the calls use two distinct files. " + ...
    "Compare all output sizes and values. Use a small, justified floating-point " + ...
    "tolerance for mean and std, and require exact matching anomaly indices. " + ...
    "Report both runtime, baseline time divided by optimized time, " + ...
    "and the output comparison results.");
pause(1)
myTerminal.run("");
%[text] Check the agent's actual MATLAB results: outputs should agree and the speedup should be at least 5×. If either check falls short, ask the agent to investigate and continue.
%%
%[text] ### Step 4: Explain the Changes
%[text] Connect the improvements to the profiler evidence and list the skills used.
%[text] **Prompt:**
%[text] ```
%[text] Explain how your changes addressed the measured bottlenecks and
%[text] what evidence shows that the outputs were preserved.
%[text] List the skills you actually used.
%[text] ```
myTerminal.run("Explain how your changes addressed the measured bottlenecks and " + ... %[text:anchor:TMP_13b4]
    "what evidence shows that the outputs were preserved. " + ... %[text:anchor:TMP_13b4]
    "List the skills you actually used."); %[text:anchor:TMP_13b4]
pause(1) %[text:anchor:TMP_13b4]
myTerminal.run(""); %[text:anchor:TMP_13b4]
%%
%[text] ### Clear Workspace
%[text] Run this section when finished.
close all % Close all figures
clear % Clear MATLAB Workspace
clc % Clear Command Window

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline"}
%---
