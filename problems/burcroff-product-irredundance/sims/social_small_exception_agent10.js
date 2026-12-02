function assert(ok,msg){if(!ok)throw Error(msg)}

function subsets(a,k){if(k===0)return [[]];if(a.length<k)return [];return subsets(a.slice(1),k-1).map(s=>[a[0],...s]).concat(subsets(a.slice(1),k))}

function smallException(){
  const A=Array.from({length:9},(_,i)=>[Math.floor(i/3),i%3]);
  const adj=(x,y)=>x[0]!==y[0]&&x[1]!==y[1],W=(S,x)=>A.filter(y=>adj(x,y)&&S.every(z=>z===x||!adj(z,y)));
  const viable={};for(let n=1;n<=4;n++)viable[n]=subsets(A,n).filter(S=>S.every(x=>W(S,x).length));
  const result={};for(const [l,r] of [[2,4],[3,3],[4,2]]){let count=0;for(const S of viable[l])for(const T of viable[r]){
    if(S.every(x=>T.some(y=>adj(x,y))&&W(S,x).some(y=>!T.includes(y)))&&T.every(y=>S.some(x=>adj(x,y))&&W(T,y).some(x=>!S.includes(x))))count++;
  }result[l+","+r]=count}
  assert(result["2,4"]===144&&result["3,3"]===954&&result["4,2"]===144,"all-social exception");
  return {viable:Object.fromEntries(Object.entries(viable).map(([k,v])=>[k,v.length])),result,total:Object.values(result).reduce((a,b)=>a+b,0)}
}
console.log(JSON.stringify(smallException(),null,2));
