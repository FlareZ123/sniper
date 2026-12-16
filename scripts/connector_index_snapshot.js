// Optional read-only Code Mode helper for canonical index text, including large blobs.
// Paste the four functions together; see docs/research-lookup.md.
// Do not print the entire returned content; use it in a bounded locator.

function isCanonicalIndexPath(path) {
  return typeof path === "string" && [
    "problems/README.md", "results/README.md", "results/complete-solutions.md",
    "results/candidate-solutions.md", "results/partial-results.md",
    "results/extended-synthesis.md", "results/current-findings-detail.md"
  ].includes(path);
}

function gitTextBlobIdentity(content,{maxBytes=4*1024*1024}={}) {
  if (typeof content !== "string") throw Error("Expected UTF-8 text");
  if (!Number.isSafeInteger(maxBytes) || maxBytes<1 || maxBytes>16*1024*1024)
    throw Error("Invalid Git text identity byte bound (maximum 16 MiB)");
  const limitError=()=>Error(`Index exceeds ${maxBytes/(1024*1024)} MiB safety bound`);
  if (content.length > maxBytes) throw limitError();
  let size = 0;
  for (const ch of content) {
    const cp = ch.codePointAt(0);
    if (cp >= 0xd800 && cp <= 0xdfff) throw Error("Unpaired surrogate in decoded text");
    size += cp < 0x80 ? 1 : cp < 0x800 ? 2 : cp < 0x10000 ? 3 : 4;
  }
  if (size > maxBytes) throw limitError();
  // SHA-1 over exactly the Git object header followed by the UTF-8 bytes.
  // This is a Git object identity check, not a cryptographic security claim.
  const header = "blob " + size + "\0", length = header.length + size;
  const bytes = new Uint8Array(Math.ceil((length + 9) / 64) * 64);
  let p = 0;
  for (const ch of header) bytes[p++] = ch.charCodeAt(0);
  for (const ch of content) {
    const cp = ch.codePointAt(0);
    if (cp < 0x80) bytes[p++] = cp;
    else if (cp < 0x800) {
      bytes[p++] = 0xc0 | (cp >>> 6);
      bytes[p++] = 0x80 | (cp & 63);
    } else if (cp < 0x10000) {
      bytes[p++] = 0xe0 | (cp >>> 12);
      bytes[p++] = 0x80 | ((cp >>> 6) & 63);
      bytes[p++] = 0x80 | (cp & 63);
    } else {
      bytes[p++] = 0xf0 | (cp >>> 18);
      bytes[p++] = 0x80 | ((cp >>> 12) & 63);
      bytes[p++] = 0x80 | ((cp >>> 6) & 63);
      bytes[p++] = 0x80 | (cp & 63);
    }
  }
  bytes[length] = 0x80;
  const view = new DataView(bytes.buffer);
  view.setUint32(bytes.length - 8, Math.floor(length * 8 / 2**32), false);
  view.setUint32(bytes.length - 4, (length * 8) >>> 0, false);
  const rol = (x, n) => ((x << n) | (x >>> (32 - n))) >>> 0;
  const w = new Uint32Array(80);
  const h = [0x67452301, 0xefcdab89, 0x98badcfe, 0x10325476, 0xc3d2e1f0];
  for (let block = 0; block < bytes.length; block += 64) {
    for (let i = 0; i < 16; i++) w[i] = view.getUint32(block + 4*i, false);
    for (let i = 16; i < 80; i++) w[i] = rol(w[i-3] ^ w[i-8] ^ w[i-14] ^ w[i-16], 1);
    let [a,b,c,d,e] = h;
    for (let i = 0; i < 80; i++) {
      let f, k;
      if (i < 20) { f = (b & c) | (~b & d); k = 0x5a827999; }
      else if (i < 40) { f = b ^ c ^ d; k = 0x6ed9eba1; }
      else if (i < 60) { f = (b & c) | (b & d) | (c & d); k = 0x8f1bbcdc; }
      else { f = b ^ c ^ d; k = 0xca62c1d6; }
      const t = (rol(a,5) + (f >>> 0) + e + k + w[i]) >>> 0;
      e=d; d=c; c=rol(b,30); b=a; a=t;
    }
    [a,b,c,d,e].forEach((v,i) => { h[i] = (h[i]+v) >>> 0; });
  }
  return {size, sha: h.map(v => v.toString(16).padStart(8,"0")).join("")};
}

