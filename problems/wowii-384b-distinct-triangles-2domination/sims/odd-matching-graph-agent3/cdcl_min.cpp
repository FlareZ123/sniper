// Minimal proof-producing CDCL solver. Learned clauses use first-UIP resolution.
// This is an untrusted proof producer; check its output with an independent RUP checker.
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <functional>
#include <unordered_set>
#include <iostream>
#include <queue>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
struct Solver {
 int n; vector<vector<int>> C,watch; vector<int8_t> val,phase; vector<int> level,reason,trail,limits; size_t head=0;
 vector<double> act; double inc=1; vector<unsigned char> seen; vector<int> minmark, instamp; int epoch=0; priority_queue<pair<double,int>> heap;
 uint64_t conflicts=0,decisions=0,props=0; bool rootbad=false; ofstream proof;
 Solver(int n,const string& out):n(n),watch(2*n+2),val(n+1),phase(n+1,-1),level(n+1),reason(n+1,-1),act(n+1),seen(n+1),minmark(n+1),instamp(n+1),proof(out){if(!proof)throw runtime_error("proof output");}
 static int idx(int x){return 2*abs(x)+(x<0);}
 int value(int x) const{return x>0?val[x]:-val[-x];}
 int dl() const{return limits.size();}
 bool push(int x,int why){int a=value(x);if(a)return a>0;int v=abs(x);val[v]=x>0?1:-1;phase[v]=val[v];level[v]=dl();reason[v]=why;trail.push_back(x);return true;}
 int add(vector<int> c,bool learned=false){
  if(!learned){sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());for(int x:c){assert(x&&abs(x)<=n);if(binary_search(c.begin(),c.end(),-x))return -1;}}
  int id=C.size(); C.push_back(move(c));auto& d=C.back();
  if(d.empty())rootbad=true;
  else if(d.size()==1){if(!push(d[0],id))rootbad=true;}
  else{watch[idx(d[0])].push_back(id);watch[idx(d[1])].push_back(id);}
  return id;
 }
 int propagate(){
  while(head<trail.size()){
   int f=-trail[head++];++props;auto& w=watch[idx(f)];size_t i=0;
   while(i<w.size()){
    int id=w[i];auto& c=C[id];assert(c.size()>=2);
    if(c[0]!=f){assert(c[1]==f);swap(c[0],c[1]);}int other=c[1];
    if(value(other)>0){++i;continue;}
    size_t k=2;while(k<c.size()&&value(c[k])<0)++k;
    if(k<c.size()){int x=c[k];swap(c[0],c[k]);w[i]=w.back();w.pop_back();watch[idx(x)].push_back(id);continue;}
    if(!push(other,id))return id;
    ++i;
   }
  }
  return -1;
 }
 void rebuild(){heap={};for(int v=1;v<=n;++v)if(!val[v])heap.push({act[v],v});}
 void bump(int v){act[v]+=inc;if(act[v]>1e100){for(int i=1;i<=n;++i)act[i]*=1e-100;inc*=1e-100;rebuild();}if(!val[v])heap.push({act[v],v});}
 void backtrack(int target){if(dl()<=target)return;size_t k=limits[target];while(trail.size()>k){int v=abs(trail.back());val[v]=0;reason[v]=-1;level[v]=0;heap.push({act[v],v});trail.pop_back();}limits.resize(target);head=k;}
 pair<vector<int>,int> analyze(int confl){
  vector<int> out(1,0),marked;int path=0,p=0;int i=(int)trail.size()-1;
  do{
   assert(confl>=0);for(int x:C[confl]){int v=abs(x);if(v==abs(p)||seen[v]||level[v]==0)continue;seen[v]=1;marked.push_back(v);bump(v);if(level[v]==dl())++path;else out.push_back(x);}
   while(i>=0&&!seen[abs(trail[i])])--i;assert(i>=0);p=trail[i--];assert(level[abs(p)]==dl());seen[abs(p)]=0;--path;confl=reason[abs(p)];
  }while(path>0);
  out[0]=-p;for(int v:marked)seen[v]=0;
  // Recursive reason-closure minimization. A literal can be omitted if every
  // non-root predecessor is another learned literal or itself reason-derivable.
  // Implication edges point backward along the trail, so no cycles occur.
  ++epoch;for(int x:out)instamp[abs(x)]=epoch;
  function<bool(int)> implied=[&](int v){
   if(minmark[v]==epoch)return true;
   if(minmark[v]==-epoch)return false;
   int id=reason[v];if(id<0){minmark[v]=-epoch;return false;}
   for(int x:C[id]){int u=abs(x);if(u==v||level[u]==0||instamp[u]==epoch)continue;if(!implied(u)){minmark[v]=-epoch;return false;}}
   minmark[v]=epoch;return true;
  };
  size_t w=1;for(size_t j=1;j<out.size();++j)if(!implied(abs(out[j])))out[w++]=out[j];out.resize(w);
  int bt=0;if(out.size()>1){size_t best=1;for(size_t j=2;j<out.size();++j)if(level[abs(out[j])]>level[abs(out[best])])best=j;swap(out[1],out[best]);bt=level[abs(out[1])];}
  return {move(out),bt};
 }
 void emit(const vector<int>& c){for(int x:c)proof<<x<<' ';proof<<"0\n";}
 int choose(){while(!heap.empty()){auto [a,v]=heap.top();heap.pop();if(!val[v]&&a==act[v])return v;}for(int v=1;v<=n;++v)if(!val[v])return v;return 0;}
 int solve(int maxsecs,int branchvars){
  // Initial priority modestly favors actual edge variables, then shorter clauses.
  for(const auto& c:C)if(c.size()>1){double w=1.0/c.size();for(int x:c)act[abs(x)]+=w;}
  for(int v=1;v<=min(n,branchvars);++v)act[v]+=100;inc=100;rebuild();
  auto start=chrono::steady_clock::now();uint64_t restart=128,next=restart;
  if(rootbad){emit({});return -1;}
  for(;;){
   int confl=propagate();
   if(confl>=0){++conflicts;if(dl()==0){emit({});return -1;}
    auto [c,bt]=analyze(confl);int p=c[0];backtrack(bt);emit(c);int id=add(move(c),true);if(!push(p,id)){if(dl()==0){emit({});return -1;}assert(false);}inc*=1.05;
    if(heap.size()>(size_t)20*n)rebuild();
    if(conflicts>=next){backtrack(0);restart=min<uint64_t>(restart*3/2,8192);next=conflicts+restart;}
    if(conflicts%1000==0){auto sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();if(conflicts%10000==0)cerr<<"c conflicts "<<conflicts<<" decisions "<<decisions<<" secs "<<sec<<"\n";if(sec>=maxsecs)return 0;}
   }else{
    int v=choose();if(!v)return 1;++decisions;limits.push_back(trail.size());push(phase[v]>0?v:-v,-1);
    if(decisions%10000==0&&chrono::duration<double>(chrono::steady_clock::now()-start).count()>=maxsecs)return 0;
   }
  }
 }
};
int main(int argc,char**argv){if(argc<3||argc>5){cerr<<"usage: cdcl CNF PROOF [seconds=60] [initial-edge-priority-count=0]\n";return 2;}ifstream f(argv[1]);string line,tag,fmt;int n=0,m=0;while(getline(f,line)){if(line.empty()||line[0]=='c')continue;istringstream s(line);s>>tag>>fmt>>n>>m;if(tag!="p"||fmt!="cnf"||n<=0||m<0)return 2;break;}if(!n)return 2;Solver S(n,argv[2]);int lit,count=0;vector<int> c;while(f>>lit){if(lit){if(abs(lit)>n)return 2;c.push_back(lit);}else{S.add(move(c));c.clear();++count;}}if(count!=m||!c.empty())return 2;int res=S.solve(argc>=4?stoi(argv[3]):60,argc>=5?stoi(argv[4]):0);cout<<"RESULT "<<res<<" conflicts "<<S.conflicts<<" decisions "<<S.decisions<<" props "<<S.props<<"\n";if(res==1){for(int v=1;v<=n;++v)cout<<(S.val[v]>0?v:-v)<<' ';cout<<"0\n";}return 0;}
