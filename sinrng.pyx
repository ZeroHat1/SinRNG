# myrand_mod.pyx
# cython: boundscheck=False, wraparound=False, nonecheck=False, cdivision=True

import numpy as np
cimport numpy as cnp
from libc.math cimport sin, floor

cdef inline double f(double x):
    return sin(sin(x**3)) * x

def myrand_mod(int N, double seed=123):
    cdef cnp.ndarray[cnp.double_t, ndim=1] xs = np.linspace(seed, seed + N, N, dtype=np.float64)
    cdef cnp.ndarray[cnp.double_t, ndim=1] ys = np.empty(N, dtype=np.float64)
    cdef int i

    for i in range(N):
        ys[i] = f(xs[i])
        ys[i] = ys[i] - floor(ys[i])   # приведение к [0,1)

    return ys
