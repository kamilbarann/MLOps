# MLOps

The labs at AGH University of Krakow cover model serving, experiment tracking, monitoring and deployment.

[Lab 11](lab11/) packages a sentiment classifier for AWS Lambda. The [manual workflow](.github/workflows/ci_cd_workflow.yaml) runs Ruff and [tests for request and response models and label selection](lab11/tests/test_app.py) before exporting the model to ONNX, pushing a container image to ECR and deploying with AWS SAM. Both jobs succeeded in [the recorded workflow run](https://github.com/kamilbarann/MLOps/actions/runs/52162338973). The deployment job changes cloud resources.

| Lab | Experiment |
|---|---|
| [01 · Model serving](lab01/) | Serving an Iris classifier and a [sentiment model](lab01/homework/) with FastAPI, validating requests and testing both APIs. |
| [02 · Railway data](lab02/) | [Querying Dutch train services](lab02/homework/homework.ipynb) with PostgreSQL and DuckDB to compare delays, cancellations and station connections. |
| [03 · Data processing](lab03/) | Cleaning NYC taxi records and building [daily demand features](lab03/lab03-homework.ipynb) with Polars and lazy execution. |
| [04 · Vector databases](lab04/) | Building a [text-to-image search engine](lab04/lab04-homework.ipynb) with CLIP and pgvector, and experimenting with document retrieval using Milvus and Gemini. |
| [05 · Experiment tracking](lab05/) | Tracking versions of the Ames Housing dataset with DVC and [comparing scikit-learn and PyTorch runs](lab05/LAB_INSTRUCTION_2_MLFLOW.ipynb) in MLflow. |
| [06 · Data and model testing](lab06/) | Detecting label issues with CleanLab, evaluating [zero-shot intent classification on Banking77](lab06/lab06-homework.ipynb), testing robustness with LangTest and explaining predictions with Captum. |
| [07 · Inference optimization](lab07/) | [Profiling PyTorch inference](lab07/LAB_INSTRUCTION.ipynb), comparing ONNX Runtime quantization strategies and measuring how KV caching affects text generation speed. |
| [08 · Model monitoring](lab08/) | [Monitoring a news classifier](lab08/LAB_INSTRUCTION.ipynb) with Evidently, comparing estimated and observed accuracy and detecting drift with delayed labels using ADWIN. |
| [09 · AWS deployment](lab09/) | [Testing an embedding service](lab09/test_embeddings.py) behind an AWS Application Load Balancer by checking vector dimensions and comparing cosine similarities. |
| [10 · Infrastructure](lab10/) | Managing S3 buckets with Terraform, configuring cross-region replication and extracting a [reusable bucket module](lab10/multi_region_s3_modules/modules/s3_bucket/). |
| [11 · Serverless inference](lab11/) | Deploying a [sentiment API](lab11/sentiment_app/app.py) using an [ONNX export](lab11/src/scripts/export_zeroshot_to_onnx.py) and an [AWS SAM template](lab11/sam-template.yaml). |

## Running the labs

For labs with a `pyproject.toml` and `uv.lock`, run `uv sync --frozen` from the lab directory.

The sentiment API has its own environment in `lab01/homework/`. Run `uv sync --frozen` there and place the matching sentence encoder in `lab01/homework/models/sentence_transformer.model/`. The repository includes the classifier but omits the encoder.

Both Lab 01 APIs use port 8000 by default. Run them one at a time. To start the sentiment API with Docker Compose, run `docker compose -p lab01-homework up` from `lab01/homework/`.

For Lab 02 homework, run `uv sync --frozen` and `docker compose -p lab02-homework up --detach` from `lab02/homework/`. Stop the lab database first to free port 5432. The notebook's opening note describes the original setup. Its cleanup commands delete local data and are unnecessary for switching between the two projects.

Lab 09 requires NumPy, Requests and a running embedding service. Set `ALB_URL` to the load balancer's base URL, then run `python lab09/test_embeddings.py` from the repository root. The script sends three sample texts to `/embed` and expects a 384-dimensional vector for each one.
