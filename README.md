# Sequential Circuits: Latches

In this lab, you learned about the basic building block of sequential circuits: the latch.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Summary

In this lab we learned how to implement memory storage through use of Demux, D-Latch, and Mux.

## Lab Questions

###  Why can we not just use structural Verilog to implement latches?

We need to wait for something to change, which is done with behavioral logic, structural does not wait.

### What is the meaning of always @(*) in a sensitivity block?

The code contained in the block will always run when * is changed, like a listener.

### What importance is memory to digital circuits?

Without memory, nothing would be remembered. To get values, computations would have to be reran every time.