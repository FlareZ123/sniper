"""Read exact arXiv versions in memory; compare theorem and section footprints.

Outputs hashes, labels, changes, and narrowly relevant mathematical formulas;
never executes TeX, extracts archive files, or republishes source prose.
"""
import hashlib
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from arxiv_source_evidence import source_members

PIN_V3_ARCHIVE = '24cf1fb158fcd8bda13cc523849f159754c2623a38335092dcf3e86b97bf9ec6'
PIN_V3_TEX = '597442d2801fede3940c53b84437797af0ff3e24d0152fe105329fec202a5d35'


def sha(x):
    return hashlib.sha256(x if isinstance(x, bytes) else x.encode()).hexdigest()


def fetch(version):
    with tempfile.TemporaryDirectory() as td:
        f = Path(td)/'source'
        subprocess.run(['curl','--fail','--silent','--show-error','--location',
                        '--proto','=https','--proto-redir','=https',
                        '--connect-timeout','10','--max-time','40',
                        '--max-filesize','16777216','--output',str(f),
                        f'https://arxiv.org/e-print/2605.24563v{version}'],check=True)
        raw = f.read_bytes()
    members = source_members(raw)
    assert len(members)==1
    name,data,text=members[0]
    if version==3:
        assert sha(raw)==PIN_V3_ARCHIVE and sha(data)==PIN_V3_TEX
    return {'version':version,'archive_sha':sha(raw),'tex_sha':sha(data),'member':name},text


def normal(s):
    # Ignore TeX comment lines and whitespace, but not any mathematical token.
    s=re.sub(r'(?<!\\)%[^\r\n]*','',s)
    return re.sub(r'\s+','',s)


def sections(text):
    heads=list(re.finditer(r'\\(section|subsection|subsubsection)\*?\{([^{}]*)\}',text))
    return [(m.group(1),m.group(2),text[m.end():heads[i+1].start() if i+1<len(heads) else len(text)],text.count('\n',0,m.start())+1) for i,m in enumerate(heads)]


def blocks(text):
    envs=set(re.findall(r'\\newtheorem\*?\{([^{}]+)\}',text))
    if not envs:
        raise ValueError('No theorem environments discovered')
    pat=re.compile(r'\\begin\{('+'|'.join(map(re.escape,sorted(envs)))+r')\}(.*?)\\end\{\1\}',re.S)
    out=[]
    for i,m in enumerate(pat.finditer(text)):
        labels=re.findall(r'\\label\{([^{}]+)\}',m.group(2))
        out.append({'env':m.group(1),'labels':labels,'line':text.count('\n',0,m.start())+1,'sha':sha(normal(m.group(2))),'body':m.group(2),'i':i})
    return out


def math_formulas(body):
    # Formula-only view of the selected statements; omit prose and text macros.
    pat=r'\$\$(.*?)\$\$|(?<!\$)\$(?!\$)(.*?)(?<!\$)\$(?!\$)|\\\[(.*?)\\\]|\\\((.*?)\\\)|\\begin\{(?:equation|align|gather)\*?\}(.*?)\\end\{(?:equation|align|gather)\*?\}'
    out=[]
    for m in re.finditer(pat,body,re.S):
        s=next(x for x in m.groups() if x is not None)
        s=re.sub(r'\\(?:text|textrm|mbox)\{[^{}]*\}','[text]',s)
        s=re.sub(r'\\label\{[^{}]*\}','',s)
        out.append(re.sub(r'\s+',' ',s).strip())
    return out


def report(v2,v3):
    t2,t3=v2[1],v3[1]
    s2,s3=sections(t2),sections(t3)
    sec2={(a,b):c for a,b,c,_ in s2}
    print('SOURCE HASHES',json.dumps([v2[0],v3[0]]))
    print('SECTION COMPARISON (same normalized text?)')
    for a,b,c,line in s3:
        old=sec2.get((a,b))
        print(json.dumps({'type':a,'title':b,'line':line,'chars':len(c),'same':old is not None and normal(c)==normal(old)}))
    b2,b3=blocks(t2),blocks(t3)
    old_labels={l:b for b in b2 for l in b['labels']}
    old_hashes={b['sha'] for b in b2}
    print('THEOREM FOOTPRINT (statement hashes; exact normalized matches)')
    for b in b3:
        same=b['sha'] in old_hashes
        old=next((old_labels[l] for l in b['labels'] if l in old_labels),None)
        relevant=any(x in ' '.join(b['labels']).lower() for x in ('coalesc','laguerre','coeff','wronsk','zero','root','phiconst','phi0','border','bn=cn','disc'))
        print(json.dumps({k:v for k,v in b.items() if k!='body'}|{'same_v2':same,'same_label_v2':old is not None,'relevant':relevant}))
        if relevant:
            fs=math_formulas(b['body'])
            print('MATH',json.dumps(fs)[:2200])
    terms=['discrimin','resultant','newton polygon','puiseux','valuations','coalesc','multiple root','multiple zero','simple root','simple zero','rectangular','disjoint','clarkson','dunning','\\prod_{i<j}','\\prod_{i\\neq j}','\\prod_{1\\le']
    print('TERM FOOTPRINT',json.dumps({term:[i+1 for i,l in enumerate(t3.splitlines()) if term.lower() in l.lower()] for term in terms}))
    print('NEW OR MODIFIED STATEMENTS',len([b for b in b3 if b['sha'] not in old_hashes]))


if __name__=='__main__':
    report(fetch(2),fetch(3))
