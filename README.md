# CORE-Bench with openhands agent

# Setup
See the original [README](./README_original.md)

# Prepare dataset
We extracted the tasks from the original dataset that do not require multimodal LLM.
Following the original convension, the dataset need to be decrypted:
```
gpg --output benchmark/dataset/core_test_text.json --decrypt benchmark/dataset/core_test_text.json.gpg
```
The password for the GPG file is `reproducibility`.

# Run locally
#### Set up the API key
```
export LLM_API_KEY="<OPENAI_API_KEY>"
```

To use different API provider, see [agents/openhands/openhands_gpt5_mini.sh](./agents/openhands/openhands_gpt5_mini.sh)

#### Running easy level
Since at the easy level, the agent is only required to read the existing result files and doesn't need to run any code, it is safe to avoid `--no_gpu` flag on a machine without GPU.
```
python3 main.py --experiment_name test_openhands_gpt5_mini_easy --agent_dir agents/openhands --dataset_file benchmark/dataset/core_test_text.json --benchmark_level codeocean_easy --agent_script openhands_gpt5_mini.sh --verbose
```

#### Running medium level
```
python3 main.py --experiment_name test_openhands_gpt5_mini_medium --agent_dir agents/openhands --dataset_file benchmark/dataset/core_test_text.json --benchmark_level codeocean_medium --agent_script openhands_gpt5_mini.sh--verbose --no_gpu
```

#### Running hard level
```
python3 main.py --experiment_name test_openhands_gpt5_mini_hard --agent_dir agents/openhands --dataset_file benchmark/dataset/core_test_text.json --benchmark_level codeocean_hard --agent_script openhands_gpt5_mini.sh --verbose --no_gpu
```