async function canonicalIndexSnapshot({path,revision=null,expectedBlob=null,transport="auto",rangeLines=512}={},client=tools) {
  const repository = "FlareZ123/sniper", api = "https://api.github.com/repos/" + repository;
  const shaOK = s => typeof s === "string" && /^[0-9a-f]{40}$/i.test(s);
  if (!isCanonicalIndexPath(path)) throw Error("Use an exact canonical portfolio/results index path");
  if ((revision !== null && !shaOK(revision)) || (expectedBlob !== null && !shaOK(expectedBlob)))
    throw Error("Use full immutable commit and blob SHAs");
  if (!["blob","ranges","auto"].includes(transport)) throw Error("Snapshot transport must be blob, ranges or auto");
  if (!Number.isSafeInteger(rangeLines) || rangeLines<2 || rangeLines>1024)
    throw Error("rangeLines must be an integer in 2..1024");
  const wholeBlobBytes=4*1024*1024, maxBytes=(transport==="blob"?4:16)*1024*1024;
  const get = async suffix => JSON.parse((await client.mcp__GitHub__fetch({url:api+suffix})).result.content);
  const rev = (revision ?? (await get("/git/ref/heads/main")).object?.sha)?.toLowerCase();
  if (!shaOK(rev)) throw Error("Invalid branch revision");
  const c = await get("/git/commits/"+rev);
  if (c.sha !== rev || !shaOK(c.tree?.sha)) throw Error("Unexpected commit response");
  async function entry(treeSha,name) {
    const t = await get("/git/trees/"+treeSha);
    if (t.sha !== treeSha || t.truncated !== false || !Array.isArray(t.tree)) throw Error("Incomplete or inconsistent tree");
    const hits=t.tree.filter(e=>e.path===name);
    if (hits.length!==1 || !shaOK(hits[0].sha)) throw Error("Missing or ambiguous tracked entry: "+name);
    return hits[0];
  }
  const [dir,name] = path.split("/");
  const parent = await entry(c.tree.sha,dir);
  if (parent.type !== "tree" || parent.mode !== "040000") throw Error("Canonical index parent is not a directory");
  const blob = await entry(parent.sha,name);
  if (blob.type !== "blob" || !["100644","100755"].includes(blob.mode) || !Number.isSafeInteger(blob.size) || blob.size < 0)
    throw Error("Index is not an ordinary tracked blob");
  if (expectedBlob !== null && blob.sha !== expectedBlob.toLowerCase()) throw Error("Index blob changed; rerun discovery");
  if (blob.size > maxBytes) throw Error(`Index exceeds ${maxBytes/(1024*1024)} MiB safety bound; use a checkout or compact the index`);
  // Both transports must establish the same immutable Git object identity.
  // Auto never uses an unverified whole-blob response or resolves a new head.
  function verified(content,limit) {
    if (typeof content !== "string" || content.includes("\0") || content.startsWith("version https://git-lfs.github.com/spec/v1"))
      throw Error("Not ordinary UTF-8 index text");
    const identity=gitTextBlobIdentity(content,{maxBytes:limit});
    if (identity.size!==blob.size || identity.sha!==blob.sha) throw Error("Blob size or Git object hash mismatch; do not use partial/altered text");
    return {path, revision:rev, sha:blob.sha, size:blob.size, encoding:"utf-8", content};
  }
  let blobFailure=null;
  if (transport!=="ranges" && blob.size<=wholeBlobBytes) {
    try {
      const result=await client.mcp__GitHub__fetch_blob({repository_full_name:repository,blob_sha:blob.sha});
      return verified(result.result?.content,wholeBlobBytes);
    } catch (e) {
      if(transport==="blob")throw e;
      blobFailure=String(e);
    }
  }
  let content;
  try {
    // The pinned Contents range endpoint returns selected physical lines
    // joined by LF, without the final separator. Preserve all returned bytes.
    // The tree size determines whether a final LF is missing; the whole Git
    // object hash is the final authority, including unusual line endings.
    // No page, partial candidate, or reported SHA alone is accepted as evidence.
    const pages=[];
    let bytes=0;
    for(let page=0;page<128;page++) {
      const first=page*rangeLines+1;
      const response=await client.mcp__GitHub__fetch_file({
        repository_full_name:repository,path,ref:rev,encoding:"utf-8",start_line:first,end_line:first+rangeLines-1
      });
      const f=response.result, chunk=f?.content;
      if(typeof chunk!=="string"||f.encoding!=="utf-8"||f.sha!==blob.sha||f.git_lfs_pointer||
         chunk.includes("\0")||(page===0&&chunk.startsWith("version https://git-lfs.github.com/spec/v1")))
        throw Error("Incomplete, nontext or wrong-blob range response at line "+first);
      let lines=1, chunkBytes=0;
      for(const ch of chunk) {
        const cp=ch.codePointAt(0);
        if(cp>=0xd800&&cp<=0xdfff)throw Error("Unpaired surrogate in decoded range text");
        if(cp===10)lines++;
        chunkBytes+=cp<0x80?1:cp<0x800?2:cp<0x10000?3:4;
      }
      if(lines>rangeLines)throw Error("Range returned too many lines at "+first);
      bytes+=chunkBytes+(page===0?0:1);
      if(bytes>blob.size)throw Error("Range reconstruction exceeds pinned blob size");
      pages.push(chunk);
      // A trailing blank line is indistinguishable from an empty EOF
      // response. Exact size plus hash, not the page length, resolves it.
      if(bytes===blob.size||bytes+1===blob.size) {
        content=pages.join("\n")+(bytes===blob.size?"":"\n");
        break;
      }
      if(lines<rangeLines)throw Error("Short range before pinned blob size; use exact blob or bounded CI lookup");
    }
    if(content===undefined)throw Error("Range page budget exhausted (128); use exact blob or bounded CI lookup");
    return verified(content,maxBytes);
  } catch(e) {
    if(blobFailure!==null)throw Error("Immutable blob read failed ("+blobFailure+"); pinned range reconstruction failed ("+String(e)+")");
    throw e;
  }
}

