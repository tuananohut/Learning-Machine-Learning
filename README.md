# Learning Machine Learning

This repository is a personal journey to demystify the "black box" of machine learning. As a low-level systems enthusiast, I believe the best way to understand a complex system is to build its core components from scratch. This project implements a neural network in pure C, without any ML libraries, to understand its foundational mechanics.

The code here is not for production. It is a tool for learning.

--- 

## My Experience

This work is heavily inspired by and follows the methodology of **Tsoding's "ML in C"** video series. My goal was to replicate and fully understand the concepts.

My own modifications—such as creating a separate model to learn the `x*x` (square) function (rather than `x*2`) and analyzing the behavior of the individual `OR`, `NAND`, and `AND` neurons post-training—were part of this active, hands-on learning process.

https://youtube.com/playlist?list=PLpM-Dvs8t0VZPZKggcql-MmjaBdZKeDMw&feature=shared

https://github.com/tsoding/ml-notes

---

## How to Build & Run

This project is written in standard C and requires only a C compiler (like `gcc` or `cl`) and the standard math library.

1.  **Compile:**
    ```bash
    # For Linux
    ./build.sh
    
    # For Windows
    build.bat
    ```
2.  **Run:**
    ```bash
    # For Linux
    ./xor
    ./gates
    ./double

    # For Windows
    cd build
    xor.exe
    gates.exe
    double.exe
    ```

---

## Terms:

[Artifical neuron](https://en.wikipedia.org/wiki/Artificial_neuron)

[Neural network](https://en.wikipedia.org/wiki/Neural_network)

[Finite difference](https://en.wikipedia.org/wiki/Finite_difference)

[MSE](https://en.wikipedia.org/wiki/Mean_squared_error)

[Sigmoid function](https://en.wikipedia.org/wiki/Sigmoid_function)

[ReLU](https://en.wikipedia.org/wiki/Rectified_linear_unit)

[Perceptron](https://en.wikipedia.org/wiki/Perceptron)

[Why Single-Layer Perceptrons Fail? XOR-Gate](https://www.geeksforgeeks.org/artificial-intelligence/how-neural-networks-solve-the-xor-problem/#why-singlelayer-perceptrons-fail)
