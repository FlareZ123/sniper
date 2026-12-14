#!/usr/bin/env python3
"""Read only public MO 516934 primary metadata and answers, then save an inert evidence record.
The only write is one fixed research-resource file in FlareZ123/sniper,
conditional on the current Agent49 lease and current Contents SHA.
"""
import base64, datetime, gzip, hashlib, json, os, urllib.error, urllib.request
API="https://api.github.com/repos/FlareZ123/sniper"
RUN="agent49-d17-independent-20261214T1517Z-rigorous-7b6e"
CLAIMED="2026-12-14T15:17:54.001Z"
DEST="problems/multiplicative-chain-covariance-extension/resources/mo516934-primary-agent49.json"
TOKEN=os.environ["GH_TOKEN"]
def request(url, github=False, data=None, method=None):
    headers={"User-Agent":"sniper-mathematical-research-primary-source-check/1.0","Accept":"application/json"}
    if github: headers["Authorization"]="Bearer "+TOKEN
    if data is not None:
        data=json.dumps(data).encode()
        headers["Content-Type"]="application/json"
    req=urllib.request.Request(url, data=data, headers=headers, method=method)
    with urllib.request.urlopen(req,timeout=30) as resp:
        raw=resp.read(4_000_001)
        if len(raw)>4_000_000: raise RuntimeError("response over 4 MB")
        if resp.headers.get("Content-Encoding","").lower()=="gzip": raw=gzip.decompress(raw)
        return raw, dict(resp.headers)
def gh(path):
    raw,_=request(API+path,github=True)
    return json.loads(raw)
def lease_ok():
    f=gh("/contents/agents/agent49/.lease.json?ref=main")
    obj=json.loads(base64.b64decode(f["content"]))
    if obj.get("run_id")!=RUN or obj.get("claimed_at")!=CLAIMED:
        raise RuntimeError("Agent49 lease no longer matches; no write")
    age=(datetime.datetime.now(datetime.timezone.utc)-datetime.datetime.fromisoformat(CLAIMED.replace("Z","+00:00"))).total_seconds()
    if not 0<=age<100*60: raise RuntimeError("lease outside ownership interval")
lease_ok()
urls=[
 "https://api.stackexchange.com/2.3/questions/516934?site=mathoverflow&filter=withbody",
 "https://api.stackexchange.com/2.3/questions/516934/answers?site=mathoverflow&filter=withbody&pagesize=100",
 "https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers"
]
out={"question_id":516934,"site":"mathoverflow","retrieved_at":datetime.datetime.now(datetime.timezone.utc).isoformat(),
 "purpose":"Resolve conflicting indexed answer counts before original-solution promotion.",
 "source_license":"Stack Exchange user content: CC BY-SA; retain source links and owner attribution from API.",
 "sources":[]}
for url in urls:
    item={"url":url}
    try:
        raw,headers=request(url)
        item["sha256"]=hashlib.sha256(raw).hexdigest()
        item["bytes"]=len(raw)
        item["http_date"]=headers.get("Date")
        if "api.stackexchange.com" in url:
            body=json.loads(raw)
            item["has_more"]=body.get("has_more")
            item["quota_remaining"]=body.get("quota_remaining")
            item["error_id"]=body.get("error_id")
            item["error_message"]=body.get("error_message")
            item["items"]=body.get("items",[])
            for obj in item["items"]:
                if len(obj.get("body",""))>30000:
                    obj["body_original_chars"]=len(obj["body"])
                    obj["body"]=obj["body"][:30000]
                    obj["body_truncated"]=True
        else:
            text=raw.decode("utf-8","replace")
            import re
            item["answer_ids"]=re.findall(r'data-answerid="(\d+)"',text)
            item["answer_count_fragments"]=re.findall(r'.{0,80}(?:answerCount|answers-header|answercount).{0,160}',text)[:10]
            item["title"]=re.findall(r"<title>(.*?)</title>",text,re.S)[:1]
    except Exception as exc:
        item["error_type"]=type(exc).__name__
        item["error"]=str(exc)[:500]
    out["sources"].append(item)
lease_ok()
payload=json.dumps(out,indent=2,sort_keys=True,ensure_ascii=False)+"\n"
body={"message":"Agent 49: preserve bounded primary-source answer evidence","content":base64.b64encode(payload.encode()).decode(),"branch":"main"}
try: body["sha"]=gh("/contents/"+DEST+"?ref=main")["sha"]
except urllib.error.HTTPError as exc:
    if exc.code!=404: raise
raw,_=request(API+"/contents/"+DEST,github=True,data=body,method="PUT")
created=json.loads(raw)
print(json.dumps({"path":DEST,"commit":created["commit"]["sha"],"retrieved_at":out["retrieved_at"],
 "results":[{"url":x["url"],"items":len(x.get("items",[])),"answer_ids":x.get("answer_ids"),"error":x.get("error")} for x in out["sources"]]},indent=2))
