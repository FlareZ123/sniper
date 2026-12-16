#!/usr/bin/env python3
"""Build the pinned Agent 5 equality census for the order-20 frontier.

The source is not edited in place. This patch raises the target order to 20
and, instead of stopping at the first nontraceable maximal mask, checks the
separator obstruction forced by the reviewed h=2 equality theorem. A graph
that is nontraceable but fails this exact obstruction test is emitted as a
counterexample. The original source blob is pinned to make the experiment
reproducible.
"""
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT / "problems/locally-linear-nontraceable-sharpness/sims/EqualityCensus5.cpp"
EXPECTED_BLOB = "2535ce3620d43ef08f9245896f488c2c8647b8f1"

actual = subprocess.check_output(
    ["git", "hash-object", str(SOURCE)], text=True
).strip()
if actual != EXPECTED_BLOB:
    raise SystemExit(
        f"pinned source mismatch: expected {EXPECTED_BLOB}, got {actual}"
    )

text = SOURCE.read_text(encoding="utf-8")


def replace_once(old: str, new: str) -> None:
    global text
    count = text.count(old)
    if count != 1:
        raise SystemExit(f"expected exactly one patch anchor, found {count}: {old[:100]!r}")
    text = text.replace(old, new, 1)


replace_once(
    "int maxn=19;bool found=false;int currentn=0;int shard=0, nshards=1, shape=0;bool dedup=true;\n"
    "unordered_set<string> seen;\n"
    "vector<int> maxmasks;",
    "int maxn=20;bool found=false;int currentn=0;int shard=0, nshards=1, shape=0;bool dedup=true;\n"
    "unordered_set<string> seen;\n"
    "vector<int> maxmasks;\n"
    "uint64_t nontraceable=0, obstruction=0;"
)

replace_once(
    "void test(const Candidate &C){",
    """bool hasObstruction(const G&g){
 if(g.n()!=20)return false;
 Mask S=0;
 int degree2=0;
 for(int v=0;v<20;v++)if(__builtin_popcount(g.a[v])==2){
  degree2++;
  S|=g.a[v];
 }
 // At n=20,m=43 the separator theorem forces exactly six degree-two
 // singleton components, and their six distinct neighbors are S.
 if(degree2!=6||__builtin_popcount(S)!=6)return false;
 Mask rem=((1u<<20)-1)&~S;
 int components=0;
 while(rem){
  Mask todo=rem&-rem;
  components++;
  while(todo){
   int v=__builtin_ctz(todo);
   todo&=todo-1;
   if(!(rem>>v&1u))continue;
   rem&=~(1u<<v);
   todo|=g.a[v]&rem;
  }
 }
 return components>=8;
}
void test(const Candidate &C){"""
)

replace_once(
    '  if(!findPath(g,p)){\n'
    '    if(g.hamilton())throw runtime_error("DFS false rejection");\n'
    '    cerr<<"NONTRACEABLE core="<<n<<" ears="<<kmax<<" tests="<<tests<<"\\n";g.print();found=true;return;\n'
    '  }',
    '  if(!findPath(g,p)){\n'
    '    if(g.hamilton())throw runtime_error("DFS false rejection");\n'
    '    nontraceable++;\n'
    '    if(!hasObstruction(g)){\n'
    '      cerr<<"COUNTEREXAMPLE core="<<n<<" ears="<<kmax<<" tests="<<tests<<"\\n";g.print();found=true;return;\n'
    '    }\n'
    '    obstruction++;\n'
    '    pending.pop_back();\n'
    '    continue;\n'
    '  }'
)

replace_once(
    'if(lo<12||hi<lo||hi>maxn||maxn>19||nshards<1||shard<0||shard>=nshards)',
    'if(lo<12||hi<lo||hi>maxn||maxn>20||nshards<1||shard<0||shard>=nshards)'
)

replace_once(
    'cerr<<"DONE raw="<<raw<<" valid="<<valid<<" distinct="<<uniqueG<<" path searches="<<tests<<" masks covered="<<masksCovered<<" found="<<found<<"\\n";return found?2:0;',
    'cerr<<"DONE raw="<<raw<<" valid="<<valid<<" distinct="<<uniqueG<<" path searches="<<tests<<" masks covered="<<masksCovered<<" nontraceable="<<nontraceable<<" obstruction="<<obstruction<<" found="<<found<<"\\n";return found?2:0;'
)

output = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("/tmp/EqualityCensus20.cpp")
output.write_text(text, encoding="utf-8")
print(f"patched {SOURCE} ({EXPECTED_BLOB}) -> {output}")
