import numpy as np

def f(x):
    return np.sin(np.sin(x**3)) * x

def myrand_mod(N, seed=123):
    xs = np.linspace(seed, seed+N, N)
    ys = f(xs)
    return np.mod(ys, 1.0)