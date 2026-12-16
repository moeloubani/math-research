"""Check the arithmetic in A32-2508-Proof.pdf using only Python integers.

This script checks the finite identities and constants. The companion Lean
file proves the combinatorial steps and the theorem from the code hypotheses.
"""
from math import comb, prod

M = 2509
def kr(r, s):
    return sum((-1)**j * comb(s, j) * comb(32-s, r-j) for j in range(r+1))

def fall(t, j):
    return prod(t-i for i in range(j))

def H(r, t):
    # Choose which of r oriented pairs use types 10 and 01.
    return 2**r * sum((-1)**j * comb(r, j) * fall(t, r-j) * fall(t+2, r-j)
                      * fall(15-t, j)**2 for j in range(r+1))

def F(t):
    return prod(t-i for i in [3, 4, 6, 7, 9])

D, a, b = 1271746415520, -58530637103400, 1947732837120
c, d, e, f = 677315701755, 147130700220, 8992486980, 119968853

for t in range(16):
    rhs = (a + b*comb(t, 5) + c*kr(4, 30-2*t) + d*kr(5, 30-2*t)
           + e*H(2, t) + f*H(3, t))
    if D*F(t) != rhs or (t <= 9 and F(t) > 0):
        raise ValueError(f'Invalid identity or sign at {t}')

def lower(r, center):
    return 2*center*M*kr(r, 15) + (2-center**2)*comb(32, r)

min_term, s = min((2*c*kr(4, s) + 2*d*kr(5, s), s) for s in range(33))
joint = c*lower(4, 7) + d*lower(5, 3) + min_term
five = 75*M*comb(15, 5) - 37*38*comb(32, 5)
lo = a*M*M + b*five + joint
hi = D*M*F(15)
if min(b,c,d,e,f,D) <= 0 or lo-hi != 8471577593030580:
    raise ValueError('Unexpected certificate')
print(f'16 overlap cases and 33 parity sizes checked. Minimum at s = {s}.')
print(f'Lower bound {lo:,}\nUpper bound {hi:,}\nContradiction gap {lo-hi:,}')
