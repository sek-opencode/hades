# Hades 2.6

**Developed and configured by SEK OpenCODE**

Hades 2.6 is a locally runnable AI assistant built on Meta's Llama 3.2 1B model and distributed through Ollama.

Designed to provide a lightweight, fast, and reliable conversational AI experience on standard hardware, Hades 2.6 upgrades its system instructions and inference parameters to minimize hallucinations while excelling at text summarization, creative writing, translation, and basic coding.

## Installation

You need [Ollama](https://ollama.com/download) installed on your computer.

Run the following command:

```bash
ollama run sek-opencode/hades2.6:1.3b
```

Ollama will automatically download the model (~1.3 GB) and start a conversation in Spanish.

## What's New in 2.6

- **Anti-Hallucination Tuning:** Lowered inference temperature (`0.2`) and `top_p` (`0.5`) to deliver more deterministic, focused, and accurate responses.
- **Strict Offline Awareness:** Updated system instructions so Hades transparently acknowledges its offline nature rather than fabricating real-time facts, dates, or live data.
- **Task-Focused Optimization:** Refined prompt alignment for text summarization, language practice, drafting, and beginner-friendly programming help.

## Model Information

| Property | Details |
|---|---|
| Name | Hades 2.6 |
| Publisher | SEK OpenCODE |
| Model family | Llama 3.2 |
| Base model | Llama 3.2 1B |
| Parameter tag | 1.3b |
| Runtime | Ollama |
| Architecture | Custom model configuration |
| Quantization | Q8_0 |
| Modality | Text |

## Architecture

Hades 2.6 is based on Meta's Llama 3.2 1B model.

SEK OpenCODE provides the model's custom identity, strict system instructions, and parameter configuration through Ollama.

Hades is not a language model trained from scratch by SEK OpenCODE. Its underlying model weights originate from Meta.

## Features

- 100% local inference through Ollama (runs smoothly on 8 GB RAM systems).
- Conversational AI assistance in Spanish.
- Custom Hades 2.6 identity with strict anti-hallucination guidelines.
- Lightweight model architecture (~1.3 GB).
- Compatible with the Ollama ecosystem and CLI.
- No mandatory cloud-based inference service.

## Limitations

- Hades is a text-based model.
- It does not natively generate images.
- It operates strictly offline and does not have built-in internet access or real-time information.
- Due to its compact 1B parameter size, it is not intended to act as an encyclopedic database.
- Performance depends on the computer's available hardware.

## Copyright and Licensing

**Hades 2.6**  
Copyright © SEK OpenCODE. All Rights Reserved.

Original Hades materials, including its identity, documentation, and original configuration, are the property of SEK OpenCODE and are subject to the applicable Hades license.

**Underlying model**  
Hades 2.6 is built with Meta Llama 3.2 1B.

Llama 3.2 is licensed under the Llama 3.2 Community License, Copyright © Meta Platforms, Inc. All Rights Reserved.

The underlying model remains subject to Meta's licensing terms.

Built with Llama. Powered by Ollama. Configured by SEK OpenCODE.

## About SEK OpenCODE

SEK OpenCODE is the student-founded developer team behind the Hades project, focused on configuring, integrating, and distributing accessible AI models and software.

**Project:** Hades  
**Version:** 2.6 (`1.3b`)  
**Publisher:** SEK OpenCODE

---

**Built with Llama. Powered by Ollama. Configured by SEK OpenCODE.**
