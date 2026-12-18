// Optional dependency-free workflow YAML construction for Code Mode.
// This is a serializer, not a workflow validator or publisher. See docs/ci-push-scope.md.
function workflowYaml(mapping, {bodyOnly = false} = {}) {
  const top = new Set(["name", "run-name", "on", "permissions", "env", "defaults", "concurrency", "jobs"]);
  const isMap = v => v !== null && typeof v === "object" &&
    (Object.getPrototypeOf(v) === Object.prototype || Object.getPrototypeOf(v) === null);
  if (!isMap(mapping)) throw Error("workflow mapping required");
  const active = new Set();
  let nodes = 0, units = 0;
  const lines = [];
  function quote(s) {
    // Reject malformed UTF-16 and YAML noncharacters; escape raw line breaks.
    for (let i = 0; i < s.length; i++) {
      const c = s.charCodeAt(i);
      if (c >= 0xd800 && c <= 0xdbff) {
        const d = s.charCodeAt(++i);
        if (!(d >= 0xdc00 && d <= 0xdfff)) throw Error("unpaired UTF-16 surrogate");
      } else if (c >= 0xdc00 && c <= 0xdfff) throw Error("unpaired UTF-16 surrogate");
      else if (c === 0xfffe || c === 0xffff) throw Error("unsupported YAML character");
    }
    return JSON.stringify(s).replace(/[\x7f-\x9f\u2028\u2029\ufeff]/g,
      c => "\\u" + c.charCodeAt(0).toString(16).padStart(4, "0"));
  }
  function put(line) {
    // Count serialized UTF-8 bytes, not UTF-16 code units: CJK text can triple the latter.
    for (const ch of line) {
      const cp = ch.codePointAt(0);
      units += cp < 0x80 ? 1 : cp < 0x800 ? 2 : cp < 0x10000 ? 3 : 4;
    }
    units += 1;
    if (units > 262144) throw Error("workflow YAML size limit");
    lines.push(line);
  }
  function dataKeys(v) {
    const keys = Reflect.ownKeys(v);
    for (const k of keys) {
      if (Array.isArray(v) && k === "length") continue;
      const d = Object.getOwnPropertyDescriptor(v, k);
      if (typeof k !== "string" || !d.enumerable || !("value" in d)) {
        throw Error("ordinary enumerable data properties required");
      }
    }
    return keys;
  }
  function emit(v, prefix, indent, depth, root = false) {
    if (++nodes > 10000 || depth > 32) throw Error("workflow YAML complexity limit");
    if (v === null || typeof v === "boolean" || typeof v === "string" || typeof v === "number") {
      if (typeof v === "number" && (!Number.isSafeInteger(v) || Object.is(v, -0))) {
        throw Error("only safe integer numbers supported; use an explicit string otherwise");
      }
      put(prefix + " " + (typeof v === "string" ? quote(v) : String(v)));
      return;
    }
    if (!(Array.isArray(v) || isMap(v))) throw Error("JSON-like workflow values required");
    if (active.has(v)) throw Error("cyclic workflow mapping");
    active.add(v);
    const keys = dataKeys(v);
    if (Array.isArray(v)) {
      if (keys.length !== v.length + 1 || v.length > 10000 ||
          keys.some(k => k !== "length" && (!/^(0|[1-9][0-9]*)$/.test(k) || Number(k) >= v.length))) {
        throw Error("dense ordinary arrays required");
      }
      if (!v.length) put(prefix + " []");
      else {
        put(prefix);
        for (let i = 0; i < v.length; i++) emit(v[i], indent + "-", indent + "  ", depth + 1);
      }
    } else {
      if (root) {
        for (const k of keys) {
          if (!top.has(k) || (bodyOnly && (k === "name" || k === "on"))) throw Error("unexpected workflow key: " + k);
        }
        if (!keys.length) throw Error("nonempty workflow mapping required");
      }
      if (!keys.length) put(prefix + " {}");
      else {
        if (!root) put(prefix);
        for (const k of keys) {
          // Bare top-level body keys are compatible with atomicCiPush's existing body contract.
          const key = root && k !== "on" ? k : quote(k);
          // YAML simple keys have a 1024-character limit; use a conservative bound.
          if (key.length > 1000) throw Error("workflow YAML key length limit");
          emit(v[k], indent + key + ":", indent + "  ", depth + 1);
        }
      }
    }
    active.delete(v);
  }
  emit(mapping, "", "", 0, true);
  return lines.join("\n") + "\n";
}

if (typeof module !== "undefined") module.exports = {workflowYaml};
