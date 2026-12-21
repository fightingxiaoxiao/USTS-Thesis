errors = [0.2, -0.1, 0.2, -0.2, 0.1, 1.1]
flagged = [i for i, e in enumerate(errors, 1) if abs(e) > 0.5]
print(flagged)
