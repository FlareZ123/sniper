const {directoryPage}=require('./connector_directory_page.js');
async function runTests(directoryPage) {
  const assert=(cond,msg)=>{if(!cond)throw Error("Test failed: "+msg)};
  const id=n=>n.toString(16).padStart(40,"0"), rev=id(1), root=id(2), child=id(3);
  const children=Array.from({length:1001},(_,i)=>({path:"item-"+String(1000-i).padStart(4,"0"),sha:id(10+i),type:"blob",mode:"100644",size:i}));
  const calls=[];
  let truncated=false,duplicate=false,wrongCommit=false;
  const client={async mcp__GitHub__fetch({url}) {
    calls.push(url);
    const suffix=url.split("/repos/FlareZ123/sniper")[1];
    let value;
    if(suffix==="/git/ref/heads/main")value={object:{sha:rev}};
    else if(suffix==="/git/commits/"+rev)value={sha:wrongCommit?id(9):rev,tree:{sha:root}};
    else if(suffix==="/git/trees/"+root)value={sha:root,truncated:false,tree:[{path:"problems",sha:child,type:"tree",mode:"040000"},{path:"README.md",sha:id(4),type:"blob",mode:"100644",size:5}]};
    else if(suffix==="/git/trees/"+child)value={sha:child,truncated,tree:duplicate?[...children,children[0]]:children};
    else throw Error("Unexpected request "+url);
    return {result:{content:JSON.stringify(value)}};
  }};
  const reject=async (fn,pattern)=>{try{await fn();throw Error("did not reject")}catch(e){assert(pattern.test(String(e)),String(e))}};
  let a=await directoryPage({path:"problems",limit:2},client);
  assert(a.directEntries===1001&&a.atOrAboveContentsLimit&&a.page.total===1001,"Contents cap bypass");
  assert(a.entries.map(e=>e.name).join()==="item-0000,item-0001"&&a.page.nextOffset===2,"sorted first page");
  calls.length=0;
  let b=await directoryPage({path:"problems",revision:a.revision,offset:2,limit:2},client);
  assert(b.entries[0].name==="item-0002"&&calls.length===3&&calls.every(x=>!x.includes("heads/main")&&!x.includes("recursive")),"immutable direct-tree page");
  let c=await directoryPage({path:"problems",revision:rev,prefix:"item-099",kind:"blob",limit:100},client);
  assert(c.page.total===10&&c.page.nextOffset===null,"prefix and kind");
  let d=await directoryPage({kind:"tree"},client);
  assert(d.entries.length===1&&d.entries[0].name==="problems","root kind");
  await reject(()=>directoryPage({path:"problems",offset:1},client),/Pagination/);
  await reject(()=>directoryPage({path:"../bad"},client),/repository-relative/);
  await reject(()=>directoryPage({path:"README.md"},client),/Not a tracked directory/);
  await reject(()=>directoryPage({path:"absent"},client),/Not a tracked directory/);
  truncated=true; await reject(()=>directoryPage({path:"problems"},client),/Incomplete/);truncated=false;
  duplicate=true; await reject(()=>directoryPage({path:"problems"},client),/duplicate/);duplicate=false;
  wrongCommit=true;await reject(()=>directoryPage({},client),/Invalid commit/);
  return "11 directory navigation regression scenarios passed";
}
runTests(directoryPage).then(console.log).catch(e=>{console.error(e);process.exitCode=1;});
