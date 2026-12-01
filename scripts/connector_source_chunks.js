// Read-only Code Mode helper for larger problem-local text sources.
// First page: text(await sourceChunk({path:"problems/a/sims/check.lean"}));
// Later pages: supply the returned revision and blob_sha as expectedBlob.
async function sourceChunk({path, revision = null, expectedBlob = null, index = 0} = {}, client = tools) {
  const repository = "FlareZ123/sniper", api = "https://api.github.com/repos/" + repository;
  const chunkBytes = 4500, maxBytes = 524288;
  const sha = x => typeof x === "string" && /^[0-9a-f]{40}$/.test(x) && x.length === 40;
  const validPath = typeof path === "string" && path.length <= 1024 && /^problems\/[A-Za-z0-9][A-Za-z0-9_.-]*\/(?:[A-Za-z0-9][A-Za-z0-9_.-]*\/)*[A-Za-z0-9][A-Za-z0-9_.-]*$(?![\s\S])/.test(path);
  if (!validPath) throw Error("Use an exact ordinary problem-local path.");
  if ((revision !== null && !sha(revision)) || (expectedBlob !== null && !sha(expectedBlob))) throw Error("Use full lowercase commit and blob SHAs.");
  if (!Number.isSafeInteger(index) || index < 0 || index >= Math.ceil(maxBytes/chunkBytes)) throw Error("Invalid chunk index.");
  if (index > 0 && (!revision || !expectedBlob)) throw Error("Continuation requires the original revision and expectedBlob.");
  const get = async p => JSON.parse((await client.mcp__GitHub__fetch({url:api+p})).result.content);
  const tree = async (id, recursive = false) => {
    if (!sha(id)) throw Error("Invalid tree SHA.");
    const t = await get("/git/trees/" + id + (recursive ? "?recursive=1" : ""));
    if (t.sha !== id || t.truncated !== false || !Array.isArray(t.tree)) throw Error("Incomplete or inconsistent tree at " + id);
    return t.tree;
  };
  const one = (entries, name) => {
    const matches = entries.filter(e => e.path === name);
    if (matches.length !== 1) throw Error("Missing or ambiguous tracked path: " + name);
    return matches[0];
  };
  const rev = revision || (await get("/git/ref/heads/main")).object.sha;
  if (!sha(rev)) throw Error("Invalid branch head.");
  const c = await get("/git/commits/" + rev);
  if (c.sha !== rev || !sha(c.tree?.sha)) throw Error("Invalid commit response.");
  const [, slug, ...relative] = path.split("/");
  const problems = one(await tree(c.tree.sha), "problems");
  if (problems.type !== "tree") throw Error("No problems directory.");
  const problem = one(await tree(problems.sha), slug);
  if (problem.type !== "tree") throw Error("No exact problem directory.");
  const e = one(await tree(problem.sha, true), relative.join("/"));
  if (e.type !== "blob" || !["100644", "100755"].includes(e.mode) || !sha(e.sha) || !Number.isSafeInteger(e.size) || e.size < 0) throw Error("Not an ordinary tracked source.");
  if (expectedBlob !== null && expectedBlob !== e.sha) throw Error("Review pin differs: " + e.sha);
  if (e.size > maxBytes) throw Error("Source exceeds 512 KiB; use a checkout or CI.");
  const total = Math.max(1, Math.ceil(e.size/chunkBytes));
  if (index >= total) throw Error("Chunk index outside source.");
  const f = (await client.mcp__GitHub__fetch_file({repository_full_name:repository,path,ref:rev,encoding:"base64"})).result;
  if (f.sha !== e.sha || f.encoding !== "base64" || typeof f.content !== "string" || f.git_lfs_pointer) throw Error("Inconsistent or unsupported blob.");
  const b = f.content.replace(/[\r\n]/g, "");
  // Avoid a potentially deep repeated-group regex on a large base64 string.
  const pad = b.endsWith("==") ? 2 : b.endsWith("=") ? 1 : 0;
  if (b.length % 4 || /[^A-Za-z0-9+/]/.test(b.slice(0,b.length-pad)) || b.length/4*3-pad !== e.size) throw Error("Invalid or truncated base64.");
  const start = index*chunkBytes/3*4;
  return {schema:"sniper-problem-source-chunk-v1",repository,revision:rev,path,blob_sha:e.sha,size:e.size,chunk_bytes:chunkBytes,index,total_chunks:total,content_base64:b.slice(start,start+chunkBytes/3*4)};
}
if (typeof module !== "undefined") module.exports = {sourceChunk};
