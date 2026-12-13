"""Check a book note's grid and chapter coverage.

Usage: python3 check_book.py "<path to the book note>"
Exits 1 and lists every problem found.
"""

import re
import sys


def check(text: str) -> list[str]:
    """Return problems in a book note; an empty list means it passes."""
    problems = []
    progress = int(re.search(r"^progress:\s*(\d+)", text, re.M).group(1))
    shorts = dict(re.findall(r"^\| `#([\w-]+)` \| (\w+) \|", text, re.M))
    if len(set(shorts.values())) != len(shorts):
        problems.append("short names are not unique")

    cols = [c.strip() for c in re.search(r"^\| ch \|(.+)\|$", text, re.M).group(1).split("|")]
    if sorted(cols) != sorted(shorts.values()):
        problems.append(f"grid columns {cols} differ from theme short names {list(shorts.values())}")

    grid = {}
    for ch, row in re.findall(r"^\| ch(\d+) \|(.+)\|$", text, re.M):
        cells = [c.strip() for c in row.split("|")]
        grid[int(ch)] = {cols[i] for i, c in enumerate(cells) if c == "✓"}
    grid = {ch: ticks for ch, ticks in grid.items() if ticks}

    labels = {}
    questions = text.split("## Questions", 1)[1].split("## Come back to these", 1)[0]
    for section in re.split(r"^### ", questions, flags=re.M)[1:]:
        tag = re.search(r"`#([\w-]+)`", section).group(1)
        for ch in re.findall(r"^- \*\*ch(\d+)\*\*", section, re.M):
            labels.setdefault(int(ch), set()).add(shorts.get(tag, f"#{tag}?"))

    if grid != labels:
        for ch in sorted(set(grid) | set(labels)):
            if grid.get(ch, set()) != labels.get(ch, set()):
                problems.append(
                    f"ch {ch}: grid {sorted(grid.get(ch, set()))} vs questions {sorted(labels.get(ch, set()))}"
                )
    missing = [ch for ch in range(1, progress + 1) if ch not in labels]
    if missing:
        problems.append(f"chapters with no question: {missing}")
    ahead = [ch for ch in labels if ch > progress]
    if ahead:
        problems.append(f"questions past progress {progress}: chapters {sorted(ahead)}")
    return problems


if __name__ == "__main__":
    found = check(open(sys.argv[1], encoding="utf-8").read())
    print("\n".join(found) or "ok")
    sys.exit(1 if found else 0)
