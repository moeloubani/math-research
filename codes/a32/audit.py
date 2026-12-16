"""Independent integer audit of the two-page note. Python 3.9+, no imports from original checker."""
from itertools import product
from math import comb, prod

def check(test, name):
    if not test:
        raise ValueError(name)

M = 2509
c, d = 677315701755, 147130700220
scale = 1271746415520
# Multiply 32 linear factors. No binomial formula for K is used.
def signs(size):
    p = [1]
    for i in range(32):
        direction = -1 if i < size else 1
        p = [a+direction*b for a,b in zip(p+[0], [0]+p)]
    return p
K = [signs(u) for u in range(33)]
check((K[15][4],K[15][5]) == (90,210), 'sign coefficients')

# Enumerate all type assignments to the 2j slots. Assign a distinct actual
# coordinate to each slot, counting every ordering directly.
colors = [(0,0),(0,1),(1,0),(1,1)]
def H(j,t):
    total = 0
    for slots in product(range(4), repeat=2*j):
        factor = 1
        for k in range(0, 2*j, 2):
            a,b = colors[slots[k]],colors[slots[k+1]]
            factor *= (a[0]-b[0])*(a[1]-b[1])
        if factor:
            available = [t+2,15-t,15-t,t]
            for u in slots:
                factor *= available[u]
                available[u] -= 1
            total += factor
    return total

F = [prod(t-r for r in (3,4,6,7,9)) for t in range(16)]
check(F[15] == 57024 and max(F[:10]) <= 0, 'off-diagonal sign')
for t in range(16):
    v = K[30-2*t]
    rhs = (-58530637103400 + 1947732837120*comb(t,5) + c*v[4] + d*v[5]
           + 8992486980*H(2,t) + 119968853*H(3,t))
    check(scale*F[t] == rhs, f'identity at overlap {t}')

# Recompute the minimum possible sum of squares by equalizing the counts.
n = comb(32,5)
q,r = divmod(M*comb(15,5),n)
five = (n-r)*q*q + r*(q+1)**2
check(five == 281954869, 'five-set bound')
# Exhaust all possible counts of negative signs, even if unrealizable.
terms = []
for rank,center in [(4,7),(5,3)]:
    for negative in range(M+1):
        X,P = M-2*negative,(-1)**negative
        check((X-center)**2 >= 2+2*P, 'pointwise inequality')
    terms.append(2*center*M*K[15][rank] + (2-center**2)*comb(32,rank))
check(terms == [1471220,1751708], 'summed inequalities')
upper = scale * M * F[15]
gaps = []
for s in range(33):
    joint = c*(terms[0]+2*K[s][4])+d*(terms[1]+2*K[s][5])
    lower = -58530637103400*M**2 + 1947732837120*five + joint
    gaps.append(lower-upper)
check(min(gaps)==8471577593030580 and gaps[32]==min(gaps), 'contradiction')
print('Passed 16 identities, 5020 pointwise checks and 33 parity sizes.')
print('Upper:',upper,'Lower:',upper+min(gaps),'Gap:',min(gaps))
print('Odd sizes alone give a minimum gap of',min(gaps[1::2]))
