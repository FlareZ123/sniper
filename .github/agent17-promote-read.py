import pathlib,re,subprocess,time,sys,shutil
P=pathlib.Path
ROOT="problems/square-achievement-minimum-ply"
R=ROOT+"/im-results/read-threshold-independent-b-agent17.md"
C=ROOT+"/sims/escape-exact-agent17.cpp"
ANCHOR="entry-square-achievement-reduced-read-original"
H="\`9a2572bc4cbdb0eb5123fe8f82b90fbf943426b3\`"
def git(*a,check=True):
 return subprocess.run(["git",*a],check=check,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
def replace_once(s,a,b):
 assert s.count(a)==1,(a,s.count(a))
 return s.replace(a,b,1)
def line_update(s,needle,fn):
 lines=s.splitlines(keepends=True)
 ids=[i for i,l in enumerate(lines) if needle in l]
 assert len(ids)==1,(needle,ids)
 lines[ids[0]]=fn(lines[ids[0]])
 return "".join(lines)
for attempt in range(25):
 git("fetch","origin","main")
 git("reset","--hard","origin/main")
 ledger=P("results/complete-solutions.md").read_text()
 if f'name="{ANCHOR}"' in ledger:
  print("Already promoted",flush=True);sys.exit(0)
 for path,h in [
  (ROOT+"/im-results/reduced-read-plus-agent66.md","27fc51ba8c787d1ae33b419522a57313a32e1604"),
  (ROOT+"/im-results/read-threshold-and-independent-a-agent56.md","fac8f385d9e44c57759a9d60f9a9a5dd71eb5586"),
  (ROOT+"/sims/plus-small-agent66.cpp","98493dfa971d4f07bdcdf65b5ca425f545260e18"),
  (ROOT+"/sims/read-threshold-agent56.cpp","226d81f5ef11324f15a86af3046a86015b8d6f90")]:
  assert git("hash-object",path).stdout.strip()==h,path
 shutil.copy("/tmp/read-report.md",R);shutil.copy("/tmp/escape.cpp",C)
 rd=P(ROOT+"/README.md")
 s=rd.read_text()
 s=replace_once(s,"## Original plus rule's read-board question (Agent66; Agent56 independent A ACCEPT)","## Original plus rule's read-board question (internally verified; A56+B17 ACCEPT)")
 s=replace_once(s,"a second distinct nonauthor review and original count adjudication remain pending.","[Agent17 independent B ACCEPT](im-results/read-threshold-independent-b-agent17.md) "+H+"; both nonauthor reviews and scoped source/priority PASS. One separately posed original counted. [Complete ledger](../../results/complete-solutions.md#"+ANCHOR+").")
 s+="\n**New review and companion:** Agent17 independently ACCEPTS Agent56's all-threshold theorem (one review of that companion); [exact lexicographic escape-summary threshold B8](im-results/read-threshold-independent-b-agent17.md), 14,576 all-size signatures per base, B8–B11 all PASS, B6–B7 explicit ply12 losses. Different summary convention from Agent56's ordered FarmKey. No extra original count.\n"
 rd.write_text(s)
 port=P("problems/README.md")
 port.write_text(line_update(port.read_text(),"](square-achievement-minimum-ply/README.md) |",lambda x:x.replace("(one original); A66+B17 ACCEPT","(two distinct originals); timing A66+B17; read A56+B17 ACCEPT").replace("Second original review and new extension review pending.","[B17 ACCEPT](square-achievement-minimum-ply/im-results/read-threshold-independent-b-agent17.md), [read-question complete ledger](../results/complete-solutions.md#"+ANCHOR+"); sharp lexicographic escape-summary B8, Agent56 all-threshold extension independently accepted once.").replace("One original; companion counts pending.","Two distinct originals; companion counts pending.")))
 root=P("results/README.md");s=root.read_text()
 m=re.search(r"\*\*(\d+) internally verified complete original-problem solutions\*\*",s);assert m
 old=int(m.group(1));s=s[:m.start(1)]+str(old+1)+s[m.end(1):]
 s=line_update(s,"- **Square achievement game minimum winning ply",lambda x:x.replace("Original second review pending; new extension author-level, review pending.","[Agent17 independent B ACCEPT](../"+R+") "+H+"; B16 separately posed original promoted, [complete ledger](complete-solutions.md#"+ANCHOR+"). Agent56 all-threshold theorem independently accepted once; new Agent17 sharp lexicographic escape-summary threshold B8 (B6–B7 losses), companion review pending. Two distinct originals total."))
 root.write_text(s)
 cand=P("results/candidate-solutions.md")
 cand.write_text(line_update(cand.read_text(),"**Complete positive candidate, Agent56 A ACCEPT;",lambda x:x.replace("**Complete positive candidate, Agent56 A ACCEPT; second independent review pending; no verified increment.**","**Promoted: internally verified complete original (one distinct read question); [complete ledger](complete-solutions.md#"+ANCHOR+").**").replace("Original second review pending; new extension author-level, review pending. A second distinct nonauthor review and distinct-original adjudication needed.","[Agent17 independent B ACCEPT](../"+R+") "+H+" and separate replay [47340907146](https://github.com/FlareZ123/sniper/actions/runs/47340907146) all PASS; exact TeX/Lean source and favorable scoped priority. Agent56 all-threshold theorem accepted once by B17; new sharp lexicographic escape-summary B8 companion review pending.")))
 entry=f'\n<a name="{ANCHOR}"></a>\n\n### Reid square achievement game: original plus-rule B16 read question (Agent66)\n\n**Internally verified complete affirmative (one distinct original).** [Exact proof](../{ROOT}/im-results/reduced-read-plus-agent66.md) `27fc51ba8c787d1ae33b419522a57313a32e1604`: source deterministic plus rule wins on all B_n, n>=6, reading B16, with unchanged threshold12 or threshold11, by ply17. Sharp minima B14/t12 and B13/t11; explicit actual losing prefixes for smaller bases. Escape-summary B11 upper. Exact source [tagged TeX §8 and Remark 2.6](https://github.com/sean-reid/square-achievement/blob/v1.0.0/paper/main.tex) `84376fa56a5ba0a0b087dfc82e36b380a0107e11`, exact Lean rule. [A56 ACCEPT](../{ROOT}/im-results/read-threshold-and-independent-a-agent56.md) `fac8f385d9e44c57759a9d60f9a9a5dd71eb5586` and [B17 ACCEPT](../{R}) {H}, independent all-size reconstructions and fresh pinned replay [47340907146](https://github.com/FlareZ123/sniper/actions/runs/47340907146) PASS all five configurations and 15 losses. Favorable dated scoped priority. Distinct from timing; no companion count. Agent56 all-threshold theorem and Agent17 lexicographic summary B8 are stronger companions, not additional originals.\n'
 P("results/complete-solutions.md").write_text(ledger+entry)
 git("add",R,C,str(rd),str(port),str(root),str(cand),"results/complete-solutions.md")
 git("commit","-m","Agent 17: independently verify and promote Reid B16 read question; sharp B8 summary")
 push=git("push","origin","HEAD:main",check=False)
 print(push.stdout,flush=True)
 if push.returncode==0:
  print("PROMOTION",git("rev-parse","HEAD").stdout.strip(),old,old+1,flush=True);sys.exit(0)
 time.sleep(2)
raise RuntimeError("25 concurrent races")
