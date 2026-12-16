// Standalone positive-hint LRAT (RUP-only) checker. No SAT solver required.
// Usage: check_rup22 input.cnf proof.lrat
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
int main(int argc,char**argv){
 if(argc!=3){cerr<<"usage: check_rup22 input.cnf proof.lrat\n";return 2;}
 ifstream f(argv[1]);ifstream g(argv[2]);assert(f&&g);
 string p,cnf;int n,m;f>>p>>cnf>>n>>m;assert(p=="p"&&cnf=="cnf"&&n>0&&m>0);
 vector<vector<int>> clauses(m+1);vector<char> alive(m+1,1);alive[0]=0;
 for(int i=1;i<=m;i++){int x;do{assert(bool(f>>x));assert(x>=-n&&x<=n);if(x)clauses[i].push_back(x);}while(x);}
 string extra;assert(!(f>>extra));
 vector<int8_t> val(n+1);vector<int> touched;
 auto settrue=[&](int lit)->bool{assert(lit&&lit>=-n&&lit<=n);int v=abs(lit),s=lit>0?1:-1;if(val[v])return val[v]==s;val[v]=s;touched.push_back(v);return true;};
 auto get=[&](int lit){return lit>0?val[lit]:-val[-lit];};
 string line;long long additions=0,deletions=0,hints=0;bool empty=false;int maxid=m;
 while(getline(g,line)){
  if(line.empty())continue;
  istringstream s(line);int id;string token;assert(s>>id>>token);assert(id>0);
  if(token=="d"){
   ++deletions;int q;do{assert(s>>q);if(q){assert(q>0&&q<(int)alive.size());alive[q]=0;clauses[q].clear();}}while(q);assert(!(s>>extra));continue;
  }
  assert(id>maxid);maxid=id;
  vector<int> C;int lit=stoi(token);while(lit){assert(lit>=-n&&lit<=n);C.push_back(lit);assert(s>>lit);}
  bool contradiction=false;for(int x:C)if(!settrue(-x))contradiction=true;
  int h;do{assert(s>>h);if(!h)break;assert(h>0&&h<(int)alive.size()&&alive[h]);++hints;
   if(contradiction)continue;
   int unit=0,count=0;bool satisfied=false;
   for(int x:clauses[h]){int v=get(x);if(v>0){satisfied=true;break;}if(!v){++count;unit=x;}}
   if(satisfied)continue;
   if(!count){contradiction=true;continue;}
   assert(count==1);if(!settrue(unit))contradiction=true;
  }while(h);
  assert(!(s>>extra));assert(contradiction);
  for(int v:touched)val[v]=0;
  touched.clear();
  if(id>=(int)clauses.size()){clauses.resize(id+1);alive.resize(id+1,0);}
  assert(!alive[id]);clauses[id]=move(C);alive[id]=1;++additions;
  if(clauses[id].empty()){empty=true;break;}
 }
 assert(empty);cout<<"RUP certificate PASS: "<<additions<<" additions, "<<deletions<<" deletion lines, "<<hints<<" positive hints, empty clause "<<maxid<<"\n";
}
