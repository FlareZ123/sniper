// Optional Code Mode adapter for the repository's existing injectable clients.
// Paste this function, then pass connectorGithubClient(tools) as a helper's client.
// No tool is called until the corresponding returned method is explicitly invoked.
function connectorGithubClient(client = typeof tools === "undefined" ? undefined : tools) {
  if (client === null || !["object", "function"].includes(typeof client))
    throw new TypeError("Supply the available Code Mode tools object or a legacy GitHub client.");
  const methods = [
    "fetch", "fetch_file", "fetch_blob", "fetch_commit", "compare_commits",
    "create_blob", "create_tree", "create_commit", "update_ref",
    "create_file", "update_file", "delete_file"
  ];
  const object = value => value !== null && typeof value === "object" && !Array.isArray(value);
  const sha = value => typeof value === "string" && /^[0-9a-f]{40}$/i.test(value);
  const own = (value, key) => Object.prototype.hasOwnProperty.call(value, key);
  const errorFields = value => object(value) &&
    ((own(value, "error") && value.error !== null && value.error !== false && value.error !== undefined) ||
     (own(value, "error_code") && value.error_code !== null && value.error_code !== undefined));
  const errorText = value => {
    if (typeof value === "string") return value;
    if (value === undefined) return "";
    try { return JSON.stringify(value); } catch { return String(value); }
  };
  function failure(name, response, payload) {
    const details = errorFields(payload) ? payload : response;
    const code = details.error_code;
    const messages = [details.error, details.message]
      .filter(value => value !== undefined).map(errorText);
    // Text is used only to preserve error diagnostics (including 404/NOT_FOUND),
    // never to reconstruct a successful result or infer a completed mutation.
    if (Array.isArray(response.content)) {
      for (const item of response.content)
        if (item && item.type === "text" && typeof item.text === "string") messages.push(item.text);
    }
    const diagnostic = [...new Set(messages.filter(Boolean))].join("; ");
    const error = new Error("GitHub connector " + name + " failed" +
      (code === undefined ? "" : " [" + errorText(code) + "]") +
      (diagnostic ? ": " + diagnostic : ". Inspect the preserved connector response."));
    if (own(details, "error_code")) error.error_code = details.error_code;
    if (own(details, "error_data")) error.error_data = details.error_data;
    error.response = response;
    return error;
  }
  function validPayload(method, value) {
    if (!object(value)) return false;
    if (method === "fetch" || method === "fetch_blob") return typeof value.content === "string";
    if (method === "fetch_file") return typeof value.content === "string" && sha(value.sha) &&
      ["utf-8", "base64"].includes(value.encoding);
    if (method === "fetch_commit") return object(value.commit);
    if (method === "compare_commits") return ["ahead", "behind", "diverged", "identical"].includes(value.status);
    if (["create_blob", "create_tree", "create_commit"].includes(method)) return sha(value.sha);
    if (method === "update_ref") return typeof value.success === "boolean";
    return sha(value.commit_sha);
  }
  const adapted = Object.create(null);
  for (const method of methods) {
    const legacy = "mcp__GitHub__" + method, current = "mcp__codex_apps__github_" + method;
    // Preserve existing legacy clients when both spellings are present. Do not
    // synthesize unavailable methods: helpers use typeof for safe fallbacks.
    const legacyFunction = client[legacy];
    const useLegacy = typeof legacyFunction === "function";
    const implementation = useLegacy ? legacyFunction : client[current];
    if (typeof implementation !== "function") continue;
    const selected = useLegacy ? legacy : current;
    const field = useLegacy ? "result" : "structuredContent";
    adapted[legacy] = async function (args) {
      // Keep argument identity, receiver binding, and upstream thrown errors.
      // Never retry, fall back to another namespace, or make a second call.
      const response = await implementation.call(client, args);
      const payload = object(response) ? response[field] : undefined;
      if (object(response) && (response.isError === true || errorFields(response) || errorFields(payload)))
        throw failure(selected, response, payload);
      if (!object(response) || (response.isError !== undefined && typeof response.isError !== "boolean") ||
          !own(response, field) || !validPayload(method, payload)) {
        const error = new Error("Malformed GitHub connector response from " + selected +
          ": require the structured " + field + " payload; text alone is not success.");
        error.response = response;
        throw error;
      }
      // In particular, {success:false} remains false. The original helper owns
      // lease checks, expected-SHA guards, ambiguous-write reconciliation, etc.
      return {result: payload};
    };
  }
  return Object.freeze(adapted);
}

if (typeof module !== "undefined") module.exports = {connectorGithubClient};
