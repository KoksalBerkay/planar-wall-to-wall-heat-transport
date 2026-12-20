"""Independent exact-arithmetic replay of the finite companion."""
from fractions import Fraction as Q
from random import Random

if not __debug__:
    raise RuntimeError("Run without -O so the checks execute")

def convolve(xs, r):
    prev = Q(0)
    acc = []
    for x in xs:
        prev = x+r*prev
        acc.append(prev)
    return acc

assert Q(3,4)**2 >= Q(1,2)
assert Q(7,8)**4 >= Q(1,2)
assert sum(Q(c,i+1) for i,c in enumerate([1,0,-2,0,1])) == Q(8,15)
assert sum(Q(c,i+1) for i,c in enumerate([0,0,16,0,-32,0,16])) == Q(128,105)
rng = Random(20261220)
tests = 0
for n in range(1,65):
    for case in range(24):
        xs = [Q(rng.randrange(0,100),rng.randrange(1,25)) for _ in range(n)]
        if case<4:
            xs = [Q(int(i == case % n)) for i in range(n)]
        E = convolve(xs, Q(3,4))
        A = convolve(E, Q(7,8))
        B = convolve(xs, Q(7,8))
        assert sum(E) + 3*E[-1] == 4*sum(xs)
        assert sum(A) + 7*A[-1] == 8*sum(E)
        assert sum(B) + 7*B[-1] == 8*sum(xs)
        assert sum(E) <= 4*sum(xs)
        assert sum(A) <= 32*sum(xs)
        assert sum(B) <= 8*sum(xs)
        if case<8:
            for i in range(n):
                assert E[i] == sum(Q(3,4)**(i-l)*xs[l] for l in range(i+1))
                assert A[i] == sum(Q(7,8)**(i-l)*E[l] for l in range(i+1))
        tests += 1
print(f"{tests} exact rational budget cases passed; cutoff primitives checked.")
