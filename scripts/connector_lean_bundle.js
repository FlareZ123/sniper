// Read-only Code Mode helpers. Paste all three functions into Code Mode.
// text(await leanReplayBundle({files:[{path:"problems/a/sims/check.lean"}]}));
// text(await problemSourceBundle({files:[{path:"problems/a/sims/check.py"}]}));
// Transfer the JSON verbatim. Lean uses replay_lean.py --bundle;
// other text uses materialize_source_bundle.py, which never executes sources.
async function bundleProblemFiles({files, revision = null, maxBytes = 6000} = {}, client = tools, leanOnly = true) {
  const repository = "FlareZ123/sniper";
  const api = "https://api.github.com/repos/" + repository;
  const sha = x => typeof x === "string" && x.length === 40 && /^[0-9a-f]{40}$/.test(x);
  const valid = x => typeof x === "string" && /^problems\/[A-Za-z0-9][A-Za-z0-9_.-]*\/(?:[A-Za-z0-9][A-Za-z0-9_.-]*\/)*[A-Za-z0-9][A-Za-z0-9_.-]*$(?![\s\S])/.test(x) && (!leanOnly || x.endsWith(".lean"));
  if (!Array.isArray(files) || files.length < 1 || files.length > 4 || files.some(x => !x || !valid(x.path) || (x.expectedBlob !== undefined && !sha(x.expectedBlob)))) throw new Error("Select 1-4 exact problem-local " + (leanOnly ? ".lean" : "text") + " paths; expectedBlob must be a full lowercase blob SHA.");
  const paths = files.map(x => x.path), slug = paths[0].split("/")[1];
  if (new Set(paths).size !== paths.length || paths.some(p => p.split("/")[1] !== slug)) throw new Error("Use distinct paths from one problem directory.");
  if (revision !== null && !sha(revision)) throw new Error("revision must be a full lowercase commit SHA.");
  if (!Number.isSafeInteger(maxBytes) || maxBytes < 1 || maxBytes > 8000) throw new Error("maxBytes must be 1..8000; use a checkout or CI for larger sources.");
  const get = async path => JSON.parse((await client.mcp__GitHub__fetch({url:api+path})).result.content);
  const tree = async (id, recursive = false) => {
    const t = await get("/git/trees/" + id + (recursive ? "?recursive=1" : ""));
    if (t.truncated !== false || !Array.isArray(t.tree)) throw new Error("Incomplete Git tree at " + id);
    return t.tree;
  };
  const rev = revision || (await get("/git/ref/heads/main")).object.sha;
  if (!sha(rev)) throw new Error("Invalid branch head.");
  const commit = await get("/git/commits/" + rev);
  if (commit.sha !== rev || !sha(commit.tree?.sha)) throw new Error("Invalid commit response.");
  const root = await tree(commit.tree.sha);
  const problems = root.find(e=>e.path==="problems" && e.type==="tree");
  if (!problems) throw new Error("No problems directory at " + rev);
  const problem = (await tree(problems.sha)).find(e=>e.path===slug && e.type==="tree");
  if (!problem) throw new Error("No exact problem directory at " + rev);
  const entries = new Map((await tree(problem.sha,true)).map(e=>["problems/"+slug+"/"+e.path,e]));
  const selected = files.map(f=> {
    const e=entries.get(f.path);
    if (!e || e.type!=="blob" || !["100644","100755"].includes(e.mode) || !sha(e.sha) || !Number.isSafeInteger(e.size) || e.size<0) throw new Error("Not an ordinary tracked source: "+f.path);
    if (f.expectedBlob !== undefined && f.expectedBlob!==e.sha) throw new Error("Review pin differs for "+f.path+": "+e.sha);
    return {...e,path:f.path};
  });
  if (selected.reduce((sum,e)=>sum+e.size,0)>maxBytes) throw new Error("Selection exceeds maxBytes; reduce selection or use a checkout or CI.");
  const output=[];
  for (const e of selected) {
    const f=(await client.mcp__GitHub__fetch_file({repository_full_name:repository,path:e.path,ref:rev,encoding:"base64"})).result;
    if (f.sha!==e.sha || f.encoding!=="base64" || typeof f.content!=="string" || f.git_lfs_pointer) throw new Error("Inconsistent or unsupported blob: "+e.path);
    const b=f.content.replace(/[\r\n]/g,"");
    if (!/^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$/.test(b) || b.length/4*3-(b.endsWith("==")?2:b.endsWith("=")?1:0)!==e.size) throw new Error("Invalid or truncated base64: "+e.path);
    output.push({path:e.path,blob_sha:e.sha,size:e.size,content_base64:b});
  }
  return {schema:leanOnly?"sniper-lean-replay-bundle-v1":"sniper-problem-source-bundle-v1",repository,revision:rev,files:output};
}
async function leanReplayBundle(options = {}, client = tools) {
  return bundleProblemFiles(options, client, true);
}
async function problemSourceBundle(options = {}, client = tools) {
  return bundleProblemFiles(options, client, false);
}
if (typeof module !== "undefined") module.exports = {leanReplayBundle, problemSourceBundle};