function canonicalIndexReader(client=tools,{transport="blob-first",rangeLines=512}={}) {
  if(!["blob-first","blob","auto","contents","ranges"].includes(transport))
    throw Error("Index reader transport must be blob-first, blob, auto, contents or ranges");
  // Default blob-first retains immutable tree evidence and automatically
  // reconstructs verified ranges when the whole blob is unavailable or too large.
  // Auto uses the inexpensive pinned Contents read only after recomputing
  // its reported Git object identity; on failure it resolves the exact tree
  // and tries the immutable blob within its 4 MiB limit, then verified ranges.
  // Contents mode checks the bytes but does not fall back.
  // This is a transport choice, not a change to write or lease preconditions.
  // Read-only adapter for locators, including the multi-source problem dossier.
  // Cache only successful immutable Git metadata within this adapter instance.
  // In-flight requests for the same object share a promise; failures are evicted.
  // Branch heads, ordinary file reads and blob contents are never cached.
  const metadata = new Map();
  const cachedClient = {
    async mcp__GitHub__fetch(args) {
      const match = /^https:\/\/api\.github\.com\/repos\/FlareZ123\/sniper\/git\/(commits|trees)\/([0-9a-f]{40})$/.exec(args.url);
      if (!match) return client.mcp__GitHub__fetch(args);
      const key = args.url;
      if (metadata.has(key)) {
        const pending = metadata.get(key);
        metadata.delete(key); metadata.set(key,pending);
        return pending;
      }
      const pending = Promise.resolve().then(async () => {
        const response = await client.mcp__GitHub__fetch(args);
        const value = JSON.parse(response.result.content);
        if (value.sha !== match[2] ||
            (match[1] === "trees" ? value.truncated !== false || !Array.isArray(value.tree) :
             !/^[0-9a-f]{40}$/.test(value.tree?.sha ?? "")))
          throw Error("Incomplete or inconsistent immutable metadata");
        return response;
      });
      metadata.set(key,pending);
      if (metadata.size > 24) metadata.delete(metadata.keys().next().value);
      pending.catch(() => { if (metadata.get(key) === pending) metadata.delete(key); });
      return pending;
    },
    mcp__GitHub__fetch_blob: args=>client.mcp__GitHub__fetch_blob(args),
    mcp__GitHub__fetch_file: args=>client.mcp__GitHub__fetch_file(args)
  };
  return {
    mcp__GitHub__fetch: args=>client.mcp__GitHub__fetch(args),
    mcp__GitHub__fetch_commit: args=>client.mcp__GitHub__fetch_commit(args),
    async mcp__GitHub__fetch_file(args) {
      const {repository_full_name,path,ref,encoding,start_line,end_line}=args;
      if (repository_full_name !== "FlareZ123/sniper" || !isCanonicalIndexPath(path) ||
          !/^[0-9a-f]{40}$/i.test(ref??"") || (encoding!=null && encoding!=="utf-8") ||
          start_line!=null || end_line!=null) return client.mcp__GitHub__fetch_file(args);
      if(transport==="auto"||transport==="contents"){
        try{
          const response=await client.mcp__GitHub__fetch_file(args);
          const f=response.result;
          if(!f||typeof f.content!=="string"||f.encoding!=="utf-8"||f.git_lfs_pointer||
              !/^[0-9a-f]{40}$/i.test(f.sha??"")||f.content.includes("\0")||
              f.content.startsWith("version https://git-lfs.github.com/spec/v1"))
            throw Error("Incomplete UTF-8 Contents index response: "+path);
          if(gitTextBlobIdentity(f.content).sha!==f.sha.toLowerCase())
            throw Error("Contents index Git object hash mismatch: "+path);
          return response;
        }catch(e){
          if(transport==="contents")throw e;
          // Discard the failed/incomplete response in its entirety. Do not
          // infer absence, reuse partial bytes, or switch to a newer revision.
        }
      }
      const f=await canonicalIndexSnapshot({path,revision:ref,transport:transport==="blob-first"?"auto":transport,rangeLines},cachedClient);
      return {result:{content:f.content,sha:f.sha,encoding:f.encoding,git_lfs_pointer:false,
        display_url:`https://github.com/FlareZ123/sniper/blob/${f.revision}/${f.path}`,display_title:path.split("/").pop()}};
    }
  };
}

