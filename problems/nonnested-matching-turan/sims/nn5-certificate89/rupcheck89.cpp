// Independent exact reverse-unit-propagation checker. No SAT solver dependency.
// Every DRAT addition, including 'i' input lines, must be RUP from the supplied CNF.
// Deletions are ignored: retaining already proved clauses is sound.
#ifdef NDEBUG
#error Assertions must remain enabled in this exact proof checker.
#endif
#include <bits/stdc++.h>
using namespace std;
struct Checker {
 int n; vector<vector<int>> clauses,watch; vector<int8_t> value; vector<int> trail,units; size_t head=0; bool rootbad=false;
 Checker(int N):n(N),watch(2*N+2),value(N+1){}
 int ix(int l){return 2*abs(l)+(l<0);}
 int val(int l){return (l>0?1:-1)*value[abs(l)];}
 bool put(int l){assert(l&&abs(l)<=n);if(val(l))return val(l)>0;value[abs(l)]=l>0?1:-1;trail.push_back(l);return true;}
 bool propagate(){
  while(head<trail.size()){
   int p=trail[head++];auto &w=watch[ix(-p)];size_t j=0;
   for(size_t i=0;i<w.size();i++){
    int id=w[i];auto &c=clauses[id];assert(c.size()>=2);
    if(c[0]==-p)swap(c[0],c[1]);assert(c[1]==-p);
    if(val(c[0])>0){w[j++]=id;continue;}
    size_t k=2;while(k<c.size()&&val(c[k])<0)k++;
    if(k<c.size()){swap(c[1],c[k]);watch[ix(c[1])].push_back(id);continue;}
    w[j++]=id;
    if(!put(c[0])){for(size_t z=i+1;z<w.size();z++)w[j++]=w[z];w.resize(j);return false;}
   }
   w.resize(j);
  }
  return true;
 }
 void undo(size_t b){while(trail.size()>b){value[abs(trail.back())]=0;trail.pop_back();}head=min(head,b);}
 bool canonical(vector<int>& c){
  for(int l:c)assert(l&&abs(l)<=n);
  sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());
  for(int l:c)if(binary_search(c.begin(),c.end(),-l))return false;
  return true;
 }
 void add(vector<int> c,bool initial){
  if(!canonical(c))return;
  int id=clauses.size();clauses.push_back(c);auto &d=clauses.back();
  if(d.empty()){rootbad=true;return;}
  if(initial){if(d.size()==1)units.push_back(d[0]);else {watch[ix(d[0])].push_back(id);watch[ix(d[1])].push_back(id);}return;}
  vector<int> good;for(int i=0;i<(int)d.size();i++)if(val(d[i])>=0)good.push_back(i);
  if(good.empty()){rootbad=true;return;}
  swap(d[0],d[good[0]]);
  if(good.size()==1){if(d.size()>=2){watch[ix(d[0])].push_back(id);watch[ix(d[1])].push_back(id);}if(!put(d[0])||!propagate())rootbad=true;return;}
  int j=good[1];swap(d[1],d[j]);watch[ix(d[0])].push_back(id);watch[ix(d[1])].push_back(id);
 }
 void initialize(){for(int l:units)if(!put(l)){rootbad=true;return;}if(!propagate())rootbad=true;}
 bool rup(const vector<int>& c){
  if(rootbad)return true;
  size_t base=trail.size();bool bad=false;
  for(int l:c){assert(l&&abs(l)<=n);if(!put(-l)){bad=true;break;}}
  if(!bad)bad=!propagate();undo(base);return bad;
 }
};
int main(int argc,char**argv){
 assert(argc==3);ifstream f(argv[1]);assert(f);string line;int n=0,m=0;vector<vector<int>> initial;vector<int> c;
 while(getline(f,line)){if(line.empty()||line[0]=='c')continue;istringstream s(line);if(line[0]=='p'){string p,k;s>>p>>k>>n>>m;assert(k=="cnf"&&n>0);continue;}int l;while(s>>l){if(l)c.push_back(l);else {initial.push_back(c);c.clear();}}}
 assert(c.empty()&&(int)initial.size()==m);Checker C(n);for(auto d:initial)C.add(d,true);C.initialize();
 ifstream p(argv[2]);assert(p);long long steps=0,inputs=0,deletions=0;bool empty=false;
 while(getline(p,line)){
  if(line.empty()||line[0]=='c')continue;if(line[0]=='d'){deletions++;continue;}
  bool input=line[0]=='i';istringstream s(input?line.substr(1):line);c.clear();int l;bool ended=false;while(s>>l){if(!l){ended=true;break;}c.push_back(l);}assert(ended);
  if(!C.rup(c)){cerr<<"NOT RUP at addition "<<steps+1<<" input="<<input<<"\n";return 1;}
  C.add(c,false);steps++;inputs+=input;if(c.empty()){empty=true;break;}
 }
 assert(empty);cout<<"PASS "<<steps<<" RUP additions including "<<inputs<<" checked input lines; "<<deletions<<" deletions ignored\n";
}
