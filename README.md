# Essentials Skills Pack

A curated pack of essential Claude Code skills, maintained by [AI-Essentials](https://github.com/AI-Essentials).

## Install

Install the whole pack:

```bash
npx skills add AI-Essentials/essentials-skills
```

Or install a single skill:

```bash
npx skills add AI-Essentials/essentials-skills --skill teach
```

## Skills

| Skill | Description | Credit |
|-------|-------------|--------|
| [teach](skills/teach/) | Stateful teaching workspace — learn any skill or concept over multiple sessions with missions, lessons, learning records, and reference sheets. Invoke with `/teach`. | [Matt Pocock](https://github.com/mattpocock/skills) (MIT) |

## Structure

```
skills/
  <skill-name>/
    SKILL.md        # skill definition (frontmatter: name, description)
    ...             # supporting reference files
```

## License

Each skill carries its own license file. The `teach` skill is MIT-licensed, © Matt Pocock.
