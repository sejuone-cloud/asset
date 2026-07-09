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

| 릴리스 태그 | 파일 | 원본 | 사용처 |
|---|---|---|---|
| [`models`](https://github.com/sejuone-cloud/asset/releases/tag/models) | `cpsam`, `cpsam_fp16` | [mouseland/cellpose-sam](https://huggingface.co/mouseland/cellpose-sam/resolve/main/cpsam) | `cathode-sem-workbench` CPSAM 분석 |
| [`timesfm-2.5-200m`](https://github.com/sejuone-cloud/asset/releases/tag/timesfm-2.5-200m) | `config.json`, `model.safetensors` | [google/timesfm-2.5-200m-pytorch](https://huggingface.co/google/timesfm-2.5-200m-pytorch) | `spare-parts-forecast` TimesFM 예측 |

## 다운로드 URL 형식

```text
https://github.com/sejuone-cloud/asset/releases/download/<tag>/<file>
```

예시:

```text
https://github.com/sejuone-cloud/asset/releases/download/models/cpsam_fp16
https://github.com/sejuone-cloud/asset/releases/download/timesfm-2.5-200m/model.safetensors
```
