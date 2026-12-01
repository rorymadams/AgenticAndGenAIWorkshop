%[text] # Agentic AI Workflows with MATLAB for Gas Compressor Reliability
%[text] This hands-on exercise shows how an agent can connect with MATLAB to support an end-to-end reliability workflow for an oil and gas compression station. Start with historian-style condition-monitoring data, use natural-language prompts to guide MATLAB analysis, and finish by requesting an interactive engineering dashboard.
%[text:tableOfContents]{"heading":"Workshop Contents"}
%[text] - Problem Statement
%[text] - Prerequisites
%[text] - Setup
%[text] - Exercises
%[text] - Further Exploration \
%%
%[text] ## Problem Statement
%[text] A gas-compression station operates three comparable parallel compressors. One compressor is developing a bearing-related condition that could lead to an unplanned shutdown, but the raw historian data also reflects changing load and ambient conditions. You need to identify the most concerning compressor, distinguish a condition trend from normal operating variation, estimate its maintenance horizon, and build a dashboard for an engineering review.
%[text:table]
%[text] | Step | Topic | Outcome |
%[text] | --- | --- | --- |
%[text] | 1 | Inspect the dataset | Determine the monitoring and test protocol represented by the CSV. |
%[text] | 2 | Identify the concerning compressor | Rank the compressors using condition and performance evidence. |
%[text] | 3 | Explain the condition | Support a bearing-degradation conclusion with quantitative evidence. |
%[text] | 4 | Build a dashboard | Create an interactive MATLAB Compressor Reliability App for engineering review. |
%[text:table]
%%
%[text] ## Prerequisites
%[text] **MATLAB**
%[text] - R2023a or later \
%[text] **MCP & Agentic Toolkits**
%[text] - MATLAB MCP Server
%[text] - MATLAB Agentic Toolkit
%[text]     - Skills: `matlab-import-export-data,matlab-analyze-data, matlab-build-chart, matlab-build-app`
%[text] - Simulink Agentic Toolkit  \
%[text] **Agent**
%[text] - Any MCP-compatible agent (Cursor, Claude, Codex, etc.) \
%[text] ## Setup
%[text] Make `WorkingFolder_Ex1` your working folder. This is where the agent will be working. Confirm the required exercise files are in there. 
% Identify the folder where this instructions file is located
InstructionsFile = matlab.desktop.editor.getActiveFilename;
scriptDir = fileparts(InstructionsFile);
disp(['Instructions are in: ' scriptDir])

% Move into the working directory
workingDirectory = fullfile(scriptDir, 'WorkingFolder_Ex3_gas');
cd(workingDirectory)
disp(['Working directory for this exercise: ' workingDirectory])

% Confirm you are in the right directory
datasetFile = "gas_compressor_condition_data.csv";

if ~isfile(datasetFile)
    error('CSV Dataset not found.');
else 
    fprintf('Dataset found');
end

% Open new terminal and launch Codex
terminal.closeAll
myTerminal = terminal(Place="matlab",StartupCommand="codex");
%%
%[text] ## Exercises
%[text] ### Step 1: Inspect the Dataset
%[text] Let's start by understanding the structure of the dataset and the apparent monitoring protocol. The expected output is a concise explanation of the data source, compressor operating records, standardized performance tests, signal units, and duration of the observation period.
%[text] **Prompt**
%[text] ```
%[text] You are a gas-compressor reliability agent. You will be asked to perform different kinds of 
%[text] analyses. Make sure to save any analysis you do in a MATLAB script. First, analyze 
%[text] gas_compressor_condition_data.csv in MATLAB and explain what monitoring and test protocol 
%[text] this dataset appears to represent.
%[text] ```
myTerminal.run("You are a gas-compressor reliability agent. You will be asked to perform different kinds of " + ...
    "analyses. Make sure to save any analysis you do in a MATLAB script. First, analyze " + ...
    "gas_compressor_condition_data.csv in MATLAB and explain what monitoring and test protocol " + ...
    "this dataset appears to represent.");
