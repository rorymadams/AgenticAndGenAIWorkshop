%[text] # MATLAB Copilot Tour
%[text] Documentation: [https://www.mathworks.com/help/matlab-copilot/get-started-with-matlab-copilot.html](https://www.mathworks.com/help/matlab-copilot/get-started-with-matlab-copilot.html)
%[text] ## Chat with MATLAB Copilot
%[text] - if chat window is not open, go to "HOME" tab and click on "Copilot Chat"
%[text] - try your own prompt or an example prompt
%[text] - prompt idea: "show me how to apply an fft"
%[text] - MATLAB Copilot responds with text and code \
%[text] To run the code you can
%[text] - run in command window
%[text] - copy code
%[text] - insert code into open script \

%[text] **Tips**
%[text] - you can add files (.m or .mlx) as additional context
%[text] - if a file is currently open in the editor, it is automatically added as context
%[text] - clear chat history before you start a conversation on a new topic
%[text] - clear chat history if quality of answers starts to decline \
%%
%[text] ## Use Copilot actions
%[text] - use Copilot Actions for common tasks such as explaining code or generating comment
%[text] - in the "EDITOR" tab, click on "Copilot" in the "Code" section
%[text] - MATLAB Copilot only responds with code \
%[text] Available Actions
%[text] - Ask Copilot: generate code from your prompts *\[Ctrl+Shift+P opens a Copilot prompt in the Editor and Command Window\]*
%[text]     - example prompt: "plot a sine wave"
%[text]     - mark code and ask for a change "make the plot red"
%[text]     - accept, discard, view diff for code
%[text] - Explain Code
%[text] - Generate Comments
%[text] - Generate Tests: generate unit tests for source code files \

%%
%[text] ## Get Error Explanations
A = [1 2 3];
B = [2 3 4; 2 3 4];
C = A*B; %[output:1fa219f2]
%%
%[text] ## Generate Code as You Type
%[text] Start a new line of code after `plot(x,y)` and wait. Suggested code should appear.
x = 1:10;
y = sin(x);
plot(x,y)

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline","rightPanelPercent":23.3}
%---
%[output:1fa219f2]
%   data: {"dataType":"error","outputData":{"errorType":"runtime","text":"Error using <a href=\"matlab:matlab.lang.internal.introspective.errorDocCallback('mtimes')\" style=\"font-weight:bold\"> * <\/a>\nIncorrect dimensions for matrix multiplication. Check that the number of columns in the first matrix matches the number of rows in the second matrix. To operate on each element of the matrix individually, use TIMES (.*) for elementwise multiplication.\n\n<a href=\"matlab:helpview('matlab','error_innerdim')\" style=\"font-weight:bold\">Related documentation<\/a>"}}
%---
