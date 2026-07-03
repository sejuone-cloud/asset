# cathode-sem-assets

`cathode-sem-workbench`(비공개)가 첫 실행 시 자동으로 다운로드하는 릴리스 자산을 모아두는 **Public 레포**입니다.

## 왜 분리했나

- 회사 사내망에서 HuggingFace(`huggingface.co`)가 차단되어 Cellpose CPSAM 모델 자동 다운로드가 실패합니다 (`WinError 10060`).
- GitHub는 사내망에서 접근 가능하므로, 모델을 이 Public 레포의 Release로 미러링해 `START.bat`이 인증 없이 받을 수 있게 했습니다.
- 코드 레포는 비공개로 유지하고, 공개 모델만 이곳에 둡니다.

## 포함된 자산

| 파일 | 크기 | 원본 | 용도 |
|---|---|---|---|
| `cpsam` | ~1.23 GB | [mouseland/cellpose-sam](https://huggingface.co/mouseland/cellpose-sam/resolve/main/cpsam) | Cathode SEM Workbench CPSAM 분석 |

> CPSAM 모델의 저작권은 [mouseland/cellpose](https://github.com/MouseLand/cellpose) 프로젝트에 있습니다. 이 레포는 사내 배포 편의를 위한 미러일 뿐입니다.
