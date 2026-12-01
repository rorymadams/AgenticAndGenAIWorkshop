%[text] # Agentic AI Workflows with MATLAB: Fix the Error
%[text] This hands-on exercise shows how an agent can use MATLAB to reproduce an error, trace its root cause through several files, make a focused fix, and confirm the pipeline completes.
%[text:tableOfContents]{"heading":"Workshop Contents"}
%[text] - Problem Statement
%[text] - Prerequisites
%[text] - Setup
%[text] - Exercises
%[text] - Further Exploration \
%%
%[text] ## Problem Statement
%[text] A telemetry-processing pipeline loads measurements from three sensor channels, removes samples containing sensor dropouts, and calculates per-channel metrics. The pipeline fails with a signal-size error later in the call chain. Use your agent to investigate the error, fix its cause, and run the pipeline successfully.
%[text:table]
%[text] | Step | Topic | Outcome |
%[text] | --- | --- | --- |
%[text] | 1 | Reproduce the error | Observe the MATLAB error and where it is reported. |
%[text] | 2 | Ask the agent to fix it | The agent runs the code, investigates the cause, makes a focused change, and reruns. |
%[text] | 3 | Review the result | Confirm the pipeline completes and understand the root cause. |
%[text:table]
%%
%[text] ## Prerequisites
%[text] **MATLAB**
%[text] - R2023a or later; no additional toolboxes are required. \
%[text] Formatted viewing of this plain-text `.m` live script requires R2025a or later. In earlier releases, read the instructions as comments in the MATLAB Editor and run the code sections.
%[text] **MCP & Agentic Toolkits**
%[text] - MATLAB MCP Server
%[text] - MATLAB Agentic Toolkit
%[text] - Complete Exercise0 to confirm MCP connectivity and access to the toolkit skills. \
%[text] **Agent**
%[text] - Any MCP-compatible agent (Cursor, Claude, Codex, etc.) \
%%
%[text] ## Setup
%[text] Open this instructions file in MATLAB and run this section to make `WorkingFolder_Ex1` your working folder. Keep the instructions open in MATLAB and open your agent in the working folder.
% Identify the folder where this instructions file is located
InstructionsFile = matlab.desktop.editor.getActiveFilename;
scriptDir = fileparts(InstructionsFile);
disp(['Instructions are in: ' scriptDir])
% Move into the working directory
workingDirectory = fullfile(scriptDir, 'WorkingFolder_Ex1');
cd(workingDirectory)
disp(['Working directory for this exercise: ' workingDirectory])
% Confirm the supplied exercise files are available
requiredFiles = ["runPipeline.m", "loadTelemetry.m", "cleanSignals.m", ...
    "computeMetrics.m", "telemetry.csv"];
missingFiles = requiredFiles(~isfile(requiredFiles));
if ~isempty(missingFiles)
    error('Missing exercise files: %s.', strjoin(missingFiles, ', '));
else
    disp('All exercise files are available.')
end

% Open new terminal and launch Codex
terminal.closeAll
myTerminal = terminal(Place="matlab",StartupCommand="codex");
%[text:table]
%[text] | File | Purpose |
%[text] | --- | --- |
%[text] | `runPipeline.m` | Runs the complete pipeline and displays the metrics. |
%[text] | `loadTelemetry.m` | Reads the CSV into a time vector and a three-channel signal matrix. |
%[text] | `cleanSignals.m` | Removes samples containing sensor dropouts. |
%[text] | `computeMetrics.m` | Calculates channel RMS, channel peaks, and the channel 3 drift estimate. |
%[text] | `telemetry.csv` | Supplied telemetry data, including sensor dropouts represented by NaN values. |
%[text:table]
%[text] The dataset is already provided; no data-generation step is needed.
%[text] **▶ Action: Launch your agent** in the working directory displayed above. Give it the prompts below as you reach each step.
%%
%[text] ## Exercises
%[text] ### Step 1: Reproduce the Error
%[text] Run only this section to see the pipeline fail. Read the error message and note the function and line where MATLAB reports it. This error is expected; continue to Step 2 after observing it.
runPipeline
%%
%[text] ### Step 2: Ask the Agent to Find and Fix the Root Cause
%[text] Give your agent the prompt below. Watch how it uses the MATLAB MCP tools to run the pipeline, inspect the error, investigate the source files, make a change, and rerun the code.
%[text] **Prompt:**
%[text] ```
%[text] runPipeline.m in this folder fails when processing telemetry.csv. Run it,
%[text] find the root cause of the error, fix it, and run it again to confirm the
%[text] pipeline completes. Then state the root cause.
%[text] ```
myTerminal.run("runPipeline.m in this folder fails when processing telemetry.csv. Run it, " + ...
    "find the root cause of the error, fix it, and run it again to confirm the " + ...
    "pipeline completes. Then state the root cause.");
pause(1)
myTerminal.run("");
%%
%[text] **▶ Action: If the agent needs a nudge**
%[text] If the agent proposes a fix without running MATLAB or stalls during its investigation, use this follow-up prompt.
%[text] **Prompt:**
%[text] ```
%[text] Run the pipeline in MATLAB first and read the error message. Use that
%[text] evidence to trace the root cause, make a focused fix, and rerun the pipeline.
%[text] ```
myTerminal.run("Run the pipeline in MATLAB first and read the error message. Use that " + ... %[text:anchor:TMP_1cd7]
    "evidence to trace the root cause, make a focused fix, and rerun the pipeline."); %[text:anchor:TMP_1cd7]
pause(1) %[text:anchor:TMP_1cd7]
myTerminal.run(""); %[text:anchor:TMP_1cd7]
%%
%[text] ### Step 3: Confirm the Pipeline Completes and Review the Fix
%[text] After the agent finishes, run this section in MATLAB. The pipeline should complete without an error and display three channel RMS values, three channel peak values, and one channel 3 drift estimate.
runPipeline
%[text] **▶ Action: Review the result**
%[text] 1. Inspect the agent's file changes and connect its explanation to the changed code.
%[text] 2. Check that the fix preserves the three sensor channels and keeps the time vector aligned with the remaining samples.
%[text] 3. Discuss why the function reporting the error may be different from the function that caused it. \
%[text] If the rerun still fails, give the agent the new error message and ask it to continue investigating and rerun after its next change.
%%
%[text] ## Further Exploration
%[text] Use this optional follow-up to understand the agent's debugging approach.
%[text] **Prompt:**
%[text] ```
%[text] Explain how you traced the error from the function that reported it to
%[text] the code that caused it. What evidence showed that your fix addressed
%[text] the root cause?
%[text] ```
myTerminal.run("Explain how you traced the error from the function that reported it to the code that caused it. " + ...
    "What evidence showed that your fix addressed the root cause?");
pause(1) %[text:anchor:TMP_1cd7]
myTerminal.run(""); %[text:anchor:TMP_1cd7]
%%
%[text] ### Clear Workspace
%[text] Run this section after reviewing the results.
close all % Close all figures
clear % Clear MATLAB Workspace
clc % Clear Command Window

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline"}
%---
