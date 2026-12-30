# EOS integration feasibility and protocol notes

Use Godot 4.5 for Android first. Candidate: [epic-online-services-godot EOSG 3.1.0](https://github.com/3ddelano/epic-online-services-godot/releases/tag/3.1.0). Release documentation lists Godot 4.5 for Android, while its sample project is pinned to 4.7. Do NOT upgrade Infernal Gothic to 4.7 to open the sample. Use a tiny clean 4.5 export for verification. The extension is a candidate, not a tested dependency.

The project's transport and simulation contracts are in TECHNICAL_ARCHITECTURE.md. Verify plugin source/license, exact ABI/SDK bundle, login callback, host/client communication, invite-only lobby join, chat, voice where supported, disconnect and reconnect before committing to it. For Android, do not rely on [Epic's native Social Overlay](https://dev.epicgames.com/docs/epic-online-services/accounts-and-social/social-overlay/technical-overview), which is not supported on that platform. Design our own compact friend/lobby UI and keep direct friend-list integration separate from private lobby sessions. [Epic crossplay docs](https://dev.epicgames.com/docs/epic-online-services/accounts-and-social/crossplay/crossplay-technical-overview) also describe brand review; verify the actual product/deployment and access before representing external-player authentication as available.

Prove an offline playable slice without EOS; test on Android. Then prove two clients. Keep host authoritative over the chunk IDs/descriptors, combat, XP, upgrades, tarot, and run clock. Seed + generation/catalog version supports deterministic composition but is not proof of cross-version world identity. Reject incompatible clients and compare descriptor hashes.

Authenticate privately, no credentials or secrets in public repository. No creation of external product, policy or deployment configuration without approval. Device lifecycle and microphone permission handling must be tested. Linux support after Android acceptance.