pause(1)
myTerminal.run("");
%%
%[text] ### Step 2: Identify the Concerning Compressor
%[text] Next, we would like to determine which compressor is deteriorating fastest and rank all compressors. The expected output includes condition and performance visualizations, with standardized performance-test comparisons used to control for changing operating conditions.
%[text] **Prompt**
%[text] ```
%[text] Determine which gas compressor is the most concerning. Create the appropriate MATLAB visualizations 
%[text] and explain what evidence supports your conclusion. Rank all compressors from healthiest to most concerning.
%[text] ```
myTerminal.run("Determine which gas compressor is the most concerning. Create the appropriate MATLAB visualizations " + ...
    "and explain what evidence supports your conclusion. Rank all compressors from healthiest to most concerning.");
pause(1)
myTerminal.run("");
%%
%[text] ### Step 3: Understand the Condition and Maintenance Horizon
%[text] To really understand the data, we need to move beyond ranking the assets and explain why the leading compressor is deteriorating. The expected output connects quantitative evidence to a plausible bearing-degradation mechanism and recommends a condition-based maintenance action.
%[text] **Prompt**
%[text] ```
%[text] What is the most likely reason that the most concerning compressor is deteriorating faster 
%[text] than the others? Support your conclusion with quantitative evidence, calculations, and 
%[text] MATLAB visualizations.
%[text] ```
myTerminal.run("What is the most likely reason that the most concerning compressor is deteriorating faster " + ...
    "than the others? Support your conclusion with quantitative evidence, calculations, and " + ...
    "MATLAB visualizations.");
pause(1)
myTerminal.run("");
%%
%[text] ### Step 4: Build a Dashboard
%[text] Finally, let's create an interactive MATLAB dashboard that presents the analysis in a form suitable for a compressor reliability and maintenance review.
%[text] **Prompt**
%[text] ```
%[text] Create an interactive MATLAB Gas Compressor Reliability App. 
%[text] The app should load gas_compressor_condition_data.csv and let me select a compressor; inspect pressure, 
%[text] flow, speed, vibration RMS, and bearing-temperature traces; compare standardized 
%[text] performance-test trends across compressors; calculate pressure ratio and a performance proxy; 
%[text] estimate operating hours remaining to the documented vibration alert threshold; and show an 
%[text] engineering summary that ranks the compressors and identifies the most concerning unit with 
%[text] supporting evidence. The dashboard should look like something an oil and gas reliability team 
%[text] would use during a maintenance review.
%[text] ```
myTerminal.run("Create an interactive MATLAB Gas Compressor Reliability App. " + ...
    "The app should load gas_compressor_condition_data.csv and let me select a compressor; inspect pressure, " + ...
    "flow, speed, vibration RMS, and bearing-temperature traces; compare standardized " + ...
    "performance-test trends across compressors; calculate pressure ratio and a performance proxy; " + ...
    "estimate operating hours remaining to the documented vibration alert threshold; and show an " + ...
    "engineering summary that ranks the compressors and identifies the most concerning unit with " + ...
    "supporting evidence. The dashboard should look like something an oil and gas reliability team " + ...
    "would use during a maintenance review.");
pause(1)
myTerminal.run("");
%%
%[text] ## Further Exploration
%[text:table]
%[text] | Area | Example extension |
%[text] | --- | --- |
%[text] | Reusable prompt libraries | Save prompts for condition ranking, performance normalization, maintenance-horizon estimation, and design review. |
%[text] | Custom agent skills | Encode compressor-specific methods, including vibration trending, performance testing, and maintenance recommendations. |
%[text] | Automated documentation | Generate MATLAB scripts, live scripts, condition summaries, and maintenance-review materials from the analysis. |
%[text:table]
%[text] This exercise demonstrates how agentic engineering can help reliability teams move from raw historian data to an evidence-based maintenance decision while keeping MATLAB at the center of the workflow.
%%
%[text] ### Clear Workspace
close all % Close all figures
clear % Clear MATLAB Workspace
clc % Clear Command Window

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline"}
%---