// Exact historical UTF-8 blob retrieval, without a mutable path or branch lookup.
async function pinnedTextBlobPage({blob, offset=0, limit=4000}={}, client=tools) {
  const repository="FlareZ123/sniper";
  if(typeof blob!=="string"||blob.length!==40||!/^[0-9a-f]{40}$/.test(blob))
    throw Error("Use an exact lowercase 40-character Git blob SHA");
  if(!Number.isSafeInteger(offset)||offset<0||!Number.isSafeInteger(limit)||limit<1||limit>8000)
    throw Error("Use offset >= 0 and limit 1..8000 Unicode code points");
  const response=await client.mcp__GitHub__fetch_blob({repository_full_name:repository,blob_sha:blob});
  const content=response.result?.content;
  if(typeof content!=="string"||content.includes("\0")||content.startsWith("version https://git-lfs.github.com/spec/v1"))
    throw Error("Not ordinary UTF-8 blob text");
  const identity=gitTextBlobIdentity(content);
  if(identity.sha!==blob) throw Error("Git blob hash mismatch; do not use partial/altered text");
  let total=0, text="";
  for(const cp of content) {
    if(total>=offset && total-offset<limit) text+=cp;
    total++;
  }
  if(offset>total) throw Error("Offset exceeds this blob");
  return {repository,blob,size:identity.size,encoding:"utf-8",
    page:{offset,limit,total,nextOffset:offset+limit<total?offset+limit:null},text,
    note:"Exact Git blob bytes verified after UTF-8 encoding. No claim that this object is tracked at any current or historical path, or that its mathematics is correct. Concatenate pages without separators."};
}

if (typeof module !== "undefined") module.exports = {isCanonicalIndexPath,gitTextBlobIdentity,canonicalIndexSnapshot,canonicalIndexReader,pinnedTextBlobPage};
