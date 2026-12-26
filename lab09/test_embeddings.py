import os

import numpy as np
import requests

ALB_URL = os.environ["ALB_URL"].rstrip("/")


def cosine_similarity(a, b):
    a, b = np.array(a), np.array(b)
    return float(np.dot(a, b) / (np.linalg.norm(a) * np.linalg.norm(b)))


texts = [
    "machine learning model deployment",
    "deploying AI models to production",
    "how to bake a chocolate cake",
]
response = requests.post(f"{ALB_URL}/embed", json={"inputs": texts})
vectors = response.json()

assert len(vectors) == len(texts)
for vector in vectors:
    assert len(vector) == 384

similar = cosine_similarity(vectors[0], vectors[1])
dissimilar = cosine_similarity(vectors[0], vectors[2])
print("Similar pair similarity:    ", similar)
print("Dissimilar pair similarity: ", dissimilar)
assert similar > dissimilar
print("All checks passed")
