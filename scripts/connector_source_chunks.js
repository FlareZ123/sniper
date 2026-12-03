// Read-only Code Mode helper for larger problem-local text sources.
// First page: text(await sourceChunk({path:"problems/a/sims/check.lean"}));
// Later pages: supply the returned revision and blob_sha as expectedBlob.
async function sourceChunk({path, revision = null, expectedBlob = null, index = 0} = {}, client = tools) {
  const repository = "FlareZ123/sniper", api = "https://api.github.com/repos/" + repository;
  const chunkBytes = 4500, maxBytes = 524288;
  const sha = x => typeof x === "string" && /^[0-9a-f]{40}$/.test(x) && x.length === 40;
  const validPath = typeof path === "string" && path.length <= 1024 && path.split("/").length <= 20 && /^problems\/[A-Za-z0-9][A-Za-z0-9_.-]*\/(?:[A-Za-z0-9][A-Za-z0-9_.-]*\/)*[A-Za-z0-9][A-Za-z0-9_.-]*$(?![\s\S])/.test(path);
  if (!validPath) throw Error("Use an exact ordinary problem-local path.");
  if ((revision !== null && !sha(revision)) || (expectedBlob !== null && !sha(expectedBlob))) throw Error("Use full lowercase commit and blob SHAs.");
  if (!Number.isSafeInteger(index) || index < 0 || index >= Math.ceil(maxBytes/chunkBytes)) throw Error("Invalid chunk index.");
  if (index > 0 && (!revision || !expectedBlob)) throw Error("Continuation requires the original revision and expectedBlob.");
  const get = async p => JSON.parse((await client.mcp__GitHub__fetch({url:api+p})).result.content);
  const tree = async id => {
    if (!sha(id)) throw Error("Invalid tree SHA.");
    const t = await get("/git/trees/" + id);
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
  // Exact direct-tree descent avoids huge or truncated recursive problem inventories.
  const parts=path.split("/");
  let dir=c.tree.sha;
  for(const name of parts.slice(0,-1)) {
    const parent=one(await tree(dir),name);
    if(parent.type!=="tree" || parent.mode!=="040000" || !sha(parent.sha)) throw Error("Not a tracked directory: "+name);
    dir=parent.sha;
  }
  const e=one(await tree(dir),parts[parts.length-1]);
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
  const alphabet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
  if((pad===2&&(alphabet.indexOf(b[b.length-3])&15)!==0)||(pad===1&&(alphabet.indexOf(b[b.length-2])&3)!==0)) throw Error("Noncanonical base64 padding.");
  const start = index*chunkBytes/3*4;
  return {schema:"sniper-problem-source-chunk-v1",repository,revision:rev,path,blob_sha:e.sha,size:e.size,chunk_bytes:chunkBytes,index,total_chunks:total,content_base64:b.slice(start,start+chunkBytes/3*4)};
}
async function sourceChunkContinuation({firstPage,index,allowEquivalentHead=false}={},client=tools) {
  // firstPage must be the actual index-0 result of sourceChunk, not a fabricated pin.
  const repository="FlareZ123/sniper",schema="sniper-problem-source-chunk-v1",chunk=4500,max=524288;
  const sha=x=>typeof x==="string"&&/^[0-9a-f]{40}$/.test(x);
  const p=firstPage;
  const validPath=x=>typeof x==="string"&&x.length<=1024&&x.split("/").length<=20&&/^problems\/[A-Za-z0-9][A-Za-z0-9_.-]*\/(?:[A-Za-z0-9][A-Za-z0-9_.-]*\/)*[A-Za-z0-9][A-Za-z0-9_.-]*$(?![\s\S])/.test(x);
  if(!p||p.schema!==schema||p.repository!==repository||!validPath(p.path)||!sha(p.revision)||!sha(p.blob_sha)||p.index!==0||p.chunk_bytes!==chunk||!Number.isSafeInteger(p.size)||p.size<=chunk||p.size>max||p.total_chunks!==Math.ceil(p.size/chunk)||typeof p.content_base64!=="string"||p.content_base64.length!==chunk/3*4||/[^A-Za-z0-9+/]/.test(p.content_base64))throw Error("Supply the original complete index-0 sourceChunk page for a multipage source.");
  if(!Number.isSafeInteger(index)||index<1||index>=p.total_chunks||typeof allowEquivalentHead!=="boolean")throw Error("Invalid continuation index or fallback option.");
  const fetchAt=async ref=>(await client.mcp__GitHub__fetch_file({repository_full_name:repository,path:p.path,ref,encoding:"base64"})).result;
  let f;
  try {f=await fetchAt(p.revision);}
  catch(e) {
    if(!allowEquivalentHead||!/404|NOT_FOUND|No commit found/i.test(String(e)))throw e;
    const h=JSON.parse((await client.mcp__GitHub__fetch({url:`https://api.github.com/repos/${repository}/git/ref/heads/main`})).result.content).object.sha;
    if(!sha(h)||h===p.revision)throw Error("Original revision unavailable and no distinct fresh head.");
    f=await fetchAt(h);
  }
  if(!f||f.sha!==p.blob_sha||f.encoding!=="base64"||typeof f.content!=="string"||f.git_lfs_pointer)throw Error("Continuation blob differs or is unsupported; do not mix pages.");
  const b=f.content.replace(/[\r\n]/g,""),pad=b.endsWith("==")?2:b.endsWith("=")?1:0;
  if(b.length%4||/[^A-Za-z0-9+/]/.test(b.slice(0,b.length-pad))||b.length/4*3-pad!==p.size||!b.startsWith(p.content_base64))throw Error("Invalid base64, size, or first-page prefix; do not mix pages.");
  // A noncanonical final quantum must not be transported as valid base64.
  const alphabet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
  if((pad===2&&(alphabet.indexOf(b[b.length-3])&15)!==0)||(pad===1&&(alphabet.indexOf(b[b.length-2])&3)!==0))throw Error("Noncanonical base64 padding.");
  const start=index*chunk/3*4;
  return {schema,repository,revision:p.revision,path:p.path,blob_sha:p.blob_sha,size:p.size,chunk_bytes:chunk,index,total_chunks:p.total_chunks,content_base64:b.slice(start,start+chunk/3*4)};
}
async function pinnedSourceChunkContinuation({firstPage,index}={},client=tools,
  identity=typeof gitTextBlobIdentity==="function"?gitTextBlobIdentity:null,
  continuePage=typeof sourceChunkContinuation==="function"?sourceChunkContinuation:null) {
  if(typeof identity!=="function"||typeof continuePage!=="function")
    throw Error("Include gitTextBlobIdentity from connector_index_snapshot.js and sourceChunkContinuation.");
  // Reuse the ordinary continuation's first-page, index, size, base64 and prefix checks.
  // The adapter ignores the historical path/ref for transport only; its output retains
  // the original revision and blob from the validated first page.
  return continuePage({firstPage,index},{
    async mcp__GitHub__fetch_file() {
      const repository="FlareZ123/sniper",blob=firstPage.blob_sha;
      const response=await client.mcp__GitHub__fetch_blob({repository_full_name:repository,blob_sha:blob});
      const content=response.result?.content;
      if(typeof content!=="string"||content.includes("\0")||content.startsWith("version https://git-lfs.github.com/spec/v1"))
        throw Error("Not ordinary UTF-8 blob text.");
      if(content.length>524288)throw Error("Blob exceeds the source transport bound.");
      const actual=identity(content);
      if(actual.sha!==blob||actual.size!==firstPage.size)
        throw Error("Immutable blob hash or size mismatch; do not mix pages.");
      // Code Mode has no Buffer, TextEncoder or btoa. Encode exact UTF-8 bytes
      // before selecting the ordinary fixed-width base64 page.
      const bytes=[];
      for(const ch of content){
        const p=ch.codePointAt(0);
        if(p>=0xd800&&p<=0xdfff)throw Error("Unpaired surrogate in blob text.");
        if(p<0x80)bytes.push(p);
        else if(p<0x800)bytes.push(0xc0|(p>>6),0x80|(p&63));
        else if(p<0x10000)bytes.push(0xe0|(p>>12),0x80|((p>>6)&63),0x80|(p&63));
        else bytes.push(0xf0|(p>>18),0x80|((p>>12)&63),0x80|((p>>6)&63),0x80|(p&63));
      }
      if(bytes.length!==actual.size)throw Error("UTF-8 byte count mismatch.");
      const alphabet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
      let base64="";
      for(let i=0;i<bytes.length;i+=3){
        const a=bytes[i],b=bytes[i+1]??0,c=bytes[i+2]??0;
        base64+=alphabet[a>>2]+alphabet[((a&3)<<4)|(b>>4)]+
          (i+1<bytes.length?alphabet[((b&15)<<2)|(c>>6)]:"=")+
          (i+2<bytes.length?alphabet[c&63]:"=");
      }
      return {result:{sha:blob,encoding:"base64",content:base64,git_lfs_pointer:false}};
    }
  });
}
if (typeof module !== "undefined") module.exports = {sourceChunk,sourceChunkContinuation,pinnedSourceChunkContinuation};
