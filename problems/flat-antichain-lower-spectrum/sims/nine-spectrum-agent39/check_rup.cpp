// Independent checker for the positive-hint (RUP-only) subset of textual LRAT.
// A negative hint or a non-unit antecedent is rejected. No trust in solver status.
#include <cassert>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
struct Clause{vector<int> lits;bool live=false;};
[[noreturn]] void fail(const string& why,int id=0){cerr<<"FAIL "<<id<<": "<<why<<'\n';exit(1);}
int main(int argc,char**argv){
 if(argc!=3)fail("usage: check_rup formula.cnf proof.lrat");
 ifstream f(argv[1]);if(!f)fail("cannot open formula");
 string line;int n=0,m=0;vector<Clause> C(1);bool header=false;
 while(getline(f,line)){
  if(line.empty()||line[0]=='c')continue;
  if(line[0]=='p'){istringstream s(line);string p,cnf;s>>p>>cnf>>n>>m;if(cnf!="cnf"||n<1||m<0||header)fail("bad header");header=true;continue;}
  if(!header)fail("missing header");istringstream s(line);int x;vector<int> a;bool end=false;
  while(s>>x){if(!x){end=true;break;}if(abs(x)>n)fail("variable range");a.push_back(x);}if(!end)fail("missing clause terminator");if(s>>x)fail("trailing clause token");C.push_back({move(a),true});
 }
 if(!header||int(C.size())!=m+1)fail("clause count mismatch");
 ifstream p(argv[2]);if(!p)fail("cannot open proof");
 vector<int> stamp(n+1),val(n+1);int tick=0;long long adds=0,hintcount=0,dels=0;bool empty=false;
 auto value=[&](int x){int v=abs(x);if(v==0||v>n)fail("proof variable range");return stamp[v]==tick?(x>0?val[v]:-val[v]):0;};
 auto assign=[&](int x){int v=abs(x);int old=value(x);if(old<0)return false;stamp[v]=tick;val[v]=x>0?1:-1;return true;};
 auto live=[&](int id){return id>0&&id<int(C.size())&&C[id].live;};
 while(getline(p,line)){
  if(line.empty()||line[0]=='c')continue;istringstream s(line);int id;string token;if(!(s>>id>>token)||id<=0)fail("malformed line",id);
  if(token=="d"){int x;bool end=false;while(s>>x){if(!x){end=true;break;}if(!live(x))fail("delete absent clause",x);C[x].live=false;vector<int>().swap(C[x].lits);dels++;}if(!end)fail("unterminated deletion",id);continue;}
  if(id<=m||live(id))fail("reused clause id",id);
  if(id>=int(C.size()))C.resize(id+1);
  vector<int> clause;int x=stoi(token);while(x){if(abs(x)>n)fail("addition variable range",id);clause.push_back(x);if(!(s>>x))fail("unterminated addition",id);}
  tick++;bool conflict=false;for(int z:clause)if(!assign(-z))conflict=true;
  bool end=false;while(s>>x){if(!x){end=true;break;}if(x<0)fail("RAT hint unsupported",id);if(!live(x))fail("hint not live",id);hintcount++;if(conflict)continue;
   bool sat=false;int freevar=0,freecount=0;for(int z:C[x].lits){int v=value(z);if(v>0){sat=true;break;}if(v==0){if(freevar!=z){freevar=z;freecount++;}}}
   if(sat)continue;
   if(freecount==0){conflict=true;continue;}if(freecount!=1)fail("non-unit RUP antecedent "+to_string(x),id);
   if(!assign(freevar))conflict=true;
  }
  if(!end||!conflict)fail("no RUP contradiction",id);
  C[id]={move(clause),true};adds++;if(C[id].lits.empty()){empty=true;break;}
 }
 if(!empty)fail("no derived empty clause");cout<<"VERIFIED RUP UNSAT: "<<adds<<" additions, "<<hintcount<<" hints, "<<dels<<" deletions\n";
}
