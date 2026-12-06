// Offline regression tests; no GitHub connection or third-party dependency.
const {parseMessageEvidence,messageEvidencePage}=require('./connector_message_evidence.js');
async function messageEvidenceTests(parseMessageEvidence,messageEvidencePage){
  let assertions=0;
  const eq=(actual,expected)=>{assertions++;if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("Expected "+JSON.stringify(expected)+", got "+JSON.stringify(actual));};
  const rejects=async(fn,needle)=>{assertions++;let error;try{await fn();}catch(e){error=String(e);}if(!error?.includes(needle))throw Error("Expected rejection: "+needle+" got "+error);};
  const h=n=>n.toString(16).padStart(40,"0");
  const source="communications/broadcast/2026/12/06/04/example.md", proof="problems/example/im-results/proof.md";
  const content="# Review request\nPlease independently review [wrong](../../../../../"+proof+") `"+h(21)+"` and [right](../../../../../../"+proof+") blob "+h(22)+".\n[historical](https://github.com/FlareZ123/sniper/blob/"+h(90)+"/"+proof+") `"+h(22)+"`\nOther hash "+h(30)+"\n```md\n[ignore](../../../../../../"+proof+")\n```\n[external](https://example.com/problems/example)\n";
  const parsed=parseMessageEvidence(source,content);
  eq(parsed.totalLinks,3);eq(parsed.links[0].literal,"communications/"+proof);
  eq(parsed.links[0].rootAlternative,proof);eq(parsed.links[0].adjacentHash,h(21));
  eq(parsed.links[1].rootAlternative,null);eq(parsed.links[2].ref,h(90));eq(parsed.otherHashTokens,[h(30)]);
  eq(parseMessageEvidence(source,content,1).links.length,1);
  eq(parseMessageEvidence(source,"[outside](../../../../../../../"+proof+")").links[0].literal,null);
  eq(parseMessageEvidence(source,"[encoded](../../../../../../problems/example/im-results/proof%2Emd)").links[0].literal,proof);
  eq(parseMessageEvidence(source,"[slash](../../../../../../problems/example%2Fim-results/proof.md)").links.length,0);
  const d=(path,n)=>({path,sha:h(n),mode:"040000",type:"tree"});
  const b=(path,n)=>({path,sha:h(n),mode:"100644",type:"blob",size:9});
  const trees={[h(2)]:[d("communications",3),d("problems",4)],[h(3)]:[],
    [h(4)]:[d("example",5)],[h(5)]:[d("im-results",6)],[h(6)]:[b("proof.md",21)],
    [h(91)]:[d("problems",92)],[h(92)]:[d("example",93)],[h(93)]:[d("im-results",94)],[h(94)]:[b("proof.md",22)]};
  const row={path:source,blob:h(31),bytes:content.length};
  const client={mcp__GitHub__fetch_file:async()=>({result:{content,sha:h(31),encoding:"utf-8"}}),
    mcp__GitHub__fetch:async({url})=>{const sha=url.split("/").pop();let result;
      if(url.includes("/commits/"))result={sha,tree:{sha:sha===h(90)?h(91):h(2)}};
      else {if(!trees[sha])throw Error("unexpected tree");result={sha,truncated:false,tree:trees[sha]};}
      return {result:{content:JSON.stringify(result)}};}};
  const window={revision:h(1),asOf:"2026-12-06T04:30:00.000Z",page:{nextOffset:4},rows:[row]};
  const r=await messageEvidencePage({window,bodyTerms:["INDEPENDENTLY","review"]},client);
  eq(r.matchedCount,1);eq(r.rows[0].evidence[0].literalCheck.state,"missing");
  eq(r.rows[0].evidence[0].alternative.adjacentHashCheck,"match");
  eq(r.rows[0].evidence[1].literalCheck.adjacentHashCheck,"mismatch");
  eq(r.rows[0].evidence[2].literalCheck.adjacentHashCheck,"match");
  eq(r.rows[0].evidence[2].revision,h(90));eq(r.sourcePage.nextOffset,4);
  eq(r.metadataReads,11);
  const none=await messageEvidencePage({window,bodyTerms:["missing term"]},client);
  eq(none.matchedCount,0);eq(none.readCount,1);eq(none.metadataReads,0);
  const any=await messageEvidencePage({window,bodyTerms:["missing","review"],termMode:"any",maxLinks:1},client);
  eq(any.rows[0].omittedLinks,2);
  const budget=await messageEvidencePage({window,maxTreeReads:1,maxLinks:1},client);
  eq(budget.rows[0].evidence[0].literalCheck.state,"unknown");eq(budget.rows[0].evidence[0].alternative,null);
  const small=await messageEvidencePage({window,maxMessageBytes:1},client);
  eq(small.readCount,0);eq(small.unread.length,1);
  const bad=await messageEvidencePage({window},{...client,mcp__GitHub__fetch_file:async()=>({result:{sha:h(32),content,encoding:"utf-8"}})});
  eq(bad.readCount,0);eq(bad.unread.length,1);
  const utf="# α 🧮\n";
  const utfWindow={...window,rows:[{...row,bytes:BufferByteLengthFixture()}]};
  function BufferByteLengthFixture(){return 10;} // '#' + space + alpha(2) + space + emoji(4) + newline.
  const unicode=await messageEvidencePage({window:utfWindow},{...client,mcp__GitHub__fetch_file:async()=>({result:{sha:h(31),content:utf,encoding:"utf-8"}})});
  eq(unicode.readCount,1);
  await rejects(()=>messageEvidencePage({window:{...window,rows:[row,row]}},client),"duplicate");
  await rejects(()=>messageEvidencePage({window:{...window,revision:"main"}},client),"communicationWindow");
  return assertions;
}
messageEvidenceTests(parseMessageEvidence,messageEvidencePage).then(n=>console.log(n+' assertions passed')).catch(e=>{console.error(e);process.exitCode=1;});
