# asset

`sejuone-cloud`의 비공개 분석/업무 도구들이 첫 실행 시 자동으로 다운로드하는 공개 릴리스 자산을 모아두는 **Public asset mirror**입니다.

코드 레포는 Private으로 유지하고, 외부에 공개되어도 문제가 없는 대용량 모델/설정 파일만 GitHub Release에 둡니다.

## 왜 분리했나

- 회사 사내망에서 HuggingFace 등 일부 외부 모델 저장소 접근이 막혀 자동 다운로드가 실패할 수 있습니다.
- GitHub Release는 사내망에서 접근 가능한 경우가 많아 `START.bat`이나 설치 스크립트가 인증 없이 자산을 받을 수 있습니다.
- 대용량 모델 파일을 각 코드 레포에 직접 커밋하지 않고, 필요한 도구에서 릴리스 URL만 참조하도록 분리합니다.

## 운영 원칙

- 이 레포에는 공개 가능한 외부 모델/가중치/설정 파일만 올립니다.
- 회사 데이터, 실험 원본, API Key, 내부 문서, 비공개 산출물은 올리지 않습니다.
- 다운로드 스크립트가 직접 참조하므로 릴리스 태그와 파일명은 가능한 한 안정적으로 유지합니다.
- 자산의 라이선스와 저작권은 각 원본 프로젝트를 따릅니다. 이 레포는 배포 편의를 위한 미러입니다.

## 릴리스 자산

아래는 주요 릴리스 자산입니다. PBT·Llama 항목은 2026-09-06에 추가했습니다.

| 릴리스 태그 | 파일 | 원본 | 사용처 |
|---|---|---|---|
| [`llama-3.1-8b-instruct-v1`](https://github.com/sejuone-cloud/asset/releases/tag/llama-3.1-8b-instruct-v1) | 원본 가중치 파일 10개(분할 포함), 토크나이저·설정, 다운로드 스크립트, 라이선스·해시 | [Meta Llama 3.1 8B Instruct](https://huggingface.co/meta-llama/Llama-3.1-8B-Instruct) (Llama 3.1 Community License) | PBT 조건 임베딩용 모델. **Built with Llama** |
| [`pbt-mix-large-v1`](https://github.com/sejuone-cloud/asset/releases/tag/pbt-mix-large-v1) | `PBT_checkpoints.zip`, `aging_condition_prompt_embeddings.zip`, 출처·SHA256 파일 | [Official pretrained checkpoints of PBT](https://zenodo.org/records/17972780) (CC BY 4.0) | PBT MIX_large 공개 사전학습 가중치 3 seeds와 공개 조건 임베딩 |
| [`batterybert-cner-v1`](https://github.com/sejuone-cloud/asset/releases/tag/batterybert-cner-v1) | `config.json`, `pytorch_model.bin`, `tokenizer.json`, `tokenizer_config.json`, `special_tokens_map.json`, `vocab.txt` | [batterydata/bde-cner-batteryonlybert-uncased-base](https://huggingface.co/batterydata/bde-cner-batteryonlybert-uncased-base) (MIT) | `pgpt-paper-agent` 초록 소재 CNER. 사내망에서 Hugging Face가 막힐 때 |
| [`torch-cu121-win-py311`](https://github.com/sejuone-cloud/asset/releases/tag/torch-cu121-win-py311) | `torch.part1`, `torch.part2`, `torchvision.bin`, `manifest.txt` | [download.pytorch.org](https://download.pytorch.org/whl/cu121) (CUDA 12.1 / Windows / py3.11) | 사내망에서 pytorch.org 가 막혔을 때 `START.bat` 이 자동 사용 |
| [`gsasii-win-v1`](https://github.com/sejuone-cloud/asset/releases/tag/gsasii-win-v1) | `gsasii-bundle-win_64_p3.11_n1.26.zip` | [GSAS-II](https://github.com/AdvancedPhotonSource/GSAS-II) (win_64 / py3.11 / numpy 1.26) | XRD 워크벤치가 GSAS-II 를 한 번에 받는 오프라인 번들 |
| [`meeting-agent-models-ko-v1`](https://github.com/sejuone-cloud/asset/releases/tag/meeting-agent-models-ko-v1) | `meeting-agent-models-ko.zip`, `pyannote-diarization-community-1.zip`, `SHA256SUMS-models.txt` | WhisperX · [pyannote speaker-diarization-community-1](https://huggingface.co/pyannote/speaker-diarization-community-1) | 회의록 도구 첫 실행 시 자동 다운로드 (HuggingFace 계정 불필요) |
| [`timesfm-2.5-200m`](https://github.com/sejuone-cloud/asset/releases/tag/timesfm-2.5-200m) | `config.json`, `model.safetensors` | [google/timesfm-2.5-200m-pytorch](https://huggingface.co/google/timesfm-2.5-200m-pytorch) | 예비품 수요예측 TimesFM |
| [`models`](https://github.com/sejuone-cloud/asset/releases/tag/models) | `cpsam`, `cpsam_fp16`, `cpsam_v2_fp16`, `cpdino_vitb_fp16`, DINOv3 wheel/source/license | [mouseland/cellpose-sam](https://huggingface.co/mouseland/cellpose-sam), [facebookresearch/dinov3](https://github.com/facebookresearch/dinov3) | SEM 워크벤치의 CPSAM/CPSAM v2/CPDINO-ViT-B 선택 분석 |

새 자산을 올리면 **이 표도 같이 갱신합니다.** 표에 없는 릴리스가 생기면
받는 쪽 스크립트가 어느 태그를 참조하는지 추적할 수 없게 됩니다.

## 다운로드 URL 형식

```text
https://github.com/sejuone-cloud/asset/releases/download/<tag>/<file>
```

예시:

```text
https://github.com/sejuone-cloud/asset/releases/download/models/cpsam_fp16
https://github.com/sejuone-cloud/asset/releases/download/models/cpsam_v2_fp16
https://github.com/sejuone-cloud/asset/releases/download/models/cpdino_vitb_fp16
https://github.com/sejuone-cloud/asset/releases/download/timesfm-2.5-200m/model.safetensors
https://github.com/sejuone-cloud/asset/releases/download/batterybert-cner-v1/pytorch_model.bin
```
