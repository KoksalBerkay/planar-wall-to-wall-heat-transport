import Init
namespace PlanarHeat

-- Rational recurrences after multiplication by a common denominator.
def Valid (base gain prev : Nat) : List (Nat × Nat) → Prop
  | [] => True
  | (x,y) :: rest => base*y ≤ base*x + gain*prev ∧ Valid base gain y rest

def massIn : List (Nat × Nat) → Nat
  | [] => 0
  | (x,_) :: t => x + massIn t

def massOut : List (Nat × Nat) → Nat
  | [] => 0
  | (_,y) :: t => y + massOut t

-- At each step (r+1)y ≤ (r+1)x + r·previous.
-- Retain the terminal output so that a finite interval loses no boundary term.
def terminal (s : Nat) : List (Nat × Nat) → Nat
  | [] => s
  | (_,y) :: rest => terminal y rest

theorem finiteBalance (r s : Nat) (xs : List (Nat × Nat))
    (h : Valid (r+1) r s xs) :
    massOut xs + r * terminal s xs ≤ (r+1) * massIn xs + r*s := by
  induction xs generalizing s with
  | nil => simp [massIn, massOut, terminal]
  | cons head tail ih =>
    rcases head with ⟨x,y⟩
    change (r+1)*y ≤ (r+1)*x + r*s ∧ Valid (r+1) r y tail at h
    have step := h.1
    rw [Nat.add_mul r 1 y, Nat.one_mul] at step
    have bound := ih y h.2
    change y + massOut tail + r * terminal y tail ≤ (r+1) * (x + massIn tail) + r*s
    rw [Nat.mul_add]
    omega

theorem telescopingThree (xs : List (Nat × Nat)) (s : Nat)
    (h : Valid 4 3 s xs) : massOut xs ≤ 4 * massIn xs + 3*s :=
  Nat.le_trans (Nat.le_add_right _ _) (finiteBalance 3 s xs h)

theorem telescopingSeven (xs : List (Nat × Nat)) (s : Nat)
    (h : Valid 8 7 s xs) : massOut xs ≤ 8 * massIn xs + 7*s :=
  Nat.le_trans (Nat.le_add_right _ _) (finiteBalance 7 s xs h)

theorem enstrophyBudget (xs ys : List (Nat × Nat))
    (h1 : Valid 4 3 0 xs) (h2 : Valid 8 7 0 ys)
    (link : massIn ys = massOut xs) : massOut ys ≤ 32*massIn xs := by
  have b1 := telescopingThree xs 0 h1
  have b2 := telescopingSeven ys 0 h2
  omega

theorem thermalBudget (xs : List (Nat × Nat))
    (h : Valid 8 7 0 xs) : massOut xs ≤ 8*massIn xs := by
  have b := telescopingSeven xs 0 h
  omega

theorem majorantHalf : 4^2 ≤ 2*3^2 := by decide
theorem majorantQuarter : 8^4 ≤ 2*7^4 := by decide
theorem cutoffDenominators :
    (3*5-2*5+3 : Nat) = 8 ∧
    (16*(5*7+3*5-2*3*7) : Nat) = 128 := by decide

#print axioms finiteBalance
#print axioms telescopingThree
#print axioms telescopingSeven
#print axioms enstrophyBudget
#print axioms thermalBudget
#print axioms majorantHalf
#print axioms majorantQuarter
#print axioms cutoffDenominators
end PlanarHeat
