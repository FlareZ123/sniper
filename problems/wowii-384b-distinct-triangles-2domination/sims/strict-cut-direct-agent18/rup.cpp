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
    if(k<c.size()){
     int y=c[k];swap(c[0],c[k]);w[i]=w.back();w.pop_back();watch[idx(y)].push_back(id);continue;
    }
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
int main(int argc,char**argv){
 if(argc!=3){cerr<<"usage: rup INPUT.cnf PROOF.drat\n";return 2;}
 ifstream in(argv[1]);if(!in){cerr<<"CNF missing\n";return 2;}string s,tag;int n=0,m=0;while(getline(in,s)){if(s.empty()||s[0]=='c')continue;istringstream x(s);x>>tag;assert(tag=="p");x>>tag>>n>>m;assert(tag=="cnf"&&n>0&&m>=0);break;}
 DB db(n);int lit,cc=0;vector<int> c;unordered_set<vector<int>,VecHash> known;
 while(in>>lit){if(lit){assert(abs(lit)<=n);c.push_back(lit);}else{db.add(c);known.insert(canonical(c));++cc;c.clear();}}
 if(cc!=m||!c.empty()){cerr<<"invalid CNF count\n";return 2;}
 if(db.conflict){cout<<"PASS root propagation; "<<n<<" vars, "<<m<<" input clauses\n";return 0;}
 ifstream proof(argv[2]);if(!proof){cerr<<"proof missing\n";return 2;}long long line=0,learned=0,inputs=0,deletions=0;
 while(getline(proof,s)){
  ++line;if(s.empty()||s[0]=='c')continue;
  bool input=s[0]=='i';if(input)++inputs;if(s[0]=='d'){++deletions;continue;}
  istringstream x(s);c.clear();if(s[0]=='a'||input){x>>tag;assert(tag=="a"||tag=="i");}
  bool end=false;while(x>>lit){if(!lit){end=true;break;}if(abs(lit)>n){cerr<<"new variable at line "<<line<<"\n";return 1;}c.push_back(lit);}if(!end){cerr<<"invalid proof line "<<line<<"\n";return 2;}
  if(input&&known.count(canonical(c)))continue;
  if(!db.rup(c)){cerr<<"NOT RUP line "<<line<<", learned="<<learned<<", size="<<c.size()<<"\n";return 1;}
  if(!input)++learned;db.add(c);if(input)known.insert(canonical(c));
  if(db.conflict){cout<<"PASS RUP: "<<n<<" variables, "<<m<<" input clauses, "<<learned<<" checked learned clauses; conflict at proof line "<<line<<" (validated "<<inputs<<" input annotations; ignored "<<deletions<<" deletions)\n";return 0;}
 }
 cerr<<"No checked contradiction\n";return 1;
}
