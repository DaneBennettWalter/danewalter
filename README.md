# danewalter.com

Personal site for Dane Bennett Walter. The generator is x86-64 assembly and C. It emits the static HTML that GitHub Pages serves at danewalter.com.

```bash
make
```

Output lands in `dist/`. GitHub Actions builds that output and deploys it to Pages. Keep `CNAME` set to `danewalter.com`.
