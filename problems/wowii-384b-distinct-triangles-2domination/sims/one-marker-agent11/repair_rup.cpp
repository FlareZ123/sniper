// Standalone exact RUP checker: does not link to Z3 or any SAT library.
// Read a DIMACS CNF, keep all clauses (ignore deletions), and validate each
// learned clause by reverse unit propagation. An empty clause or root conflict
// certifies unsatisfiability. Z3 input annotations are not axioms: they must occur in the
// original CNF or pass the same RUP test as learned clauses.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
#include <unordered_set>
using namespace std;
struct VecHash { size_t operator()(const vector<int>&v) const {size_t h=0xcbf29ce484222325ULL;for(int x:v){h^=uint32_t(x);h*=0x100000001b3ULL;}return h;} };
static vector<int> canonical(vector<int> v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());return v;}
struct DB {
 int n; vector<vector<int>> clauses,watch; vector<int8_t> val; vector<int> trail; size_t head=0; bool conflict=false;
 explicit DB(int n):n(n),watch(2*n+2),val(n+1,0){}
 int idx(int x) const {return 2*abs(x)+(x<0);}
 int value(int x) const {return x>0?val[x]:-val[-x];}
 bool push(int x){int a=value(x);if(a)return a>0;val[abs(x)]=x>0?1:-1;trail.push_back(x);return true;}
 bool propagate(){
  while(head<trail.size()){
   int f=-trail[head++]; auto &w=watch[idx(f)]; size_t i=0;
   while(i<w.size()){
    int id=w[i];auto &c=clauses[id];assert(c.size()>=2);
    if(c[0]!=f){assert(c[1]==f);swap(c[0],c[1]);}
    int other=c[1];if(value(other)>0){++i;continue;}
    size_t k=2;while(k<c.size()&&value(c[k])<0)++k;
    if(k<c.size()){int y=c[k];swap(c[0],c[k]);w[i]=w.back();w.pop_back();watch[idx(y)].push_back(id);continue;}
    if(!push(other))return false;
    ++i;
   }
  }
  return true;
 }
 void reset(size_t k){while(trail.size()>k){val[abs(trail.back())]=0;trail.pop_back();}head=k;}
 bool rup(const vector<int>&c){
  if(conflict)return true;
  size_t root=trail.size();bool ok=true;
  for(int x:c){assert(x&&abs(x)<=n);if(!push(-x)){ok=false;break;}}
  if(ok)ok=propagate();
  reset(root);return !ok;
 }
 void add(vector<int>c){
  if(conflict)return;
  sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());
  for(int x:c){assert(x&&abs(x)<=n);if(binary_search(c.begin(),c.end(),-x))return;}
  // Satisfied at root clauses may be omitted: all future checks retain the
  // root consequences, and every root assignment is implied by retained CNF.
  for(int x:c)if(value(x)>0)return;
  vector<int>nf;for(int x:c)if(value(x)==0)nf.push_back(x);
  if(nf.empty()){conflict=true;return;}
  // Root-false literals can be omitted from this retained clause by unit
  // resolution. A checked RUP addition remains implied by the input.
  c.swap(nf);
  if(c.size()==1){if(!push(c[0])||!propagate())conflict=true;return;}
  int id=clauses.size();watch[idx(c[0])].push_back(id);watch[idx(c[1])].push_back(id);clauses.push_back(move(c));
 }
};
// Repair only by explicitly checked RUP clauses. Deletions are ignored.
// A failed strengthening is first tried with binary splits on removed literals.
static bool parse(const string&s,vector<int>&c,char&tag,int n){
 c.clear();tag='a';if(s.empty()||s[0]=='c')return false;
 istringstream x(s);if(s[0]=='a'||s[0]=='i'||s[0]=='d')x>>tag;int lit;bool end=false;
 while(x>>lit){if(!lit){end=true;break;}if(abs(lit)>n)throw runtime_error("variable range");c.push_back(lit);}
 if(!end)throw runtime_error("missing terminator");return true;
}
void emit(ofstream&out,const vector<int>&c){for(int x:c)out<<x<<' ';out<<"0\n";}
int main(int argc,char**argv){
 if(argc!=4){cerr<<"usage: repair INPUT.cnf IN.drat OUT.rup\n";return 2;}
 ifstream in(argv[1]);if(!in){cerr<<"CNF missing\n";return 2;}string s,tag;int n=0,m=0;while(getline(in,s)){if(s.empty()||s[0]=='c')continue;istringstream x(s);x>>tag>>tag>>n>>m;if(tag!="cnf"||n<=0||m<0)return 2;break;}
 DB db(n);int lit,cc=0;vector<int>c;unordered_set<vector<int>,VecHash> known;
 while(in>>lit){if(lit){assert(abs(lit)<=n);c.push_back(lit);}else{db.add(c);known.insert(canonical(c));++cc;c.clear();}}
 if(cc!=m||!c.empty())return 2;
 ofstream out(argv[3]);if(db.conflict){emit(out,{});cout<<"PASS input propagation\n";return 0;}
 ifstream proof(argv[2]);if(!proof||!out)return 2;long long line=0,learned=0,repaired=0,skipped=0,extra=0;
 string next;getline(proof,next);
 while(!next.empty()||proof){s=move(next);next.clear();getline(proof,next);++line;char typ; if(!parse(s,c,typ,n)||typ=='d')continue;
  if(typ=='i'&&known.count(canonical(c)))continue;
  if(!db.rup(c)){
   vector<int>d;char t2;vector<int>split;
   if(parse(next,d,t2,n)&&t2=='d'){
    auto C=canonical(c),D=canonical(d);
    if(includes(D.begin(),D.end(),C.begin(),C.end()))for(int x:D)if(!binary_search(C.begin(),C.end(),x))split.push_back(abs(x));
   }
   bool ok=false;for(int x:split){
    for(int p:{x,-x}){auto e=c;e.push_back(p);if(db.rup(e)){emit(out,e);db.add(e);++extra;}}
    if(db.rup(c)){ok=true;break;}
   }
   if(!ok){
    for(int x:split){for(int p:{x,-x}){
     auto e=c;e.push_back(p);if(db.rup(e))continue;
     for(int y:split)if(y!=x){for(int r:{y,-y}){auto f=e;f.push_back(r);if(db.rup(f)){emit(out,f);db.add(f);++extra;}}if(db.rup(e)){emit(out,e);db.add(e);++extra;break;}}
    }if(db.rup(c)){ok=true;break;}}
   }
   if(!ok){++skipped;if(skipped<=20||skipped%1000==0)cerr<<"skip line "<<line<<" size "<<c.size()<<" extras "<<split.size()<<"\n";continue;}++repaired;
  }
  emit(out,c);db.add(c);++learned;if(typ=='i')known.insert(canonical(c));
  if(db.conflict){cout<<"PASS repair: "<<learned<<" learned, "<<repaired<<" repaired, "<<extra<<" extra, "<<skipped<<" skipped, line "<<line<<"\n";return 0;}
 }
 cerr<<"No checked contradiction, learned "<<learned<<", repaired "<<repaired<<", skipped "<<skipped<<"\n";return 1;
}
